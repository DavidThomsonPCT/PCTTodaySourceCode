inherited frmCalendar: TfrmCalendar
  Left = 2181
  Top = 152
  Caption = 'PCT Work Calendar'
  ClientHeight = 732
  ClientWidth = 1075
  Menu = MainMenu1
  Position = poMainFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1093
  ExplicitHeight = 793
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 713
    Width = 1075
    ExplicitTop = 713
    ExplicitWidth = 1075
  end
  object grdCalendar: TcxGrid [1]
    Left = 0
    Top = 41
    Width = 1075
    Height = 672
    Align = alClient
    TabOrder = 1
    LookAndFeel.ScrollbarMode = sbmClassic
    object tvCalendar: TcxGridDBTableView
      OnDblClick = tvCalendarDblClick
      Navigator.Buttons.First.Visible = True
      Navigator.Buttons.PriorPage.Visible = True
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.Next.Visible = True
      Navigator.Buttons.NextPage.Visible = True
      Navigator.Buttons.Last.Visible = True
      Navigator.Buttons.Insert.Visible = True
      Navigator.Buttons.Append.Visible = False
      Navigator.Buttons.Delete.Visible = True
      Navigator.Buttons.Edit.Visible = True
      Navigator.Buttons.Post.Visible = True
      Navigator.Buttons.Cancel.Visible = True
      Navigator.Buttons.Refresh.Visible = True
      Navigator.Buttons.SaveBookmark.Visible = True
      Navigator.Buttons.GotoBookmark.Visible = True
      Navigator.Buttons.Filter.Visible = True
      OnCustomDrawCell = tvCalendarCustomDrawCell
      OnEditing = tvCalendarEditing
      DataController.DataSource = dmCalendar.dsCalendar
      DataController.KeyFieldNames = 'CalendarDays'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0;-,0'
          Kind = skSum
          Column = tvCalendarMfgLF
        end
        item
          Format = ',0;-,0'
          Kind = skSum
          Column = tvCalendarMfgShopHours
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.OnGetContentStyle = tvCalendarStylesGetContentStyle
      object tvCalendarID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvCalendarCalendarDays: TcxGridDBColumn
        Caption = 'Calendar Days'
        DataBinding.FieldName = 'CalendarDays'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 80
      end
      object tvCalendarWeekDays: TcxGridDBColumn
        Caption = 'Day of the Week'
        DataBinding.FieldName = 'WeekDays'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCalendarOfficeWorkdays: TcxGridDBColumn
        Caption = 'Shop Schedule'
        DataBinding.FieldName = 'OfficeWorkdays'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCalendarWorkorderDays: TcxGridDBColumn
        Caption = 'Workorder Schedule'
        DataBinding.FieldName = 'WorkorderDays'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCalendarOrderDoors: TcxGridDBColumn
        Caption = 'Order Doors'
        DataBinding.FieldName = 'OrderDoors'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCalendarCalcOrderDoors: TcxGridDBColumn
        Caption = 'Calculated Order Doors'
        DataBinding.FieldName = 'CalcOrderDoors'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCalendarEmpTaskHours: TcxGridDBColumn
        Caption = 'Emp Task Hours'
        DataBinding.FieldName = 'EmpTaskHours'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvCalendarStartRange: TcxGridDBColumn
        Caption = 'Start Range'
        DataBinding.FieldName = 'StartRange'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvCalendarEndRange: TcxGridDBColumn
        Caption = 'End Range'
        DataBinding.FieldName = 'EndRange'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvCalendarAdjRange: TcxGridDBColumn
        Caption = 'Daily End Range'
        DataBinding.FieldName = 'MfgEndRange'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;-0.00'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvCalendarHoursBehind: TcxGridDBColumn
        Caption = 'Hours Behind'
        DataBinding.FieldName = 'HoursBehind'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;-0.00'
        HeaderAlignmentHorz = taCenter
      end
      object tvCalendarAdj_By: TcxGridDBColumn
        Caption = 'Adjusted By'
        DataBinding.FieldName = 'Adj_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCalendarAdj_Date: TcxGridDBColumn
        Caption = 'Adjusted Date'
        DataBinding.FieldName = 'Adj_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCalendarTotalTeamMembers: TcxGridDBColumn
        Caption = 'Shop Staff Level'
        DataBinding.FieldName = 'TotalTeamMembers'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvCalendarTotalBodiesAvailable: TcxGridDBColumn
        Caption = 'Current Scheduled Staff'
        DataBinding.FieldName = 'CurrentScheduledStaff'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
      end
      object tvCalendarMfgWorkHours: TcxGridDBColumn
        Caption = 'Mfg Work Hours'
        DataBinding.FieldName = 'MfgWorkHours'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvCalendarDailyWorkLoadInclEng: TcxGridDBColumn
        Caption = 'Adjusted Daily Workload Incl Eng.'
        DataBinding.FieldName = 'DailyWorkLoadInclEng'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0;(0)'
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvCalendarEngineeringHours: TcxGridDBColumn
        Caption = 'Engineering Hours'
        DataBinding.FieldName = 'EngineeringHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvCalendarMfgLF: TcxGridDBColumn
        Caption = 'Adjusted Daily Workload'
        DataBinding.FieldName = 'MfgLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;-,0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvCalendarCalculatedShopOutput: TcxGridDBColumn
        Caption = 'Calculated Shop Output'
        DataBinding.FieldName = 'CalculatedShopOutput'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0;-,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvCalendarWorkdayValue: TcxGridDBColumn
        Caption = 'Workday Value'
        DataBinding.FieldName = 'WorkdayValue'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvCalendarCumulutiveValue: TcxGridDBColumn
        Caption = 'Cumulutive Value'
        DataBinding.FieldName = 'CumulutiveValue'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvCalendarDoorsDue: TcxGridDBColumn
        Caption = 'Doors Due'
        DataBinding.FieldName = 'DoorsDue'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvCalendarDrawersDue: TcxGridDBColumn
        Caption = 'Drawers Due'
        DataBinding.FieldName = 'DrawersDue'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvCalendarCalendarWeek: TcxGridDBColumn
        Caption = 'Calendar Week'
        DataBinding.FieldName = 'CalendarWeek'
        Visible = False
        Width = 60
      end
      object tvCalendarCriticalHours: TcxGridDBColumn
        Caption = 'Adjusted Critical Hours Excl Eng.'
        DataBinding.FieldName = 'CriticalHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvCalendarDailyWorkLoadExclCritical: TcxGridDBColumn
        Caption = 'Adjusted Daily WorkLoad Excl Critical'
        DataBinding.FieldName = 'DailyWorkLoadExclCritical'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvCalendarMfgShopHours: TcxGridDBColumn
        Caption = 'Mfg Shop Hours'
        DataBinding.FieldName = 'MfgShopHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0;-,0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvCalendarCalculatedMFGShopHours: TcxGridDBColumn
        Caption = 'Calc. MFG Shop Hours'
        DataBinding.FieldName = 'CalcMFGShopHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0;-,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvCalendarOutputHours: TcxGridDBColumn
        Caption = 'Calc. Shop Output - Calc. MFG Shop Hours'
        DataBinding.ValueType = 'Float'
        DataBinding.Expression = #1'[Calculated Shop Output]-[Calc. MFG Shop Hours]'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        HeaderAlignmentHorz = taCenter
        Width = 106
      end
      object tvCalendarCumulativeHoursBehind: TcxGridDBColumn
        Caption = 'Cumulative Hours Behind'
        DataBinding.FieldName = 'CumulativeHoursBehind'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.0;-,0.0'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCalendarDaysOut: TcxGridDBColumn
        Caption = 'Days Out'
        DataBinding.FieldName = 'DaysOut'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 63
      end
    end
    object lvCalendar: TcxGridLevel
      GridView = tvCalendar
    end
  end
  object Panel1: TPanel [2]
    Left = 0
    Top = 0
    Width = 1075
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 2
    object Label1: TLabel
      Left = 677
      Top = 11
      Width = 48
      Height = 13
      Caption = 'days back'
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 512
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clMenuBar
      Images = dmCalendar.imgList
      ParentColor = False
      TabOrder = 0
      object seperator1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Style = tbsSeparator
      end
      object btnRefresh: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdCalendar
      end
      object btnReset: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdCalendar
      end
      object seperator2: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'seperator2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 94
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdCalendar
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 133
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdCalendar
      end
      object ToolButton1: TToolButton
        Left = 172
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 15
        Style = tbsSeparator
      end
      object btnExcel: TToolButton
        Left = 180
        Top = 0
        Caption = 'Export to Excel'
        ImageIndex = 17
        OnClick = btnExcelClick
      end
      object seperator3: TToolButton
        Left = 219
        Top = 0
        Width = 8
        Caption = 'seperator3'
        ImageIndex = 15
        Style = tbsSeparator
      end
      object btnUpdateDailyEndRange: TcxButton
        Left = 227
        Top = 0
        Width = 132
        Height = 39
        Caption = 'Step 1: Update Daily End Range'
        LookAndFeel.Kind = lfOffice11
        LookAndFeel.SkinName = ''
        OptionsImage.Glyph.SourceDPI = 96
        OptionsImage.Glyph.Data = {
          424D760C00000000000036000000280000001C0000001C000000010020000000
          000000000000C40E0000C40E00000000000000000000FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00959696FF818487FF818487FF818486FF818487FF828687FF828687FF8286
          87FF828688FF828688FF828788FF838789FF838789FF838789FF838889FF8388
          8AFF84888AFF84888AFF84898BFF84898BFF84898BFF838789FFFF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00959696FFFEFEFCFFFEFEFCFFFEFE
          FCFFFEFEFCFFFBFBFAFFF8F8F7FFF6F6F4FFF3F3F2FFF0F0EFFFEEEEEDFFEBEB
          EAFFE9E9E7FFE6E6E5FFE3E3E2FFE1E1E0FFDCDCDAFFD5D5D4FFD0D0CFFFCACA
          CAFFC5C5C5FF838789FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00959696FFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFBFBFAFFF8F8
          F7FFF6F6F4FFF3F3F2FFF0F0EFFFEEEEEDFFEBEBEAFFE9E9E7FFE6E6E5FFE3E3
          E2FFE1E1E0FFDCDCDAFFD5D5D4FFD0D0CFFFCACACAFF838789FFFF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00959696FFCBEEFFFFCBEEFFFFCBEE
          FFFFCBEEFFFFCBEEFFFFCBEEFFFFCBEEFFFFCBEEFFFFF6F6F4FFF3F3F2FFF0F0
          EFFFEEEEEDFFEBEBEAFFE9E9E7FFE6E6E5FFE3E3E2FFE1E1E0FFDCDCDAFFD5D5
          D4FFD0D0CFFF838789FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00959696FFCBEEFFFF44BDFFFF23A7EDFF23A7EDFF23A7EDFF23A7EDFF42B7
          F6FFBAD9E9FFE0E0DEFFDDDDDCFFDCDCDAFFE1E1E0FFEBEBEAFFEBEBEAFFE9E9
          E7FFE6E6E5FFE3E3E2FFE1E1E0FFDCDCDAFFD5D5D4FF838789FFFF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00959696FFCBEEFFFF44BDFFFF6963
          64FF696364FF44BDFFFF676062FF3BA1D9FF656560FF7A7675FF5D595AFF4B46
          47FF69686CFF7D7E83FF7B8087FF80848BFF84898FFF8F9096FF8F9096FFE1E1
          E0FFDCDCDAFF838789FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00959696FFCBEEFFFF44BDFFFF696364FF44BDFFFF696364FF827D7EFF0084
          FFFF0084FFFF0084FFFF0084FFFF006ED4FF919092FF7E8186FFA3A7AFFFBAC0
          C7FF81848AFFBFBDC0FF8F9096FFE3E3E2FFE1E1E0FF838789FFFF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00959696FFCBEEFFFF44BDFFFF44BD
          FFFF44BDFFFF44BDFFFF43BBFBFF0084FFFF27A1DDFF23A7EDFF169FF4FF0282
          F2FF006ED4FFA9510AFF919092FFC0C0BFFFD8D8D7FFE9E9E7FFE9E9E7FFE6E6
          E5FFE3E3E2FF838789FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00959696FFCBEEFFFFCBEEFFFF8F9096FF8F9096FFA1A1A1FF939692FFABAA
          A4FF0082FAFF2CB8FCFF26B4FFFF17A5FFFFA6500AFFC0590CFF894109FF676B
          70FF696D72FF818288FF8E8F93FFEAEAE9FFE7E7E6FF838789FFFF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00959696FFFEFEFCFFFEFEFCFF8F90
          96FFBFBDC0FF8C8C8BFFA09E9DFFC5C4BDFFA49F99FF0084FFFF2CBAFFFFA951
          0AFFC75C0CFFF48C30FFC25A0CFF894109FF686B6FFF989798FF818288FFEAEA
          E9FFEAEAE9FF838789FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00959696FFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFE
          FCFFFEFEFCFFFEFEFCFFC75C0DFFF7AF6CFFF6A355FFF69E4BFFF48C30FFC25A
          0CFF894109FF919092FFC0C0BFFFD8D8D7FFEAEAE9FF838789FFFF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00959696FFFEFEFCFFFEFEFCFF8F90
          96FF8F9096FFA1A1A1FF939692FFACABA5FF908F89FFB1ABAAFF868081FFC75C
          0DFFF7AF6CFFF6A355FFF69E4BFFF48C30FFC25A0CFF894109FF737378FFC0C0
          BFFFD8D8D7FF828688FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00959696FFFEFEFCFFFEFEFCFF8F9096FFBFBDC0FF8C8C8BFFA09E9DFFC5C4
          BDFFA49F99FFE0D9D7FFCFC6C9FFA6A4A4FFC75C0DFFF7AF6CFFF6A355FFF69E
          4BFFF48C30FFC25A0CFF894109FF919092FFC0C0BFFF777A7DFFFF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00959696FFFEFEFCFFFEFEFCFFFEFE
          FCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFE
          FCFFFEFEFCFFC75C0DFFF7AF6CFFF6A355FFF69E4BFFF48C30FFC25A0CFF8941
          09FF919092FF696B6DFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00959696FFFEFEFCFFFEFEFCFF8F9096FF8F9096FFA1A1A1FF939692FFACAB
          A5FF908F89FFB1ABAAFF868081FF696364FF88868BFF8F9096FFC75C0DFFF7AF
          6CFFF6A355FFF69E4BFFF48C30FFC25A0CFF894109FF6A6C6EFFFF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00959696FFFEFEFCFFFEFEFCFF8F90
          96FFBFBDC0FF8C8C8BFFA09E9DFFC5C4BDFFA49F99FFE0D9D7FFCFC6C9FFA6A4
          A4FFBFBDC0FFACB1B7FFD0D7E0FFC75C0DFFF7AF6CFFF6A355FFF69E4BFFF48C
          30FFC25A0CFF894109FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00959696FFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFE
          FCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFE
          FCFFC75C0DFFF7AF6CFFF6A355FFF69E4BFFF48C30FFC65C0CFF874109FFFF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00959696FFFEFEFCFFFEFEFCFF8F90
          96FF8F9096FFA1A1A1FF939692FFACABA5FF908F89FFB1ABAAFF868081FF6963
          64FF88868BFF8F9096FF838990FF81868CFF84898FFFC75C0DFFF7AF6CFFF6A3
          55FFF69E4BFFF48C30FF894109FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00959696FFFEFEFCFFFEFEFCFF8F9096FFBFBDC0FF8C8C8BFFA09E9DFFC5C4
          BDFFA49F99FFE0D9D7FFCFC6C9FFA6A4A4FFBFBDC0FFACB1B7FFD0D7E0FFCED4
          DCFF82868BFFBFBDC0FFC75C0DFFF7AF6CFFF6A355FFF69E4BFF894109FFFF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00959696FFFEFEFCFFFEFEFCFFFEFE
          FCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFE
          FCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFC75C
          0DFFC75C0DFF894109FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00959696FFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFE
          FCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFE
          FCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFF838789FFFF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00959696FFFEFEFCFFFEFEFCFFFEFE
          FCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFE
          FCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFE
          FCFFFEFEFCFF838789FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00959696FF838383FF838383FF838383FF838383FF838383FF838383FF8383
          83FF838383FF838383FF838383FF838383FF838384FF838384FF838484FF8384
          84FF838789FF838789FF838789FF838789FF838789FF838789FFFF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        TabOrder = 0
        WordWrap = True
        OnClick = btnUpdateDailyEndRangeClick
      end
      object seperator4: TToolButton
        Left = 359
        Top = 0
        Width = 8
        Caption = 'seperator4'
        ImageIndex = 13
        Style = tbsSeparator
      end
      object btnUpdateSchedule: TcxButton
        Left = 367
        Top = 0
        Width = 137
        Height = 39
        Caption = 'Step 2: Post Today and Tomorrow'
        LookAndFeel.Kind = lfOffice11
        LookAndFeel.SkinName = ''
        OptionsImage.Glyph.SourceDPI = 96
        OptionsImage.Glyph.Data = {
          424D361000000000000036000000280000002000000020000000010020000000
          000000000000C40E0000C40E00000000000000000000FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00888888FF888888FF888888FF888888FF888888FFFF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF0000FFFF0000FFFF0000FF888888FF888888FF888888FF888888FF8888
          88FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF0000FF777777FF777777FFFF0000FFFF0000FFFF0000FF888888FF8888
          88FF888888FF888888FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          00FF777777FF888888FF888888FF777777FF777777FF777777FFFF0000FFFF00
          00FF888888FF888888FF888888FF888888FF888888FFFF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          00FF777777FF999999FF999999FF888888FF888888FF888888FF777777FF7777
          77FFFF0000FFFF0000FFFF0000FF888888FF888888FF888888FF888888FFFF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0000FF7777
          77FF888888FFAAAAAAFFAAAAAAFF999999FF999999FF999999FF888888FF8888
          88FF777777FF777777FF777777FFFF0000FFFF0000FF888888FF888888FF8888
          88FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0000FF7777
          77FF999999FFBBBBBBFFBBBBBBFFAAAAAAFFAAAAAAFFAAAAAAFF999999FF9999
          99FF888888FF888888FF888888FF777777FF777777FFFF0000FFFF0000FF8888
          88FF888888FF888888FF888888FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0000FF777777FF8888
          88FFAAAAAAFFCCCCCCFF777777FF777777FF777777FFBBBBBBFFBBBBBBFFAAAA
          AAFF999999FF999999FF999999FF888888FF888888FF777777FF777777FFFF00
          00FFFF0000FFFF0000FF888888FF888888FFFFFFFFFFFF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0000FF777777FF9999
          99FFBBBBBBFFDDDDDDFF777777FFFFFFFFFFFFFFFFFF777777FF777777FFBBBB
          BBFFAAAAAAFFAAAAAAFFAAAAAAFF999999FF999999FF888888FF888888FF7777
          77FF777777FF777777FFFF0000FF888888FF888888FFFF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0000FF777777FF888888FFAAAA
          AAFFCCCCCCFF777777FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7777
          77FF777777FF777777FFBBBBBBFFAAAAAAFFAAAAAAFF999999FF999999FF8888
          88FF888888FF888888FF777777FF777777FF888888FFFF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0000FF777777FF999999FFBBBB
          BBFF777777FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFF777777FF777777FFBBBBBBFFAAAAAAFFAAAAAAFF9999
          99FF999999FF999999FF888888FF888888FF888888FFFF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF0000FF777777FF888888FFAAAAAAFF7777
          77FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFF0000FFFF0000FFFFFFFFFFFFFFFFFFFF777777FF777777FFBBBBBBFFAAAA
          AAFFAAAAAAFFAAAAAAFF999999FF999999FF888888FFFF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF0000FF777777FF999999FF777777FFEEEE
          EEFFEEEEEEFFEEEEEEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFF777777FF7777
          77FF777777FFBBBBBBFFAAAAAAFFAAAAAAFF888888FFFF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF0000FF777777FF888888FF777777FFCCCCCCFFCCCC
          CCFFDDDDDDFFDDDDDDFFEEEEEEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF0000FFFF0000FFFF0000FFFF0000FFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF777777FF777777FFBBBBBBFF888888FFFF00FF00FF00FF00FF00
          FF00FF00FF00FF0000FF777777FF888888FF777777FFBBBBBBFFBBBBBBFFBBBB
          BBFFCCCCCCFFCCCCCCFFDDDDDDFFEEEEEEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFF0000FFFF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFF777777FF888888FFFF00FF00FF00FF00FF00
          FF00FF00FF00FF0000FF888888FF777777FFDDDDDDFFCCCCCCFFCCCCCCFFCCCC
          CCFFBBBBBBFFBBBBBBFFCCCCCCFFDDDDDDFFEEEEEEFFEEEEEEFFEEEEEEFF0000
          FFFF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFF777777FF888888FFFF00FF00FF00FF00FF00
          FF00FF0000FF777777FF777777FFEEEEEEFFEEEEEEFFDDDDDDFFDDDDDDFFDDDD
          DDFFCCCCCCFFCCCCCCFFBBBBBBFFCCCCCCFFDDDDDDFFDDDDDDFF0000FFFF0000
          FFFFEEEEEEFFEEEEEEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFF777777FF888888FFFF00FF00FF00FF00FF00FF00FF00
          FF00FF0000FF777777FFFFFFFFFFFFFFFFFFFFFFFFFFEEEEEEFFEEEEEEFFEEEE
          EEFFDDDDDDFFDDDDDDFFCCCCCCFF0000FFFFBBBBBBFF0000FFFF0000FFFFCCCC
          CCFFDDDDDDFFDDDDDDFFEEEEEEFFEEEEEEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF777777FF888888FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
          00FF000000FF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFEEEEEEFFEEEEEEFFDDDDDDFF0000FFFF0000FFFF0000FFFFBBBBBBFFBBBB
          BBFFCCCCCCFFCCCCCCFFDDDDDDFFDDDDDDFFEEEEEEFFEEEEEEFFEEEEEEFFEEEE
          EEFF777777FF888888FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          00FFFFFF00FFFFFF00FF000000FF000000FF000000FFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFEEEEEEFF0000FFFF0000FFFFDDDDDDFFCCCCCCFFCCCC
          CCFFBBBBBBFFBBBBBBFFCCCCCCFFCCCCCCFFDDDDDDFFDDDDDDFFDDDDDDFF7777
          77FF888888FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0000FFFFFF
          00FFFFFF00FFFF0000FFFF0000FFFF0000FFFF0000FF000000FF000000FFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FFFFEEEEEEFFEEEEEEFFDDDDDDFFDDDD
          DDFFCCCCCCFFCCCCCCFFBBBBBBFFBBBBBBFFCCCCCCFFCCCCCCFF777777FF8888
          88FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0000FFFFFF
          00FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FF0000
          00FF000000FF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEEEEEEFFEEEE
          EEFFDDDDDDFFDDDDDDFFCCCCCCFFCCCCCCFFBBBBBBFF777777FF888888FFFF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00000000FFFFFF00FFFFFF
          00FFFF0000FFFF0000FFFF0000FF009999FF006666FFFF0000FFFF0000FFFF00
          00FFFF0000FFFF0000FF000000FF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFEEEEEEFFEEEEEEFFDDDDDDFFDDDDDDFF777777FF888888FFFF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00000000FFFFFF00FFFFFF
          00FFFF0000FFFF0000FFFF0000FF00FFFFFF009999FFFF0000FFFF0000FFFF00
          00FFFF0000FFFF0000FFFF0000FFFF0000FF000000FF000000FFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFEEEEEEFF777777FF888888FFFF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00000000FFFFFF00FFFF00
          00FFFFFF00FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF00
          00FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FF000000FF0000
          00FF000000FFFFFFFFFF777777FF888888FFFF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00000000FF0000
          00FF000000FFFFFF00FFFFFF00FFFF0000FFFF0000FFFF0000FFFF0000FFFF00
          00FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF00
          00FFFF0000FF777777FF000000FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000FF000000FFFFFF00FFFFFF00FFFFFF00FFFF0000FFFF00
          00FFFF0000FFFF0000FFFF0000FFFF0000FF009999FF006666FFFF0000FFFF00
          00FFFF0000FF000000FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00000000FF000000FF000000FFFFFF00FFFFFF
          00FFFFFF00FFFF0000FFFF0000FFFF0000FF00FFFFFF009999FFFF0000FFFF00
          00FFFF0000FF000000FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00000000FF0000
          00FF000000FFFFFF00FFFFFF00FFFF0000FFFF0000FFFF0000FFFF0000FFFF00
          00FF000000FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000FF000000FFFFFF00FFFFFF00FFFFFF00FFFF0000FFFF00
          00FF000000FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00000000FF000000FF000000FFFFFF00FF0000
          00FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00000000FFFF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        TabOrder = 1
        WordWrap = True
        OnClick = btnUpdateScheduleClick
      end
      object seperator5: TToolButton
        Left = 504
        Top = 0
        Width = 8
        Caption = 'seperator5'
        ImageIndex = 14
        Style = tbsSeparator
      end
    end
    object gbDaysBack: TGroupBox
      Left = 513
      Top = 1
      Width = 95
      Height = 39
      Align = alLeft
      Color = clBtnFace
      ParentBackground = False
      ParentColor = False
      TabOrder = 1
      object cbFiveDays: TCheckBox
        Left = 6
        Top = 9
        Width = 81
        Height = 17
        Caption = '5 days back'
        TabOrder = 0
        OnClick = cbFiveDaysClick
      end
    end
    object seDays: TSpinEdit
      Left = 631
      Top = 8
      Width = 41
      Height = 22
      MaxValue = 0
      MinValue = 0
      TabOrder = 2
      Value = 0
      OnKeyDown = seDaysKeyDown
    end
    object cxLabel1: TcxLabel
      Left = 792
      Top = 9
      Caption = 'Current Hours Behind'
      TabOrder = 3
    end
    object edtRemainingBaseline: TcxDBCurrencyEdit
      Left = 905
      Top = 8
      DataBinding.DataField = 'RemainingBaseline'
      DataBinding.DataSource = dmCalendar.dsHoursBehind
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0 Hrs;-,0 Hrs'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 66
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 214
    Top = 296
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 214
    Top = 245
  end
  inherited tmrCheckUpdate: TTimer
    Left = 254
    Top = 132
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 414
    Top = 154
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svColor]
      Color = 7831039
    end
    object cxStyle2: TcxStyle
      AssignedValues = [svColor]
      Color = clSilver
    end
    object BoldFont: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
  end
  object spUpdateCalendarEndRanges: TADOStoredProc
    Connection = dmCalendar.dbMPCS
    ProcedureName = 'spUpdateCalendarEndRanges;1'
    Parameters = <
      item
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
        Value = Null
      end
      item
        Name = '@UPDATE'
        Attributes = [paNullable]
        DataType = ftBoolean
        Value = Null
      end>
    Prepared = True
    Left = 80
    Top = 176
  end
  object spUpdateMfgWorkloadSchedule: TADOStoredProc
    Connection = dmCalendar.dbMPCS
    ProcedureName = 'spUpdateMfgWorkloadSchedule'
    Parameters = <
      item
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
        Value = Null
      end
      item
        Name = '@UPDATE'
        Attributes = [paNullable]
        DataType = ftBoolean
        Value = Null
      end>
    Prepared = True
    Left = 80
    Top = 240
  end
  object spFreezeSchedule: TADOStoredProc
    Connection = dmCalendar.dbMPCS
    ProcedureName = 'spFreezeSchedule;1'
    Parameters = <>
    Prepared = True
    Left = 80
    Top = 312
  end
  object spUpdateJobSchedule: TADOStoredProc
    Connection = dmCalendar.dbMPCS
    ProcedureName = 'spUpdateJobSchedule'
    Parameters = <>
    Left = 80
    Top = 376
  end
  object MainMenu1: TMainMenu
    Left = 472
    Top = 312
    object Modules1: TMenuItem
      Caption = 'Modules'
      object ChangeDooringOrderingDays1: TMenuItem
        Caption = 'Change Dooring Ordering Days'
        OnClick = ChangeDooringOrderingDays1Click
      end
    end
  end
  object spUpdateDoorOrderDate: TADOStoredProc
    Connection = dmCalendar.dbMPCS
    ProcedureName = 'spUpdateDoorOrderDate'
    Parameters = <>
    Left = 80
    Top = 440
  end
  object updSaveSchedule: TADOCommand
    CommandText = 
      'DECLARE @TODAY DATETIME = GETDATE()'#13#10#13#10'DELETE FROM SaveSchedule ' +
      'WHERE CONVERT(VARCHAR(10),ScheduledDate,120) = CONVERT(VARCHAR(1' +
      '0),@TODAY,120)'#13#10#13#10'INSERT INTO SaveSchedule'#13#10'SELECT MTQ.ManufID'#13#10 +
      #9',MTQ.Task_ID'#13#10#9',GETDATE()'#13#10#9',MTQ.TotalQty'#13#10#9',MTQ.CompletedQty'#13#10 +
      #9',MTQ.RemainingQty'#13#10#9',MRL.Baseline_UnitsPerHour'#13#10#9',CASE '#13#10#9#9'WHEN' +
      ' MTQ.RemainingQty <> 0'#13#10#9#9#9'AND MRL.Baseline_UnitsPerHour <> 0'#13#10#9 +
      #9#9'AND C.EmpTaskHours <> 0'#13#10#9#9#9'THEN MTQ.RemainingQty / MRL.Baseli' +
      'ne_UnitsPerHour / TD.ProductivityPercent / C.EmpTaskHours'#13#10#9#9'ELS' +
      'E 0'#13#10#9#9'END AS ActualBodies'#13#10'FROM Manuf_Task_Quantities MTQ'#13#10#9'INN' +
      'ER JOIN Manuf_Reference_Labor MRL ON MRL.LaborID = MTQ.Task_ID'#13#10 +
      #9'LEFT OUTER JOIN Calendar C ON CAST(C.CalendarDays AS DATE) = CA' +
      'ST(GETDATE() AS DATE)'#13#10#9'LEFT OUTER JOIN dbo.Manuf_Task_Departmen' +
      't AS TD ON TD.TaskDepartmentID = MRL.TaskDepartmentID'#13#10'WHERE MTQ' +
      '.Schedule = '#39'(00) Today'#39
    Connection = dmCalendar.dbMPCS
    Parameters = <>
    Left = 88
    Top = 512
  end
  object updSaveRemaining: TADOCommand
    CommandText = 
      'DECLARE @REMAININGBASELINEHOURS FLOAT '#13#10'SELECT @REMAININGBASELIN' +
      'EHOURS = SUM(ActualBaseline) * -1'#13#10'FROM Mfg_Workload_NoCabs'#13#10'WHE' +
      'RE (Schedule = '#39'(00) Today'#39')'#13#10#9'AND Sort_Dept <> '#39'01 - Engineerin' +
      'g'#39#13#10#9'AND (RemainingQty / Baseline_UnitsPerHour) > 0'#13#10#9'AND StartR' +
      'ange > -2000'#13#10#9'AND (JobSchedule - StartRange - ISNULL(Adj_Task, ' +
      '0)) < 0'#13#10#13#10'--SELECT @REMAININGBASELINEHOURS'#13#10#13#10'UPDATE Calendar S' +
      'ET RemainingBaselineHours = @REMAININGBASELINEHOURS WHERE CONVER' +
      'T(VARCHAR(10),CalendarDays,120) = CONVERT(VARCHAR(10), GETDATE()' +
      ',120)'
    Connection = dmCalendar.dbMPCS
    Parameters = <>
    Left = 88
    Top = 568
  end
  object SaveDialog1: TSaveDialog
    Left = 280
    Top = 400
  end
  object updTotalTeamMembers: TADOCommand
    CommandText = 
      'DECLARE @TOTALMFGEMPLOYEES INT'#13#10#13#10'SELECT @TOTALMFGEMPLOYEES = CO' +
      'UNT(DISTINCT E.BadgeNumber)'#13#10'FROM HR.dbo.vEmployeeList E'#13#10#9'INNER' +
      ' JOIN vTraining_Employees ME ON ME.BadgeNumber = E.BadgeNumber'#13#10 +
      'WHERE EmployeeStatus IN ('#39'Active'#39','#39'Leave'#39') AND MainDepartment = ' +
      #39'Manufacturing'#39' AND ISNULL(ME.Position,'#39#39') NOT LIKE '#39'%Manager%'#39' ' +
      #13#10#9'AND ME.Dept NOT IN ('#39'Maintenance'#39','#39'Engineering'#39','#39'Moulding & M' +
      'aintenance'#39','#39'Work Order'#39','#39'Misc'#39')'#13#10#13#10#13#10';WITH updCalendar AS ('#13#10#9'S' +
      'ELECT C.CalendarDays'#13#10#9#9',C.TotalTeamMembers'#13#10#9#9',CASE '#13#10#9#9#9'WHEN C' +
      'AST(CalendarDays AS DATE) <= CAST(GETDATE() AS DATE) THEN TotalT' +
      'eamMembers ELSE'#13#10#9#9'@TOTALMFGEMPLOYEES - '#13#10#9#9'(SELECT COUNT(DISTIN' +
      'CT E.BadgeNumber)'#13#10#9#9'FROM Calendar CI'#13#10#9#9#9'INNER JOIN Employee_PT' +
      'O P ON CAST(P.PTODate AS DATE) = CAST(CI.CalendarDays AS DATE) A' +
      'ND ISNULL(Partial,0) = 0'#13#10#9#9#9'INNER JOIN vTraining_Employees E ON' +
      ' E.EmployeeID = P.EmployeeID'#13#10#9#9'WHERE CAST(CI.CalendarDays AS DA' +
      'TE) = CAST(C.CalendarDays AS DATE) '#13#10#9#9#9#9'AND E.Dept NOT IN ('#39'Mai' +
      'ntenance'#39','#39'Engineering'#39','#39'Moulding & Maintenance'#39','#39'Work Order'#39','#39'M' +
      'isc'#39')) - 3 END AS CurrentScheduledStaff'#13#10#9'FROM Calendar C'#13#10#9'WHER' +
      'E CAST(C.CalendarDays AS DATE) >= CAST(GETDATE() AS DATE)'#13#10#9#9'AND' +
      ' CAST(C.CalendarDays AS DATE) <= CAST(DATEADD(dd,15,GETDATE()) A' +
      'S DATE)'#13#10#9#9'AND C.WorkorderDays = '#39'workday'#39')'#13#10#13#10'UPDATE Calendar S' +
      'ET TotalTeamMembers = U.CurrentScheduledStaff'#13#10'FROM Calendar C'#13#10 +
      #9'INNER JOIN updCalendar U ON U.CalendarDays = C.CalendarDays'#13#10'WH' +
      'ERE C.TotalTeamMembers IS NULL'#13#10#13#10
    Connection = dmCalendar.dbMPCS
    Parameters = <>
    Left = 256
    Top = 520
  end
  object updCalcShopOutput: TADOCommand
    CommandText = 
      ';WITH updCalendar AS ('#13#10#9'SELECT C.CalendarDays'#13#10#9#9',C.MfgLF'#13#10#9#9',C' +
      'ASE WHEN CAST(CalendarDays AS DATE) < CAST(GETDATE() AS DATE) TH' +
      'EN CSO.ProdBaselineHrs ELSE'#13#10#9#9#9'C.EmpTaskHours * '#13#10#9#9#9'C.TotalTea' +
      'mMembers END AS CalculatedShopOutput'#13#10#9'FROM Calendar C'#13#10#9#9'LEFT O' +
      'UTER JOIN'#13#10#9#9'(SELECT ID, (ROW_NUMBER() OVER(ORDER BY CalendarDay' +
      's) - 1) AS DaysOut '#13#10#9#9' FROM Calendar '#13#10#9#9' WHERE WorkorderDays =' +
      ' '#39'workday'#39' AND CONVERT(VARCHAR(10),CalendarDays,120) >= CONVERT(' +
      'VARCHAR(10), GETDATE(),120)'#13#10#9#9') DO ON DO.ID = C.ID'#13#10#9#9'LEFT OUTE' +
      'R JOIN _MfgShopHours SH ON CONVERT(VARCHAR(10),SH.Mfg_Start,120)' +
      ' = CONVERT(VARCHAR(10), C.CalendarDays,120)'#13#10#9#9'LEFT OUTER JOIN '#13 +
      #10#9#9#9'(SELECT CAST(CM.TaskCompleteDate AS DATE) AS TaskCompleteDat' +
      'e,SUM(CM.ProdBaselineHrs) AS ProdBaselineHrs '#13#10#9#9#9' FROM dbo.Chan' +
      'geLog_MfgQuantities AS CM'#13#10#9#9#9' WHERE (CM.Difference <> 0) AND CM' +
      '.Department <> '#39'01 - Engineering'#39#13#10#9#9#9' GROUP BY CAST(CM.TaskComp' +
      'leteDate AS DATE)) CSO ON CSO.TaskCompleteDate = CAST(C.Calendar' +
      'Days AS DATE)'#13#10#9'WHERE CAST(C.CalendarDays AS DATE) > CAST(GETDAT' +
      'E() AS DATE)'#13#10#9#9'AND CAST(C.CalendarDays AS DATE) <= CAST(DATEADD' +
      '(dd,15,GETDATE()) AS DATE)'#13#10#9#9'AND C.WorkorderDays = '#39'workday'#39')'#13#10 +
      #13#10'UPDATE Calendar SET MfgLF = U.CalculatedShopOutput'#13#10'FROM Calen' +
      'dar C'#13#10#9'INNER JOIN updCalendar U ON U.CalendarDays = C.CalendarD' +
      'ays'#13#10
    Connection = dmCalendar.dbMPCS
    Parameters = <>
    Left = 256
    Top = 576
  end
end
