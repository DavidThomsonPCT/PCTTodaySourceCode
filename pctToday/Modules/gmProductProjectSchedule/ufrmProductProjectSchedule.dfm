inherited frmProductProjectSchedule: TfrmProductProjectSchedule
  Left = 2104
  Top = 53
  Caption = 'Project Job Schedules'
  ClientHeight = 757
  ClientWidth = 907
  Menu = MainMenu1
  Position = poOwnerFormCenter
  ExplicitWidth = 925
  ExplicitHeight = 818
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 738
    Width = 907
    ExplicitTop = 738
    ExplicitWidth = 907
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 907
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 296
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmProductProjectSchedule.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdJobSchedule
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdJobSchedule
      end
      object ToolButton1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 86
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPreview: TPCTPrintPreview
        Left = 125
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPageSetup: TPCTPageSetup
        Left = 164
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 203
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 211
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdJobSchedule
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdJobSchedule
      end
    end
  end
  object grdJobSchedule: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 907
    Height = 697
    Align = alClient
    TabOrder = 2
    RootLevelOptions.DetailTabsPosition = dtpTop
    object tvJobSchedule: TcxGridDBTableView
      OnDblClick = tvJobScheduleDblClick
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvJobScheduleEditing
      DataController.DataSource = dsJobSchedules
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvJobScheduleProjectName
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvJobScheduleProjectName
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProductProjectSchedule.styOddRow
      OnCustomDrawColumnHeader = tvJobScheduleCustomDrawColumnHeader
      object tvJobScheduleID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvJobScheduleProjectID: TcxGridDBColumn
        Caption = 'Project ID'
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvJobScheduleBuilderID: TcxGridDBColumn
        Caption = 'Builder ID'
        DataBinding.FieldName = 'BuilderID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvJobScheduleJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvJobScheduleProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 175
      end
      object tvJobScheduleJobNum: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvJobSchedulePart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvJobScheduleJobLocation: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 175
      end
      object tvJobScheduleJobName: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 175
      end
      object tvJobScheduleCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Start Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 82
      end
      object tvJobScheduleProjectTasks: TcxGridDBColumn
        Caption = 'Project Tasks'
        DataBinding.FieldName = 'ProjectTasks'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvJobScheduleJobSchedules: TcxGridDBColumn
        Caption = 'Job Tasks'
        DataBinding.FieldName = 'JobSchedules'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
    end
    object tvTasks: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvJobScheduleEditing
      DataController.DataSource = dsJobTasks
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvTasksBuilderName
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvTasksBuilderName
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProductProjectSchedule.styOddRow
      OnCustomDrawColumnHeader = tvJobScheduleCustomDrawColumnHeader
      object tvTasksProjectID: TcxGridDBColumn
        Caption = 'Project ID'
        DataBinding.FieldName = 'ProjectID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvTasksTaskID: TcxGridDBColumn
        Caption = 'Task ID'
        DataBinding.FieldName = 'TaskID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvTasksBuilderID: TcxGridDBColumn
        Caption = 'Builder ID'
        DataBinding.FieldName = 'BuilderID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvTasksProductLineID: TcxGridDBColumn
        Caption = 'Product Line ID'
        DataBinding.FieldName = 'ProductLineID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvTasksJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvTasksBuilderName: TcxGridDBColumn
        Caption = 'Builder Name'
        DataBinding.FieldName = 'BuilderName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvTasksProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvTasksJobNumPart: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNumPart'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 62
      end
      object tvTasksProductLine: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLine'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvTasksProductLineStylesGetContentStyle
        Width = 75
      end
      object tvTasksTaskName: TcxGridDBColumn
        Caption = 'Task Name'
        DataBinding.FieldName = 'TaskName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvTasksTaskReferenceStart: TcxGridDBColumn
        Caption = 'Task Reference Start'
        DataBinding.FieldName = 'TaskReferenceStart'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 142
      end
      object tvTasksCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Start Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTasksTaskStart: TcxGridDBColumn
        Caption = 'Task Start'
        DataBinding.FieldName = 'TaskStart'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0 days'
        HeaderAlignmentHorz = taCenter
      end
      object tvTasksTaskDuration: TcxGridDBColumn
        Caption = 'Task Duration'
        DataBinding.FieldName = 'TaskDuration'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0 days'
        HeaderAlignmentHorz = taCenter
      end
      object tvTasksAdjustment: TcxGridDBColumn
        DataBinding.FieldName = 'Adjustment'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0 days'
      end
      object tvTasksJobScheduleDate: TcxGridDBColumn
        Caption = 'Job Schedule Date'
        DataBinding.FieldName = 'JobScheduleDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object lvJobSchedule: TcxGridLevel
      Caption = 'Jobs'
      GridView = tvJobSchedule
    end
    object lvTasks: TcxGridLevel
      Caption = 'Tasks'
      GridView = tvTasks
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 338
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 375
    Top = 4
  end
  inherited tmrCheckUpdate: TTimer
    Left = 302
    Top = 4
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 411
    Top = 4
  end
  object dsJobSchedules: TDataSource
    DataSet = qryJobSchedules
    Left = 96
    Top = 256
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 96
    Top = 144
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 448
    Top = 4
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdJobSchedule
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
      ReportDocument.CreationDate = 44827.301001238430000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object qryJobSchedules: TFDQuery
    Connection = dmProductProjectSchedule.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'PP.ID'
      #9',PP.BuilderID'
      #9',PP.ProjectName'
      #9',C.Name AS Builder'
      #9',JD.ID AS JobID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.Committed_Delivery_Date'
      
        #9',(SELECT COUNT(*) FROM ProductProjectTasksSchedule WHERE Projec' +
        'tID = PP.ID) AS ProjectTasks'
      
        #9',(SELECT COUNT(*) FROM ProjectJobTaskSchedule WHERE ProjectID =' +
        ' PP.ID AND JobID = JD.ID) AS JobSchedules'
      'FROM ProductProjects PP'
      #9'INNER JOIN Contractor C ON C.ID = PP.BuilderID'
      #9'INNER JOIN PCJobData JD ON JD.ContractorID = PP.BuilderID')
    Left = 96
    Top = 208
  end
  object MainMenu1: TMainMenu
    Left = 448
    Top = 360
    object Modules1: TMenuItem
      Caption = 'Modules'
      object Projects1: TMenuItem
        Caption = 'Projects'
        OnClick = Projects1Click
      end
      object asks1: TMenuItem
        Caption = 'Tasks'
        OnClick = asks1Click
      end
    end
  end
  object qryJobTasks: TFDQuery
    Connection = dmProductProjectSchedule.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'JTS.ProjectID'
      #9',JTS.TaskID'
      #9',PP.BuilderID'
      #9',C.Name AS BuilderName'
      #9',PP.ProjectName'
      #9',PPT.ProductLineID'
      #9',PPT.TaskName'
      #9',PPT.TaskReferenceStart'
      #9',PTS.TaskStart'
      #9',PTS.TaskDuration'
      #9',JTS.Adjustment'
      #9',PL.ProductLine'
      
        #9',CASE WHEN LEN(Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10)) EL' +
        'SE CAST(JD.JobNum AS VARCHAR(10)) + '#39'-'#39'+JD.Part END AS JobNumPar' +
        't'
      #9',JD.Committed_Delivery_Date'
      #9',JD.ID AS JobID'
      #9',(SELECT TOP 1 CalendarDays'
      #9'  FROM Calendar'
      #9'  WHERE WorkorderDays = '#39'Workday'#39' '
      
        #9#9'AND CalendarDays >= DATEADD(dd, PTS.TaskStart+ISNULL(JTS.Adjus' +
        'tment,0), JD.Committed_Delivery_Date)) AS JobScheduleDate'
      'FROM ProjectJobTaskSchedule JTS'
      #9'INNER JOIN ProductProjects PP ON PP.ID = JTS.ProjectID'
      #9'INNER JOIN ProductProjectTasks PPT ON PPT.ID = JTS.TaskID'
      
        #9'INNER JOIN ProductProjectTasksSchedule PTS ON PTS.ProjectID = J' +
        'TS.ProjectID AND PTS.TaskID = JTS.TaskID'
      #9'INNER JOIN ProductLine PL ON PL.ID = PPT.ProductLineID'
      
        #9'INNER JOIN (SELECT ID, JobNum, Part, Committed_Delivery_Date FR' +
        'OM PCJobData) JD ON JD.ID = JTS.JobID'
      #9'INNER JOIN Contractor C ON C.ID = PP.BuilderID')
    Left = 264
    Top = 200
  end
  object dsJobTasks: TDataSource
    DataSet = qryJobTasks
    Left = 264
    Top = 256
  end
end
