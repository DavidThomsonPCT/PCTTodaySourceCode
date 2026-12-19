inherited frmTimeCardsWeeklyReport: TfrmTimeCardsWeeklyReport
  Left = 2104
  Top = 53
  Caption = 'TimeCards Weekly Report'
  ClientHeight = 637
  ClientWidth = 1234
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1252
  ExplicitHeight = 678
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 618
    Width = 1234
    ExplicitTop = 618
    ExplicitWidth = 1234
  end
  object Panel1: TPanel [1]
    Left = 0
    Top = 41
    Width = 1234
    Height = 577
    Align = alClient
    TabOrder = 1
    object grdWeekly: TcxGrid
      Left = 1
      Top = 1
      Width = 1232
      Height = 575
      Align = alClient
      TabOrder = 0
      RootLevelOptions.DetailTabsPosition = dtpTop
      object tvWeekly: TcxGridDBTableView
        DataController.DataSource = dsWeeklyAll
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvWeeklyInstallerName
          end
          item
            Format = ',0.00;-,0.00'
            Kind = skSum
            Column = tvWeeklyTotalHours
          end>
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmTimeCardsWeeklyReport.styOddRow
        Styles.Header = dmTimeCardsWeeklyReport.styBold
        OnCustomDrawColumnHeader = tvWeeklyCustomDrawColumnHeader
        object tvWeeklyInstallerName: TcxGridDBColumn
          Caption = 'Installer Name'
          DataBinding.FieldName = 'InstallerName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 1
          SortOrder = soAscending
          Width = 157
        end
        object tvWeeklyEmployeeBadgeNum: TcxGridDBColumn
          Caption = 'Badge#'
          DataBinding.FieldName = 'EmployeeBadgeNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 76
        end
        object tvWeeklyEmail: TcxGridDBColumn
          DataBinding.FieldName = 'Email'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 220
        end
        object tvWeeklyWeekDay: TcxGridDBColumn
          Caption = 'Day'
          DataBinding.FieldName = 'WeekDay'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 86
        end
        object tvWeeklyWorkDate: TcxGridDBColumn
          Caption = 'Work Date'
          DataBinding.FieldName = 'WorkDate'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 78
        end
        object tvWeeklyStartTime: TcxGridDBColumn
          Caption = 'Start Time'
          DataBinding.FieldName = 'StartTime'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWeeklyDBColumn1stBreak: TcxGridDBColumn
          Caption = '1st Break'
          DataBinding.FieldName = '1stBreak'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWeeklyMealBreak: TcxGridDBColumn
          Caption = 'Meal Break'
          DataBinding.FieldName = 'MealBreak'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWeeklyDBColumn2ndBreak: TcxGridDBColumn
          Caption = '2nd Break'
          DataBinding.FieldName = '2ndBreak'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWeeklyDBColumn3rdBreak: TcxGridDBColumn
          Caption = 'After 10 Hrs 3rd Break'
          DataBinding.FieldName = '3rdBreak'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWeeklyEndTime: TcxGridDBColumn
          DataBinding.FieldName = 'EndTime'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWeeklyTotalHours: TcxGridDBColumn
          Caption = 'Submitted Hours'
          DataBinding.FieldName = 'TotalHours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          HeaderAlignmentHorz = taCenter
          Width = 69
        end
        object tvWeeklyDailyTotalHours: TcxGridDBColumn
          Caption = 'Total Daily Hours'
          DataBinding.FieldName = 'DailyTotalHours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvWeeklyDailyTotalHoursStylesGetContentStyle
          Width = 99
        end
        object tvWeeklyComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          HeaderAlignmentHorz = taCenter
          Width = 184
        end
      end
      object tvWeeklyXLS: TcxGridDBTableView
        DataController.DataSource = dsWeeklyXLS
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            FieldName = 'TotalHours'
            Column = tvWeeklyXLSTotalHours
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0.00'
            Kind = skSum
            FieldName = 'TotalHours'
            Column = tvWeeklyXLSTotalHours
          end>
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.GroupSummaryLayout = gslAlignWithColumns
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmTimeCardsWeeklyReport.styOddRow
        Styles.Header = dmTimeCardsWeeklyReport.styBold
        OnCustomDrawColumnHeader = tvWeeklyCustomDrawColumnHeader
        object tvWeeklyXLSInstallerName: TcxGridDBColumn
          Caption = 'Installer Name'
          DataBinding.FieldName = 'InstallerName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 165
        end
        object tvWeeklyXLSsubmittingUser: TcxGridDBColumn
          Caption = 'Submitted By'
          DataBinding.FieldName = 'submittingUser'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 2
          SortOrder = soAscending
          Width = 176
        end
        object tvWeeklyXLSWorkDate: TcxGridDBColumn
          Caption = 'Start Date'
          DataBinding.FieldName = 'WorkDate'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvWeeklyXLSStartTime: TcxGridDBColumn
          Caption = 'Start Time'
          DataBinding.FieldName = 'StartTime'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 1
          SortOrder = soAscending
          Width = 80
        end
        object tvWeeklyXLSEndTime: TcxGridDBColumn
          Caption = 'End Time'
          DataBinding.FieldName = 'EndTime'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvWeeklyXLSTotalHours: TcxGridDBColumn
          Caption = 'Total Hours Submitted'
          DataBinding.FieldName = 'TotalHours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvWeeklyXLSDailyTotalHours: TcxGridDBColumn
          Caption = 'Total Hours Daily'
          DataBinding.FieldName = 'DailyTotalHours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvWeeklyXLSDailyTotalHoursStylesGetContentStyle
          Width = 75
        end
        object tvWeeklyXLSBreaks: TcxGridDBColumn
          Caption = 'Breaks Taken'
          DataBinding.FieldName = 'Breaks'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 76
        end
        object tvWeeklyXLSJobNum: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 78
        end
        object tvWeeklyXLSEmployeeBadgeNum: TcxGridDBColumn
          Caption = 'Emp. Badge#'
          DataBinding.FieldName = 'EmployeeBadgeNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvWeeklyXLSEmail: TcxGridDBColumn
          DataBinding.FieldName = 'Email'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvWeeklyXLSComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          Width = 300
        end
        object tvWeeklyXLSWeekDay: TcxGridDBColumn
          DataBinding.FieldName = 'WeekDay'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 73
        end
        object tvWeeklyXLSDBColumn1stBreak: TcxGridDBColumn
          Caption = '1st Break'
          DataBinding.FieldName = '1stBreak'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWeeklyXLSMealBreak: TcxGridDBColumn
          Caption = 'Meal Break'
          DataBinding.FieldName = 'MealBreak'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWeeklyXLSDBColumn2ndBreak: TcxGridDBColumn
          Caption = '2nd Break'
          DataBinding.FieldName = '2ndBreak'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWeeklyXLSDBColumn3rdBreak: TcxGridDBColumn
          Caption = 'After 10 Hrs 3rd Break'
          DataBinding.FieldName = '3rdBreak'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object tvWeeklyHR: TcxGridDBTableView
        DataController.DataSource = dsWeeklyHR
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0.00'
            Kind = skSum
            Column = tvWeeklyHRDailyTotalHours
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0.00'
            Kind = skSum
            Column = tvWeeklyHRDailyTotalHours
          end>
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.GroupSummaryLayout = gslAlignWithColumns
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmTimeCardsWeeklyReport.styOddRow
        Styles.Header = dmTimeCardsWeeklyReport.styBold
        OnCustomDrawColumnHeader = tvWeeklyCustomDrawColumnHeader
        object tvWeeklyHRInstallerName: TcxGridDBColumn
          Caption = 'Installer Name'
          DataBinding.FieldName = 'InstallerName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 1
          SortOrder = soAscending
          Width = 137
        end
        object tvWeeklyHRsubmittingUser: TcxGridDBColumn
          Caption = 'Submitted By'
          DataBinding.FieldName = 'submittingUser'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 180
        end
        object tvWeeklyHRBreaks: TcxGridDBColumn
          Caption = 'Breaks Taken'
          DataBinding.FieldName = 'Breaks'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 46
        end
        object tvWeeklyHREmployeeBadgeNum: TcxGridDBColumn
          Caption = 'Emp. Badge#'
          DataBinding.FieldName = 'EmployeeBadgeNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 67
        end
        object tvWeeklyHREmail: TcxGridDBColumn
          DataBinding.FieldName = 'Email'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvWeeklyHRWorkDate: TcxGridDBColumn
          Caption = 'Start Date'
          DataBinding.FieldName = 'WorkDate'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 70
        end
        object tvWeeklyHRWeekDay: TcxGridDBColumn
          DataBinding.FieldName = 'WeekDay'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 74
        end
        object tvWeeklyHRStartTime: TcxGridDBColumn
          Caption = 'Start Time'
          DataBinding.FieldName = 'StartTime'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWeeklyHRDBColumn1stBreak: TcxGridDBColumn
          Caption = '1st Break'
          DataBinding.FieldName = '1stBreak'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWeeklyHRMealBreak: TcxGridDBColumn
          Caption = 'Meal Break'
          DataBinding.FieldName = 'MealBreak'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWeeklyHRDBColumn2ndBreak: TcxGridDBColumn
          Caption = '2nd Break'
          DataBinding.FieldName = '2ndBreak'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWeeklyHRDBColumn3rdBreak: TcxGridDBColumn
          Caption = '3rd Break'
          DataBinding.FieldName = '3rdBreak'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWeeklyHREndTime: TcxGridDBColumn
          Caption = 'End Time'
          DataBinding.FieldName = 'EndTime'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWeeklyHRTotalHours: TcxGridDBColumn
          Caption = 'Total Hours Submitted'
          DataBinding.FieldName = 'TotalHours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWeeklyHRDailyTotalHours: TcxGridDBColumn
          Caption = 'Total Hours Daily'
          DataBinding.FieldName = 'DailyTotalHours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvWeeklyHRDailyTotalHoursStylesGetContentStyle
          Width = 90
        end
      end
      object lvWeekly: TcxGridLevel
        Caption = 'PDF'
        GridView = tvWeekly
      end
      object lvWeeklyXLS: TcxGridLevel
        Caption = 'XLS'
        GridView = tvWeeklyXLS
      end
      object lvWeeklyHR: TcxGridLevel
        Caption = 'HR'
        GridView = tvWeeklyHR
      end
    end
  end
  object pnlTop: TPanel [2]
    Left = 0
    Top = 0
    Width = 1234
    Height = 41
    Align = alTop
    TabOrder = 2
    object Label1: TLabel
      Left = 286
      Top = 14
      Width = 63
      Height = 13
      Caption = 'Select Week:'
    end
    object Label3: TLabel
      Left = 947
      Top = 6
      Width = 101
      Height = 26
      Alignment = taCenter
      Caption = 'Accepting Job Hours Starting Date:'
      WordWrap = True
    end
    object lbCutOffDate: TLabel
      Left = 1054
      Top = 13
      Width = 68
      Height = 13
      Caption = '00/00/0000'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 520
      Top = 14
      Width = 48
      Height = 13
      Caption = 'Installers:'
    end
    object deWeek: TcxDateEdit
      Left = 355
      Top = 11
      Properties.DateButtons = [btnClear, btnToday]
      Properties.WeekNumbers = True
      Properties.OnCloseUp = deWeekPropertiesCloseUp
      TabOrder = 0
      Width = 121
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 264
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 48
      Caption = 'ToolBar1'
      Images = dmTimeCardsWeeklyReport.ButtonImageList
      TabOrder = 1
      object btnPrint: TToolButton
        Left = 0
        Top = 0
        Caption = 'Print'
        Enabled = False
        ImageIndex = 10
        OnClick = btnPrintClick
      end
      object ToolButton1: TToolButton
        Left = 48
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 4
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 56
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdWeekly
      end
      object btnExpandAll: TPCTExpandAll
        Left = 104
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        GridLink = grdWeekly
      end
      object ToolButton2: TToolButton
        Left = 152
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 19
        Style = tbsSeparator
      end
      object btnExcel: TToolButton
        Left = 160
        Top = 0
        Caption = 'Export to Excel'
        ImageIndex = 4
        OnClick = btnExcelClick
      end
      object ToolButton3: TToolButton
        Left = 208
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnCSV: TToolButton
        Left = 216
        Top = 0
        Caption = 'Export to CSV'
        ImageIndex = 12
        OnClick = btnCSVClick
      end
    end
    object btnCreatePDF: TButton
      Left = 856
      Top = 10
      Width = 75
      Height = 25
      Caption = 'Create PDFs'
      TabOrder = 2
      OnClick = btnCreatePDFClick
    end
    object cbInstallers: TcxComboBox
      Left = 574
      Top = 11
      Properties.OnCloseUp = cbInstallersPropertiesCloseUp
      TabOrder = 3
      Text = 'Installer Name'
      Width = 137
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 54
    Top = 184
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 54
    Top = 230
  end
  inherited tmrCheckUpdate: TTimer
    Left = 54
    Top = 132
  end
  object qryWeeklyPDF: TADODataSet
    Connection = dmTimeCardsWeeklyReport.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @INSTALLER   VARCHAR(50) = :InstallerName'#13#10'DECLARE @WEEK' +
      'START DATETIME = :WeekDate'#13#10'DECLARE @WEEKEND     DATETIME'#13#10#13#10'SET' +
      ' @WEEKEND = DATEADD(dd, 6, @WEEKSTART)'#13#10'SELECT '#13#10#9' H.InstallerNa' +
      'me'#13#10#9',I.EmployeeBadgeNum'#13#10#9',I.Email'#13#10#9',CONVERT(VARCHAR(10), H.Da' +
      'teStartTime, 101) AS WorkDate'#13#10#9',DATENAME(dw,H.DateStartTime) AS' +
      ' WeekDay'#13#10#9',FORMAT(CAST(H.DateStartTime AS DATETIME), N'#39'hh.mm tt' +
      #39') AS StartTime  '#13#10#9',FORMAT(CAST(DATEADD(MI, 120,H.DateStartTime' +
      ')  AS DATETIME), N'#39'hh.mm tt'#39') AS [1stBreak]'#13#10#9',FORMAT(CAST(DATEA' +
      'DD(MI, 270,H.DateStartTime)  AS DATETIME), N'#39'hh.mm tt'#39') AS [Meal' +
      'Break]'#13#10#9',FORMAT(CAST(DATEADD(MI, 420,H.DateStartTime)  AS DATET' +
      'IME), N'#39'hh.mm tt'#39') AS [2ndBreak]'#13#10#9',CASE WHEN SUM(D.InstallHours' +
      '+D.FixInstallHours+D.WorkorderHours) >= 10 THEN FORMAT(CAST(DATE' +
      'ADD(MI, 540,H.DateStartTime)  AS DATETIME), N'#39'hh.mm tt'#39') ELSE '#39#39 +
      ' END AS [3rdBreak]'#13#10#9',SUM(D.InstallHours+D.FixInstallHours+D.Wor' +
      'korderHours) AS TotalHours'#13#10#9',CASE WHEN HD.DailyTotalHours > 4.5' +
      ' THEN '#13#10#9#9'FORMAT(DATEADD(MI,(HD.DailyTotalHours * 60)+30,H.DateS' +
      'tartTime), N'#39'hh.mm tt'#39') '#13#10#9' ELSE'#9#9#13#10#9#9'FORMAT(DATEADD(MI,(HD.Dail' +
      'yTotalHours * 60),H.DateStartTime), N'#39'hh.mm tt'#39') '#13#10#9' END AS EndT' +
      'ime '#13#10#9',HD.DailyTotalHours'#13#10'FROM _dmJobHoursHeader H'#13#10#9'INNER JOI' +
      'N _dmJobHoursDetail D ON D.HeaderID = H.ID'#13#10#9'INNER JOIN (SELECT ' +
      'HeaderID, SUM(InstallHours+FixInstallHours+WorkorderHours) AS Da' +
      'ilyTotalHours FROM _dmJobHoursDetail GROUP BY HeaderID) HD ON HD' +
      '.HeaderID = H.ID'#13#10#9'LEFT OUTER JOIN _vdmInstallers I ON I.Employe' +
      'eID = H.EmployeeID'#13#10'WHERE H.InstallerName = @INSTALLER '#13#10#9'AND CO' +
      'NVERT(VARCHAR(10), H.DateStartTime, 120) BETWEEN @WEEKSTART AND ' +
      '@WEEKEND'#13#10'GROUP BY'#13#10#9' H.InstallerName'#13#10#9',I.EmployeeBadgeNum'#13#10#9',I' +
      '.Email'#13#10#9',CONVERT(VARCHAR(10), H.DateStartTime, 101)'#13#10#9',DATENAME' +
      '(dw, H.DateStartTime)'#13#10#9',H.DateStartTime'#13#10#9',HD.DailyTotalHours'#13#10 +
      'HAVING SUM(D.InstallHours+D.FixInstallHours+D.WorkorderHours) > ' +
      '0'#13#10'ORDER BY'#13#10#9' H.InstallerName'#13#10#9',CONVERT(VARCHAR(10), H.DateSta' +
      'rtTime, 101)'
    Parameters = <
      item
        Name = 'InstallerName'
        DataType = ftWideString
        Size = 50
        Value = 'Karla Borjon'
      end
      item
        Name = 'WeekDate'
        DataType = ftDateTime
        Size = 11
        Value = 43661d
      end>
    Left = 272
    Top = 136
  end
  object dsWeeklyPDF: TDataSource
    DataSet = qryWeeklyPDF
    Left = 272
    Top = 184
  end
  object qryInstallers: TADODataSet
    Connection = dmTimeCardsWeeklyReport.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT DISTINCT FullName , Email'#13#10'FROM _vdmInstallers'#13#10'WHERE Has' +
      'JobHours = 1'#13#10'ORDER BY FullName'
    Parameters = <>
    Left = 192
    Top = 144
  end
  object dsInstallers: TDataSource
    DataSet = qryInstallers
    Left = 192
    Top = 200
  end
  object frxWeekly: TfrxReport
    Version = '2024.1.2'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 43588.443111597200000000
    ReportOptions.LastChange = 43690.532952581000000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 256
    Top = 283
    Datasets = <
      item
        DataSet = frxDBWeekly
        DataSetName = 'frxDBWeekly'
      end>
    Variables = <>
    Style = <>
    Watermarks = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 283.104166670000000000
      PaperHeight = 215.900000000000000000
      PaperSize = 256
      LeftMargin = 10.001250000000000000
      RightMargin = 10.001250000000000000
      TopMargin = 10.001250000000000000
      BottomMargin = 10.001250000000000000
      Frame.Typ = []
      MirrorMode = []
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 230.000000000000000000
        Top = 16.000000000000000000
        Width = 994.400642229264800000
        object Shape5: TfrxShapeView
          AllowVectorExport = True
          Top = 214.000000000000000000
          Width = 980.000000000000000000
          Height = 16.000000000000000000
          Fill.BackColor = clSilver
          Frame.Typ = []
        end
        object Shape4: TfrxShapeView
          AllowVectorExport = True
          Top = 182.000000000000000000
          Width = 980.000000000000000000
          Height = 32.000000000000000000
          Fill.BackColor = cl3DLight
          Frame.Typ = []
        end
        object Shape6: TfrxShapeView
          AllowVectorExport = True
          Left = 529.000000000000000000
          Top = 182.000000000000000000
          Width = 75.000000000000000000
          Height = 32.000000000000000000
          Fill.BackColor = clInfoBk
          Frame.Typ = []
        end
        object Shape3: TfrxShapeView
          AllowVectorExport = True
          Top = 182.000000000000000000
          Width = 980.000000000000000000
          Height = 48.000000000000000000
          Frame.Typ = []
        end
        object Picture1: TfrxPictureView
          AllowVectorExport = True
          Left = -18.200000000000000000
          Width = 182.400000000000000000
          Height = 67.200000000000000000
          Frame.Typ = []
          Picture.Data = {
            0A54504E474F626A65637489504E470D0A1A0A0000000D494844520000010E00
            0000590806000000CF4DCA5E00000006624B474400FF00FF00FFA0BDA7930000
            1CF04944415478DAED5D099814C5D9AEEA995916170F044F76A77B6607C1E019
            25DE114D3C82E2413C12154DBC8D51A324D1A82891F883241E31C6A8F1C02B1A
            3C42C4C46812C5FB249E88C81C3DB3808278846BAFE9AEFFAD995932D3DB5775
            CFEE3E68BDCF03DB535D555DF555D55BD7575F512221212121083AD009909090
            D8F0208943424242189238242424842189434242421892382424248421894342
            4242189238242424842189434242421892382424248421894342424218923824
            2424842189434242421892382424248421894342424218923824242484218943
            4242421892382424248421894342424218923824242484218943424242189238
            2424248421894342424218034E1C49551D4F99D2ECD73FA3E64A24FA6316892C
            C866B3FFF51B4E55D56DA24C992090B40E46E8328575E7D26D6D9920F9529832
            24AC7C4C932ECC2EC9BE1B24ACA6698DD4A4FB4514B6AFC9E80885985B31421A
            51ECABF037AF30FA525161FFD275FD0BBF713637370F6E5462357264C4C8640A
            85F922694B24123B2B06DB9F51BA134F17A174100A770561EC1353211F2A86F1
            94A8DC539A760831E9A6EB6547CD35D97CFEEF41653F8E90E8124DDB178F0770
            F911CAB6A48C0DA684A793AC40FD581865C5C717B5B52D0BFA8DB21CC81ED56E
            6684BC92CBE5DE118D0B75EE045A55E7D0563E45FE1F099A36370C3871B4C6B5
            7F2015870408DA0DD13C4B29BD29ADEB8F115E7F5D303291F8A669B267032633
            CF18F993D210BD3E9D4E7FE22B5FAAC62B7D32AC7CF0DDE9D9827EA9489891AA
            BABD49E954488437F0C11EDEBBD010E61A0AB90C95759157DCDB35378F3022D1
            25B58924B7660AFAD93E92465B35ED4CF8BF00CFDBFBF09F6194DCD4552CDEBA
            64C992762FCF90F902FCF95A95533693D75B4564B73E8F4A740AEAE571F839D4
            C33BF883BC01829E992EE41E211EF5D08A645CBB985232C3E2BCC2A0646710FA
            C7227121FF3AFEA8EB854DC8DBE9BCBE8B68FEFD6043268E6A3CDDCDCC630A85
            C2E74E1E4212470FBEA08C9E8C0A32D7335F03401CA9546A13B3DBB88E12F603
            FC8C087E0A444CAFCAE473D3F16C38790A4A1CF1787C688CD2D9F8C6B7038861
            19EAC8E48CAE3FE8E6292C718CC308A34D55AF441A2FC2CF8D44134919790DFF
            9D9DCEE7DFF41BC68138B84C9F844CC7E3C9F41B97248E6078B3D328EEE3D433
            D58938384C90C7F1208F875DF3D5CFC43152D3F6301941C324F1909F7C02BDDD
            44F4761D762F8310072734D65D7C068F5F0F95324A6EDC6CD8B09FCE9F3FBFDB
            EE7518E2C094612BC5648FE271EF90F2EB443ACF02C9DDEDC7B323719052D95F
            82B2BFC6EF87BFEAC481A11EFD8FBD6FC67B01DE180739BCBF2993CF9F67F7C6
            9E38181A80B2DC261E2E9711F8B79543B2D79168647426936973CC576FE2E095
            DDD1BF33D8CDC8D3B56E3E52AABA2B84F61CE4E6B4A6C2C9F45586FC626AB70E
            121E8EDFFB38E68F915920821FDABD0A421C493571134641E7DABCCA609C3F0F
            C2D62965516692AD21F93DF0DBA1B2B3348B4476775ADB0A4A1CC96472536A98
            2FE2718C839702F2F83455F0B7B4F605B93106BF747FFC8ED92514B23E3D9BCF
            DFE9F96D17E2403445FCB73FCAFF25AF782AF9D7C95798383A51D88D4EFE77DB
            6DB7D8172B57EE8B5E7F062AD9372CAFBBA3848D5A94CFE7ACE1EC8983FE0C43
            F3DF387D6B544BCBB6DD3472062AF5E5F01BAD79C9C82D682CE738E6AB3771BC
            8F7C3955CCC0A834E4574999E8AC5808394D5D57EC7C7CD9B265EBAA5F8C1933
            A6A17DEDDA13918F29A804096B40C8F69CACAEDFE2F03DDFC451E9C99792DAA9
            5307CAFC6CF4CAF7119B69516A44AA99C48A67A0F59D8F9F9B559CDB4D85EE95
            CBE5DE76917910E288201C5F231BDF4B0684BC1551E8058B73B9E7EC026A9AB6
            192AC58548E74F49EFA94D1761E6819942E145B78FBB134729116D9D6671178C
            A43FF3C887240E37E2E8015FDD1F1489F05E76774B967E0E32F8B5D57F10E2E8
            4169B59AD0FB2D82FB0C85B22571580FE82FE240C57B1215EF608B3343659E11
            2FE857CC23A4E81ABEDCDBF29E716295B38191C02DD97CEEC756FFA2C4D11A4F
            9C8179FF6D35B2A3E4AAB4AE5FE999B772DA66E1F1288C584E4FE7F377B8F90F
            421C294DE30DFFBA5E2FD031B414F4F3BCE457FA6E4BEB0E44319EC2E3369657
            4B317D1EE9B6B0EB491C5C5E843E92CEE78EF14C87240E6FE2288555D5039185
            7F57BBA1A79C8B9EF208ABDF30C451FE96F632FEEC59ED861E7017A71EB03F88
            C32EFF15219C9F29E47E27105504E5F03794C34168300F190A99AAEBFA07761E
            8589435567723957BB8104F60609BCEC336D7C27E6488C4EE678CB438C3876DA
            6AABA6B58D83B378DCB2363BF46690E6B9440018598DC2C8EA753C6E5C93784A
            2E02495EEF14CE0F7194D2E43002B4E45F279238BC519EB67CCAD9BC7A18FC26
            C2F75A840B4B1CA9B8361D857749AD2B1B8FF9E713B6F9EA1FE2781E79D8B726
            4784DC85CA72AA685CA3478C18D6D9D030C24B7F409438ECD6372A8BCBB3EB29
            8BB23CC48823A5AA1781242CEB47EC3D1A8BED9E4EA73B85BFAF693F802CEEB2
            382FA7B1A8EA149F2D71607A82826CA975226B23848D5D9CCF2F74C9BF4E2471
            F84B3F84C58963FD62A993B0C212070AF84A14F0D46A37C69409D942F671DB7C
            F53171B4B6B6B690A29127B565B83A56EC4E7CB074E9A7F5FA8E1501461C9721
            89BFB2F86F232C323ED39679AF9E6913250E34F4D79096B1D56E20B563BD76CC
            5CC0EBE37B9634F051C7A118753C6917C08E3878BDA2D4FC3DB1EE9031B2383A
            78D06E8B162D5AED907F9D48E2F0462A1EFF1AA3CA826A37CC579FCA16F45EDB
            BB7598AAFC057F8EAA76C354650FF4D0AF39F8EF5BE2D0B4B3F83CBCC6D163C1
            B61E08401C7B43CE760B845D8CB0D994D2471AD736FD6BC1270BD68496890071
            A452A92D5877912B5829551959D992CF6F33CFC7BA86731AD4C9C86F4D9DC268
            E1FA6C5EBFC8CEBFFD88C3DC57894422A8AF4F138B3E0E1AEC9D2083D31CF2AF
            13491C3EC26ADA6C94CAB1D56E208E2B411C5759FD86218ED6787C37741BAF58
            7656DA0D4A3677D277E84D1C2CCD8CC8782208336AB6D97D0315F41EA467524D
            DE093B3C9BCFFF4DF41B2208B01D8B5E3881B93FDBCD255A3E8C7F095E9F618C
            3E132F645F9917A0F10A11474BE208A6B0BF5A9C1F85FFEF86914F2291D84931
            59EDBA1725AF6774FD1B76FE9D8883EFC6A08CA721F0E5BD04CAE8248C8AEEB3
            C9BF4E247138A3B4DA5E3467F02D3DCB2B53216C07BB796050E2482512073393
            F179EBB616C9CD466538DE315F755200735A484C69DA5320C983AADD3A8DE230
            3FDB766110448FA3D298B8EC37F38ABF824F50311F364CFA40AE2DF702F1A9C6
            2D421C76BB3D90F614D4875F917050908E2E523D52C0D40CF2B155CC73238E71
            254DD6C43C38EC531B8AAD31156577EB1181AF3A7118F8EDB6ED361405C1B71F
            37EDFD8ADD9BC9E74FB60BE4A039FA0ABE65BF1888AE8F113AD64119A98B9891
            DDDCE6E87D4D1CE88DDEC5DB1DAA9C44D6860223A8CA79E93097C9FE8CC75162
            5F646F603AF3B3B4AECFF3F229441C6A620AE2AE1D9996754B6E0D2B23A4832B
            1556EFD47455CAA61701BA114729AED6D6165A34DE42C0CD6B43D2F93416D9A7
            7AD1F5AB4E1C01C1D206A5639D4E7AD651E5DC738BAD94AF3E270E8DF736DB55
            39FD1795D36F8F1E18610EB9954ED646A33F618C61BE4F870B7C966B134FC768
            E032374F62C4D17B1AC0283935ABEB77919040DC6D88BBFAC4B7897434101B9D
            1F2FE228F951D5895C97C31A163DDB0DE9827E6155FE752289432817AFA3448E
            703B4D5827E2588DDA353953C8FDD1335F7D4C1CA870CFA2C27DB3C66F2CDA18
            641B5104214FC796C0B7D1FFFBD9670730834D4406B9CECD367EC24116974116
            FFE7F45E70C4F16324BC56D785918B918F992145C47756F89A544395DB72A463
            6B3BCF7E88A3945E4DBB15E93BD3129C21ECD1E8C4FE5AC9BF4E2471F800238B
            D1FDDF685076BBD322650F4210074377F736BE3507DFB92D9FCF7FE42B5F16E2
            80A03F20B1E81E7EC2560344B096D8F454A8487F469A8EAB7633153ADACFD1F8
            30A8077158A169DA68859003A8897A50D682753205D0C50C6587EC92EC62BB97
            428BA3F1C4B1988CD6EA9250721BA62A6785910FA6642AA664BAC5F91DA46367
            3BFF7E8983DB568930C28F16EC6489E27394FBAE28F7FC579C38589130C5556B
            8FF2E3EDD47CD74D19C60A07E278068556B39D0A96E00B9E5ACDF7147A483A97
            7B4A285F7DBD1DAB2630CC66D36A1CC5354685D117C4518D9236E7E0C1135010
            9759D6707A3E362D93CF5F612F13FFC451D1F4B468C7B234E21E1926FD98569C
            8A6945CD1A1D23ECBE6C3E3FC9D6BF4FE2E048C5E3631855B8766A2DB152F23C
            08EF804A9DFBAA1247DF2CF2F9DD5549C693DF0629FDD312BCD0B8AE698C88AE
            415F1347F9446CED29628C8C5ECDE6F53D83C6E9077D4D1C3DE087F03AD6AEBD
            D73AAAE22AF628335B9B1EC20A60AA8A910B4DD5648529FB650BD91782A63BA9
            6AAFA051D58C2C1925276475FD015BFF02C451F2AF69E750466EB6BAF3F33FE8
            F44E219238EA0B91ED5854406E97E1E85A57F66BF4463FF79DAFBE5739A7905D
            DEAA9AECA6065F0FF4177170544ED65AD7AD1CE5188038303AA3B507F928790C
            BDF79141D2EB30AAEDA6B1E80827CB71A2C441CA7A3173E1E9B05A677E049F72
            D30DEB47239238EA0021E2686D6D6145632184D3F43F575654281DBB58D7DFF2
            95AFFE38AB124F9C4728BBB1D6952DA9ECF12F17890B73FE49849AC79946E452
            371BA7418803F3F3AD1542BE875EF706E13CAA1A3707503534A7F35166BB3BF8
            15228E643219A786F921B1DA7709B02DCBCFFA7447A36F5976533C0FCC05208E
            D271FE0823BC1EAAC4059238EA00510530BB7D7E6E1A2E5DD0F7223ECCB9F507
            719486F36BD62CB00EB779E38A9AC523FC1AD1C5F46C5F4CCFF81ACEE072DED8
            FD06A557E880D56F20CDD1B8F644A98C29B99146A33FF7BBF383E9D85E6878B5
            466C2879088DFA383BFF418ED5236DB7708B5D16E70ECAE8717E4C4472941B32
            9B6B3D70588AA7181D995E9A5EE21436087194C395CA6C1E7131112989A30E10
            258E542A35887517B97258B5AE84AFE3CDA57CF5933D8E94A68DE3E773486F4B
            544B1961E767F3F9475D822B98339FC5F50148EDF6A1E3903DC05915EBD90DC8
            8541EE79BE85E848C07C94825E951F0CABDD4560F4AC4C21779BFDB7C489A33C
            5288BD412C0BE215EB5B331AD70DB9C66D6D2B198F7F8B52852F48F732BE8C72
            F949B6A0FFD6EDFB4189A312B6D7C1CB6A48E2A80382A89C83D50F07AB5B7B9D
            5551D3D8DEAB37B7218EE5D6C34F7EC0187DC56BB1CE69C1AC92C7F98CB28723
            7C07A9585CD2A128EB0651BAB54994C3113BEF69ED1A56A69B9963ED8C3F8B10
            47B239B9238D98BC5136D87C6319E5365223F4090315DC308CAE06A3A189C48A
            29C6D8B7906E3EBCB75A18FF84C6A2298C585639C83C90E9C0CA42336FA836DB
            C06C2525F43193B0A799A914F0CCAD976DA528E68EA0BDA36CACD095A54EC89F
            D0684FF4FA7618E22065F576BE907FA0431A24718445E0B32AAA3A1795EA708B
            F38348E3F75DF3D5CFC68A411E97A0215E4D6A4E7B06FAE24ACAD8B874A1B0C0
            EEAD087154740FF8A9E243C3CAA12C0A360923A8FB9D3C8431565CD94DE37A1D
            5ED721F8C1839D46F1543F573A84248E929945162DF2F58E61D6779238EA80C0
            C4D1D2D2CA94083F93529326AF93A803713D42E9722B42F9A9C980959FA58919
            3DDAED0C8EE85465DCFFAE1CB898D81BF6F503037298EC35EC0F7B3D423299DC
            8E1A269FDA059D5276F175B14C59BBD5D7C1BCB0C4518A43550FE377E3104B7B
            96C45107843A56AFAA57F193931667BDA9A37D8777962F5F6B1F66602E646A6E
            6EDE7C50247221D2CB0DFD6EE23358376AF94D83D7355DE1A5AB12743BB66497
            931A9713CABEDBCBF0B31B28791795F4BCB4AE7B6AFDD6E942A6486B3C7122D2
            C995CC7C86654534DC7BF0DF34BB056537D483384AF1A889DF53C27E542BBA2F
            3171704D3B85D2F50B9098D317D1982F0F13A7ED779A932369D4FC69B59B69D2
            877385DC3FBDC28ED962CC90CEC16B2FC324C0CAE80F3A6DCFA6D4C47D18958C
            F08ADB0BA80CF77919E9B5CD6F32B92932389E966F73E37360EB55085C8DFD43
            10D39C28316FFFB050C8FA89B77C478A51A3B9C988F9B2DFAB064B8B91B1D804
            BE8E81C6B62B295BB9AAD8E92CE92270EB568BD0989E65A63957A401B5AA095E
            BEEBCF8430CA566675DDD39EA70394919A36D66414F2630790B215797EE295AF
            83AC80DB0A42E9426AD2B951A3EBEF41ADAEF16B2B59ADA168F0AB3153F4FACB
            6DB7DD76A3C1B1419751CAD6EFB29826F9C86B941614034E1C12FD037E323516
            8BC515C318C2CCE8AA0EB363A9F5CA040909BF90C4212121210C491C121212C2
            90C4212121210C491C121212C290C4212121218C01278ED3AEBC651A12314424
            CCC6ABD65DBA66E3C6F31955B61609577750B6BC481A6F88B2CEE9C2611979ED
            F6ABCE7E40389C05A3468DDAB8D8D1B1231EB7A28AB296148B19D1AD3C2BF8F6
            F3EAC1AB63854281AB761B2261F9199FAEAEAE8DECDE45A351D3E9A67927F0DD
            A0A6A6A6A8D32544A5F48E19D3B07AF5EA2691F47283416B10AF477A22C964D2
            77DD748AABB4352E08C4C5F3E2A944C64FF8468BC568AC7DE315F5B89BC62F06
            9C384E9FFA879510CF309130B14EB67977237D11E1B61709D707F840E950F634
            1BCD2FC483B27B6EFFE58F4E09FAE1564D3B14F9E7F641F8894C8B46264BE3BF
            5906A5D77A9954B4A272B8AF0D8F5B20FE0B3205FD4691F0EEE766CA89C3BFC5
            9492599B0E1BF69BF9F3E777BBE633AECD422D1D97C9EB9A639A2B660045EE7C
            4DAAEABDA8FC7BBA59FC4A69DAFE8C91797EF3DED4D13EC4AA10583902FFB9DF
            387A10252CB9289FCFD9CAA4B5754BDA6DFC821B0822B5D6D43F429E9E20CCBC
            CEE9C840BD2089231CFA9D38CA238CCE59789C48097BDC04413045792197CBAD
            40A36F303BCCED48849D8D7767C0CF6216518E46EFF5A1DFF8AB6C717E8A347E
            8486B5A348FA7A8883127A06CAA7A60736A9194385DB9E9FFDE1D74E803CFED9
            ACEBE3E7B95CBE24421C25A9BA58DBAA49A7007194AC6B11F2BE579C195DE757
            47D68C784AF71B7FFAE9C45E9E19DB815B59E7279399425EB1BE6E6A6F7FDC4E
            2BB972470D575ADC04F2BD1B727ED124F423AA98C319A3FBA1DC8F45E44319A5
            534228BF7942124738F42B71F061FBA068F459E47B3463CA094EF7D672F00A46
            4D360705DC10E96ED8E5C3651FAEF4F38D8AF5F45D91BE23513D9EC6DF03D1B8
            9EF19BC61EE23015BAB58B31A1484AD56E43633C1535F0876870B39CE213248E
            029FF69A1165579065C1359D62C471809F7B5D44D063A2B262F7E3219FC114C8
            6D01E307DA8CC8DE99259974AF3473CDDEAEE24C4CA34F236674D77ADFCFDB03
            491CE1D0AFC4814A73272ACD49A8C807F93ABBD1DC9A620AD34030FFF2137FE5
            18FC3B3DD6BE5BD5C41BA8805927C339B671F8238E9E213C3FB23E279DCF1DE3
            980701E2E046A59969F2D3B37AE39021FB2C58B0A0CB319D1B2071B4C6E3FB10
            AABCE067543552D376F16BAD2E0824718443BF11476588FA268A6C86D7C54441
            9154133761A87B2E1AFD2E68F46F97AF49346F8E9AA6EADB9A984FE2E0A81C04
            CC83140E74F423421CCCDC0143F43864F43710EC0D4E173D97F3BAE1110764FB
            7DC8F64F0625DBEBBAFE819F307D05491CE1D06FC451B9906752A7516CEE8BFB
            612B6B274B513117A60B7AC94A77E9AA82C6C14B514DAE05594DF3138F007144
            401CAB90A77BDD4ED68A12075F144CC5B5EBD12B5F807013315A9A639BCE0D90
            387A4E7833C24E72B34BD21F90C4110EFD471CAAB61495F8BD6C41AFC3759936
            F1C71367625A722B2AE569A89477F6B8974721E6912DF93CBFFDD8F30679BFC4
            9152D57319A1BF5328D90B43EA579DD3254E1C7C41F2F3959F3E8FCABD1D7AE7
            AFDB1D75DF1089631CB76D12D7DE873C36C7B4EC04D1BB7EEA09491CE1D02FC4
            D1B3A587063903A3815FF4454652AAC62F368E634433A2DA72552A1EFF1AA3CA
            02349EA37AAE1A74430F71B08832AA582CF6BA12201289B428A6790CAADE2568
            94534084D7B8C51784384A6E65034CFF419E160E1D3E6C3FEBB6AF087130A64C
            2892A2EBF1FE868606C3C9A4A1AD9C822D8E96CC432811F331E46B74C9560963
            B3F816ACC8E564F580248E70E817E2A858A65A44099B9CCEE7AFAB7726D65B13
            A7E4460CED2FB0BE6F55132F10C6D6604AE16902D0871E07470788E852AF8BBB
            4BDF0E481CA5B09A763CEAC8837684DB077A1C8B90C6D17E651E943838C6F191
            87A69D444D720EA664FCAA086E2EB280E6FC90A9907B30D27B4724BE201870E2
            3873CAAD7B90889849B9CF170C7D79E898CFF95D9C1B8984EB03AC23ED24D30F
            C4C1EFFFC8A3B8AEF0BBD620825655BD07719FA41036C6AEE7E277AEA061DE8D
            51C4682F9D90F57A1C681026A1358A4F5431A3E8215B2B365C0F45ED9B09A2BA
            84B8684886218EAAF027233D47565F772036E220531542DDF53814B60A44F8A4
            5F9987218E6A94ACC19B7402E23A0272E5D3D828F2F5409192C96E97B087C580
            13C7E957FE811BD8155239F78B226DBC3862765E4829EB13D574C6E8C7914E7A
            735F1347459B731D2AC65DD97CEEF47AE6816B2192A25140E37815D386FDEDFC
            548C0E2F419AEF4243FB995B7C7ED7382AC695A77B5D7E149638F802EFBAC6C1
            6F70DD87A869ECD2B33BB421AE71784155D56D228C9E87F44EC6CF4C5347FB58
            27D3966131F0C41160AAE21798466C8646CDB5F27C0F2105D19FBB2AAFA1120F
            CFE6F5D0764CAB8169CA4520A46B31E4FD45D434673BF933A9320D8DEFDB3416
            8DBB5DA824B0ABC29599F81AC4709042B393A7B0C4514A53593F852FC0BE8678
            BE85BFC6979138AAE22E5DEB81B45FE2B58614149238C2A1DF88030DFC5234F0
            AB5162DF410FFD8F7A89A855D5161311A3CA8C9E9229E4EE717A2DA2C701E2B8
            19C4710E4602239CF444EA411C9578CE473CBF0509FC122430F5CB4C1CA5F855
            ED4D4AD84AE4EFA07AC7CD2189231CFA8D38E2F1F8D01855B228B1B6F6AEAE3D
            7DDA0BA5957FB637A6F5545E10D21D2084073D23A3E6BDFC001D2AE37E4E7EC4
            14C04A6B2B930C4A124ED6C1EB451CA47C15E55F10D704C6944308354EF93213
            073A847FA31C86F4E8E4D41B9238C2A15F55CED1287F88CA7027BF9EB1A9BDFD
            04AFF92BBFD60115F310A5D87098DD591534A43984B2C368319670BBDFB40768
            4853D190AE24CCDC3D5328CC7748A32FE2E047F73B365ACBB51F9B400AC389C3
            71F83A12470FF9BE494A77E4D0F7C0A7EA86441C28CF03F841364C3FAE72F357
            59D72960FAF93846A7814F60BB41124738F4FBE9D8AA3B5EDE471CE7A1E23FDD
            CB0F5FF0EC3666A2744F71BA97259148A88AC93290FDE399827E949F6FF3C5B7
            28A1797C7716BE7BA69D1F3FC451D2526DEFFC23D2777C6567E562C7FCD69138
            4AF96E49ECA7288C1FDA8B54464F1B0C7160FA711D1AEC858CB0FB9458ECA274
            3ADD4B4FA6741A77E5CA3BF8484E51E8FE8B73B9E7EA99EE1E48E2088701B1C7
            D1AA69DF238CFD1AC5D75CB2BDC1E80B44212BA8491A30824855B6E5D6A0742F
            44A3BCDB360E559D563AD64DC9A122DB8818023FCA08399844941176866BD62B
            8031F21CA5ACD7213334944DD0138EC2E3A648DFECC6A6A6496E87D1EA4D1CA5
            34AEBFACD91F71F0BC28947EE2152F89454E745B38AE4D43A0A90A45DAAF40DA
            F91636BF4DF061847F9D12FA3153200193EC4C3919831FF1760AF276B5CF7885
            2189231C06CC900FB77AD5B1762DB7F3F01DC88FDBCCE056A6DA51C997524AE7
            7633E37EBB4BA37B503ACF41C866186D9C465C6E8DB702157E5FAA98E783B86E
            40C57CA957BC89C4C18C31D72D6310DC5293288F785DA6CD51BE64C9DC09DF3A
            D9312F9AB627F2721189442667329936AF38C79555B77F0716EB46BCE73BE6B5
            39B9A31235AFF55D28D1E804BFC4C12FBA26945E6318745AAE2DF7BCEF6F90D2
            F6B81635C95915433EF1AA575C3BF60593D1E97E2E1A0B8301278ED3AEB86502
            55C8A0BE88BB997C3CA740B638502111BF57210AC124C6AAD50BB6F8F766633E
            115E80424B5D71C7D473D3A2E12424AAC1D76D1A28D58A94B677757515FAEB92
            AD01270E0909890D0F9238242424842189434242421892382424248421894342
            4242189238242424842189434242421892382424248421894342424218923824
            24248421894342424218923824242484F1FF5F0EB859415575D6000000004945
            4E44AE426082}
          HightQuality = False
          Transparent = False
          TransparentColor = clWhite
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 1.200000000000000000
          Top = 63.200000000000000000
          Width = 230.400000000000000000
          Height = 57.600000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'A Division of PCT Enterprises, Inc.'
            '145 Middlefield Court'
            'Brentwood, CA 94513 Lic.# 470191'
            'Tel (925) 634-5552 / Fax (925) 513-4265')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Align = baCenter
          AllowVectorExport = True
          Left = 348.400321114632400000
          Top = 12.400000000000000000
          Width = 297.600000000000000000
          Height = 38.400000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -32
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Weekly Job Hours')
          ParentFont = False
        end
        object Shape1: TfrxShapeView
          AllowVectorExport = True
          Top = 134.000000000000000000
          Width = 304.000000000000000000
          Height = 48.000000000000000000
          Frame.Typ = []
        end
        object frxDBWeeklyInstallerName: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 87.800000000000000000
          Top = 157.000000000000000000
          Width = 215.200000000000000000
          Height = 19.200000000000000000
          DataField = 'InstallerName'
          DataSet = frxDBWeekly
          DataSetName = 'frxDBWeekly'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBWeekly."InstallerName"]')
          ParentFont = False
        end
        object frxDBWeeklyEmployeeBadgeNum: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 16.000000000000000000
          Top = 157.000000000000000000
          Width = 68.000000000000000000
          Height = 19.200000000000000000
          DataField = 'EmployeeBadgeNum'
          DataSet = frxDBWeekly
          DataSetName = 'frxDBWeekly'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBWeekly."EmployeeBadgeNum"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 16.000000000000000000
          Top = 134.000000000000000000
          Width = 57.600000000000000000
          Height = 19.200000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'ID')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 96.000000000000000000
          Top = 134.000000000000000000
          Width = 57.600000000000000000
          Height = 19.200000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Name:')
          ParentFont = False
        end
        object Line4: TfrxLineView
          AllowVectorExport = True
          Top = 154.000000000000000000
          Width = 304.000000000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line5: TfrxLineView
          AllowVectorExport = True
          Left = 88.000000000000000000
          Top = 134.000000000000000000
          Height = 80.000000000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 9.000000000000000000
          Top = 182.000000000000000000
          Width = 68.000000000000000000
          Height = 28.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Start Date of Week')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 88.000000000000000000
          Top = 188.400000000000000000
          Width = 140.800000000000000000
          Height = 19.200000000000000000
          DataField = 'WorkDate'
          DataSet = frxDBWeekly
          DataSetName = 'frxDBWeekly'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBWeekly."WorkDate"]')
          ParentFont = False
        end
        object Line6: TfrxLineView
          AllowVectorExport = True
          Left = 304.000000000000000000
          Top = 182.000000000000000000
          Height = 48.000000000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line7: TfrxLineView
          AllowVectorExport = True
          Left = 379.000000000000000000
          Top = 182.000000000000000000
          Height = 48.000000000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line8: TfrxLineView
          AllowVectorExport = True
          Left = 454.000000000000000000
          Top = 182.000000000000000000
          Height = 48.000000000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line9: TfrxLineView
          AllowVectorExport = True
          Left = 529.000000000000000000
          Top = 182.000000000000000000
          Height = 48.000000000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line10: TfrxLineView
          AllowVectorExport = True
          Left = 604.000000000000000000
          Top = 182.000000000000000000
          Height = 48.000000000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line11: TfrxLineView
          AllowVectorExport = True
          Left = 679.000000000000000000
          Top = 182.000000000000000000
          Height = 48.000000000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line12: TfrxLineView
          AllowVectorExport = True
          Left = 754.000000000000000000
          Top = 182.000000000000000000
          Height = 48.000000000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line13: TfrxLineView
          AllowVectorExport = True
          Left = 829.000000000000000000
          Top = 182.000000000000000000
          Height = 48.000000000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 304.000000000000000000
          Top = 188.000000000000000000
          Width = 75.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '1st Break')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 379.000000000000000000
          Top = 188.000000000000000000
          Width = 75.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Meal Break')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 454.000000000000000000
          Top = 188.000000000000000000
          Width = 75.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '2nd Break')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 529.000000000000000000
          Top = 182.000000000000000000
          Width = 75.000000000000000000
          Height = 32.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'After 10 Hrs 3rd Break')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 829.000000000000000000
          Top = 190.000000000000000000
          Width = 75.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Use PTO')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 904.000000000000000000
          Top = 182.000000000000000000
          Width = 75.000000000000000000
          Height = 32.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Use Vacation')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 229.000000000000000000
          Top = 214.000000000000000000
          Width = 75.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Start Time')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 304.000000000000000000
          Top = 214.000000000000000000
          Width = 75.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '10 min')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 379.000000000000000000
          Top = 214.000000000000000000
          Width = 75.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '40 min')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 454.000000000000000000
          Top = 214.000000000000000000
          Width = 75.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '10 min')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 529.000000000000000000
          Top = 214.000000000000000000
          Width = 75.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '10 min')
          ParentFont = False
        end
        object Line14: TfrxLineView
          AllowVectorExport = True
          Left = 904.000000000000000000
          Top = 182.000000000000000000
          Height = 48.000000000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 754.000000000000000000
          Top = 214.000000000000000000
          Width = 75.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Off')
          ParentFont = False
        end
        object Line15: TfrxLineView
          AllowVectorExport = True
          Top = 214.000000000000000000
          Width = 980.000000000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 74.400000000000000000
          Top = 214.000000000000000000
          Width = 80.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Day of Week')
          ParentFont = False
        end
        object Line44: TfrxLineView
          AllowVectorExport = True
          Left = 229.000000000000000000
          Top = 182.000000000000000000
          Height = 48.000000000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo45: TfrxMemoView
          AllowVectorExport = True
          Left = 604.000000000000000000
          Top = 214.000000000000000000
          Width = 75.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'End Time')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 679.000000000000000000
          Top = 214.000000000000000000
          Width = 75.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Total Hrs:')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 28.000000000000000000
        Top = 324.000000000000000000
        Width = 994.400642229264800000
        DataSet = frxDBWeekly
        DataSetName = 'frxDBWeekly'
        RowCount = 0
        object Shape2: TfrxShapeView
          AllowVectorExport = True
          Width = 980.000000000000000000
          Height = 28.000000000000000000
          Frame.Typ = []
        end
        object Shape7: TfrxShapeView
          AllowVectorExport = True
          Left = 754.000000000000000000
          Width = 226.000000000000000000
          Height = 28.000000000000000000
          Fill.BackColor = 6723839
          Frame.Typ = []
        end
        object frxDBWeeklyWeekDay1: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 65.400000000000000000
          Top = 3.000000000000000000
          Width = 100.000000000000000000
          Height = 24.000000000000000000
          DataField = 'WeekDay'
          DataSet = frxDBWeekly
          DataSetName = 'frxDBWeekly'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBWeekly."WeekDay"]')
          ParentFont = False
        end
        object frxDBWeeklyStartTime: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 229.000000000000000000
          Top = 5.000000000000000000
          Width = 75.000000000000000000
          Height = 16.000000000000000000
          DataField = 'StartTime'
          DataSet = frxDBWeekly
          DataSetName = 'frxDBWeekly'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBWeekly."StartTime"]')
          ParentFont = False
        end
        object frxDBWeeklyTotalHours: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 679.000000000000000000
          Top = 5.000000000000000000
          Width = 75.000000000000000000
          Height = 19.200000000000000000
          DataField = 'TotalHours'
          DataSet = frxDBWeekly
          DataSetName = 'frxDBWeekly'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBWeekly."TotalHours"]')
          ParentFont = False
        end
        object frxDBWeekly1stBreak: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 304.000000000000000000
          Top = 5.000000000000000000
          Width = 75.000000000000000000
          Height = 16.000000000000000000
          DataField = '1stBreak'
          DataSet = frxDBWeekly
          DataSetName = 'frxDBWeekly'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBWeekly."1stBreak"]')
          ParentFont = False
        end
        object frxDBWeeklyMealBreak: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 379.000000000000000000
          Top = 5.000000000000000000
          Width = 75.000000000000000000
          Height = 16.000000000000000000
          DataField = 'MealBreak'
          DataSet = frxDBWeekly
          DataSetName = 'frxDBWeekly'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBWeekly."MealBreak"]')
          ParentFont = False
        end
        object frxDBWeekly2ndBreak: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 454.000000000000000000
          Top = 5.000000000000000000
          Width = 75.000000000000000000
          Height = 16.000000000000000000
          DataField = '2ndBreak'
          DataSet = frxDBWeekly
          DataSetName = 'frxDBWeekly'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBWeekly."2ndBreak"]')
          ParentFont = False
        end
        object frxDBWeekly3rdBreak: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 529.000000000000000000
          Top = 5.000000000000000000
          Width = 75.000000000000000000
          Height = 16.000000000000000000
          DataField = '3rdBreak'
          DataSet = frxDBWeekly
          DataSetName = 'frxDBWeekly'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBWeekly."3rdBreak"]')
          ParentFont = False
        end
        object Line16: TfrxLineView
          AllowVectorExport = True
          Left = 304.000000000000000000
          Height = 28.000000000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line17: TfrxLineView
          AllowVectorExport = True
          Left = 379.000000000000000000
          Height = 28.000000000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line18: TfrxLineView
          AllowVectorExport = True
          Left = 454.000000000000000000
          Height = 28.000000000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line19: TfrxLineView
          AllowVectorExport = True
          Left = 529.000000000000000000
          Height = 28.000000000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line20: TfrxLineView
          AllowVectorExport = True
          Left = 604.000000000000000000
          Height = 28.000000000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line21: TfrxLineView
          AllowVectorExport = True
          Left = 679.000000000000000000
          Height = 28.000000000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line22: TfrxLineView
          AllowVectorExport = True
          Left = 754.000000000000000000
          Height = 28.000000000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line23: TfrxLineView
          AllowVectorExport = True
          Left = 829.000000000000000000
          Height = 28.000000000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line24: TfrxLineView
          AllowVectorExport = True
          Left = 904.000000000000000000
          Height = 28.000000000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line45: TfrxLineView
          AllowVectorExport = True
          Left = 229.000000000000000000
          Height = 28.000000000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo44: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 604.000000000000000000
          Top = 5.000000000000000000
          Width = 75.000000000000000000
          Height = 16.000000000000000000
          DataSet = frxDBWeekly
          DataSetName = 'frxDBWeekly'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBWeekly."EndTime"]')
          ParentFont = False
        end
      end
      object Memo4: TfrxMemoView
        AllowVectorExport = True
        Left = 9.600000000000000000
        Top = 806.400000000000000000
        Width = 681.600000000000000000
        Height = 96.000000000000000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          'Please verify, hcjahd shjhlfkjh FhsdjhLJKSF HJKhsjkhFJKH')
        ParentFont = False
      end
      object Line2: TfrxLineView
        AllowVectorExport = True
        Left = 61.800000000000000000
        Top = 960.000000000000000000
        Width = 432.000000000000000000
        Color = clBlack
        Frame.Typ = [ftTop]
      end
      object Memo5: TfrxMemoView
        AllowVectorExport = True
        Left = 19.200000000000000000
        Top = 945.400000000000000000
        Width = 38.400000000000000000
        Height = 19.200000000000000000
        AutoWidth = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        HAlign = haRight
        Memo.UTF8W = (
          'Sign:')
        ParentFont = False
      end
      object Line3: TfrxLineView
        AllowVectorExport = True
        Left = 628.200000000000000000
        Top = 960.000000000000000000
        Width = 96.000000000000000000
        Color = clBlack
        Frame.Typ = [ftTop]
      end
      object Memo6: TfrxMemoView
        AllowVectorExport = True
        Left = 585.600000000000000000
        Top = 945.400000000000000000
        Width = 38.400000000000000000
        Height = 19.200000000000000000
        AutoWidth = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        HAlign = haRight
        Memo.UTF8W = (
          'Date:')
        ParentFont = False
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Top = 304.000000000000000000
        Width = 994.400642229264800000
        Condition = 'frxDBWeekly."InstallerName"'
        StartNewPage = True
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 336.000000000000000000
        Top = 372.000000000000000000
        Width = 994.400642229264800000
        object Shape8: TfrxShapeView
          AllowVectorExport = True
          Left = 604.000000000000000000
          Width = 150.000000000000000000
          Height = 20.000000000000000000
          Fill.BackColor = clAqua
          Frame.Typ = []
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 88.000000000000000000
          Top = 82.000000000000000000
          Width = 880.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '2nd Lunch Start:                    End:                      I ' +
              'worked less than 12 hours and choose to waive my 2nd meal period' +
              '    X')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 88.000000000000000000
          Top = 205.000000000000000000
          Width = 880.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '2nd Lunch Start:                    End:                      I ' +
              'worked less than 12 hours and choose to waive my 2nd meal period' +
              '    X')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 88.000000000000000000
          Top = 180.000000000000000000
          Width = 880.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '2nd Lunch Start:                    End:                      I ' +
              'worked less than 12 hours and choose to waive my 2nd meal period' +
              '    X')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 88.000000000000000000
          Top = 156.000000000000000000
          Width = 880.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '2nd Lunch Start:                    End:                      I ' +
              'worked less than 12 hours and choose to waive my 2nd meal period' +
              '    X')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 88.000000000000000000
          Top = 131.000000000000000000
          Width = 880.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '2nd Lunch Start:                    End:                      I ' +
              'worked less than 12 hours and choose to waive my 2nd meal period' +
              '    X')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 88.000000000000000000
          Top = 106.000000000000000000
          Width = 880.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '2nd Lunch Start:                    End:                      I ' +
              'worked less than 12 hours and choose to waive my 2nd meal period' +
              '    X')
          ParentFont = False
        end
        object Line26: TfrxLineView
          AllowVectorExport = True
          Left = 295.000000000000000000
          Top = 96.454545450000000000
          Width = 70.000000000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 4.000000000000000000
          Top = 54.000000000000000000
          Width = 256.000000000000000000
          Height = 24.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'When working over 10 hours or more')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 8.000000000000000000
          Top = 82.000000000000000000
          Width = 80.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Monday')
          ParentFont = False
        end
        object Line25: TfrxLineView
          AllowVectorExport = True
          Left = 184.000000000000000000
          Top = 96.000000000000000000
          Width = 70.000000000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line27: TfrxLineView
          AllowVectorExport = True
          Left = 800.000000000000000000
          Top = 96.454545450000000000
          Width = 160.000000000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 8.000000000000000000
          Top = 106.600000000000000000
          Width = 80.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Tuesday')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 8.000000000000000000
          Top = 131.200000000000000000
          Width = 80.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Wednesday')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 8.000000000000000000
          Top = 155.800000000000000000
          Width = 80.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Thursday')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 8.000000000000000000
          Top = 180.400000000000000000
          Width = 80.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Friday')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 8.000000000000000000
          Top = 205.000000000000000000
          Width = 80.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Saturday')
          ParentFont = False
        end
        object Line28: TfrxLineView
          AllowVectorExport = True
          Left = 184.000000000000000000
          Top = 120.600000000000000000
          Width = 70.000000000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line29: TfrxLineView
          AllowVectorExport = True
          Left = 295.000000000000000000
          Top = 119.363636360000000000
          Width = 70.000000000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line30: TfrxLineView
          AllowVectorExport = True
          Left = 800.000000000000000000
          Top = 119.363636360000000000
          Width = 160.000000000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line31: TfrxLineView
          AllowVectorExport = True
          Left = 184.000000000000000000
          Top = 145.200000000000000000
          Width = 70.000000000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line32: TfrxLineView
          AllowVectorExport = True
          Left = 295.000000000000000000
          Top = 144.272727270000000000
          Width = 70.000000000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line33: TfrxLineView
          AllowVectorExport = True
          Left = 800.000000000000000000
          Top = 144.272727270000000000
          Width = 160.000000000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line34: TfrxLineView
          AllowVectorExport = True
          Left = 184.000000000000000000
          Top = 169.800000000000000000
          Width = 70.000000000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line35: TfrxLineView
          AllowVectorExport = True
          Left = 295.000000000000000000
          Top = 169.181818180000000000
          Width = 70.000000000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line36: TfrxLineView
          AllowVectorExport = True
          Left = 800.000000000000000000
          Top = 169.181818180000000000
          Width = 160.000000000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line37: TfrxLineView
          AllowVectorExport = True
          Left = 184.000000000000000000
          Top = 194.400000000000000000
          Width = 70.000000000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line38: TfrxLineView
          AllowVectorExport = True
          Left = 295.000000000000000000
          Top = 194.090909090000000000
          Width = 70.000000000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line39: TfrxLineView
          AllowVectorExport = True
          Left = 800.000000000000000000
          Top = 194.090909090000000000
          Width = 160.000000000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line40: TfrxLineView
          AllowVectorExport = True
          Left = 184.000000000000000000
          Top = 220.000000000000000000
          Width = 70.000000000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line41: TfrxLineView
          AllowVectorExport = True
          Left = 295.000000000000000000
          Top = 219.000000000000000000
          Width = 70.000000000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line42: TfrxLineView
          AllowVectorExport = True
          Left = 800.000000000000000000
          Top = 219.000000000000000000
          Width = 160.000000000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Left = 16.000000000000000000
          Top = 254.000000000000000000
          Width = 16.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'X')
          ParentFont = False
        end
        object Line43: TfrxLineView
          AllowVectorExport = True
          Left = 27.000000000000000000
          Top = 270.000000000000000000
          Width = 444.000000000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Memo42: TfrxMemoView
          AllowVectorExport = True
          Left = 20.000000000000000000
          Top = 298.000000000000000000
          Width = 580.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              'I have reviewed my time card above and certify that all the info' +
              'rmation above is true and correct.')
          ParentFont = False
        end
        object NetOrder: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 679.000000000000000000
          Top = 1.000000000000000000
          Width = 75.000000000000000000
          Height = 19.200000000000000000
          DataSetName = 'frxDBMTOPO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[SUM(<frxDBWeekly."TotalHours">,MasterData1)]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          AllowVectorExport = True
          Left = 605.000000000000000000
          Top = 1.000000000000000000
          Width = 75.000000000000000000
          Height = 19.200000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Hrs:')
          ParentFont = False
        end
      end
    end
  end
  object frxDBWeekly: TfrxDBDataset
    UserName = 'frxDBWeekly'
    CloseDataSource = False
    DataSource = dsWeeklyPDF
    BCDToCurrency = False
    DataSetOptions = []
    Left = 256
    Top = 331
    FieldDefs = <
      item
        FieldName = 'InstallerName'
        FieldAlias = 'InstallerName'
      end
      item
        FieldName = 'EmployeeBadgeNum'
        FieldAlias = 'EmployeeBadgeNum'
      end
      item
        FieldName = 'Email'
        FieldAlias = 'Email'
      end
      item
        FieldName = 'WorkDate'
        FieldAlias = 'WorkDate'
      end
      item
        FieldName = 'WeekDay'
        FieldAlias = 'WeekDay'
      end
      item
        FieldName = 'StartTime'
        FieldAlias = 'StartTime'
      end
      item
        FieldName = '1stBreak'
        FieldAlias = '1stBreak'
      end
      item
        FieldName = 'MealBreak'
        FieldAlias = 'MealBreak'
      end
      item
        FieldName = '2ndBreak'
        FieldAlias = '2ndBreak'
      end
      item
        FieldName = '3rdBreak'
        FieldAlias = '3rdBreak'
      end
      item
        FieldName = 'TotalHours'
        FieldAlias = 'TotalHours'
      end
      item
        FieldName = 'EndTime'
        FieldAlias = 'EndTime'
      end>
  end
  object frxWeeklyExportPDF: TfrxPDFExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    InteractiveFormsFontSubset = 'A-Z,a-z,0-9,#43-#47 '
    OpenAfterExport = False
    PrintOptimized = False
    Outline = False
    Background = False
    Quality = 95
    Transparency = False
    Author = 'FastReport'
    Subject = 'FastReport PDF export'
    Creator = 'FastReport'
    ProtectionFlags = [ePrint, eModify, eCopy, eAnnot]
    HideToolbar = False
    HideMenubar = False
    HideWindowUI = False
    FitWindow = False
    CenterWindow = False
    PrintScaling = False
    PdfA = False
    PDFStandard = psNone
    PDFVersion = pv17
    PDFColorSpace = csDeviceRGB
    Left = 256
    Top = 385
  end
  object spSendSQLEmail: TADOStoredProc
    Connection = dmTimeCardsWeeklyReport.conMPCS
    ProcedureName = 'spSendSQLEmail;1'
    Parameters = <
      item
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
        Value = Null
      end
      item
        Name = '@USER'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@RECIPIENTS'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@SUBJECT'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@HTMLBODY'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@ATTACHMENT'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end>
    Left = 56
    Top = 297
  end
  object datCutOffDate: TADODataSet
    Connection = dmTimeCardsWeeklyReport.conMPCS
    CommandText = 'SELECT * FROM SystemValues WHERE Name = '#39'JobHoursCuttOffDate'#39
    Parameters = <>
    Left = 56
    Top = 377
  end
  object qryWeeklyAll: TADODataSet
    Connection = dmTimeCardsWeeklyReport.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @WEEKSTART DATETIME = :WeekDate'#13#10'DECLARE @WEEKEND     DA' +
      'TETIME'#13#10'DECLARE @INSTALLERNAME VARCHAR(150) = :InstallerName'#13#10#13#10 +
      'SET @WEEKEND = DATEADD(dd, 6, @WEEKSTART)'#13#10'SELECT '#13#10#9' H.Installe' +
      'rName'#13#10#9',I.EmployeeBadgeNum'#13#10#9',I.Email'#13#10#9',D.Comments'#13#10#9',CONVERT(' +
      'VARCHAR(10), H.DateStartTime, 101) AS WorkDate'#13#10#9',DATENAME(dw,H.' +
      'DateStartTime) AS WeekDay'#13#10#9',FORMAT(CAST(H.DateStartTime AS DATE' +
      'TIME), N'#39'hh.mm tt'#39') AS StartTime  '#13#10#9',FORMAT(CAST(DATEADD(MI, 12' +
      '0,H.DateStartTime)  AS DATETIME), N'#39'hh.mm tt'#39') AS [1stBreak]'#13#10#9',' +
      'FORMAT(CAST(DATEADD(MI, 270,H.DateStartTime)  AS DATETIME), N'#39'hh' +
      '.mm tt'#39') AS [MealBreak]'#13#10#9',FORMAT(CAST(DATEADD(MI, 420,H.DateSta' +
      'rtTime)  AS DATETIME), N'#39'hh.mm tt'#39') AS [2ndBreak]'#13#10#9',CASE WHEN S' +
      'UM(D.InstallHours+D.FixInstallHours+D.WorkorderHours) >= 10 THEN' +
      ' FORMAT(CAST(DATEADD(MI, 540,H.DateStartTime)  AS DATETIME), N'#39'h' +
      'h.mm tt'#39') ELSE '#39#39' END AS [3rdBreak]'#13#10#9',SUM(D.InstallHours+D.FixI' +
      'nstallHours+D.WorkorderHours) AS TotalHours'#13#10#9',CASE WHEN HD.Dail' +
      'yTotalHours > 4.5 THEN '#13#10#9#9'FORMAT(DATEADD(MI,(HD.DailyTotalHours' +
      ' * 60)+30,H.DateStartTime), N'#39'hh.mm tt'#39') '#13#10#9' ELSE'#9#9#13#10#9#9'FORMAT(DA' +
      'TEADD(MI,(HD.DailyTotalHours * 60),H.DateStartTime), N'#39'hh.mm tt'#39 +
      ') '#13#10#9' END AS EndTime '#13#10#9',HD.DailyTotalHours'#13#10'FROM _dmJobHoursHea' +
      'der H'#13#10#9'INNER JOIN _dmJobHoursDetail D ON D.HeaderID = H.ID'#13#10#9'IN' +
      'NER JOIN (SELECT HeaderID, SUM(InstallHours+FixInstallHours+Work' +
      'orderHours) AS DailyTotalHours FROM _dmJobHoursDetail GROUP BY H' +
      'eaderID) HD ON HD.HeaderID = H.ID'#13#10#9'LEFT OUTER JOIN _vdmInstalle' +
      'rs I ON I.EmployeeID = H.EmployeeID'#13#10'WHERE CONVERT(VARCHAR(10), ' +
      'H.DateStartTime, 120) BETWEEN @WEEKSTART AND @WEEKEND'#13#10#9'AND H.In' +
      'stallerName LIKE @INSTALLERNAME'#13#10'GROUP BY'#13#10#9' H.InstallerName'#13#10#9',' +
      'I.EmployeeBadgeNum'#13#10#9',I.Email'#13#10#9',D.Comments'#13#10#9',CONVERT(VARCHAR(1' +
      '0), H.DateStartTime, 101)'#13#10#9',DATENAME(dw, H.DateStartTime)'#13#10#9',H.' +
      'DateStartTime'#13#10#9',HD.DailyTotalHours'#13#10'HAVING SUM(D.InstallHours+D' +
      '.FixInstallHours+D.WorkorderHours) > 0'#13#10'ORDER BY'#13#10#9' H.InstallerN' +
      'ame'#13#10#9',CONVERT(VARCHAR(10), H.DateStartTime, 101)'
    Parameters = <
      item
        Name = 'WeekDate'
        DataType = ftDateTime
        Size = 11
        Value = 43661d
      end
      item
        Name = 'InstallerName'
        DataType = ftString
        Size = 1
        Value = '%'
      end>
    Left = 448
    Top = 128
  end
  object dsWeeklyAll: TDataSource
    DataSet = cdsWeeklyAll
    Left = 448
    Top = 272
  end
  object dspWeeklyAll: TDataSetProvider
    DataSet = qryWeeklyAll
    Left = 448
    Top = 177
  end
  object cdsWeeklyAll: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspWeeklyAll'
    Left = 448
    Top = 225
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 472
    Top = 409
  end
  object SaveDialogCSV: TSaveDialog
    DefaultExt = '.CSV'
    Filter = 'CSV Files|*.CSV'
    Left = 616
    Top = 361
  end
  object qryWeeklyXLS: TADODataSet
    Connection = dmTimeCardsWeeklyReport.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @WEEKSTART DATETIME = :WeekDate'#13#10'DECLARE @WEEKEND   DATE' +
      'TIME'#13#10#13#10'SET @WEEKEND = DATEADD(dd, 6, @WEEKSTART)'#13#10'SELECT '#13#10#9' H.' +
      'InstallerName'#13#10#9',H.submittingUser'#13#10#9',H.Breaks'#13#10#9',D.JobNum'#13#10#9',I.E' +
      'mployeeBadgeNum'#13#10#9',I.Email'#13#10#9',D.Comments'#13#10#9',CONVERT(VARCHAR(10),' +
      ' H.DateStartTime, 101) AS WorkDate'#13#10#9',DATENAME(dw,H.DateStartTim' +
      'e) AS WeekDay'#13#10#9',FORMAT(CAST(H.DateStartTime AS DATETIME), N'#39'hh.' +
      'mm tt'#39') AS StartTime  '#13#10#9',FORMAT(CAST(DATEADD(MI, 120,H.DateStar' +
      'tTime)  AS DATETIME), N'#39'hh.mm tt'#39') AS [1stBreak]'#13#10#9',FORMAT(CAST(' +
      'DATEADD(MI, 270,H.DateStartTime)  AS DATETIME), N'#39'hh.mm tt'#39') AS ' +
      '[MealBreak]'#13#10#9',FORMAT(CAST(DATEADD(MI, 420,H.DateStartTime)  AS ' +
      'DATETIME), N'#39'hh.mm tt'#39') AS [2ndBreak]'#13#10#9',CASE WHEN SUM(D.Install' +
      'Hours+D.FixInstallHours+D.WorkorderHours) >= 10 THEN FORMAT(CAST' +
      '(DATEADD(MI, 540,H.DateStartTime)  AS DATETIME), N'#39'hh.mm tt'#39') EL' +
      'SE '#39#39' END AS [3rdBreak]'#13#10#9',SUM(D.InstallHours+D.FixInstallHours+' +
      'D.WorkorderHours) AS TotalHours'#13#10#9',CASE WHEN HD.DailyTotalHours ' +
      '> 4.5 THEN '#13#10#9#9'FORMAT(DATEADD(MI,(HD.DailyTotalHours * 60)+30,H.' +
      'DateStartTime), N'#39'hh.mm tt'#39') '#13#10#9' ELSE'#9#9#13#10#9#9'FORMAT(DATEADD(MI,(HD' +
      '.DailyTotalHours * 60),H.DateStartTime), N'#39'hh.mm tt'#39') '#13#10#9' END AS' +
      ' EndTime '#13#10#9',HD.DailyTotalHours'#13#10'FROM _dmJobHoursHeader H'#13#10#9'INNE' +
      'R JOIN _dmJobHoursDetail D ON D.HeaderID = H.ID'#13#10#9'INNER JOIN (SE' +
      'LECT HeaderID, SUM(InstallHours+FixInstallHours+WorkorderHours) ' +
      'AS DailyTotalHours FROM _dmJobHoursDetail GROUP BY HeaderID) HD ' +
      'ON HD.HeaderID = H.ID'#13#10#9'LEFT OUTER JOIN _vdmInstallers I ON I.Em' +
      'ployeeID = H.EmployeeID'#13#10'WHERE CONVERT(VARCHAR(10), H.DateStartT' +
      'ime, 120) BETWEEN @WEEKSTART AND @WEEKEND'#13#10'GROUP BY'#13#10#9' H.Install' +
      'erName'#13#10#9',H.submittingUser'#13#10#9',H.Breaks'#13#10#9',D.JobNum'#13#10#9',I.Employee' +
      'BadgeNum'#13#10#9',I.Email'#13#10#9',D.Comments'#13#10#9',CONVERT(VARCHAR(10), H.Date' +
      'StartTime, 101)'#13#10#9',DATENAME(dw, H.DateStartTime)'#13#10#9',H.DateStartT' +
      'ime'#13#10#9',HD.DailyTotalHours'#13#10'HAVING SUM(D.InstallHours+D.FixInstal' +
      'lHours+D.WorkorderHours) > 0'#13#10'ORDER BY'#13#10#9' H.InstallerName'#13#10#9',CON' +
      'VERT(VARCHAR(10), H.DateStartTime, 101)'
    Parameters = <
      item
        Name = 'WeekDate'
        DataType = ftDateTime
        Size = 11
        Value = 43661d
      end>
    Left = 560
    Top = 128
  end
  object dspWeeklyXLS: TDataSetProvider
    DataSet = qryWeeklyXLS
    Left = 560
    Top = 177
  end
  object cdsWeeklyXLS: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspWeeklyXLS'
    Left = 560
    Top = 225
  end
  object dsWeeklyXLS: TDataSource
    DataSet = cdsWeeklyXLS
    Left = 560
    Top = 272
  end
  object SaveDialogXLS: TSaveDialog
    DefaultExt = '.XLSX'
    Filter = 'Excel Files|*.XLSX'
    Left = 744
    Top = 361
  end
  object qryWeeklyHR: TADODataSet
    Connection = dmTimeCardsWeeklyReport.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @WEEKSTART DATETIME = :WeekDate'#13#10'DECLARE @WEEKEND   DATE' +
      'TIME'#13#10#13#10'SET @WEEKEND = DATEADD(dd, 6, @WEEKSTART)'#13#10'SELECT '#13#10#9' H.' +
      'InstallerName'#13#10#9',H.submittingUser'#13#10#9',H.Breaks'#13#10#9',I.EmployeeBadge' +
      'Num'#13#10#9',I.Email'#13#10#9',CONVERT(VARCHAR(10), H.DateStartTime, 101) AS ' +
      'WorkDate'#13#10#9',DATENAME(dw,H.DateStartTime) AS WeekDay'#13#10#9',FORMAT(CA' +
      'ST(H.DateStartTime AS DATETIME), N'#39'hh.mm tt'#39') AS StartTime  '#13#10#9',' +
      'FORMAT(CAST(DATEADD(MI, 120,H.DateStartTime)  AS DATETIME), N'#39'hh' +
      '.mm tt'#39') AS [1stBreak]'#13#10#9',FORMAT(CAST(DATEADD(MI, 270,H.DateStar' +
      'tTime)  AS DATETIME), N'#39'hh.mm tt'#39') AS [MealBreak]'#13#10#9',FORMAT(CAST' +
      '(DATEADD(MI, 420,H.DateStartTime)  AS DATETIME), N'#39'hh.mm tt'#39') AS' +
      ' [2ndBreak]'#13#10#9',CASE WHEN SUM(D.InstallHours+D.FixInstallHours+D.' +
      'WorkorderHours) >= 10 THEN FORMAT(CAST(DATEADD(MI, 540,H.DateSta' +
      'rtTime)  AS DATETIME), N'#39'hh.mm tt'#39') ELSE '#39#39' END AS [3rdBreak]'#13#10#9 +
      ',SUM(D.InstallHours+D.FixInstallHours+D.WorkorderHours) AS Total' +
      'Hours'#13#10#9',CASE WHEN HD.DailyTotalHours > 4.5 THEN '#13#10#9#9'FORMAT(DATE' +
      'ADD(MI,(HD.DailyTotalHours * 60)+30,H.DateStartTime), N'#39'hh.mm tt' +
      #39') '#13#10#9' ELSE'#9#9#13#10#9#9'FORMAT(DATEADD(MI,(HD.DailyTotalHours * 60),H.D' +
      'ateStartTime), N'#39'hh.mm tt'#39') '#13#10#9' END AS EndTime '#13#10#9',HD.DailyTotal' +
      'Hours'#13#10'FROM _dmJobHoursHeader H'#13#10#9'INNER JOIN _dmJobHoursDetail D' +
      ' ON D.HeaderID = H.ID'#13#10#9'INNER JOIN (SELECT HeaderID, SUM(Install' +
      'Hours+FixInstallHours+WorkorderHours) AS DailyTotalHours FROM _d' +
      'mJobHoursDetail GROUP BY HeaderID) HD ON HD.HeaderID = H.ID'#13#10#9'LE' +
      'FT OUTER JOIN _vdmInstallers I ON I.EmployeeID = H.EmployeeID'#13#10'W' +
      'HERE CONVERT(VARCHAR(10), H.DateStartTime, 120) BETWEEN @WEEKSTA' +
      'RT AND @WEEKEND'#13#10'GROUP BY'#13#10#9' H.InstallerName'#13#10#9',H.submittingUser' +
      #13#10#9',H.Breaks'#13#10#9',I.EmployeeBadgeNum'#13#10#9',I.Email'#13#10#9',CONVERT(VARCHAR' +
      '(10), H.DateStartTime, 101)'#13#10#9',DATENAME(dw, H.DateStartTime)'#13#10#9',' +
      'H.DateStartTime'#13#10#9',HD.DailyTotalHours'#13#10'HAVING SUM(D.InstallHours' +
      '+D.FixInstallHours+D.WorkorderHours) > 0'#13#10'ORDER BY'#13#10#9' H.Installe' +
      'rName'#13#10#9',CONVERT(VARCHAR(10), H.DateStartTime, 101)'
    Parameters = <
      item
        Name = 'WeekDate'
        DataType = ftDateTime
        Size = 11
        Value = 43661d
      end>
    Left = 680
    Top = 128
  end
  object dspWeeklyHR: TDataSetProvider
    DataSet = qryWeeklyHR
    Left = 680
    Top = 177
  end
  object cdsWeeklyHR: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspWeeklyHR'
    Left = 680
    Top = 225
  end
  object dsWeeklyHR: TDataSource
    DataSet = cdsWeeklyHR
    Left = 680
    Top = 272
  end
  object qryWeeklyPDFAll: TADODataSet
    Connection = dmTimeCardsWeeklyReport.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @WEEKSTART DATETIME = :WeekDate'#13#10'DECLARE @WEEKEND     DA' +
      'TETIME'#13#10'DECLARE @INSTALLERNAME VARCHAR(150) = :InstallerName'#13#10#13#10 +
      'SET @WEEKEND = DATEADD(dd, 6, @WEEKSTART)'#13#10'SELECT '#13#10#9' H.Installe' +
      'rName'#13#10#9',I.EmployeeBadgeNum'#13#10#9',I.Email'#13#10#9',CONVERT(VARCHAR(10), H' +
      '.DateStartTime, 101) AS WorkDate'#13#10#9',DATENAME(dw,H.DateStartTime)' +
      ' AS WeekDay'#13#10#9',FORMAT(CAST(H.DateStartTime AS DATETIME), N'#39'hh.mm' +
      ' tt'#39') AS StartTime  '#13#10#9',FORMAT(CAST(DATEADD(MI, 120,H.DateStartT' +
      'ime)  AS DATETIME), N'#39'hh.mm tt'#39') AS [1stBreak]'#13#10#9',FORMAT(CAST(DA' +
      'TEADD(MI, 270,H.DateStartTime)  AS DATETIME), N'#39'hh.mm tt'#39') AS [M' +
      'ealBreak]'#13#10#9',FORMAT(CAST(DATEADD(MI, 420,H.DateStartTime)  AS DA' +
      'TETIME), N'#39'hh.mm tt'#39') AS [2ndBreak]'#13#10#9',CASE WHEN SUM(D.InstallHo' +
      'urs+D.FixInstallHours+D.WorkorderHours) >= 10 THEN FORMAT(CAST(D' +
      'ATEADD(MI, 540,H.DateStartTime)  AS DATETIME), N'#39'hh.mm tt'#39') ELSE' +
      ' '#39#39' END AS [3rdBreak]'#13#10#9',SUM(D.InstallHours+D.FixInstallHours+D.' +
      'WorkorderHours) AS TotalHours'#13#10#9',CASE WHEN HD.DailyTotalHours > ' +
      '4.5 THEN '#13#10#9#9'FORMAT(DATEADD(MI,(HD.DailyTotalHours * 60)+30,H.Da' +
      'teStartTime), N'#39'hh.mm tt'#39') '#13#10#9' ELSE'#9#9#13#10#9#9'FORMAT(DATEADD(MI,(HD.D' +
      'ailyTotalHours * 60),H.DateStartTime), N'#39'hh.mm tt'#39') '#13#10#9' END AS E' +
      'ndTime '#13#10#9',HD.DailyTotalHours'#13#10'FROM _dmJobHoursHeader H'#13#10#9'INNER ' +
      'JOIN _dmJobHoursDetail D ON D.HeaderID = H.ID'#13#10#9'INNER JOIN (SELE' +
      'CT HeaderID, SUM(InstallHours+FixInstallHours+WorkorderHours) AS' +
      ' DailyTotalHours FROM _dmJobHoursDetail GROUP BY HeaderID) HD ON' +
      ' HD.HeaderID = H.ID'#13#10#9'LEFT OUTER JOIN _vdmInstallers I ON I.Empl' +
      'oyeeID = H.EmployeeID'#13#10'WHERE CONVERT(VARCHAR(10), H.DateStartTim' +
      'e, 120) BETWEEN @WEEKSTART AND @WEEKEND'#13#10#9'AND H.InstallerName LI' +
      'KE @INSTALLERNAME'#13#10'GROUP BY'#13#10#9' H.InstallerName'#13#10#9',I.EmployeeBadg' +
      'eNum'#13#10#9',I.Email'#13#10#9',CONVERT(VARCHAR(10), H.DateStartTime, 101)'#13#10#9 +
      ',DATENAME(dw, H.DateStartTime)'#13#10#9',H.DateStartTime'#13#10#9',HD.DailyTot' +
      'alHours'#13#10'HAVING SUM(D.InstallHours+D.FixInstallHours+D.Workorder' +
      'Hours) > 0'#13#10'ORDER BY'#13#10#9' H.InstallerName'#13#10#9',CONVERT(VARCHAR(10), ' +
      'H.DateStartTime, 101)'
    Parameters = <
      item
        Name = 'WeekDate'
        DataType = ftDateTime
        Size = 11
        Value = 43661d
      end
      item
        Name = 'InstallerName'
        DataType = ftString
        Size = 1
        Value = '%'
      end>
    Left = 368
    Top = 136
  end
end
