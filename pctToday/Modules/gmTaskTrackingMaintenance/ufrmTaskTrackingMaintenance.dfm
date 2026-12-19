inherited frmTaskTrackingMaintenance: TfrmTaskTrackingMaintenance
  Left = 2104
  Top = 53
  Caption = 'Task Maintenance'
  ClientHeight = 799
  ClientWidth = 1054
  Position = poOwnerFormCenter
  ExplicitWidth = 1068
  ExplicitHeight = 839
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 780
    Width = 1054
    ExplicitTop = 779
    ExplicitWidth = 1050
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 1054
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 1050
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 488
      Height = 38
      Align = alNone
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmTaskTrackingMaintenance.ButtonImageList
      ParentColor = False
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnRefreshGrid: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid Data'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdTasks
      end
      object btnResetGrid: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdTasks
      end
      object PCTPrint1: TPCTPrint
        Left = 86
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton4: TToolButton
        Left = 125
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 133
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 172
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton5: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 219
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdTasks
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdTasks
      end
      object ToolButton2: TToolButton
        Left = 297
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 9
        Style = tbsSeparator
      end
      object btnExport: TToolButton
        Left = 305
        Top = 0
        Hint = 'Export to Excel'
        Caption = 'Export'
        ImageIndex = 20
        ParentShowHint = False
        ShowHint = True
        OnClick = btnExportClick
      end
      object ToolButton3: TToolButton
        Left = 344
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnDepartments: TToolButton
        Left = 352
        Top = 0
        Hint = 'Departments'
        Caption = 'Departments'
        ImageIndex = 19
        ParentShowHint = False
        ShowHint = True
        OnClick = btnDepartmentsClick
      end
      object ToolButton6: TToolButton
        Left = 391
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 20
        Style = tbsSeparator
      end
      object btnNewTask: TToolButton
        Left = 399
        Top = 0
        Caption = 'New Task'
        ImageIndex = 18
        OnClick = btnNewTaskClick
      end
    end
  end
  object grdTasks: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 1054
    Height = 739
    Align = alClient
    TabOrder = 2
    ExplicitWidth = 1050
    ExplicitHeight = 738
    object tvTasks: TcxGridDBTableView
      OnDblClick = tvTasksDblClick
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvTasksEditing
      DataController.DataSource = dsTasks
      DataController.KeyFieldNames = 'TaskID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvTasksName
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvTasksUsedCount
        end
        item
          Format = ',0.00'
          Kind = skSum
          Position = spFooter
          Column = tvTasksTotalTimeOnTask
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvTasksName
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvTasksUsedCount
        end
        item
          Format = ',0.00'
          Kind = skSum
          Column = tvTasksTotalTimeOnTask
        end>
      DataController.Summary.SummaryGroups = <>
      DateTimeHandling.IgnoreTimeForFiltering = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmTaskTrackingMaintenance.styOddRow
      OnCustomDrawColumnHeader = tvTasksCustomDrawColumnHeader
      object tvTasksDepartmentID: TcxGridDBColumn
        Caption = 'Dept ID'
        DataBinding.FieldName = 'DepartmentID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvTasksDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 100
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
      end
      object tvTasksTaskNum: TcxGridDBColumn
        Caption = 'Task#'
        DataBinding.FieldName = 'TaskNum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvTasksName: TcxGridDBColumn
        DataBinding.FieldName = 'Name'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 200
      end
      object tvTasksDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvTasksPriority: TcxGridDBColumn
        DataBinding.FieldName = 'Priority'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvTasksAvg_TimeOnTask: TcxGridDBColumn
        Caption = 'Avg Time On Task'
        DataBinding.FieldName = 'Avg_TimeOnTask'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
      end
      object tvTasksTaskActive: TcxGridDBColumn
        Caption = 'Task Active'
        DataBinding.FieldName = 'TaskActive'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = True
          end
          item
            Description = 'No'
            Value = False
          end
          item
          end>
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvTasksDocumentLink: TcxGridDBColumn
        Caption = 'PDF Document Link'
        DataBinding.FieldName = 'DocumentLink'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        OnGetDataText = tvTasksDocumentLinkGetDataText
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvTasksRateID: TcxGridDBColumn
        Caption = 'Rate ID'
        DataBinding.FieldName = 'RateID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvTasksTaskRate: TcxGridDBColumn
        Caption = 'Task Rate'
        DataBinding.FieldName = 'TaskRate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
      end
      object tvTasksLoggedIn: TcxGridDBColumn
        Caption = 'Rate Logged In'
        DataBinding.FieldName = 'LoggedIn'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvTasksLoggedInBy: TcxGridDBColumn
        Caption = 'Rate Logged In By'
        DataBinding.FieldName = 'LoggedInBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTasksUsedCount: TcxGridDBColumn
        Caption = 'Task Used Count'
        DataBinding.FieldName = 'UsedCount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvTasksTotalTimeOnTask: TcxGridDBColumn
        Caption = 'Total Time On Task'
        DataBinding.FieldName = 'TotalTimeOnTask'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
      end
    end
    object lvTasks: TcxGridLevel
      GridView = tvTasks
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 156
    Top = 136
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 192
    Top = 136
  end
  inherited tmrCheckUpdate: TTimer
    Left = 120
    Top = 136
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 84
    Top = 136
  end
  object qryTasks: TADODataSet
    Connection = dmTaskTrackingMaintenance.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'D.ID AS DepartmentID'#13#10#9',D.Department '#13#10#9',T.TaskID'#13#10#9',T' +
      '.TaskNum'#13#10#9',T.Name'#13#10#9',T.Description'#13#10#9',T.Priority'#13#10#9',T.Avg_TimeO' +
      'nTask'#13#10#9',T.TaskActive'#13#10#9',T.DocumentLink'#13#10#9',R.RateID'#13#10#9',R.TaskRat' +
      'e'#13#10#9',R.LoggedIn'#13#10#9',R.LoggedInBy'#13#10#9',(SELECT COUNT(*) FROM DesEngS' +
      'chedule S WHERE S.DepartmentID = D.ID AND S.TaskID = T.TaskID) A' +
      'S UsedCount'#13#10#9',(SELECT SUM(TotalTimeOnTask) FROM DesEngSchedule ' +
      'WHERE TaskID = T.TaskID) AS TotalTimeOnTask'#13#10'FROM DesEngTasks T'#13 +
      #10#9'LEFT OUTER JOIN DesEngDepartments D ON D.ID = T.DepartmentID'#13#10 +
      #9'LEFT OUTER JOIN ('#13#10#9#9'SELECT '#13#10#9#9#9' ID AS RateID'#13#10#9#9#9',TaskNameID'#13 +
      #10#9#9#9',TaskRate'#13#10#9#9#9',LoggedIn'#13#10#9#9#9',LoggedInBy'#13#10#9#9'FROM dbo.DesEngTa' +
      'skRates AS CLG'#13#10#9#9'WHERE ('#13#10#9#9#9#9'ID IN ('#13#10#9#9#9#9#9'SELECT MAX(ID) AS M' +
      'axID'#13#10#9#9#9#9#9'FROM dbo.DesEngTaskRates AS CL2'#13#10#9#9#9#9#9'WHERE (CLG.Task' +
      'NameID = TaskNameID)'#13#10#9#9#9#9#9'GROUP BY TaskNameID'#13#10#9#9#9#9#9')'#13#10#9#9#9#9')'#13#10#9 +
      #9') AS R ON R.TaskNameID = T.TaskID'#13#10
    Parameters = <>
    Left = 496
    Top = 184
  end
  object dsTasks: TDataSource
    DataSet = qryTasks
    Left = 528
    Top = 184
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 228
    Top = 136
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdTasks
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Tasks')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45112.630166562500000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Left = 264
    Top = 136
  end
end
