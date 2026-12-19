inherited frmTaskReport: TfrmTaskReport
  Left = 2164
  Top = 30
  Caption = 'Sales Task Report'
  ClientHeight = 975
  ClientWidth = 1392
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1410
  ExplicitHeight = 1016
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 956
    Width = 1392
    ExplicitTop = 956
    ExplicitWidth = 1392
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1392
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Color = clBtnFace
    Images = dmTaskReport.imgLstButtonGlyphs
    ParentColor = False
    TabOrder = 1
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
      GridLink = cxGrid
    end
    object PCTResetGrid1: TPCTResetGrid
      Left = 49
      Top = 0
      Hint = 'Reset Grid to Default View'
      Caption = 'PCTResetGrid1'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid
    end
    object ToolButton4: TToolButton
      Left = 90
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 1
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
    object ToolButton9: TToolButton
      Left = 221
      Top = 0
      Width = 8
      Caption = 'ToolButton9'
      ImageIndex = 5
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
      GridLink = cxGrid
    end
    object PCTExpandAll1: TPCTExpandAll
      Left = 270
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'PCTExpandAll1'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid
    end
    object ToolButton2: TToolButton
      Left = 311
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 9
      Style = tbsSeparator
    end
    object btnDateRange: TToolButton
      Left = 319
      Top = 0
      Caption = 'btnDateRange'
      ImageIndex = 13
      OnClick = btnDateRangeClick
    end
    object ToolButton6: TToolButton
      Left = 360
      Top = 0
      Width = 8
      Caption = 'ToolButton6'
      ImageIndex = 11
      Style = tbsSeparator
    end
    object lblDateRange: TcxLabel
      Left = 368
      Top = 0
      AutoSize = False
      Caption = 'Start Date: 1/1/2007 '
      ParentColor = False
      Style.Color = clBtnFace
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      TabOrder = 0
      Height = 39
      Width = 117
    end
    object ToolButton5: TToolButton
      Left = 485
      Top = 0
      Width = 8
      Caption = 'ToolButton5'
      ImageIndex = 10
      Style = tbsSeparator
    end
  end
  object cxGrid: TcxGrid [2]
    Left = 0
    Top = 63
    Width = 1392
    Height = 893
    Align = alClient
    TabOrder = 2
    LookAndFeel.ScrollbarMode = sbmClassic
    object gvTaskReport: TcxGridDBTableView
      Tag = 1
      DataController.DataSource = dmTaskReport.dsReport
      DataController.KeyFieldNames = 'ScheduleID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvTaskReportJobNum
        end
        item
          Kind = skSum
          Position = spFooter
          Column = gvTaskReportTotalTimeOnTask
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = gvTaskReportJobNum
        end
        item
          Kind = skSum
          Column = gvTaskReportTotalTimeOnTask
        end>
      DataController.Summary.Options = [soNullIgnore]
      DataController.OnCompare = gvDeliveryScorecardDataControllerCompare
      DateTimeHandling.IgnoreTimeForFiltering = True
      DateTimeHandling.UseLongDateFormat = False
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = styOddRow
      OnCustomDrawColumnHeader = gvTaskReportCustomDrawColumnHeader
      OnCustomDrawGroupCell = gvTaskReportCustomDrawGroupCell
      object gvTaskReportScheduleID: TcxGridDBColumn
        Caption = 'Schedule ID'
        DataBinding.FieldName = 'ScheduleID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvTaskReportTaskID: TcxGridDBColumn
        Caption = 'Task ID'
        DataBinding.FieldName = 'TaskID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvTaskReportJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvTaskReportJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvTaskReportPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object gvTaskReportContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvTaskReportJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvTaskReportJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvTaskReportSales_Initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvTaskReportDepartment: TcxGridDBColumn
        Caption = 'Department Tasks'
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvTaskReportTaskName: TcxGridDBColumn
        Caption = 'Task'
        DataBinding.FieldName = 'TaskName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 175
      end
      object gvTaskReportSchedulePriority: TcxGridDBColumn
        Caption = 'Schedule Priority'
        DataBinding.FieldName = 'SchedulePriority'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvTaskReportTaskPriority: TcxGridDBColumn
        Caption = 'Task Priority'
        DataBinding.FieldName = 'TaskPriority'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvTaskReportRequest_By: TcxGridDBColumn
        Caption = 'Request By'
        DataBinding.FieldName = 'Request_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvTaskReportAssigned_Eng: TcxGridDBColumn
        Caption = 'Assigned Eng'
        DataBinding.FieldName = 'Assigned_Eng'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvTaskReportRequest_Date: TcxGridDBColumn
        Caption = 'Request Date'
        DataBinding.FieldName = 'Request_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvTaskReportNeeded_Date: TcxGridDBColumn
        Caption = 'Needed Date'
        DataBinding.FieldName = 'Needed_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvTaskReportEst_TimeOnTask: TcxGridDBColumn
        Caption = 'Est. Time On Task'
        DataBinding.FieldName = 'Est_TimeOnTask'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvTaskReportTotalTimeOnTask: TcxGridDBColumn
        Caption = 'Total Hours On Task'
        DataBinding.FieldName = 'TotalTimeOnTask'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvTaskReportRequest_Comments: TcxGridDBColumn
        Caption = 'Task Comments'
        DataBinding.FieldName = 'Request_Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvTaskReportEst_Start_Date: TcxGridDBColumn
        Caption = 'Est Start Date'
        DataBinding.FieldName = 'Est_Start_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvTaskReportEst_Complete_Date: TcxGridDBColumn
        Caption = 'Est Complete Date'
        DataBinding.FieldName = 'Est_Complete_Date'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvTaskReportActual_Start_Date: TcxGridDBColumn
        Caption = 'Actual Start Date'
        DataBinding.FieldName = 'Actual_Start_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvTaskReportActual_Complete_Date: TcxGridDBColumn
        Caption = 'Actual Complete Date'
        DataBinding.FieldName = 'Actual_Complete_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvTaskReportLF_Size_Final: TcxGridDBColumn
        Caption = 'Final LF'
        DataBinding.FieldName = 'LF_Size_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvTaskReportTask_Cancelled_Date: TcxGridDBColumn
        Caption = 'Task Cancelled Date'
        DataBinding.FieldName = 'Task_Cancelled_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvTaskReportEng_Comments: TcxGridDBColumn
        Caption = 'Engineering Comments'
        DataBinding.FieldName = 'Eng_Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvTaskReportDelete_Task_Date: TcxGridDBColumn
        Caption = 'Delete Task Date'
        DataBinding.FieldName = 'Delete_Task_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvTaskReportTask_Complete_Date: TcxGridDBColumn
        Caption = 'Task Complete Date'
        DataBinding.FieldName = 'Task_Complete_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvTaskReportCancelReason: TcxGridDBColumn
        Caption = 'Cancel Reason'
        DataBinding.FieldName = 'CancelReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvTaskReportCloseReason: TcxGridDBColumn
        Caption = 'Close Reason'
        DataBinding.FieldName = 'CloseReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvTaskReportRework_Hours: TcxGridDBColumn
        Caption = 'Rework Hours'
        DataBinding.FieldName = 'Rework_Hours'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvTaskReportRework_Comments: TcxGridDBColumn
        Caption = 'Rework Comments'
        DataBinding.FieldName = 'Rework_Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvTaskReportGroupName: TcxGridDBColumn
        Caption = 'Logged In By (Department)'
        DataBinding.FieldName = 'GroupName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvTaskReportJobStage: TcxGridDBColumn
        Caption = 'Job Stage'
        DataBinding.FieldName = 'JobStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
    end
    object Level1: TcxGridLevel
      GridView = gvTaskReport
    end
  end
  object cxTabControl1: TcxTabControl [3]
    Left = 0
    Top = 39
    Width = 1392
    Height = 24
    Align = alTop
    TabOrder = 3
    Properties.CustomButtons.Buttons = <>
    Properties.TabIndex = 0
    Properties.Tabs.Strings = (
      'Current Week'
      'Last Week'
      'Date Range - By Week'
      'Date Range - By Month'
      'Date Range - By Quarter'
      'Date Range - By Year')
    OnChange = cxTabControl1Change
    ClientRectBottom = 24
    ClientRectRight = 1392
    ClientRectTop = 24
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 968
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 1000
    Top = 4
  end
  inherited tmrCheckUpdate: TTimer
    Left = 936
    Top = 4
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 764
    Top = 9
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = cxGrid
      DateFormat = 1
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
        'Task Report')
      PrinterPage.PageHeader.Font.Charset = DEFAULT_CHARSET
      PrinterPage.PageHeader.Font.Color = clBlack
      PrinterPage.PageHeader.Font.Height = -13
      PrinterPage.PageHeader.Font.Name = 'Tahoma'
      PrinterPage.PageHeader.Font.Style = [fsBold]
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.Caption = 'Bid Report'
      ReportDocument.CreationDate = 43473.459565520830000000
      ReportTitle.Font.Charset = ANSI_CHARSET
      ReportTitle.Font.Color = clBlack
      ReportTitle.Font.Height = -19
      ReportTitle.Font.Name = 'Tahoma'
      ReportTitle.Font.Style = [fsBold]
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxGrid
    PopupMenus = <>
    Left = 706
    Top = 8
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 820
    Top = 10
    PixelsPerInch = 96
    object styOddRow: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
    object cxStyle1: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'Tahoma'
      Font.Style = []
    end
  end
end
