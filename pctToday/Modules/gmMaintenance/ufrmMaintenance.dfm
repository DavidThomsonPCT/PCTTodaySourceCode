inherited frmMaintenance: TfrmMaintenance
  Left = 669
  Top = 20
  Caption = 'Maintenance'
  ClientHeight = 781
  ClientWidth = 1149
  Menu = JvMainMenu1
  Position = poMainFormCenter
  ExplicitWidth = 1163
  ExplicitHeight = 841
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 762
    Width = 1149
    ExplicitTop = 761
    ExplicitWidth = 1145
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1149
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Color = clBtnFace
    GradientEndColor = clBtnFace
    Images = dmMaintenance.imgList
    ParentColor = False
    TabOrder = 1
    ExplicitWidth = 1145
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object PCTRefreshButton1: TPCTRefreshButton
      Left = 8
      Top = 0
      Hint = 'Refresh Grid'
      Caption = 'PCTRefreshButton1'
      ImageIndex = 1
      ParentShowHint = False
      ShowHint = True
      GridLink = grdEquipment
    end
    object PCTResetGrid1: TPCTResetGrid
      Left = 49
      Top = 0
      Hint = 'Reset Grid to Default View'
      Caption = 'PCTResetGrid1'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      GridLink = grdEquipment
    end
    object ToolButton2: TToolButton
      Left = 90
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object PCTPrint1: TPCTPrint
      Left = 98
      Top = 0
      Hint = 'Print'
      Caption = 'PCTPrint1'
      ImageIndex = 3
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPrintPreview1: TPCTPrintPreview
      Left = 139
      Top = 0
      Hint = 'Print Preview'
      Caption = 'PCTPrintPreview1'
      ImageIndex = 4
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPageSetup1: TPCTPageSetup
      Left = 180
      Top = 0
      Hint = 'Page Setup'
      Caption = 'PCTPageSetup1'
      ImageIndex = 5
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object ToolButton3: TToolButton
      Left = 221
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object PCTCollapseAll1: TPCTCollapseAll
      Left = 229
      Top = 0
      Hint = 'Collapse All Groups'
      Caption = 'PCTCollapseAll1'
      ImageIndex = 7
      ParentShowHint = False
      ShowHint = True
      GridLink = grdEquipment
    end
    object PCTExpandAll1: TPCTExpandAll
      Left = 270
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'PCTExpandAll1'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      GridLink = grdEquipment
    end
    object ToolButton4: TToolButton
      Left = 311
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object btnAddNew: TToolButton
      Left = 319
      Top = 0
      Caption = 'Add New Item'
      ImageIndex = 15
      OnClick = btnAddNewClick
    end
    object ToolButton6: TToolButton
      Left = 360
      Top = 0
      Width = 8
      Caption = 'ToolButton6'
      ImageIndex = 1
      Style = tbsSeparator
    end
  end
  object grdEquipment: TcxGrid [2]
    Left = 0
    Top = 39
    Width = 1149
    Height = 723
    Align = alClient
    TabOrder = 2
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.ScrollbarMode = sbmClassic
    LookAndFeel.SkinName = ''
    RootLevelOptions.DetailTabsPosition = dtpTop
    OnActiveTabChanged = grdEquipmentActiveTabChanged
    ExplicitWidth = 1145
    ExplicitHeight = 722
    object tvEquipment: TcxGridDBTableView
      OnDblClick = tvEquipmentDblClick
      Navigator.Buttons.CustomButtons = <>
      FindPanel.Behavior = fcbSearch
      FindPanel.DisplayMode = fpdmAlways
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsEquipment
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvEquipmentDept
        end
        item
          Format = '0.00 hrs'
          Kind = skSum
          Position = spFooter
          Column = tvEquipmentTotalTime
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvEquipmentRequestCount
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvEquipmentTotalCount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvEquipmentDept
        end
        item
          Format = '0.00 hrs'
          Kind = skSum
          Column = tvEquipmentTotalTime
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvEquipmentRequestCount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvEquipmentTotalCount
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.InfoText = 'Click here to add a new employee'
      OptionsBehavior.DragDropText = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.FooterMultiSummaries = True
      OptionsView.GroupFooterMultiSummaries = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmMaintenance.styOddRow
      OnCustomDrawColumnHeader = tvEquipmentCustomDrawColumnHeader
      object tvEquipmentID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvEquipmentDept: TcxGridDBColumn
        Caption = 'Department'
        DataBinding.FieldName = 'Dept'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupIndex = 0
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvEquipmentName: TcxGridDBColumn
        DataBinding.FieldName = 'Name'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
      object tvEquipmentAssetTag: TcxGridDBColumn
        Caption = 'Asset #'
        DataBinding.FieldName = 'AssetTag'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvEquipmentImage: TcxGridDBColumn
        Caption = 'Image'
        DataBinding.ValueType = 'Variant'
        PropertiesClassName = 'TcxImageProperties'
        Properties.GraphicClassName = 'TdxSmartImage'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 210
      end
      object tvEquipmentStatus: TcxGridDBColumn
        DataBinding.FieldName = 'Status'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvEquipmentStatusStylesGetContentStyle
        Width = 125
      end
      object tvEquipmentTotalTime: TcxGridDBColumn
        Caption = 'Total Time (hrs)'
        DataBinding.FieldName = 'TotalTime'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00'
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvEquipmentTotalCount: TcxGridDBColumn
        Caption = 'Total Requests'
        DataBinding.FieldName = 'TotalRequests'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvEquipmentRequestCount: TcxGridDBColumn
        Caption = 'Open Requests'
        DataBinding.FieldName = 'OpenRequests'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmMaintenance.cxStyle1
        Width = 60
      end
      object tvEquipmentImagePath: TcxGridDBColumn
        Caption = 'Image Path'
        DataBinding.FieldName = 'Image'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvEquipmentTasks: TcxGridDBColumn
        Caption = '# of Tasks'
        DataBinding.FieldName = 'Tasks'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',#'
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
    end
    object tvRequests: TcxGridDBTableView
      OnDblClick = tvRequestsDblClick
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
      FindPanel.Behavior = fcbSearch
      FindPanel.DisplayMode = fpdmAlways
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvRequestsEditing
      DataController.DataSource = dsRequests
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvRequestsEquipment
        end
        item
          Format = '0.00 hrs'
          Kind = skSum
          Position = spFooter
          Column = tvRequestsTotalTime
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvRequestsEquipment
        end
        item
          Format = '0.00 hrs'
          Kind = skSum
          Column = tvRequestsTotalTime
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmMaintenance.styOddRow
      object tvRequestsID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvRequestsEquipID: TcxGridDBColumn
        Caption = 'Equip ID'
        DataBinding.FieldName = 'EquipID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvRequestsStage: TcxGridDBColumn
        DataBinding.FieldName = 'Stage'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvRequestsStageDate: TcxGridDBColumn
        Caption = 'Stage Date'
        DataBinding.FieldName = 'StageDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvRequestsDept: TcxGridDBColumn
        Caption = 'Department'
        DataBinding.FieldName = 'Dept'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvRequestsEquipment: TcxGridDBColumn
        DataBinding.FieldName = 'Equipment'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvRequestsComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 400
      end
      object tvRequestsRequestedBy: TcxGridDBColumn
        Caption = 'Requested By'
        DataBinding.FieldName = 'RequestedBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvRequestsRequestedDate: TcxGridDBColumn
        Caption = 'Requested Date'
        DataBinding.FieldName = 'RequestedDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 75
      end
      object tvRequestsPriority: TcxGridDBColumn
        DataBinding.FieldName = 'Priority'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Styles.OnGetContentStyle = tvRequestsPriorityStylesGetContentStyle
        Width = 60
      end
      object tvRequestsTotalTime: TcxGridDBColumn
        Caption = 'Total Time (hrs)'
        DataBinding.FieldName = 'TotalTime'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvRequestsNextFollowUp: TcxGridDBColumn
        Caption = 'Next Follow-Up'
        DataBinding.FieldName = 'NextFollowUp'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object tvSchedule: TcxGridDBTableView
      OnDblClick = tvScheduleDblClick
      Navigator.Buttons.CustomButtons = <>
      FindPanel.Behavior = fcbSearch
      FindPanel.DisplayMode = fpdmAlways
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsSchedule
      DataController.KeyFieldNames = 'ID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvScheduleName
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvScheduleName
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.InfoText = 'Click here to add a new employee'
      OptionsBehavior.DragDropText = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.FooterMultiSummaries = True
      OptionsView.GroupFooterMultiSummaries = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmMaintenance.styOddRow
      OnCustomDrawColumnHeader = tvEquipmentCustomDrawColumnHeader
      object tvScheduleID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvScheduleEquipmentID: TcxGridDBColumn
        Caption = 'Equip. ID'
        DataBinding.FieldName = 'EquipmentID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvScheduleTask: TcxGridDBColumn
        Caption = 'Task'
        DataBinding.FieldName = 'MaintenanceItem'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvScheduleFrequency: TcxGridDBColumn
        DataBinding.FieldName = 'Frequency'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvScheduleDept: TcxGridDBColumn
        Caption = 'Department'
        DataBinding.FieldName = 'Dept'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvScheduleName: TcxGridDBColumn
        Caption = 'Equipment'
        DataBinding.FieldName = 'Name'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupIndex = 1
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvScheduleScheduledDate: TcxGridDBColumn
        Caption = 'Scheduled Date'
        DataBinding.FieldName = 'ScheduledDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 87
      end
      object tvScheduleStartDate: TcxGridDBColumn
        Caption = 'Start Date'
        DataBinding.FieldName = 'StartDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvScheduleCompleteDate: TcxGridDBColumn
        Caption = 'Complete Date'
        DataBinding.FieldName = 'CompleteDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvScheduleCompleteBy: TcxGridDBColumn
        Caption = 'Complete By'
        DataBinding.FieldName = 'CompleteBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvScheduleTimeTaken: TcxGridDBColumn
        Caption = 'Time (Hrs)'
        DataBinding.FieldName = 'TimeTaken'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00'
        HeaderAlignmentHorz = taCenter
      end
      object tvScheduleNotes: TcxGridDBColumn
        DataBinding.FieldName = 'Notes'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvScheduleComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvScheduleStatus: TcxGridDBColumn
        Caption = 'Equip. Status'
        DataBinding.FieldName = 'Status'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvScheduleLoggedBy: TcxGridDBColumn
        Caption = 'Logged By'
        DataBinding.FieldName = 'LoggedBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvScheduleLoggedDate: TcxGridDBColumn
        Caption = 'Logged Date'
        DataBinding.FieldName = 'LoggedDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
    end
    object lvEquipment: TcxGridLevel
      Caption = 'Equipment/Building'
      GridView = tvEquipment
    end
    object lvRequest: TcxGridLevel
      Caption = 'Requests'
      GridView = tvRequests
    end
    object lvSchedule: TcxGridLevel
      Caption = 'Scheduled Maintenance'
      GridView = tvSchedule
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 681
    Top = 2
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 644
    Top = 2
  end
  inherited tmrCheckUpdate: TTimer
    Left = 717
    Top = 2
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 572
    Top = 2
  end
  object PCTSecureGridPopUp: TcxGridPopupMenu
    Grid = grdEquipment
    PopupMenus = <>
    Left = 753
    Top = 2
  end
  object JvMainMenu1: TJvMainMenu
    Style = msOffice
    ImageMargin.Left = 0
    ImageMargin.Top = 0
    ImageMargin.Right = 0
    ImageMargin.Bottom = 0
    ImageSize.Height = 0
    ImageSize.Width = 0
    Left = 608
    Top = 2
    object mitmReports: TMenuItem
      Caption = '&Reports'
      object EmployeeTraining1: TMenuItem
        Caption = 'Maintenance Time Report'
        OnClick = EmployeeTraining1Click
      end
      object MaintenanceRequests1: TMenuItem
        Caption = 'Requests Report'
        OnClick = MaintenanceRequests1Click
      end
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 790
    Top = 2
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdEquipment
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45278.562903078700000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    Left = 368
    Top = 224
  end
  object qryEquipment: TADODataSet
    Connection = dmMaintenance.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT  '#13#10#9'M.ID'#13#10#9',M.Image'#13#10#9',M.Dept'#13#10#9',M.Name'#13#10#9',(SELECT SUM(Ti' +
      'me) FROM Maintenance_ChangeLog WHERE EquipID = M.ID) AS TotalTim' +
      'e'#13#10#9',(SELECT COUNT(*) FROM Maintenance_Requests WHERE EquipID = ' +
      'M.ID) AS TotalRequests'#13#10#9',(SELECT COUNT(*) FROM Maintenance_Requ' +
      'ests WHERE EquipID = M.ID AND Stage <> '#39'5 - Request Complete'#39' ) ' +
      'AS OpenRequests'#13#10#9',(SELECT COUNT(*) FROM Maintenance_Items WHERE' +
      ' EquipmentID = M.ID) AS Tasks'#13#10#9',M.ModelNum'#13#10#9',M.SerialNum'#13#10#9',M.' +
      'Vendor'#13#10#9',M.Vendor_Address'#13#10#9',M.Vendor_Phone'#13#10#9',M.Vendor_Email'#13#10 +
      #9',M.Vendor_Website'#13#10#9',M.AssetTag'#13#10#9',M.Status'#13#10#9',M.ImagePath'#9#13#10'FR' +
      'OM Maintenance M'#13#10'ORDER BY M.Name'
    Parameters = <>
    Left = 216
    Top = 296
  end
  object dsEquipment: TDataSource
    DataSet = qryEquipment
    Left = 216
    Top = 352
  end
  object qryRequests: TADODataSet
    Connection = dmMaintenance.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT MR.ID'#13#10#9',MR.Dept'#13#10#9',M.Name AS Equipment'#13#10#9',MR.EquipID'#13#10#9',' +
      'MR.RequestedBy'#13#10#9',MR.RequestedDate'#13#10#9',MR.Comments'#13#10#9',MR.Resolved' +
      'By'#13#10#9',MR.ResolvedDate'#13#10#9',MR.Stage'#13#10#9',MR.StageDate'#13#10#9',(SELECT SUM' +
      '(MC.Time) FROM Maintenance_ChangeLog MC WHERE MC.RequestID = MR.' +
      'ID) AS TotalTime'#13#10#9',MR.Priority'#13#10#9',MR.NextFollowUp'#13#10'FROM Mainten' +
      'ance_Requests MR'#13#10#9'LEFT OUTER JOIN Maintenance M ON M.ID = MR.Eq' +
      'uipID'
    Parameters = <>
    Left = 72
    Top = 264
  end
  object dsRequests: TDataSource
    DataSet = qryRequests
    Left = 72
    Top = 320
  end
  object qrySchedule: TADODataSet
    Connection = dmMaintenance.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'T.ID'#13#10#9',I.EquipmentID'#13#10#9',I.Frequency'#13#10#9',I.MaintenanceI' +
      'tem'#13#10#9',T.ScheduledDate'#13#10#9',I.StartDate'#13#10#9',T.CompleteDate'#13#10#9',T.Com' +
      'pleteBy'#13#10#9',T.TimeTaken'#13#10#9',I.Notes'#13#10#9',T.Comments'#13#10#9',I.LoggedBy'#13#10#9 +
      ',I.LoggedDate'#13#10#9',M.Dept'#13#10#9',M.Name'#13#10#9',M.Status'#13#10'FROM Maintenance_' +
      'Items I'#13#10#9'LEFT OUTER JOIN Maintenance M ON M.ID = I.EquipmentID'#13 +
      #10#9'LEFT OUTER JOIN Maintenance_Tasks T ON T.MaintenanceItemID = I' +
      '.ID'
    Parameters = <>
    Left = 72
    Top = 408
  end
  object dsSchedule: TDataSource
    DataSet = qrySchedule
    Left = 72
    Top = 464
  end
end
