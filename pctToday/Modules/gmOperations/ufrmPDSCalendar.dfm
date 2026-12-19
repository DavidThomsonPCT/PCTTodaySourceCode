object frmPDSCalendar: TfrmPDSCalendar
  Left = 2181
  Top = 152
  BorderIcons = [biSystemMenu]
  Caption = 'PCT and PDS Work Calendar'
  ClientHeight = 689
  ClientWidth = 590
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
    Width = 590
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 0
    ExplicitWidth = 586
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 224
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clMenuBar
      Images = dmOperations.ButtonImageList
      ParentColor = False
      TabOrder = 0
      object btnSave: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 39
        Top = 0
        Action = acCancel
      end
      object seperator1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Style = tbsSeparator
      end
      object btnRefresh: TPCTRefreshButton
        Left = 86
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdCalendar
      end
      object btnReset: TPCTResetGrid
        Left = 125
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        OnClick = btnResetClick
        GridLink = grdCalendar
      end
      object seperator2: TToolButton
        Left = 164
        Top = 0
        Width = 8
        Caption = 'seperator2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnDateRange: TToolButton
        Left = 172
        Top = 0
        Caption = 'Enter Date Ramge'
        ImageIndex = 10
        OnClick = btnDateRangeClick
      end
    end
    object lblDateRange: TcxLabel
      Left = 231
      Top = 1
      AutoSize = False
      Caption = 'Start Date: 1/1/2007 '
      ParentColor = False
      Style.Color = clBtnFace
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Height = 38
      Width = 117
      AnchorX = 290
      AnchorY = 20
    end
  end
  object grdCalendar: TcxGrid
    Left = 0
    Top = 41
    Width = 590
    Height = 648
    Align = alClient
    TabOrder = 1
    LookAndFeel.ScrollbarMode = sbmClassic
    ExplicitWidth = 586
    ExplicitHeight = 647
    object tvCalendar: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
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
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvCalendarEditing
      DataController.DataSource = dsCalendar
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0;-,0'
          Kind = skSum
        end
        item
          Format = ',0;-,0'
          Kind = skSum
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.IncSearch = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsBehavior.HotTrackSelection = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsSelection.InvertSelect = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.OnGetContentStyle = tvCalendarStylesGetContentStyle
      OnCustomDrawColumnHeader = tvCalendarCustomDrawColumnHeader
      object tvCalendarID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvCalendarCalendarDays: TcxGridDBColumn
        Caption = 'Calendar Days'
        DataBinding.FieldName = 'CalendarDays'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCalendarWeekDays: TcxGridDBColumn
        Caption = 'Day of the Week'
        DataBinding.FieldName = 'WeekDays'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvCalendarOfficeWorkdays: TcxGridDBColumn
        Caption = 'Shop Schedule'
        DataBinding.FieldName = 'OfficeWorkdays'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvCalendarOfficeWorkdaysStylesGetContentStyle
        Width = 95
      end
      object tvCalendarWorkorderDays: TcxGridDBColumn
        Caption = 'Workorder Schedule'
        DataBinding.FieldName = 'WorkorderDays'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvCalendarOfficeWorkdaysStylesGetContentStyle
        Width = 95
      end
      object tvCalendarPDSWorkDays: TcxGridDBColumn
        Caption = 'PDS Office Schedule'
        DataBinding.FieldName = 'PDSWorkDays'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'Workday'
          'Weekend'
          'Holiday'
          'Closure')
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvCalendarOfficeWorkdaysStylesGetContentStyle
        Width = 95
      end
      object tvCalendarPCTOfficeSchedule: TcxGridDBColumn
        Caption = 'PCT Office Schedule'
        DataBinding.FieldName = 'PCTOfficeSchedule'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'Workday'
          'Weekend'
          'Holiday'
          'Closure')
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvCalendarOfficeWorkdaysStylesGetContentStyle
        Width = 95
      end
    end
    object lvCalendar: TcxGridLevel
      GridView = tvCalendar
    end
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 254
    Top = 138
    PixelsPerInch = 96
    object styHoliday: TcxStyle
      AssignedValues = [svColor]
      Color = 7831039
    end
    object styWeekEnd: TcxStyle
      AssignedValues = [svColor]
      Color = clBtnFace
    end
    object styBold: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
  end
  object datCalendar: TFDQuery
    CachedUpdates = True
    Connection = dmOperations.conMPCS
    SQL.Strings = (
      'SELECT ID'
      #9',CalendarDays'
      #9',WeekDays'
      #9',OfficeWorkdays'
      #9',WorkorderDays'
      #9',PDSWorkDays'
      #9',PCTOfficeSchedule'
      'FROM Calendar'
      'WHERE CalendarDays BETWEEN :StartDate AND :EndDate')
    Left = 144
    Top = 232
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 44928d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 44986d
      end>
  end
  object dsCalendar: TDataSource
    DataSet = datCalendar
    Left = 144
    Top = 288
  end
  object ActionList1: TActionList
    Images = dmOperations.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 144
    Top = 176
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
  end
end
