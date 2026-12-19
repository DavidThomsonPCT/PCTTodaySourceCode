inherited frmInstallTasksReport: TfrmInstallTasksReport
  Left = 2027
  Top = 56
  Caption = 'Install Tasks Report'
  ClientHeight = 926
  ClientWidth = 1532
  Position = poOwnerFormCenter
  ExplicitWidth = 1550
  ExplicitHeight = 967
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 907
    Width = 1532
    ExplicitTop = 907
    ExplicitWidth = 1532
  end
  object cxTabControl1: TcxTabControl [1]
    Left = 0
    Top = 41
    Width = 1532
    Height = 24
    Align = alTop
    TabOrder = 1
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
    ClientRectBottom = 24
    ClientRectRight = 1532
    ClientRectTop = 24
  end
  object grdInstallTasksReport: TcxGrid [2]
    Left = 0
    Top = 65
    Width = 1532
    Height = 842
    Align = alClient
    TabOrder = 2
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.ScrollbarMode = sbmClassic
    LookAndFeel.SkinName = ''
    object tvInstallTasksReport: TcxGridDBTableView
      FilterBox.Visible = fvAlways
      OnEditing = tvInstallTasksReportEditing
      DataController.DataSource = dsReport
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvInstallTasksReportJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvInstallTasksReportFinalized_Sales_Amount_Gross
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvInstallTasksReportLF_Size_Final_Gross
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvInstallTasksReportTaskQty
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Position = spFooter
          Column = tvInstallTasksReportEstimatedHours
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvInstallTasksReportJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvInstallTasksReportFinalized_Sales_Amount_Gross
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvInstallTasksReportLF_Size_Final_Gross
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvInstallTasksReportTaskQty
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Column = tvInstallTasksReportEstimatedHours
        end>
      DataController.OnCompare = grdBidReporYearToDateDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmInstallTasksReport.styOddRow
      OnCustomDrawColumnHeader = tvInstallTasksReportCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvInstallTasksReportCustomDrawGroupCell
      object tvInstallTasksReportID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvInstallTasksReportJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 55
      end
      object tvInstallTasksReportPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvInstallTasksReportJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvInstallTasksReportContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvInstallTasksReportCabSalesRep: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'CabSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvInstallTasksReportLF_Size_Final_Gross: TcxGridDBColumn
        Caption = 'Gross LF'
        DataBinding.FieldName = 'LF_Size_Final_Gross'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvInstallTasksReportFinalized_Sales_Amount_Gross: TcxGridDBColumn
        Caption = 'Gross Finalized Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount_Gross'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvInstallTasksReportFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Date'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvInstallTasksReportSite_Ready_Date: TcxGridDBColumn
        Caption = 'Site Ready Date'
        DataBinding.FieldName = 'Site_Ready_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvInstallTasksReportMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvInstallTasksReportCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvInstallTasksReportPlanned_Install_Date: TcxGridDBColumn
        Caption = 'Planned Install Date'
        DataBinding.FieldName = 'Planned_Install_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvInstallTasksReportConstruction_Type: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvInstallTasksReportEstimateCompleteDate: TcxGridDBColumn
        Caption = 'Estimate Complete Date'
        DataBinding.FieldName = 'EstimateCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 70
      end
      object tvInstallTasksReportRoomName: TcxGridDBColumn
        DataBinding.FieldName = 'RoomName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvInstallTasksReportRoomNumber: TcxGridDBColumn
        Caption = 'Room #'
        DataBinding.FieldName = 'RoomNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 2
        SortOrder = soAscending
        Width = 55
      end
      object tvInstallTasksReportRoomType: TcxGridDBColumn
        Caption = 'Room Type'
        DataBinding.FieldName = 'RoomType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvInstallTasksReportTaskID: TcxGridDBColumn
        DataBinding.FieldName = 'TaskID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvInstallTasksReportTask: TcxGridDBColumn
        DataBinding.FieldName = 'Task'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvInstallTasksReportSpecialty: TcxGridDBColumn
        DataBinding.FieldName = 'Specialty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInstallTasksReportTaskLevel: TcxGridDBColumn
        Caption = 'Task Level'
        DataBinding.FieldName = 'TaskLevel'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 162
      end
      object tvInstallTasksReportTaskQty: TcxGridDBColumn
        Caption = 'Task Qty'
        DataBinding.FieldName = 'TaskQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInstallTasksReportEstimatedHours: TcxGridDBColumn
        Caption = 'Est. Hours'
        DataBinding.FieldName = 'EstimatedHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
    end
    object lvInstallTasksReport: TcxGridLevel
      GridView = tvInstallTasksReport
    end
  end
  object pnlToolBar: TPanel [3]
    Left = 0
    Top = 0
    Width = 1532
    Height = 41
    Align = alTop
    TabOrder = 3
    object lbSpacer: TLabel
      Left = 510
      Top = 1
      Width = 6
      Height = 39
      Align = alLeft
      Caption = '  '
      ExplicitHeight = 13
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 401
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Color = clBtnFace
      GradientEndColor = clBtnFace
      Images = dmInstallTasksReport.imgList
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
        OnClick = PCTRefreshButton1Click
        GridLink = grdInstallTasksReport
      end
      object btnResetGrid: TToolButton
        Left = 49
        Top = 0
        Caption = 'btnResetGrid'
        ImageIndex = 0
        OnClick = btnResetGridClick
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
        GridLink = grdInstallTasksReport
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 270
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdInstallTasksReport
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
        Caption = 'btnExport'
        ImageIndex = 15
        OnClick = btnExportClick
      end
      object btnDateRange: TToolButton
        Left = 360
        Top = 0
        Hint = 'Select a specified date range'
        ImageIndex = 10
        ParentShowHint = False
        ShowHint = True
        OnClick = btnDateRangeClick
      end
    end
    object lblDateRange: TcxLabel
      Left = 402
      Top = 1
      Align = alLeft
      Caption = 'Start Date: 1/1/2007 '
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      TabOrder = 1
      AnchorX = 456
      AnchorY = 21
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 1032
    Top = 6
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 1064
    Top = 6
  end
  inherited tmrCheckUpdate: TTimer
    Left = 1000
    Top = 6
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 68
    Top = 200
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 810
    Top = 65535
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdInstallTasksReport
      DateFormat = 1
      PrinterPage.CenterOnPageH = True
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 300
      PrinterPage.Margins.Right = 300
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed][Page #]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Bid Report')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.Caption = 'Bid Report'
      ReportDocument.CreationDate = 45763.519565324070000000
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
    Grid = grdInstallTasksReport
    PopupMenus = <>
    Left = 656
    Top = 4
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 908
    Top = 65534
  end
  object JvCreateProcess: TJvCreateProcess
    WaitForTerminate = False
    Left = 558
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 1208
    Top = 472
  end
  object qryReport: TFDQuery
    Connection = dmInstallTasksReport.conMPCS
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      ''
      'SELECT '
      #9'JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',C.Name AS Contractor'
      #9',JD.Job_Name'
      #9',JD.Sales_Initial AS CabSalesRep'
      #9',JD.LF_Size_Final_Gross'
      #9',JD.Finalized_Sales_Amount_Gross'
      #9',JD.Finalized_Sales '
      #9',JD.Site_Ready_Date'
      #9',JD.Mfg_Start'
      #9',JD.Committed_Delivery_Date'
      #9',JD.Planned_Install_Date'
      #9',JD.Construction_Type'
      #9',JI.EstimateCompleteDate'
      #9',IJR.RoomName'
      #9',IJR.RoomNumber'
      #9',IRT.Description AS RoomType'
      #9',IJT.TaskID'
      #9',IT.Description AS Task'
      #9',IJT.TaskQty'
      
        #9',CASE WHEN ISNULL(IT.Specialty,0) = 0 THEN '#39'No'#39' ELSE '#39'Yes'#39' END ' +
        'AS Specialty'
      #9',IT.TaskLevelID'
      #9',ITL.Description AS TaskLevel'
      
        #9',ISNULL(IJT.TaskQty * ITT.TimePerTask,0) / 60.00 AS EstimatedHo' +
        'urs'
      'FROM InstallJobTaskTimes ITT '
      #9'INNER JOIN InstallJobTasks IJT ON IJT.TaskID = ITT.JobTaskID'
      #9'INNER JOIN InstallJobRooms IJR ON IJR.ID = IJT.JobRoomID'
      #9'INNER JOIN PCJobData JD ON JD.ID = IJR.JobID'
      #9'LEFT OUTER JOIN InstallJobsInfo JI ON JI.JobID = IJR.JobID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN InstallRoomTypes IRT ON IRT.ID = IJR.RoomTypeID'
      #9'LEFT OUTER JOIN InstallTasks IT ON IT.ID = IJT.TaskID '
      
        #9'LEFT OUTER JOIN InstallTaskLevels ITL ON ITL.ID = IT.TaskLevelI' +
        'D'
      'WHERE IJT.TaskQty <> 0 '
      
        #9'AND ISNULL(JI.EstimateCompleteDate,JD.Committed_Delivery_Date) ' +
        'BETWEEN @STARTDATE AND @ENDDATE'
      '')
    Left = 80
    Top = 272
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45658d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45778d
      end>
  end
  object dsReport: TDataSource
    DataSet = qryReport
    Left = 128
    Top = 272
  end
end
