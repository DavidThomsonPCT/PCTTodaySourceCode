inherited frmDesEngSched: TfrmDesEngSched
  Left = 1978
  Top = 102
  Caption = 'Task Tracking Schedule'
  ClientHeight = 612
  ClientWidth = 1009
  Color = clBtnFace
  Menu = JvMainMenu1
  Position = poMainFormCenter
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 593
    Width = 1009
  end
  object grdDesEngSched: TcxGrid [1]
    Left = 0
    Top = 41
    Width = 1009
    Height = 552
    Align = alClient
    TabOrder = 1
    LookAndFeel.NativeStyle = False
    object tvDesEngSched: TcxGridDBTableView
      OnDblClick = tvDesEngSchedDblClick
      OnMouseDown = tvDesEngSchedMouseDown
      OnEditing = tvDesEngSchedEditing
      DataController.DataSource = dsDesEngSched
      DataController.KeyFieldNames = 'ScheduleID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          FieldName = 'JobNum'
          Column = tvDesEngSchedJobNum
        end
        item
          Format = ',0.0;(,0.0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'TotalTimeOnTask'
          Column = tvDesEngSchedTotalTimeOnTask
        end
        item
          Kind = skSum
          Position = spFooter
          FieldName = 'Est_TimeOnTask'
          Column = tvDesEngSchedEst_TimeOnTask
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          FieldName = 'JobNum'
          Column = tvDesEngSchedJobNum
        end
        item
          Format = ',0.0;(,0.0)'
          Kind = skSum
          FieldName = 'TotalTimeOnTask'
          Column = tvDesEngSchedTotalTimeOnTask
        end
        item
          Kind = skSum
          FieldName = 'Est_TimeOnTask'
          Column = tvDesEngSchedEst_TimeOnTask
        end>
      DataController.OnCompare = tvDesEngSchedDataControllerCompare
      DateTimeHandling.IgnoreTimeForFiltering = True
      DateTimeHandling.UseLongDateFormat = False
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmDesEngSched.styOddRow
      OnCustomDrawColumnHeader = tvDesEngSchedCustomDrawColumnHeader
      object tvDesEngSchedScheduleID: TcxGridDBColumn
        Caption = 'Schedule ID'
        DataBinding.FieldName = 'ScheduleID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvDesEngSchedJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvDesEngSchedJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvDesEngSchedPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvDesEngSchedTaskTeam: TcxGridDBColumn
        Caption = 'Team'
        DataBinding.FieldName = 'TaskTeam'
        PropertiesClassName = 'TcxComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'AM/MB'
          'DC/CD'
          'FC/AG'
          'GL/AT')
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvDesEngSchedContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvDesEngSchedJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvDesEngSchedJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvDesEngSchedbidsubmitted: TcxGridDBColumn
        Caption = 'Bid Submitted Date'
        DataBinding.FieldName = 'bidsubmitted'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDesEngSchedbidamount: TcxGridDBColumn
        Caption = 'Bid Amount'
        DataBinding.FieldName = 'bidamount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDesEngSchedLFbid: TcxGridDBColumn
        Caption = 'LF Bid'
        DataBinding.FieldName = 'LFbid'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvDesEngSchedApproved_Sales: TcxGridDBColumn
        Caption = 'Approved Sales Date'
        DataBinding.FieldName = 'Approved_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDesEngSchedSales_Amount: TcxGridDBColumn
        Caption = 'Sales Amount'
        DataBinding.FieldName = 'Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDesEngSchedLF_SIZE: TcxGridDBColumn
        Caption = 'LF SIZE'
        DataBinding.FieldName = 'LF_SIZE'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvDesEngSchedFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales Date'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDesEngSchedFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDesEngSchedLF_Size_Final: TcxGridDBColumn
        Caption = 'LF Size Final'
        DataBinding.FieldName = 'LF_Size_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvDesEngSchedbidresultdate: TcxGridDBColumn
        Caption = 'Lost Bid Date'
        DataBinding.FieldName = 'bidresultdate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDesEngSchedbidresult: TcxGridDBColumn
        Caption = 'Lost Bid Reason'
        DataBinding.FieldName = 'bidresult'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDesEngSchedLost_Sales_Date: TcxGridDBColumn
        Caption = 'Lost Sales Date'
        DataBinding.FieldName = 'Lost_Sales_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDesEngSchedSales_Initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 53
      end
      object tvDesEngSchedTaskPriority: TcxGridDBColumn
        Caption = 'Task Priority'
        DataBinding.FieldName = 'TaskPriority'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvDesEngSchedDepartment: TcxGridDBColumn
        Caption = 'Department Tasks'
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDesEngSchedTaskName: TcxGridDBColumn
        Caption = 'Task'
        DataBinding.FieldName = 'TaskName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvDesEngSchedSchedulePriority: TcxGridDBColumn
        Caption = 'Priority'
        DataBinding.FieldName = 'SchedulePriority'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 60
      end
      object tvDesEngSchedAssigned_Eng: TcxGridDBColumn
        Caption = 'Assigned Engineer'
        DataBinding.FieldName = 'Assigned_Eng'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 67
      end
      object tvDesEngSchedRequest_Date: TcxGridDBColumn
        Caption = 'Logged In Date'
        DataBinding.FieldName = 'Request_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDesEngSchedActual_Start_Date: TcxGridDBColumn
        Caption = 'Start Date'
        DataBinding.FieldName = 'Actual_Start_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDesEngSchedNeeded_Date: TcxGridDBColumn
        Caption = 'Needed Date'
        DataBinding.FieldName = 'Needed_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.ShowTime = False
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 65
      end
      object tvDesEngSchedEst_TimeOnTask: TcxGridDBColumn
        Caption = 'Est. Time On Task'
        DataBinding.FieldName = 'Est_TimeOnTask'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvDesEngSchedPercentComplete: TcxGridDBColumn
        Caption = '% Comp.'
        DataBinding.FieldName = 'PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0 %'
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvDesEngSchedRequest_By: TcxGridDBColumn
        Caption = 'Logged In By (User)'
        DataBinding.FieldName = 'Request_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvDesEngSchedGroupName: TcxGridDBColumn
        Caption = 'Logged In By (Department)'
        DataBinding.FieldName = 'GroupName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDesEngSchedCustomer_Expected_Delivery: TcxGridDBColumn
        Caption = 'Customer Expected Delivery'
        DataBinding.FieldName = 'Customer_Expected_Delivery'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 69
      end
      object tvDesEngSchedTotalTimeOnTask: TcxGridDBColumn
        Caption = 'Total Hours On Task'
        DataBinding.FieldName = 'TotalTimeOnTask'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvDesEngSchedRequest_Comments: TcxGridDBColumn
        Caption = 'Task Comments'
        DataBinding.FieldName = 'Request_Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvDesEngSchedActual_Complete_Date: TcxGridDBColumn
        Caption = 'Complete Date'
        DataBinding.FieldName = 'Actual_Complete_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDesEngSchedTask_Cancelled_Date: TcxGridDBColumn
        Caption = 'Cancelled Date'
        DataBinding.FieldName = 'Task_Cancelled_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDesEngSchedCloseReason: TcxGridDBColumn
        Caption = 'Close Reason'
        DataBinding.FieldName = 'CloseReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentVert = vaTop
        Width = 100
      end
      object tvDesEngSchedRework_Hours: TcxGridDBColumn
        Caption = 'Est. Rework Hours'
        DataBinding.FieldName = 'Rework_Hours'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvDesEngSchedRework_Comments: TcxGridDBColumn
        Caption = 'Rework Comments'
        DataBinding.FieldName = 'Rework_Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvDesEngSchedJobStage: TcxGridDBColumn
        DataBinding.FieldName = 'JobStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDesEngSchedJobFolderLink: TcxGridDBColumn
        Caption = 'Job Folder Link'
        DataBinding.FieldName = 'JobFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        OnGetDisplayText = tvDesEngSchedJobFolderLinkGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
    end
    object lvDesEngSched: TcxGridLevel
      GridView = tvDesEngSched
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 1009
    Height = 41
    Align = alTop
    TabOrder = 2
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 592
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmDesEngSched.imgList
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
        Caption = 'Refresh Grid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdDesEngSched
      end
      object btnResetGrid: TPCTResetGrid
        Left = 49
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdDesEngSched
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
        GridLink = grdDesEngSched
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 270
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdDesEngSched
      end
      object ToolButton4: TToolButton
        Left = 311
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnAddNewRecord: TToolButton
        Left = 319
        Top = 0
        Hint = 'Add New Record'
        Caption = 'btnAddNewRecord'
        ImageIndex = 15
        ParentShowHint = False
        ShowHint = True
        OnClick = btnAddNewRecordClick
      end
      object ToolButton5: TToolButton
        Left = 360
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 16
        Style = tbsSeparator
      end
      object btnReconcile: TToolButton
        Left = 368
        Top = 0
        Hint = 'Reconcile Today'#39's Time...'
        Caption = 'Reconcile Today'#39's Time'
        ImageIndex = 17
        ParentShowHint = False
        ShowHint = True
        OnClick = btnReconcileClick
      end
      object ToolButton7: TToolButton
        Left = 409
        Top = 0
        Width = 8
        Caption = 'ToolButton7'
        ImageIndex = 17
        Style = tbsSeparator
      end
      object btnAllRecords: TToolButton
        Left = 417
        Top = 0
        Caption = 'btnAllRecords'
        ImageIndex = 2
        Style = tbsCheck
        OnClick = btnAllRecordsClick
      end
      object ToolButton9: TToolButton
        Left = 458
        Top = 0
        Width = 8
        Caption = 'ToolButton9'
        ImageIndex = 16
        Style = tbsSeparator
      end
      object btnExcel: TToolButton
        Left = 466
        Top = 0
        Caption = 'Export to Excel'
        ImageIndex = 19
        OnClick = btnExcelClick
      end
      object ToolButton6: TToolButton
        Left = 507
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object btnTaskRates: TToolButton
        Left = 515
        Top = 0
        Caption = 'btnTaskRates'
        ImageIndex = 14
        OnClick = btnTaskRatesClick
      end
    end
    object gbJobSearch: TGroupBox
      Left = 593
      Top = 1
      Width = 200
      Height = 39
      Align = alLeft
      Caption = 'Job Search'
      TabOrder = 1
      object edtJobSearch: TEdit
        Left = 6
        Top = 13
        Width = 187
        Height = 21
        Hint = 'Enter Job #, Name, PO # or Order #'
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        TextHint = 'Enter Job # or Job Name'
        OnKeyDown = edtJobSearchKeyDown
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 172
    Top = 390
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 204
    Top = 390
  end
  inherited tmrCheckUpdate: TTimer
    Left = 140
    Top = 390
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 44
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdDesEngSched
    PopupMenus = <>
    Left = 146
    Top = 334
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    PrintTitle = 'Design Engineer Schedule'
    Version = 0
    Left = 145
    Top = 278
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdDesEngSched
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Design Engineer Schedule')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.Caption = 'Work In Process Report'
      ReportDocument.CreationDate = 45380.363162662030000000
      ReportDocument.Creator = 'PCT'
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object JvCreateProcess: TJvCreateProcess
    Left = 134
    Top = 450
  end
  object JvMainMenu1: TJvMainMenu
    Style = msOffice
    ImageMargin.Left = 0
    ImageMargin.Top = 0
    ImageMargin.Right = 0
    ImageMargin.Bottom = 0
    ImageSize.Height = 0
    ImageSize.Width = 0
    Left = 146
    Top = 222
    object mitmReports: TMenuItem
      Caption = '&Reports'
      object asks1: TMenuItem
        Caption = 'Tasks'
        object CustomDesignEngineerTasks1: TMenuItem
          Caption = 'Design Engineering'
          OnClick = CustomDesignEngineerTasks1Click
        end
        object ProductionDesignEngineerTasks1: TMenuItem
          Caption = 'Production Sales'
          OnClick = ProductionDesignEngineerTasks1Click
        end
        object CompanyTasks1: TMenuItem
          Caption = 'Sales Engineering'
          OnClick = CompanyTasks1Click
        end
        object CompanyTasks2: TMenuItem
          Caption = 'Company'
          OnClick = CompanyTasks2Click
        end
        object DesignEngineeringTaskReport1: TMenuItem
          Caption = 'Design Engineering Task Report'
          OnClick = DesignEngineeringTaskReport1Click
        end
      end
      object Department1: TMenuItem
        Caption = 'Department'
        object AllTasksLoggedInByDesignEngineering1: TMenuItem
          Caption = 'Design Engineering'
          OnClick = AllTasksLoggedInByDesignEngineering1Click
        end
        object LoggedInByDesignEngineering1: TMenuItem
          Caption = 'Sales Engineering'
          OnClick = LoggedInByDesignEngineering1Click
        end
      end
    end
  end
  object pmRightClick: TJvPopupMenu
    ImageMargin.Left = 0
    ImageMargin.Top = 0
    ImageMargin.Right = 0
    ImageMargin.Bottom = 0
    ImageSize.Height = 0
    ImageSize.Width = 0
    Left = 147
    Top = 166
    object ViewTaskTracking1: TMenuItem
      Caption = 'View Task Tracking'
      OnClick = ViewTaskTracking1Click
    end
    object CustomApps: TMenuItem
      Caption = 'View Custom Apps'
      OnClick = CustomAppsClick
    end
    object SalesIssues: TMenuItem
      Caption = 'View Sales Issues'
      OnClick = SalesIssuesClick
    end
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 127
    Top = 510
    PixelsPerInch = 96
    object Yellow: TcxStyle
      AssignedValues = [svColor]
      Color = 10223615
    end
    object Red: TcxStyle
      AssignedValues = [svColor]
      Color = 9540095
    end
  end
  object datDesEngSched: TADODataSet
    Connection = dmDesEngSched.dbMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT *'#13#10'FROM vDesEngSched'#13#10'WHERE Actual_Complete_Date IS NULL ' +
      #13#10#9'AND Task_Cancelled_Date IS NULL'
    Parameters = <>
    Left = 576
    Top = 208
  end
  object dsDesEngSched: TDataSource
    DataSet = datDesEngSched
    Left = 640
    Top = 272
  end
  object datDesEngSchedAll: TADODataSet
    Connection = dmDesEngSched.dbMPCS
    CursorType = ctStatic
    CommandText = 'SELECT *'#13#10'FROM vDesEngSched'#13#10
    Parameters = <>
    Left = 704
    Top = 208
  end
  object SaveDialog1: TSaveDialog
    Left = 344
    Top = 240
  end
end
