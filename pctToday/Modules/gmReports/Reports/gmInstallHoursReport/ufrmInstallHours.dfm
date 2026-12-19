inherited frmInstallHours: TfrmInstallHours
  Left = 2175
  Top = 23
  Caption = 'Outside Services Task Hours Report'
  ClientHeight = 698
  ClientWidth = 1513
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 679
    Width = 1513
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1513
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmInstallHours.imgList
    TabOrder = 1
    ExplicitWidth = 658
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
  end
  object cxTabControl1: TcxTabControl [2]
    Left = 0
    Top = 39
    Width = 1513
    Height = 24
    Align = alTop
    TabOrder = 2
    Properties.CustomButtons.Buttons = <>
    Properties.TabIndex = 0
    Properties.Tabs.Strings = (
      'Current Week'
      'Last Week'
      'Date Range - By Week'
      'Date Range - By Month'
      'Date Range - By Quarter'
      'Date Range - By Year')
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.SkinName = ''
    OnChange = cxTabControl1Change
    ExplicitWidth = 658
    ClientRectBottom = 24
    ClientRectLeft = 4
    ClientRectRight = 1509
    ClientRectTop = 24
  end
  object cxGrid1: TcxGrid [3]
    Left = 0
    Top = 63
    Width = 1513
    Height = 616
    Align = alClient
    TabOrder = 3
    ExplicitWidth = 658
    ExplicitHeight = 276
    object gvInstallHours: TcxGridDBTableView
      OnDblClick = gvInstallHoursDblClick
      OnKeyDown = gvTrainingEngKeyDown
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
      OnEditing = gvInstallHoursEditing
      OnEditKeyDown = gvInstallHoursEditKeyDown
      DataController.DataSource = dmInstallHours.dsTaskHours
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvInstallHoursTrainee
        end
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvInstallHoursTaskName
        end
        item
          Format = '0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvInstallHoursHours
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = gvInstallHoursTrainee
        end
        item
          Format = ',0'
          Kind = skCount
          Column = gvInstallHoursTaskName
        end
        item
          Format = '0.00 Hrs'
          Kind = skSum
          Column = gvInstallHoursHours
        end>
      DataController.OnCompare = gvMfgTaskHoursDataControllerCompare
      DateTimeHandling.IgnoreTimeForFiltering = True
      Filtering.ColumnFilteredItemsList = True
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
      Styles.ContentOdd = dmInstallHours.styOddRow
      OnCustomDrawColumnHeader = gvInstallHoursCustomDrawColumnHeader
      OnCustomDrawGroupCell = gvInstallHoursCustomDrawGroupCell
      object gvInstallHoursID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvInstallHoursJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvInstallHoursJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvInstallHoursPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object gvInstallHoursContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 130
      end
      object gvInstallHoursOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvInstallHoursJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvInstallHoursJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvInstallHoursLF_Size_Final: TcxGridDBColumn
        Caption = 'LF Size Final'
        DataBinding.FieldName = 'LF_Size_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object gvInstallHoursTrainee: TcxGridDBColumn
        Caption = 'Employee Name'
        DataBinding.FieldName = 'EmployeeName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        Width = 180
      end
      object gvInstallHoursTaskDept: TcxGridDBColumn
        Caption = 'Task Department'
        DataBinding.FieldName = 'TaskDepartment'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object gvInstallHoursTaskName: TcxGridDBColumn
        Caption = 'Task Name'
        DataBinding.FieldName = 'TaskName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 2
        HeaderAlignmentHorz = taCenter
        Width = 180
      end
      object gvInstallHoursHours: TcxGridDBColumn
        Caption = 'Task Hours'
        DataBinding.FieldName = 'Hours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvInstallHoursHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvInstallHoursDate: TcxGridDBColumn
        Caption = 'Task Date'
        DataBinding.FieldName = 'TrainingDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvInstallHoursConstruction_Type: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvInstallHoursMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvInstallHoursSite_Ready_Date: TcxGridDBColumn
        Caption = 'Site Ready Date'
        DataBinding.FieldName = 'Site_Ready_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvInstallHoursCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvInstallHoursPlanned_Install_Date: TcxGridDBColumn
        Caption = 'Planned Install Date'
        DataBinding.FieldName = 'Planned_Install_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvInstallHoursLFPerHour: TcxGridDBColumn
        Caption = 'LF Per Hour'
        DataBinding.FieldName = 'LFPerHour'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
    end
    object gvExceptions: TcxGridDBTableView
      OnKeyDown = gvTrainingEngKeyDown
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
      OnEditing = gvInstallHoursEditing
      OnEditKeyDown = gvInstallHoursEditKeyDown
      DataController.DataSource = dmInstallHours.dsExceptions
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
      Styles.ContentOdd = dmInstallHours.styOddRow
      OnCustomDrawColumnHeader = gvInstallHoursCustomDrawColumnHeader
      OnCustomDrawGroupCell = gvInstallHoursCustomDrawGroupCell
      object gvExceptionsID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
      end
      object gvExceptionsEmpDepartment: TcxGridDBColumn
        Caption = 'Employee Department'
        DataBinding.FieldName = 'EmpDepartment'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvExceptionsTrainee: TcxGridDBColumn
        Caption = 'Employee Name'
        DataBinding.FieldName = 'Trainee'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvExceptionsPosition: TcxGridDBColumn
        DataBinding.FieldName = 'Position'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvExceptionsTrainingDate: TcxGridDBColumn
        Caption = 'Training Date'
        DataBinding.FieldName = 'TrainingDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object gvExceptionsTotalHours: TcxGridDBColumn
        Caption = 'Total Hours'
        DataBinding.FieldName = 'TotalHours'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = gvInstallHours
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 1110
    Top = 14
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 1142
    Top = 14
  end
  inherited tmrCheckUpdate: TTimer
    Left = 1078
    Top = 14
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <>
    Left = 842
    Top = 4
  end
  object JvCreateProcess: TJvCreateProcess
    WaitForTerminate = False
    Left = 776
    Top = 4
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 1044
    Top = 1
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 896
    Top = 5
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
      ReportDocument.CreationDate = 45187.357478981480000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
end
