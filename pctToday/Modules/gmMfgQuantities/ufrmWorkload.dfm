inherited frmWorkload: TfrmWorkload
  Left = 2375
  Top = 52
  Caption = 'Shop Work Load'
  ClientHeight = 945
  ClientWidth = 1103
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1121
  ExplicitHeight = 986
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 926
    Width = 1103
    ExplicitTop = 926
    ExplicitWidth = 1103
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1103
    Height = 49
    ButtonHeight = 38
    ButtonWidth = 41
    Caption = 'ToolBar1'
    DrawingStyle = dsGradient
    Images = dmMfgQuantities.imgList
    TabOrder = 1
    OnDblClick = ToolBar1DblClick
    object PCTRefreshButton1: TPCTRefreshButton
      Left = 0
      Top = 0
      Hint = 'Refresh Grid'
      Caption = 'PCTRefreshButton1'
      ImageIndex = 1
      ParentShowHint = False
      ShowHint = True
      GridLink = grdWorkLoad
    end
    object ToolButton1: TToolButton
      Left = 41
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object PCTResetGrid1: TPCTResetGrid
      Left = 49
      Top = 0
      Hint = 'Reset Grid to Default View'
      Caption = 'PCTResetGrid1'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      OnClick = PCTResetGrid1Click
      GridLink = grdWorkLoad
    end
    object ToolButton3: TToolButton
      Left = 90
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 10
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
    object ToolButton2: TToolButton
      Left = 221
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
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
      GridLink = grdWorkLoad
    end
    object PCTExpandAll1: TPCTExpandAll
      Left = 270
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'PCTExpandAll1'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      GridLink = grdWorkLoad
    end
    object ToolButton4: TToolButton
      Left = 311
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object btnExport: TToolButton
      Left = 319
      Top = 0
      Caption = 'btnExport'
      ImageIndex = 15
      ParentShowHint = False
      ShowHint = True
      OnClick = btnExportClick
    end
    object rgDateRange: TcxRadioGroup
      Left = 360
      Top = 0
      Caption = 'Step 1: Pick Date Range'
      ParentBackground = False
      ParentColor = False
      Properties.Columns = 4
      Properties.Items = <
        item
          Caption = 'Today'
        end
        item
          Caption = 'Tomorrow'
        end
        item
          Caption = 'All Open Tasks'
        end>
      Style.Color = clBtnFace
      TabOrder = 0
      OnClick = rgDateRangeClick
      Height = 38
      Width = 275
    end
  end
  object grdWorkLoad: TcxGrid [2]
    Left = 0
    Top = 49
    Width = 1103
    Height = 877
    Hint = 'HINT TEST'
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.ScrollbarMode = sbmClassic
    object tvWorkLoad: TcxGridDBTableView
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
      FilterBox.Visible = fvAlways
      OnEditing = tvWorkLoadEditing
      DataController.DataSource = dsWorkLoad
      DataController.KeyFieldNames = 'ManufID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvWorkLoadRemainingQty
        end
        item
          Format = '0 Hrs'
          Kind = skSum
          Position = spFooter
          Column = tvWorkLoadBaselineHrs_Remaining
        end
        item
          Format = '0 Hrs'
          Kind = skSum
          Position = spFooter
          Column = tvWorkLoadTask_Hours_Remaining
        end
        item
          Format = '0 Staff'
          Kind = skSum
          Position = spFooter
          Column = tvWorkLoadBodies
        end
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          FieldName = 'ManufID'
          Column = tvWorkLoadJobNum
        end
        item
          Format = '0 Hrs'
          Kind = skSum
          Position = spFooter
          Column = tvWorkLoadActualBaseline
        end
        item
          Format = '0 Staff'
          Kind = skSum
          Position = spFooter
          Column = tvWorkLoadActualBodies
        end
        item
          Format = '0 %'
          Kind = skAverage
          Position = spFooter
          Column = tvWorkLoadProductivityPercent
        end
        item
          Format = '0.0 Staff'
          Kind = skSum
          Position = spFooter
          Column = tvWorkLoadActualBodiesDecimal
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = '0'
          Kind = skSum
          Column = tvWorkLoadRemainingQty
        end
        item
          Format = '0 Hrs'
          Kind = skSum
          Column = tvWorkLoadTask_Hours_Remaining
        end
        item
          Format = '0 Hrs'
          Kind = skSum
          Column = tvWorkLoadBaselineHrs_Remaining
        end
        item
          Format = '0 Staff'
          Kind = skSum
          Column = tvWorkLoadBodies
        end
        item
          Kind = skCount
          FieldName = 'ManufID'
          Column = tvWorkLoadJobNum
        end
        item
          Format = '0 Hrs'
          Kind = skSum
          Column = tvWorkLoadActualBaseline
        end
        item
          Format = '0 Staff'
          Kind = skSum
          Column = tvWorkLoadActualBodies
        end
        item
          Format = '0 %'
          Kind = skAverage
          Column = tvWorkLoadProductivityPercent
        end
        item
          Format = '0.0 Staff'
          Kind = skSum
          Column = tvWorkLoadActualBodiesDecimal
        end>
      DataController.OnCompare = tvWorkLoadDataControllerCompare
      DataController.OnGroupingChanged = tvWorkLoadDataControllerGroupingChanged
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
      Styles.ContentOdd = dmMfgQuantities.styOddRow
      OnColumnHeaderClick = tvWorkLoadColumnHeaderClick
      OnCustomDrawColumnHeader = tvWorkLoadCustomDrawColumnHeader
      object tvWorkLoadManufID: TcxGridDBColumn
        Caption = 'Manuf ID'
        DataBinding.FieldName = 'ManufID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvWorkLoadTask_ID: TcxGridDBColumn
        Caption = 'Labor ID'
        DataBinding.FieldName = 'Task_ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvWorkLoadJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvWorkLoadJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvWorkLoadPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvWorkLoadSales_Class: TcxGridDBColumn
        DataBinding.FieldName = 'Sales_Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvWorkLoadMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = tvWorkLoadMfg_StartGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvWorkLoadOrders: TcxGridDBColumn
        DataBinding.FieldName = 'Orders'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvWorkLoadOrdersStylesGetContentStyle
        Width = 46
      end
      object tvWorkLoadConstruction_Type: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvWorkLoadWood_Type_Final: TcxGridDBColumn
        Caption = 'Wood Type'
        DataBinding.FieldName = 'Wood_Type_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvWorkLoadFinish_Type: TcxGridDBColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvWorkLoadDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvWorkLoadSort_Dept: TcxGridDBColumn
        AlternateCaption = 'Department'
        Caption = 'Department'
        DataBinding.FieldName = 'Sort_Dept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 100
      end
      object tvWorkLoadWorkGroup: TcxGridDBColumn
        Caption = 'Workgroup'
        DataBinding.FieldName = 'WorkGroup'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvWorkLoadWorkCell: TcxGridDBColumn
        Caption = 'Workcell'
        DataBinding.FieldName = 'WorkCell'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 2
        HeaderAlignmentHorz = taCenter
        SortIndex = 2
        SortOrder = soAscending
        Width = 50
      end
      object tvWorkLoadTask_Group: TcxGridDBColumn
        Caption = 'Workstation'
        DataBinding.FieldName = 'Task_Group'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 180
      end
      object tvWorkLoadTask_Type: TcxGridDBColumn
        Caption = 'Task Type'
        DataBinding.FieldName = 'Task_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvWorkLoadSort_Task: TcxGridDBColumn
        Caption = 'Sort Task'
        DataBinding.FieldName = 'Sort_Task'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvWorkLoadTask_Time_MinsPerUnit: TcxGridDBColumn
        Caption = 'Task Time (Mins/Unit)'
        DataBinding.FieldName = 'Task_Time_MinsPerUnit'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvWorkLoadTask_Time_UnitsPerHour: TcxGridDBColumn
        Caption = 'Task Time (Units/Hour)'
        DataBinding.FieldName = 'Task_Time_UnitsPerHour'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvWorkLoadBaseline_UnitsPerHour: TcxGridDBColumn
        Caption = 'Baseline (Units/Hour)'
        DataBinding.FieldName = 'Baseline_UnitsPerHour'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvWorkLoadRemainingQty: TcxGridDBColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'RemainingQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvWorkLoadTotalQty: TcxGridDBColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'TotalQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvWorkLoadCompletedQty: TcxGridDBColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'CompletedQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvWorkLoadOldValue: TcxGridDBColumn
        Caption = 'Old Value'
        DataBinding.FieldName = 'OldValue'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvWorkLoadPercentComplete: TcxGridDBColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Properties.OnValidate = tvWorkLoadPercentCompletePropertiesValidate
        Visible = False
        OnGetDisplayText = gvMfgWOScorecardMfgPercentGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvWorkLoadTask_Hours_Remaining: TcxGridDBColumn
        Caption = 'Remaining Task Hours'
        DataBinding.FieldName = 'TaskTime'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvWorkLoadJobSchedule: TcxGridDBColumn
        Caption = 'Job Schedule'
        DataBinding.FieldName = 'JobSchedule'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 59
      end
      object tvWorkLoadStartRange: TcxGridDBColumn
        Caption = 'Task Start'
        DataBinding.FieldName = 'StartRange'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvWorkLoadAdj_Task: TcxGridDBColumn
        Caption = 'Adj Task'
        DataBinding.FieldName = 'Adj_Task'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvWorkLoadJobSchedule_Adj: TcxGridDBColumn
        Caption = 'Task Schedule'
        DataBinding.FieldName = 'JobSchedule_Adj'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;-0.00'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvWorkLoadWeekDays: TcxGridDBColumn
        DataBinding.FieldName = 'WeekDays'
        Visible = False
        Width = 100
      end
      object tvWorkLoadCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWorkLoadStartRange2: TcxGridDBColumn
        DataBinding.FieldName = 'StartRange'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWorkLoadEndRange: TcxGridDBColumn
        DataBinding.FieldName = 'EndRange'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWorkLoadBaselineHrs_Remaining: TcxGridDBColumn
        Caption = 'Remaining Baseline'
        DataBinding.FieldName = 'Baseline'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvWorkLoadActualBaseline: TcxGridDBColumn
        Caption = 'Adjusted Remaining Baseline'
        DataBinding.FieldName = 'ActualBaseline'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        HeaderAlignmentHorz = taCenter
      end
      object tvWorkLoadSchedule: TcxGridDBColumn
        DataBinding.FieldName = 'Schedule'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvWorkLoadScheduleStylesGetContentStyle
        Width = 77
      end
      object tvWorkLoadScheduleDate: TcxGridDBColumn
        Caption = 'Schedule Date'
        DataBinding.FieldName = 'ScheduleDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWorkLoadEarlyFlag: TcxGridDBColumn
        Caption = 'Schedule Early Flag'
        DataBinding.FieldName = 'EarlyFlag'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvWorkLoadTaskLateDays: TcxGridDBColumn
        Caption = 'Days Late'
        DataBinding.FieldName = 'TaskLateDays'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',#'
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvWorkLoadBodies: TcxGridDBColumn
        Caption = 'Team Members'
        DataBinding.FieldName = 'Bodies'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0;-0 Staff'
        Visible = False
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvWorkLoadActualBodies: TcxGridDBColumn
        Caption = 'Adjusted Team Members'
        DataBinding.FieldName = 'ActualBodies'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0;-0 Staff'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvWorkLoadActualBodiesDecimal: TcxGridDBColumn
        Caption = 'Adjusted Team Members (0.0)'
        DataBinding.FieldName = 'ActualBodies'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0;(,0.0) Staff'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvWorkLoadCumulativeTask: TcxGridDBColumn
        Caption = 'Sort Cumulative'
        DataBinding.FieldName = 'CumulativeTask'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 77
      end
      object tvWorkLoadActualCumulativeTask: TcxGridDBColumn
        Caption = 'Adjusted Cumulative Total'
        DataBinding.FieldName = 'TrueCumulative'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
      end
      object tvWorkLoadDeptCumulativeTask: TcxGridDBColumn
        Caption = 'Cumulative by Dept'
        DataBinding.FieldName = 'DeptCumulativeTask'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 77
      end
      object tvWorkLoadActualDeptCumulativeTask: TcxGridDBColumn
        Caption = 'Adjusted Cumulative by Dept'
        DataBinding.FieldName = 'ActualDeptCumulativeTask'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvWorkLoadCumulativeTaskExclEng: TcxGridDBColumn
        Caption = 'Shop Floor Cumulative'
        DataBinding.FieldName = 'CumulativeTaskExclEng'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 77
      end
      object tvWorkLoadActualCumulativeTaskExclEng: TcxGridDBColumn
        Caption = 'Adjusted Shop Floor Cumulative'
        DataBinding.FieldName = 'ActualCumulativeTaskExclEng'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvWorkLoadIsTaskLate: TcxGridDBColumn
        Caption = 'Late Task'
        DataBinding.FieldName = 'IsTaskLate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvWorkLoadContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        Visible = False
        Width = 150
      end
      object tvWorkLoadJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        Visible = False
        Width = 150
      end
      object tvWorkLoadSales_Initial: TcxGridDBColumn
        Caption = 'Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvWorkLoadProductivityPercent: TcxGridDBColumn
        Caption = 'Productivity %'
        DataBinding.FieldName = 'ProductivityPercent'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        OnGetDisplayText = tvWorkLoadProductivityPercentGetDisplayText
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 66
      end
      object tvWorkLoadCalc_Field: TcxGridDBColumn
        Caption = 'Calc Field'
        DataBinding.FieldName = 'Calc_Field'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvWorkLoadPartType: TcxGridDBColumn
        Caption = 'Part Type/Section'
        DataBinding.FieldName = 'PartType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvWorkLoadPartID: TcxGridDBColumn
        Caption = 'Part ID'
        DataBinding.FieldName = 'PartID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvWorkLoadPartDescription: TcxGridDBColumn
        Caption = 'Part Description'
        DataBinding.FieldName = 'PartDescription'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvWorkLoadClosed_by_Mfg: TcxGridDBColumn
        Caption = 'Closed by Mfg'
        DataBinding.FieldName = 'Closed_by_Mfg'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvWorkLoadCADTool: TcxGridDBColumn
        Caption = 'CAD Tool'
        DataBinding.FieldName = 'CADTool'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object gvMfgWorkload: TcxGridDBTableView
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
      DataController.DataSource = dmMfgQuantities.dsWorkload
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
      object gvMfgWorkloadManufID: TcxGridDBColumn
        DataBinding.FieldName = 'ManufID'
        Width = 65
      end
      object gvMfgWorkloadJobSchedule_Adj: TcxGridDBColumn
        DataBinding.FieldName = 'JobSchedule_Adj'
        Width = 65
      end
      object gvMfgWorkloadBaseline: TcxGridDBColumn
        DataBinding.FieldName = 'Baseline'
        Width = 65
      end
      object gvMfgWorkloadCumulative: TcxGridDBColumn
        DataBinding.FieldName = 'Cumulative'
        Width = 65
      end
      object gvMfgWorkloadExpr1: TcxGridDBColumn
        DataBinding.FieldName = 'Expr1'
        Width = 65
      end
      object gvMfgWorkloadJobNum: TcxGridDBColumn
        DataBinding.FieldName = 'JobNum'
        Width = 65
      end
      object gvMfgWorkloadPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        Width = 65
      end
      object gvMfgWorkloadSales_Class: TcxGridDBColumn
        DataBinding.FieldName = 'Sales_Class'
        Width = 65
      end
      object gvMfgWorkloadMfg_Start: TcxGridDBColumn
        DataBinding.FieldName = 'Mfg_Start'
        Width = 65
      end
      object gvMfgWorkloadOrders: TcxGridDBColumn
        DataBinding.FieldName = 'Orders'
        Width = 65
      end
      object gvMfgWorkloadConstruction_Type: TcxGridDBColumn
        DataBinding.FieldName = 'Construction_Type'
        Width = 65
      end
      object gvMfgWorkloadWood_Type_Final: TcxGridDBColumn
        DataBinding.FieldName = 'Wood_Type_Final'
        Width = 65
      end
      object gvMfgWorkloadFinish_Type: TcxGridDBColumn
        DataBinding.FieldName = 'Finish_Type'
        Width = 65
      end
      object gvMfgWorkloadWeekDays: TcxGridDBColumn
        DataBinding.FieldName = 'WeekDays'
        Width = 65
      end
      object gvMfgWorkloadCommitted_Delivery_Date: TcxGridDBColumn
        DataBinding.FieldName = 'Committed_Delivery_Date'
        Width = 65
      end
      object gvMfgWorkloadJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        Width = 65
      end
      object gvMfgWorkloadTask_ID: TcxGridDBColumn
        DataBinding.FieldName = 'Task_ID'
        Width = 65
      end
      object gvMfgWorkloadTotalQty: TcxGridDBColumn
        DataBinding.FieldName = 'TotalQty'
        Width = 65
      end
      object gvMfgWorkloadCompletedQty: TcxGridDBColumn
        DataBinding.FieldName = 'CompletedQty'
        Width = 65
      end
      object gvMfgWorkloadRemainingQty: TcxGridDBColumn
        DataBinding.FieldName = 'RemainingQty'
        Width = 65
      end
      object gvMfgWorkloadTaskTime: TcxGridDBColumn
        DataBinding.FieldName = 'TaskTime'
        Width = 65
      end
      object gvMfgWorkloadDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        Width = 65
      end
      object gvMfgWorkloadWorkCell: TcxGridDBColumn
        DataBinding.FieldName = 'WorkCell'
        Width = 65
      end
      object gvMfgWorkloadTask_Group: TcxGridDBColumn
        DataBinding.FieldName = 'Task_Group'
        Width = 65
      end
      object gvMfgWorkloadTask_Type: TcxGridDBColumn
        DataBinding.FieldName = 'Task_Type'
        Width = 65
      end
      object gvMfgWorkloadJobSchedule: TcxGridDBColumn
        DataBinding.FieldName = 'JobSchedule'
        Width = 65
      end
      object gvMfgWorkloadStartRange: TcxGridDBColumn
        DataBinding.FieldName = 'StartRange'
        Width = 65
      end
      object gvMfgWorkloadPercentComplete: TcxGridDBColumn
        DataBinding.FieldName = 'PercentComplete'
        Width = 65
      end
      object gvMfgWorkloadSchedule: TcxGridDBColumn
        DataBinding.FieldName = 'Schedule'
        Width = 65
      end
      object gvMfgWorkloadSort_Task: TcxGridDBColumn
        DataBinding.FieldName = 'Sort_Task'
        Width = 65
      end
      object gvMfgWorkloadSort_Dept: TcxGridDBColumn
        DataBinding.FieldName = 'Sort_Dept'
        Width = 65
      end
      object gvMfgWorkloadTask_Time_MinsPerUnit: TcxGridDBColumn
        DataBinding.FieldName = 'Task_Time_MinsPerUnit'
        Width = 65
      end
      object gvMfgWorkloadTask_Time_UnitsPerHour: TcxGridDBColumn
        DataBinding.FieldName = 'Task_Time_UnitsPerHour'
        Width = 65
      end
      object gvMfgWorkloadBaseline_UnitsPerHour: TcxGridDBColumn
        DataBinding.FieldName = 'Baseline_UnitsPerHour'
        Width = 65
      end
      object gvMfgWorkloadWorkGroup: TcxGridDBColumn
        DataBinding.FieldName = 'WorkGroup'
        Width = 65
      end
      object gvMfgWorkloadEndRange: TcxGridDBColumn
        DataBinding.FieldName = 'EndRange'
        Width = 65
      end
      object gvMfgWorkloadAdjRange: TcxGridDBColumn
        DataBinding.FieldName = 'AdjRange'
        Width = 65
      end
      object gvMfgWorkloadAdj_By: TcxGridDBColumn
        DataBinding.FieldName = 'Adj_By'
        Width = 65
      end
      object gvMfgWorkloadAdj_Date: TcxGridDBColumn
        DataBinding.FieldName = 'Adj_Date'
        Width = 65
      end
    end
    object lvWorkLoad: TcxGridLevel
      GridView = tvWorkLoad
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 216
    Top = 202
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 288
    Top = 202
  end
  inherited tmrCheckUpdate: TTimer
    Left = 180
    Top = 202
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 144
    Top = 202
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdWorkLoad
      PageNumberFormat = pnfNumeral
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 250
      PrinterPage.Margins.Right = 450
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageFooter.RightTitle.Strings = (
        '[Page # of Pages #]')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45714.322048402780000000
      TimeFormat = 0
      OptionsSize.AutoWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdWorkLoad
    PopupMenus = <>
    Left = 252
    Top = 202
  end
  object SaveDialog1: TSaveDialog
    Left = 324
    Top = 202
  end
  object qryWorkLoad: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @TABLE TABLE (CalendarDays DATETIME, DayCount INT)'#13#10'INSE' +
      'RT INTO @TABLE'#13#10'SELECT TOP 15 CalendarDays, ROW_NUMBER () OVER(O' +
      'RDER BY CalendarDays) AS DayCount'#13#10'FROM Calendar '#13#10'WHERE OfficeW' +
      'orkdays = '#39'WorkDay'#39' '#13#10#9'AND CAST(CalendarDays AS DATE)>= CAST(GET' +
      'DATE() AS DATE)'#13#10#13#10#13#10'SELECT [ManufID]'#13#10'      ,[Task_ID]'#13#10'      ,' +
      '[TotalQty]'#13#10'      ,[CompletedQty]'#13#10'      ,[RemainingQty]'#13#10'      ' +
      ',[TaskTime]'#13#10'      ,[Baseline]'#13#10'      ,[ActualBaseline]'#13#10'      ,' +
      '[CumulativeTask]'#13#10'      ,[PercentComplete]'#13#10'      ,[Schedule]'#13#10' ' +
      '     ,[OldValue]'#13#10'      ,[Adj_Task]'#13#10'      ,[WorkHours]'#13#10'      ,' +
      '[Group_Comments]'#13#10'      ,[Finish_Wood_Type]'#13#10'      ,[Finish_Fini' +
      'sh_Type]'#13#10'      ,[Finish_Finish_Color]'#13#10'      ,[DeptCumulativeTa' +
      'sk]'#13#10'      ,[CumulativeTaskExclEng]'#13#10'      ,[LastUpdated_Date]'#13#10 +
      '      ,[WorkCell]'#13#10'      ,[Task_Group]'#13#10'      ,[Task_Type]'#13#10'    ' +
      '  ,[StartRange]'#13#10'      ,[Sort_Task]'#13#10'      ,[Sort_Dept]'#13#10'      ,' +
      '[Task_Time_MinsPerUnit]'#13#10'      ,[Task_Time_UnitsPerHour]'#13#10'      ' +
      ',[Baseline_UnitsPerHour]'#13#10'      ,[WorkGroup]'#13#10'      ,[Calc_Field' +
      ']'#13#10'      ,[Calc_Variable]'#13#10'      ,[JobSchedule_Adj]'#13#10'      ,[Job' +
      'Schedule]'#13#10'      ,[Committed_Delivery_Date]'#13#10'      ,[JobID]'#13#10'   ' +
      '   ,[JobNum]'#13#10'      ,[Part]'#13#10'      ,[Sales_Class]'#13#10'      ,[Mfg_S' +
      'tart]'#13#10'      ,[Construction_Type]'#13#10'      ,[Wood_Type_Final]'#13#10'   ' +
      '   ,[Orders]'#13#10'      ,[Finish_Type]'#13#10'      ,[Doors_Due]'#13#10'      ,[' +
      'Contractor]'#13#10'      ,[Job_Name]'#13#10'      ,[Sales_Initial]'#13#10'      ,[' +
      'MasterSchedule_Comment]'#13#10'      ,[Num_of_cabs_grey]'#13#10'      ,[Num_' +
      'of_cabs_yellow]'#13#10'      ,[MfgEng_Comments]'#13#10'      ,[Bodies]'#13#10'    ' +
      '  ,[ActualBodies]'#13#10'      ,[WeekDays]'#13#10'      ,[MfgWorkHours]'#13#10'   ' +
      '   ,[FinishAsOne]'#13#10'      ,[IsTaskLate]'#13#10'      ,[TaskLateDays]'#13#10' ' +
      '     ,[JobComments]'#13#10'      ,[Critical]'#13#10'      ,[ActualCumulative' +
      'Task]'#13#10'      ,[ActualDeptCumulativeTask]'#13#10'      ,[ActualCumulati' +
      'veTaskExclEng]'#13#10'      ,[ProductivityPercent]'#13#10'      ,[TrueCumula' +
      'tive]'#13#10'      ,[TrueDeptCumulative]'#13#10'      ,[PartType]'#13#10'      ,[P' +
      'artID]'#13#10'      ,[PartDescription]'#13#10'      ,[Num_of_Cabs_Finishing]' +
      #13#10'      ,[Num_Of_Cabs]'#13#10'      ,[PartsQtyID]'#13#10'      ,[Closed_by_M' +
      'fg]'#13#10'      ,[Finalized_Sales]'#13#10'      ,[Door_Vendor]'#13#10'      ,[Che' +
      'ckThis]'#13#10'      ,[LateReason]'#13#10'      ,[CADTool]'#13#10'      ,[TaskDepa' +
      'rtmentID]'#13#10'      ,[Department]'#13#10#9'  ,CASE '#13#10#9#9'WHEN Schedule = '#39'(0' +
      '0) Today'#39' THEN (SELECT CalendarDays FROM @TABLE WHERE DayCount =' +
      ' 1)'#13#10#9#9'WHEN Schedule = '#39'(01) Tomorrow'#39' THEN (SELECT CalendarDays' +
      ' FROM @TABLE WHERE DayCount = 2)'#13#10#9#9'WHEN Schedule = '#39'(02) Two Da' +
      'ys Out'#39' THEN (SELECT CalendarDays FROM @TABLE WHERE DayCount = 3' +
      ')'#13#10#9#9'WHEN Schedule = '#39'(03) Three Days Out'#39' THEN (SELECT Calendar' +
      'Days FROM @TABLE WHERE DayCount = 4)'#13#10#9#9'WHEN Schedule = '#39'(04) Fo' +
      'ur Days Out'#39' THEN (SELECT CalendarDays FROM @TABLE WHERE DayCoun' +
      't = 5)'#13#10#9#9'WHEN Schedule = '#39'(05) Five Days Out'#39' THEN (SELECT Cale' +
      'ndarDays FROM @TABLE WHERE DayCount = 6)'#13#10#9#9'WHEN Schedule = '#39'(06' +
      ') Six Days Out'#39' THEN (SELECT CalendarDays FROM @TABLE WHERE DayC' +
      'ount = 7) '#13#10#9#9'WHEN Schedule = '#39'(07) Seven Days Out'#39' THEN (SELECT' +
      ' CalendarDays FROM @TABLE WHERE DayCount = 8)'#13#10#9#9'WHEN Schedule =' +
      ' '#39'(08) Eight Days Out'#39' THEN (SELECT CalendarDays FROM @TABLE WHE' +
      'RE DayCount = 9)'#13#10#9#9'WHEN Schedule = '#39'(09) Nine Days Out'#39' THEN (S' +
      'ELECT CalendarDays FROM @TABLE WHERE DayCount = 10)'#13#10#9'  END AS S' +
      'cheduleDate'#13#10#9',CASE WHEN StartRange <= 0 AND'#13#10#9#9'CAST(Mfg_Start A' +
      'S DATE)  > CAST(GETDATE() AS DATE)THEN '#39'True'#39' ELSE '#39'False'#39' END A' +
      'S EarlyFlag'#13#10'  FROM [mpcs].[dbo].[Mfg_Workload]'#13#10'  '
    Parameters = <>
    Left = 152
    Top = 368
  end
  object dsWorkLoad: TDataSource
    DataSet = qryWorkLoad
    Left = 152
    Top = 424
  end
end
