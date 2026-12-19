object frmWorkload2: TfrmWorkload2
  Left = 2145
  Top = 105
  Caption = 'Manufacturing Department: Workstation Schedule'
  ClientHeight = 925
  ClientWidth = 1056
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object cxGrid1: TcxGrid
    Left = 0
    Top = 41
    Width = 1056
    Height = 884
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.ScrollbarMode = sbmClassic
    object gvWorkloadReport3: TcxGridDBTableView
      OnKeyDown = gvWorkloadReport3KeyDown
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
      FilterBox.Visible = fvAlways
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = gvWorkloadReport3Editing
      OnEditKeyDown = gvWorkloadReport3EditKeyDown
      OnGetCellHeight = gvWorkloadReport3GetCellHeight
      DataController.DataSource = dmMfgQuantities.dsWorkload2
      DataController.Filter.OnChanged = gvWorkloadReport3DataControllerFilterChanged
      DataController.KeyFieldNames = 'ManufID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = gvWorkloadReport3RemainingQty
        end
        item
          Format = '0.0 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvWorkloadReport3BaselineHrs_Remaining
        end
        item
          Format = '0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvWorkloadReport3Task_Hours_Remaining
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = gvWorkloadReport3RemainingQty
        end
        item
          Format = '0.0 Hrs'
          Kind = skAverage
          Position = spFooter
          Column = gvWorkloadReport3MfgWorkHours
        end
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvWorkloadReport3JobNum
        end
        item
          Format = '0.0 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvWorkloadReport3ActualBaseline
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = gvWorkloadReport3JobNum
        end
        item
          Format = '0.0 Hrs'
          Kind = skSum
          Column = gvWorkloadReport3BaselineHrs_Remaining
        end
        item
          Format = '0.0 Hrs'
          Kind = skSum
          Column = gvWorkloadReport3ActualBaseline
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.Content = dmMfgQuantities.cxStyle21
      Styles.Header = dmMfgQuantities.cxStyle21
      OnColumnHeaderClick = gvWorkloadReport3ColumnHeaderClick
      OnCustomDrawColumnHeader = gvWorkloadReport3CustomDrawColumnHeader
      object gvWorkloadReport3ManufID: TcxGridDBColumn
        Caption = 'Manuf ID'
        DataBinding.FieldName = 'ManufID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvWorkloadReport3Task_ID: TcxGridDBColumn
        Caption = 'Labor ID'
        DataBinding.FieldName = 'Task_ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvWorkloadReport3JobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvWorkloadReport3JobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 46
      end
      object gvWorkloadReport3Part: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object gvWorkloadReport3JobName: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object gvWorkloadReport3Sales_Class: TcxGridDBColumn
        DataBinding.FieldName = 'Sales_Class'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvWorkloadReport3Mfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvWorkloadReport3Mfg_StartGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 69
      end
      object gvWorkloadReport3Orders: TcxGridDBColumn
        DataBinding.FieldName = 'Orders'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvWorkloadReportOrdersStylesGetContentStyle
        Width = 44
      end
      object gvWorkloadReport3FinishAsOne: TcxGridDBColumn
        Caption = 'Finish w/ Job'
        DataBinding.FieldName = 'FinishAsOne'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvWorkloadReport3FinishAsOneStylesGetContentStyle
        Width = 45
      end
      object gvWorkloadReport3TotalQty: TcxGridDBColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'TotalQty'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvWorkloadReport3PercentComplete: TcxGridDBColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'PercentComplete'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Properties.OnValidate = gvWorkloadReportPercentCompletePropertiesValidate
        OnGetDisplayText = gvMfgWOScorecardMfgPercentGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object gvWorkloadReport3Finish_Wood_Type: TcxGridDBColumn
        Caption = 'Wood Type'
        DataBinding.FieldName = 'Finish_Wood_Type'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvWorkloadReport3Wood_Type_Final: TcxGridDBColumn
        Caption = 'Job Wood Type'
        DataBinding.FieldName = 'Wood_Type_Final'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 89
      end
      object gvWorkloadReport3Finish_Finish_Type: TcxGridDBColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Finish_Type'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvWorkloadReport3Finish_Finish_Color: TcxGridDBColumn
        Caption = 'Finish Color'
        DataBinding.FieldName = 'Finish_Finish_Color'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvWorkloadReport3Task_Type: TcxGridDBColumn
        Caption = 'Task Type'
        DataBinding.FieldName = 'Task_Type'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvWorkloadReport3Construction_Type: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvWorkloadReport3Department: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvWorkloadReport3Sort_Dept: TcxGridDBColumn
        AlternateCaption = 'Department'
        Caption = 'Department'
        DataBinding.FieldName = 'Sort_Dept'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvWorkloadReport3WorkCell: TcxGridDBColumn
        Caption = 'Workcell'
        DataBinding.FieldName = 'WorkCell'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvWorkloadReport3WorkGroup: TcxGridDBColumn
        Caption = 'Workgroup'
        DataBinding.FieldName = 'WorkGroup'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvWorkloadReport3Task_Group: TcxGridDBColumn
        Caption = 'Workstation'
        DataBinding.FieldName = 'Task_Group'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 180
      end
      object gvWorkloadReport3Sort_Task: TcxGridDBColumn
        Caption = 'Sort Task'
        DataBinding.FieldName = 'Sort_Task'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvWorkloadReport3Task_Time_MinsPerUnit: TcxGridDBColumn
        Caption = 'Task Time (Mins/Unit)'
        DataBinding.FieldName = 'Task_Time_MinsPerUnit'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvWorkloadReport3Task_Time_UnitsPerHour: TcxGridDBColumn
        Caption = 'Task Time (Units/Hour)'
        DataBinding.FieldName = 'Task_Time_UnitsPerHour'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvWorkloadReport3Baseline_UnitsPerHour: TcxGridDBColumn
        Caption = 'Baseline (Units/Hour)'
        DataBinding.FieldName = 'Baseline_UnitsPerHour'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvWorkloadReport3Finish_Type: TcxGridDBColumn
        Caption = 'Job Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvWorkloadReport3RemainingQty: TcxGridDBColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'RemainingQty'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkloadReport3CompletedQty: TcxGridDBColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'CompletedQty'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvWorkloadReport3OldValue: TcxGridDBColumn
        Caption = 'Old Value'
        DataBinding.FieldName = 'OldValue'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvWorkloadReport3Task_Hours_Remaining: TcxGridDBColumn
        Caption = 'Remaining Task Hours'
        DataBinding.FieldName = 'TaskTime'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkloadReport3BaselineHrs_Remaining: TcxGridDBColumn
        Caption = 'Remaining Baseline'
        DataBinding.FieldName = 'Baseline'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.0 0)'
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 67
      end
      object gvWorkloadReport3ActualBaseline: TcxGridDBColumn
        Caption = 'Adjusted Remaining Baseline'
        DataBinding.FieldName = 'ActualBaseline'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.0 0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvWorkloadReport3JobSchedule: TcxGridDBColumn
        Caption = 'Job Schedule'
        DataBinding.FieldName = 'JobSchedule'
        DataBinding.IsNullValueType = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvWorkloadReport3StartRange: TcxGridDBColumn
        Caption = 'Task Start'
        DataBinding.FieldName = 'StartRange'
        DataBinding.IsNullValueType = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvWorkloadReport3JobSchedule_Adj: TcxGridDBColumn
        Caption = 'Task Schedule'
        DataBinding.FieldName = 'JobSchedule_Adj'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.0;-0.0'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvWorkloadReport3WeekDays: TcxGridDBColumn
        DataBinding.FieldName = 'WeekDays'
        DataBinding.IsNullValueType = True
        Visible = False
        Width = 100
      end
      object gvWorkloadReport3Committed_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvWorkloadReport3Committed_Delivery_DateGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkloadReport3StartRange2: TcxGridDBColumn
        DataBinding.FieldName = 'StartRange'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkloadReport3EndRange: TcxGridDBColumn
        DataBinding.FieldName = 'EndRange'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkloadReport3Schedule: TcxGridDBColumn
        DataBinding.FieldName = 'Schedule'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvWorkloadReport3ScheduleStylesGetContentStyle
        Width = 81
      end
      object gvWorkloadReport3TaskLateDays: TcxGridDBColumn
        Caption = 'Days Late'
        DataBinding.FieldName = 'TaskLateDays'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',#'
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object gvWorkloadReport3MfgWorkHours: TcxGridDBColumn
        Caption = 'Mfg Hours'
        DataBinding.FieldName = 'MfgWorkHours'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvWorkloadReport3MfgEng_Comments: TcxGridDBColumn
        Caption = 'Mfg Eng Comments'
        DataBinding.FieldName = 'MfgEng_Comments'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object gvWorkloadReport3Num_of_Cabs: TcxGridDBColumn
        Caption = '# of Cabs'
        DataBinding.FieldName = 'Num_of_Cabs'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvWorkloadReport3Num_of_cabs_grey: TcxGridDBColumn
        Caption = '# of Grey Cabs'
        DataBinding.FieldName = 'Num_of_cabs_grey'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvWorkloadReport3Num_of_cabs_yellow: TcxGridDBColumn
        Caption = '# of Yellow Cabs'
        DataBinding.FieldName = 'Num_of_cabs_yellow'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvWorkloadReport3CumulativeTask: TcxGridDBColumn
        Caption = 'Task Cumulative Total'
        DataBinding.FieldName = 'CumulativeTask'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvWorkloadReport3ActualCumulativeTask: TcxGridDBColumn
        Caption = 'Adjusted Task Cumulative Total'
        DataBinding.FieldName = 'TrueCumulative'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
      end
      object gvWorkloadReport3DeptCumulativeTask: TcxGridDBColumn
        Caption = 'Cumulative by Dept'
        DataBinding.FieldName = 'DeptCumulativeTask'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 82
      end
      object gvWorkloadReport3ActualDeptCumulativeTask: TcxGridDBColumn
        Caption = 'Adjusted Cumulative by Dept'
        DataBinding.FieldName = 'ActualDeptCumulativeTask'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 82
      end
      object gvWorkloadReport3CumulativeTaskExclEng: TcxGridDBColumn
        Caption = 'Shop Floor Cumulative Total'
        DataBinding.FieldName = 'CumulativeTaskExclEng'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvWorkloadReport3ActualCumulativeTaskExclEng: TcxGridDBColumn
        Caption = 'Adjusted Shop Cumulative Total'
        DataBinding.FieldName = 'ActualCumulativeTaskExclEng'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvWorkloadReport3CheckThis: TcxGridDBColumn
        Caption = 'Check'
        DataBinding.FieldName = 'CheckThis'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvWorkloadReport3Group_Comments: TcxGridDBColumn
        Caption = 'Comments'
        DataBinding.FieldName = 'Group_Comments'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object gvWorkloadReport3Closed_by_Mfg: TcxGridDBColumn
        Caption = 'Closed by Mfg'
        DataBinding.FieldName = 'Closed_by_Mfg'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvWorkloadReport3Num_of_Cabs_Finishing: TcxGridDBColumn
        Caption = '# of Cabs Finishing'
        DataBinding.FieldName = 'Num_of_Cabs_Finishing'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvWorkloadReport3IsTaskLate: TcxGridDBColumn
        Caption = 'Late Task'
        DataBinding.FieldName = 'IsTaskLate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object gvWorkloadReport3JobComments: TcxGridDBColumn
        Caption = 'Job Comments'
        DataBinding.FieldName = 'JobComments'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object gvWorkloadReport3ProductivityPercent: TcxGridDBColumn
        Caption = 'Productivity %'
        DataBinding.FieldName = 'ProductivityPercent'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        OnGetDisplayText = gvWorkloadReport3ProductivityPercentGetDisplayText
        HeaderAlignmentHorz = taCenter
      end
      object gvWorkloadReport3PartType: TcxGridDBColumn
        Caption = 'Part Type'
        DataBinding.FieldName = 'PartType'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvWorkloadReport3PartID: TcxGridDBColumn
        Caption = 'Part ID'
        DataBinding.FieldName = 'PartID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvWorkloadReport3PartDescription: TcxGridDBColumn
        Caption = 'Part Description'
        DataBinding.FieldName = 'PartDescription'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvWorkloadReport3Finalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales Date'
        DataBinding.FieldName = 'Finalized_Sales'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkloadReport3Door_Vendor: TcxGridDBColumn
        Caption = 'Door Vendor'
        DataBinding.FieldName = 'Door_Vendor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvWorkloadReport3Doors_Due: TcxGridDBColumn
        Caption = 'Doors Due Date'
        DataBinding.FieldName = 'Doors_Due'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.SaveTime = False
        Properties.ShowTime = False
        Visible = False
        OnGetDisplayText = gvWorkloadReport3Mfg_StartGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 69
      end
    end
    object gvMfgWorkload: TcxGridDBTableView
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
      DataController.DataSource = dmMfgQuantities.dsWorkload
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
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
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object gvMfgWorkloadJobSchedule_Adj: TcxGridDBColumn
        DataBinding.FieldName = 'JobSchedule_Adj'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object gvMfgWorkloadBaseline: TcxGridDBColumn
        DataBinding.FieldName = 'Baseline'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object gvMfgWorkloadCumulative: TcxGridDBColumn
        DataBinding.FieldName = 'Cumulative'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object gvMfgWorkloadExpr1: TcxGridDBColumn
        DataBinding.FieldName = 'Expr1'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object gvMfgWorkloadJobNum: TcxGridDBColumn
        DataBinding.FieldName = 'JobNum'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object gvMfgWorkloadPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object gvMfgWorkloadSales_Class: TcxGridDBColumn
        DataBinding.FieldName = 'Sales_Class'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object gvMfgWorkloadMfg_Start: TcxGridDBColumn
        DataBinding.FieldName = 'Mfg_Start'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object gvMfgWorkloadOrders: TcxGridDBColumn
        DataBinding.FieldName = 'Orders'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object gvMfgWorkloadConstruction_Type: TcxGridDBColumn
        DataBinding.FieldName = 'Construction_Type'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object gvMfgWorkloadWood_Type_Final: TcxGridDBColumn
        DataBinding.FieldName = 'Wood_Type_Final'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object gvMfgWorkloadFinish_Type: TcxGridDBColumn
        DataBinding.FieldName = 'Finish_Type'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object gvMfgWorkloadWeekDays: TcxGridDBColumn
        DataBinding.FieldName = 'WeekDays'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object gvMfgWorkloadCommitted_Delivery_Date: TcxGridDBColumn
        DataBinding.FieldName = 'Committed_Delivery_Date'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object gvMfgWorkloadJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object gvMfgWorkloadTask_ID: TcxGridDBColumn
        DataBinding.FieldName = 'Task_ID'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object gvMfgWorkloadTotalQty: TcxGridDBColumn
        DataBinding.FieldName = 'TotalQty'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object gvMfgWorkloadCompletedQty: TcxGridDBColumn
        DataBinding.FieldName = 'CompletedQty'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object gvMfgWorkloadRemainingQty: TcxGridDBColumn
        DataBinding.FieldName = 'RemainingQty'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object gvMfgWorkloadTaskTime: TcxGridDBColumn
        DataBinding.FieldName = 'TaskTime'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object gvMfgWorkloadDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object gvMfgWorkloadWorkCell: TcxGridDBColumn
        DataBinding.FieldName = 'WorkCell'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object gvMfgWorkloadTask_Group: TcxGridDBColumn
        DataBinding.FieldName = 'Task_Group'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object gvMfgWorkloadTask_Type: TcxGridDBColumn
        DataBinding.FieldName = 'Task_Type'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object gvMfgWorkloadJobSchedule: TcxGridDBColumn
        DataBinding.FieldName = 'JobSchedule'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object gvMfgWorkloadStartRange: TcxGridDBColumn
        DataBinding.FieldName = 'StartRange'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object gvMfgWorkloadPercentComplete: TcxGridDBColumn
        DataBinding.FieldName = 'PercentComplete'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object gvMfgWorkloadSchedule: TcxGridDBColumn
        DataBinding.FieldName = 'Schedule'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object gvMfgWorkloadSort_Task: TcxGridDBColumn
        DataBinding.FieldName = 'Sort_Task'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object gvMfgWorkloadSort_Dept: TcxGridDBColumn
        DataBinding.FieldName = 'Sort_Dept'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object gvMfgWorkloadTask_Time_MinsPerUnit: TcxGridDBColumn
        DataBinding.FieldName = 'Task_Time_MinsPerUnit'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object gvMfgWorkloadTask_Time_UnitsPerHour: TcxGridDBColumn
        DataBinding.FieldName = 'Task_Time_UnitsPerHour'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object gvMfgWorkloadBaseline_UnitsPerHour: TcxGridDBColumn
        DataBinding.FieldName = 'Baseline_UnitsPerHour'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object gvMfgWorkloadWorkGroup: TcxGridDBColumn
        DataBinding.FieldName = 'WorkGroup'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object gvMfgWorkloadEndRange: TcxGridDBColumn
        DataBinding.FieldName = 'EndRange'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object gvMfgWorkloadAdjRange: TcxGridDBColumn
        DataBinding.FieldName = 'AdjRange'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object gvMfgWorkloadAdj_By: TcxGridDBColumn
        DataBinding.FieldName = 'Adj_By'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object gvMfgWorkloadAdj_Date: TcxGridDBColumn
        DataBinding.FieldName = 'Adj_Date'
        DataBinding.IsNullValueType = True
        Width = 65
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = gvWorkloadReport3
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1056
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 409
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmMfgQuantities.imgList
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
        GridLink = cxGrid1
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 49
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = cxGrid1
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
        GridLink = cxGrid1
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 270
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = cxGrid1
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
        Caption = 'Export to Excel'
        ImageIndex = 15
        OnClick = btnExportClick
      end
      object ToolButton5: TToolButton
        Left = 360
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 16
        Style = tbsSeparator
      end
      object btnLateReason: TToolButton
        Left = 368
        Top = 0
        Hint = 'Enter Late Reasons'
        Caption = 'Late Reason'
        ImageIndex = 43
        ParentShowHint = False
        ShowHint = True
        OnClick = btnLateReasonClick
      end
    end
    object rgDateRange: TcxRadioGroup
      Left = 531
      Top = 1
      Align = alLeft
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
      TabOrder = 1
      OnClick = rgDateRangeClick
      Height = 39
      Width = 275
    end
    object gbCompleteDate: TcxGroupBox
      Left = 806
      Top = 1
      Align = alLeft
      Caption = 'Complete Date'
      ParentBackground = False
      ParentColor = False
      TabOrder = 2
      Visible = False
      Height = 39
      Width = 224
      object btnToday: TSpeedButton
        Left = 88
        Top = 11
        Width = 65
        Height = 22
        GroupIndex = 1
        Down = True
        Caption = 'Today'
        OnClick = btnTodayClick
      end
      object btnYesterday: TSpeedButton
        Left = 155
        Top = 11
        Width = 65
        Height = 22
        GroupIndex = 1
        Caption = 'Yesterday'
        OnClick = btnYesterdayClick
      end
      object lblCompleteDate: TLabel
        Left = 8
        Top = 16
        Width = 68
        Height = 13
        Caption = '10/10/2017'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
    object lbDeptProductivity: TcxLabel
      Left = 410
      Top = 1
      Align = alLeft
      AutoSize = False
      Caption = ' Dept. Productivity:'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.Shadow = False
      Style.TransparentBorder = True
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.WordWrap = True
      Height = 39
      Width = 121
      AnchorX = 471
      AnchorY = 21
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 352
    Top = 162
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = cxGrid1
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 250
      PrinterPage.Margins.Right = 250
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageFooter.RightTitle.Strings = (
        '[Page # of Pages #]')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45399.534246932870000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <>
    Left = 170
    Top = 154
  end
  object SaveDialog1: TSaveDialog
    Left = 212
    Top = 154
  end
end
