object frmTimeTasks: TfrmTimeTasks
  Left = 0
  Top = 0
  Caption = 'Tasks'
  ClientHeight = 809
  ClientWidth = 1377
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Menu = MainMenu1
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object PCTRefreshButton1: TPCTRefreshButton
    Left = 24
    Top = 8
    Hint = 'Refresh Grid'
    Caption = 'PCTRefreshButton1'
    ParentShowHint = False
    ShowHint = True
  end
  object pnlTimes: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1377
    Height = 768
    Align = alClient
    Buttons = []
    Caption = 'Tasks'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitWidth = 1317
    object grdTasks: TcxGrid
      Left = 1
      Top = 24
      Width = 1369
      Height = 737
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 1309
      object tvTasks: TcxGridDBTableView
        OnDblClick = tvTasksDblClick
        OnEditing = tvTasksEditing
        DataController.DataSource = dsTasks
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvTasksDescription
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvTasksDescription
          end>
        Filtering.ColumnFilteredItemsList = True
        NewItemRow.InfoText = 'Click here to add a new Time'
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmTimeTracking.styOdd
        OnCustomDrawColumnHeader = tvTasksCustomDrawColumnHeader
        object tvTasksID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvTasksDepartmentID: TcxGridDBColumn
          Caption = 'Department'
          DataBinding.FieldName = 'DepartmentID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsDepartments
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvTasksTaskCategoryID: TcxGridDBColumn
          Caption = 'Category'
          DataBinding.FieldName = 'TaskCategoryID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsCategories
          HeaderAlignmentHorz = taCenter
          Width = 183
        end
        object tvTasksDescription: TcxGridDBColumn
          Caption = 'Task'
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvTasksStatus: TcxGridDBColumn
          DataBinding.FieldName = 'Status'
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'Active'
            'Inactive')
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvTasksComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 350
        end
        object tvTasksLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvTasksLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvTasksProcessImprovementClosedDate: TcxGridDBColumn
          Caption = 'Process Improvement Closed Date'
          DataBinding.FieldName = 'ProcessImprovementClosedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvTasksProcessImprovementClosedBy: TcxGridDBColumn
          Caption = 'Process Improvement Closed By'
          DataBinding.FieldName = 'ProcessImprovementClosedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 65
        end
        object tvTasksTimeTrackingClosedDate: TcxGridDBColumn
          Caption = 'Time Tracking Closed Date'
          DataBinding.FieldName = 'TimeTrackingClosedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvTasksTimeTrackingClosedBy: TcxGridDBColumn
          Caption = 'Time Tracking Closed By'
          DataBinding.FieldName = 'TimeTrackingClosedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 65
        end
      end
      object lvTasks: TcxGridLevel
        GridView = tvTasks
      end
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1377
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 1317
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 440
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmTaskSchedule.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdTasks
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdTasks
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
      object btnCollapseAll: TPCTCollapseAll
        Left = 211
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdTasks
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdTasks
      end
      object ToolButton4: TToolButton
        Left = 289
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 6
        Style = tbsSeparator
      end
      object btnExport: TToolButton
        Left = 297
        Top = 0
        Hint = 'Export Grid to Excel'
        Caption = 'Export to Excel'
        ImageIndex = 12
        ParentShowHint = False
        ShowHint = True
        OnClick = btnExportClick
      end
      object ToolButton2: TToolButton
        Left = 336
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 13
        Style = tbsSeparator
      end
      object btnNewTask: TToolButton
        Left = 344
        Top = 0
        Hint = 'New Task'
        Caption = 'New Task'
        ImageIndex = 2
        OnClick = btnNewTaskClick
      end
    end
  end
  object qryTasks: TFDQuery
    Connection = dmTimeTracking.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM TimeTasks')
    Left = 48
    Top = 120
  end
  object dsTasks: TDataSource
    DataSet = qryTasks
    Left = 48
    Top = 176
  end
  object qryDepartments: TFDQuery
    Connection = dmTimeTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM TimeDepartments')
    Left = 168
    Top = 146
  end
  object dsDepartments: TDataSource
    DataSet = qryDepartments
    Left = 168
    Top = 218
  end
  object MainMenu1: TMainMenu
    Left = 80
    Top = 306
    object Modules1: TMenuItem
      Caption = 'Modules'
      object askCategories1: TMenuItem
        Caption = 'Task Categories'
        OnClick = askCategories1Click
      end
    end
  end
  object qryCategories: TFDQuery
    Connection = dmTimeTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM TimeTaskCategories'
      'ORDER BY Description')
    Left = 256
    Top = 146
  end
  object dsCategories: TDataSource
    DataSet = qryCategories
    Left = 256
    Top = 218
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 584
    Top = 4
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
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Tasks')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45443.320124375000000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Left = 344
    Top = 192
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdTasks
    PopupMenus = <>
    Left = 320
    Top = 313
  end
end
