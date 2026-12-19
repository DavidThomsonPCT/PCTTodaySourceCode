inherited frmEmployeeTraining: TfrmEmployeeTraining
  Left = 2097
  Top = 25
  Caption = 'Employee Task Hours Report'
  ClientHeight = 1003
  ClientWidth = 1324
  StyleElements = [seFont, seClient, seBorder]
  ExplicitLeft = -231
  ExplicitTop = -185
  ExplicitWidth = 1342
  ExplicitHeight = 1044
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 984
    Width = 1324
    ExplicitTop = 984
    ExplicitWidth = 1324
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1324
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmEmployeeTraining.imgList
    TabOrder = 1
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object btnRefresh: TToolButton
      Left = 8
      Top = 0
      Caption = 'btnRefresh'
      ImageIndex = 1
      OnClick = btnRefreshClick
    end
    object btnReset: TToolButton
      Left = 47
      Top = 0
      Caption = 'btnReset'
      ImageIndex = 0
      OnClick = btnResetClick
    end
    object ToolButton4: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 1
      Style = tbsSeparator
    end
    object PCTPrint1: TPCTPrint
      Left = 94
      Top = 0
      Hint = 'Print'
      Caption = 'PCTPrint1'
      ImageIndex = 3
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPrintPreview1: TPCTPrintPreview
      Left = 133
      Top = 0
      Hint = 'Print Preview'
      Caption = 'PCTPrintPreview1'
      ImageIndex = 4
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPageSetup1: TPCTPageSetup
      Left = 172
      Top = 0
      Hint = 'Page Setup'
      Caption = 'PCTPageSetup1'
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
      ImageIndex = 0
      Style = tbsSeparator
    end
    object PCTCollapseAll1: TPCTCollapseAll
      Left = 219
      Top = 0
      Hint = 'Collapse All Groups'
      Caption = 'PCTCollapseAll1'
      ImageIndex = 7
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid1
    end
    object PCTExpandAll1: TPCTExpandAll
      Left = 258
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'PCTExpandAll1'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid1
    end
    object ToolButton6: TToolButton
      Left = 297
      Top = 0
      Width = 8
      Caption = 'ToolButton6'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object btnExport: TToolButton
      Left = 305
      Top = 0
      Caption = 'btnExport'
      ImageIndex = 15
      OnClick = btnExportClick
    end
    object btnDateRange: TToolButton
      Left = 344
      Top = 0
      Caption = 'btnDateRange'
      ImageIndex = 10
      OnClick = btnDateRangeClick
    end
    object ToolButton9: TToolButton
      Left = 383
      Top = 0
      Width = 8
      Caption = 'ToolButton9'
      ImageIndex = 2
      Style = tbsSeparator
    end
    object lblDateRange: TcxLabel
      Left = 391
      Top = 10
      Caption = 'Start Date: 1/1/2007 '
      ParentColor = False
      Style.Color = clBtnFace
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      TabOrder = 0
    end
    object ToolButton2: TToolButton
      Left = 499
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 3
      Style = tbsSeparator
    end
    object btnSafety: TToolButton
      Left = 507
      Top = 0
      Hint = 'Safety'
      Caption = 'Safety'
      ImageIndex = 16
      OnClick = btnSafetyClick
    end
  end
  object cxTabControl1: TcxTabControl [2]
    Left = 0
    Top = 39
    Width = 1324
    Height = 24
    Align = alTop
    TabOrder = 2
    Properties.CustomButtons.Buttons = <>
    Properties.TabIndex = 7
    Properties.Tabs.Strings = (
      'Actual Tracked Hours'
      'Current Week'
      'Last Week'
      'Date Range - By Week'
      'Date Range - By Month'
      'Date Range - By Quarter'
      'Date Range - By Year'
      'Exceptions')
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.SkinName = ''
    OnChange = cxTabControl1Change
    ClientRectBottom = 24
    ClientRectRight = 1324
    ClientRectTop = 24
  end
  object cxGrid1: TcxGrid [3]
    Left = 0
    Top = 63
    Width = 1324
    Height = 921
    Align = alClient
    TabOrder = 3
    LookAndFeel.ScrollbarMode = sbmDefault
    object gvMfgTaskHours: TcxGridDBTableView
      OnKeyDown = gvTrainingEngKeyDown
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
      OnEditing = gvMfgTaskHoursEditing
      OnEditKeyDown = gvMfgTaskHoursEditKeyDown
      DataController.DataSource = dmEmployeeTraining.dsTaskHours
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvMfgTaskHoursTrainee
        end
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvMfgTaskHoursTaskName
        end
        item
          Format = '0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvMfgTaskHoursHours
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = gvMfgTaskHoursTrainee
        end
        item
          Format = ',0'
          Kind = skCount
          Column = gvMfgTaskHoursTaskName
        end
        item
          Format = '0.00 Hrs'
          Kind = skSum
          Column = gvMfgTaskHoursHours
        end>
      DataController.Summary.SummaryGroups = <>
      DataController.OnCompare = gvMfgTaskHoursDataControllerCompare
      DateTimeHandling.IgnoreTimeForFiltering = True
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderHeight = 30
      OptionsView.Indicator = True
      Styles.ContentOdd = dmEmployeeTraining.styOddRow
      OnCustomDrawColumnHeader = gvMfgTaskHoursCustomDrawColumnHeader
      OnCustomDrawGroupCell = gvMfgTaskHoursCustomDrawGroupCell
      object gvMfgTaskHoursEmpDept: TcxGridDBColumn
        Caption = 'Employee Department'
        DataBinding.FieldName = 'EmpDepartment'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvMfgTaskHoursTrainee: TcxGridDBColumn
        Caption = 'Employee Name'
        DataBinding.FieldName = 'Trainee'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        Width = 180
      end
      object gvMfgTaskHoursTaskDept: TcxGridDBColumn
        Caption = 'Task Department'
        DataBinding.FieldName = 'TaskDepartment'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object gvMfgTaskHoursTaskName: TcxGridDBColumn
        Caption = 'Task Name'
        DataBinding.FieldName = 'TaskName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        OnGetDataText = gvMfgTaskHoursTaskNameGetDataText
        GroupIndex = 2
        HeaderAlignmentHorz = taCenter
        Width = 180
      end
      object gvMfgTaskHoursHours: TcxGridDBColumn
        Caption = 'Task Hours'
        DataBinding.FieldName = 'Hours'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvMfgTaskHoursHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvMfgTaskHoursDate: TcxGridDBColumn
        Caption = 'Task Date'
        DataBinding.FieldName = 'TrainingDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object gvExceptions: TcxGridDBTableView
      OnDblClick = gvExceptionsDblClick
      OnKeyDown = gvTrainingEngKeyDown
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
      OnEditing = gvMfgTaskHoursEditing
      OnEditKeyDown = gvMfgTaskHoursEditKeyDown
      DataController.DataSource = dmEmployeeTraining.dsExceptions
      DataController.KeyFieldNames = 'Trainee'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = gvExceptionsTrainee
        end
        item
          Format = '0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvExceptionsTotalHours
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          Column = gvExceptionsTrainee
        end
        item
          Format = '0.00 Hrs'
          Kind = skSum
          Column = gvExceptionsTotalHours
        end>
      DataController.Summary.SummaryGroups = <>
      DateTimeHandling.IgnoreTimeForFiltering = True
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderHeight = 30
      OptionsView.Indicator = True
      Styles.ContentOdd = dmEmployeeTraining.styOddRow
      OnCustomDrawColumnHeader = gvMfgTaskHoursCustomDrawColumnHeader
      OnCustomDrawGroupCell = gvMfgTaskHoursCustomDrawGroupCell
      object gvExceptionsID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object gvExceptionsEmpDepartment: TcxGridDBColumn
        Caption = 'Employee Department'
        DataBinding.FieldName = 'EmpDepartment'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvExceptionsTrainee: TcxGridDBColumn
        Caption = 'Employee Name'
        DataBinding.FieldName = 'Trainee'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvExceptionsPosition: TcxGridDBColumn
        DataBinding.FieldName = 'Position'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvExceptionsTrainingDate: TcxGridDBColumn
        Caption = 'Training Date'
        DataBinding.FieldName = 'TrainingDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object gvExceptionsTotalHours: TcxGridDBColumn
        Caption = 'Total Hours'
        DataBinding.FieldName = 'TotalHours'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = gvExceptions
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 274
    Top = 225
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 382
    Top = 225
  end
  inherited tmrCheckUpdate: TTimer
    Left = 167
    Top = 225
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 92
    Top = 296
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <>
    Left = 169
    Top = 148
  end
  object JvCreateProcess: TJvCreateProcess
    WaitForTerminate = False
    Left = 64
    Top = 148
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 60
    Top = 225
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 274
    Top = 148
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = cxGrid1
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
        '[Date & Time Printed]'
        '')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Employee Follow-up Log')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45580.577119444450000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 360
    Top = 392
  end
end
