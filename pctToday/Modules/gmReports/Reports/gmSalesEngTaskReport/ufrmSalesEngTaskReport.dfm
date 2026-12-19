inherited frmSalesEngTaskReport: TfrmSalesEngTaskReport
  Left = 2152
  Top = 55
  Caption = 'Sales Engineering Task Report'
  TextHeight = 13
  object cxGrid: TcxGrid [1]
    Left = 0
    Top = 65
    Width = 658
    Height = 274
    Align = alClient
    TabOrder = 1
    LookAndFeel.ScrollbarMode = sbmClassic
    ExplicitWidth = 1197
    ExplicitHeight = 891
    object gvSalesEngTaskReport: TcxGridDBTableView
      Tag = 1
      DataController.DataSource = dmSalesEngTaskReport.dsReport
      DataController.KeyFieldNames = 'ScheduleID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvSalesEngTaskReportJobNum
        end
        item
          Format = ',0.00'
          Kind = skSum
          Position = spFooter
          Column = gvSalesEngTaskReportTotalTimeOnTask
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = gvSalesEngTaskReportLF_Size_Final
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = gvSalesEngTaskReportAmountPerHour
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = gvSalesEngTaskReportLFPerHour
        end
        item
          Format = '$,0'
          Kind = skSum
          Position = spFooter
          Column = gvSalesEngTaskReportFinalized_Sales_Amount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = gvSalesEngTaskReportJobNum
        end
        item
          Format = ',0.00'
          Kind = skSum
          Column = gvSalesEngTaskReportTotalTimeOnTask
        end
        item
          Format = ',0'
          Kind = skSum
          Column = gvSalesEngTaskReportLF_Size_Final
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = gvSalesEngTaskReportAmountPerHour
        end
        item
          Format = ',0'
          Kind = skSum
          Column = gvSalesEngTaskReportLFPerHour
        end
        item
          Format = '$,0'
          Kind = skSum
          Column = gvSalesEngTaskReportFinalized_Sales_Amount
        end>
      DataController.Summary.Options = [soNullIgnore]
      DataController.Summary.OnAfterSummary = gvSalesEngTaskReportDataControllerSummaryAfterSummary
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
      OnCustomDrawColumnHeader = gvSalesEngTaskReportCustomDrawColumnHeader
      OnCustomDrawGroupCell = gvSalesEngTaskReportCustomDrawGroupCell
      object gvSalesEngTaskReportScheduleID: TcxGridDBColumn
        Caption = 'Schedule ID'
        DataBinding.FieldName = 'ScheduleID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvSalesEngTaskReportTaskID: TcxGridDBColumn
        Caption = 'Task ID'
        DataBinding.FieldName = 'TaskID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvSalesEngTaskReportJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvSalesEngTaskReportJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvSalesEngTaskReportPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object gvSalesEngTaskReportContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvSalesEngTaskReportJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvSalesEngTaskReportConstruction_Type: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvSalesEngTaskReportJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvSalesEngTaskReportSales_Initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvSalesEngTaskReportDepartment: TcxGridDBColumn
        Caption = 'Department Tasks'
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvSalesEngTaskReportTaskName: TcxGridDBColumn
        Caption = 'Task'
        DataBinding.FieldName = 'TaskName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 175
      end
      object gvSalesEngTaskReportSchedulePriority: TcxGridDBColumn
        Caption = 'Schedule Priority'
        DataBinding.FieldName = 'SchedulePriority'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvSalesEngTaskReportTaskPriority: TcxGridDBColumn
        Caption = 'Task Priority'
        DataBinding.FieldName = 'TaskPriority'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvSalesEngTaskReportRequest_By: TcxGridDBColumn
        Caption = 'Request By'
        DataBinding.FieldName = 'Request_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvSalesEngTaskReportAssigned_Eng: TcxGridDBColumn
        Caption = 'Assigned Eng'
        DataBinding.FieldName = 'Assigned_Eng'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvSalesEngTaskReportRequest_Date: TcxGridDBColumn
        Caption = 'Request Date'
        DataBinding.FieldName = 'Request_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvSalesEngTaskReportNeeded_Date: TcxGridDBColumn
        Caption = 'Needed Date'
        DataBinding.FieldName = 'Needed_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvSalesEngTaskReportEst_TimeOnTask: TcxGridDBColumn
        Caption = 'Est. Time On Task'
        DataBinding.FieldName = 'Est_TimeOnTask'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvSalesEngTaskReportRequest_Comments: TcxGridDBColumn
        Caption = 'Task Comments'
        DataBinding.FieldName = 'Request_Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvSalesEngTaskReportEst_Start_Date: TcxGridDBColumn
        Caption = 'Est Start Date'
        DataBinding.FieldName = 'Est_Start_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvSalesEngTaskReportEst_Complete_Date: TcxGridDBColumn
        Caption = 'Est Complete Date'
        DataBinding.FieldName = 'Est_Complete_Date'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvSalesEngTaskReportActual_Start_Date: TcxGridDBColumn
        Caption = 'Actual Start Date'
        DataBinding.FieldName = 'Actual_Start_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvSalesEngTaskReportActual_Complete_Date: TcxGridDBColumn
        Caption = 'Actual Complete Date'
        DataBinding.FieldName = 'Actual_Complete_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvSalesEngTaskReportFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvSalesEngTaskReportLF_Size_Final: TcxGridDBColumn
        Caption = 'Final LF'
        DataBinding.FieldName = 'LF_Size_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvSalesEngTaskReportTotalTimeOnTask: TcxGridDBColumn
        Caption = 'Total Hours On Task'
        DataBinding.FieldName = 'TotalTimeOnTask'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvSalesEngTaskReportAmountPerHour: TcxGridDBColumn
        Caption = 'Finalized Amount/Task Hours'
        DataBinding.FieldName = 'AmountPerHour'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvSalesEngTaskReportLFPerHour: TcxGridDBColumn
        Caption = 'Finalized LF/Task Hours'
        DataBinding.FieldName = 'LFPerHour'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvSalesEngTaskReportTask_Cancelled_Date: TcxGridDBColumn
        Caption = 'Task Cancelled Date'
        DataBinding.FieldName = 'Task_Cancelled_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvSalesEngTaskReportEng_Comments: TcxGridDBColumn
        Caption = 'Engineering Comments'
        DataBinding.FieldName = 'Eng_Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvSalesEngTaskReportDelete_Task_Date: TcxGridDBColumn
        Caption = 'Delete Task Date'
        DataBinding.FieldName = 'Delete_Task_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvSalesEngTaskReportTask_Complete_Date: TcxGridDBColumn
        Caption = 'Task Complete Date'
        DataBinding.FieldName = 'Task_Complete_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvSalesEngTaskReportCancelReason: TcxGridDBColumn
        Caption = 'Cancel Reason'
        DataBinding.FieldName = 'CancelReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvSalesEngTaskReportCloseReason: TcxGridDBColumn
        Caption = 'Close Reason'
        DataBinding.FieldName = 'CloseReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvSalesEngTaskReportRework_Hours: TcxGridDBColumn
        Caption = 'Rework Hours'
        DataBinding.FieldName = 'Rework_Hours'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvSalesEngTaskReportRework_Comments: TcxGridDBColumn
        Caption = 'Rework Comments'
        DataBinding.FieldName = 'Rework_Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvSalesEngTaskReportGroupName: TcxGridDBColumn
        Caption = 'Logged In By (Department)'
        DataBinding.FieldName = 'GroupName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvSalesEngTaskReportJobStage: TcxGridDBColumn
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
      GridView = gvSalesEngTaskReport
    end
  end
  object cxTabControl1: TcxTabControl [2]
    Left = 0
    Top = 41
    Width = 658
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
    OnChange = cxTabControl1Change
    ExplicitWidth = 1197
    ClientRectBottom = 24
    ClientRectLeft = 4
    ClientRectRight = 654
    ClientRectTop = 24
  end
  object pnlToolBar: TPanel [3]
    Left = 0
    Top = 0
    Width = 658
    Height = 41
    Align = alTop
    TabOrder = 3
    ExplicitWidth = 1197
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 424
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmSalesEngTaskReport.imgLstButtonGlyphs
      ParentColor = False
      TabOrder = 0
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
      object ToolButton3: TToolButton
        Left = 90
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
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
      object ToolButton4: TToolButton
        Left = 221
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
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
      object btnExport: TToolButton
        Left = 319
        Top = 0
        Caption = 'Export to Excel'
        ImageIndex = 12
        OnClick = btnExportClick
      end
      object btnDateRange: TToolButton
        Left = 360
        Top = 0
        Caption = 'btnDateRange'
        ImageIndex = 13
        OnClick = btnDateRangeClick
      end
      object ToolButton6: TToolButton
        Left = 401
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 11
        Style = tbsSeparator
      end
    end
    object lblDateRange: TcxLabel
      Left = 441
      Top = 2
      AutoSize = False
      Caption = 'Start Date: 1/1/2007 '
      ParentColor = False
      Style.Color = clBtnFace
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      TabOrder = 1
      Height = 38
      Width = 117
    end
    object cxTask: TcxComboBox
      Left = 630
      Top = 11
      Properties.OnCloseUp = cxTaskPropertiesCloseUp
      Properties.OnEditValueChanged = cxTaskPropertiesEditValueChanged
      TabOrder = 2
      Text = '03 - Design and construction engineering'
      Width = 250
    end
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
    Left = 1076
    Top = 17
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
      ReportDocument.CreationDate = 45502.359258668980000000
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
    Left = 858
    Top = 12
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
  object SaveDialog1: TSaveDialog
    Left = 1038
    Top = 286
  end
end
