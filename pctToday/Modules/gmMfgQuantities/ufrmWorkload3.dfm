object frmWorkload3: TfrmWorkload3
  Left = 2145
  Top = 105
  Caption = 'Manufacturing Department: Workstation Schedule'
  ClientHeight = 925
  ClientWidth = 1558
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  WindowState = wsMaximized
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object pnlPrint: TPanel
    Left = 0
    Top = 41
    Width = 1558
    Height = 884
    Align = alClient
    Caption = 'Printing...'
    TabOrder = 1
    object grdWorkLoad: TcxGrid
      Left = 1
      Top = 1
      Width = 1556
      Height = 882
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      LookAndFeel.Kind = lfUltraFlat
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvWorkLoad: TcxGridDBTableView
        OnKeyDown = tvWorkLoadKeyDown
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
        OnEditKeyDown = tvWorkLoadEditKeyDown
        OnGetCellHeight = tvWorkLoadGetCellHeight
        DataController.DataSource = dmMfgQuantities.dsWorkload2
        DataController.Filter.OnChanged = tvWorkLoadDataControllerFilterChanged
        DataController.KeyFieldNames = 'ManufID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = tvWorkLoadRemainingQty
          end
          item
            Format = '0.0 Hrs'
            Kind = skSum
            Position = spFooter
            Column = tvWorkLoadBaselineHrs_Remaining
          end
          item
            Format = '0.00 Hrs'
            Kind = skSum
            Position = spFooter
            Column = tvWorkLoadTask_Hours_Remaining
          end
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = tvWorkLoadRemainingQty
          end
          item
            Format = '0.0 Hrs'
            Kind = skAverage
            Position = spFooter
            Column = tvWorkLoadMfgWorkHours
          end
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvWorkLoadJobNum
          end
          item
            Format = '0.0 Hrs'
            Kind = skSum
            Position = spFooter
            Column = tvWorkLoadActualBaseline
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvWorkLoadJobNum
          end
          item
            Format = '0.0 Hrs'
            Kind = skSum
            Column = tvWorkLoadBaselineHrs_Remaining
          end
          item
            Format = '0.0 Hrs'
            Kind = skSum
            Column = tvWorkLoadActualBaseline
          end>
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
          Width = 62
        end
        object tvWorkLoadPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 40
        end
        object tvWorkLoadJobName: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvWorkLoadSales_Class: TcxGridDBColumn
          DataBinding.FieldName = 'Sales_Class'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvWorkLoadMfg_Start: TcxGridDBColumn
          Caption = 'Mfg Start'
          DataBinding.FieldName = 'Mfg_Start'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          SortIndex = 2
          SortOrder = soAscending
          Width = 69
        end
        object tvWorkLoadOrders: TcxGridDBColumn
          DataBinding.FieldName = 'Orders'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = gvWorkloadReportOrdersStylesGetContentStyle
          Width = 44
        end
        object tvWorkLoadFinishAsOne: TcxGridDBColumn
          Caption = 'Finish w/ Job'
          DataBinding.FieldName = 'FinishAsOne'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvWorkLoadFinishAsOneStylesGetContentStyle
          Width = 45
        end
        object tvWorkLoadTotalQty: TcxGridDBColumn
          Caption = 'Total Qty'
          DataBinding.FieldName = 'TotalQty'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0;(,0)'
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvWorkLoadPercentComplete: TcxGridDBColumn
          Caption = '% Complete'
          DataBinding.FieldName = 'PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          Properties.OnValidate = gvWorkloadReportPercentCompletePropertiesValidate
          OnGetDisplayText = gvMfgWOScorecardMfgPercentGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 64
        end
        object tvWorkLoadFinish_Wood_Type: TcxGridDBColumn
          Caption = 'Wood Type'
          DataBinding.FieldName = 'Finish_Wood_Type'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvWorkLoadWood_Type_Final: TcxGridDBColumn
          Caption = 'Job Wood Type'
          DataBinding.FieldName = 'Wood_Type_Final'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          HeaderAlignmentHorz = taCenter
          Width = 89
        end
        object tvWorkLoadFinish_Finish_Type: TcxGridDBColumn
          Caption = 'Finish Type'
          DataBinding.FieldName = 'Finish_Finish_Type'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvWorkLoadFinish_Finish_Color: TcxGridDBColumn
          Caption = 'Finish Color'
          DataBinding.FieldName = 'Finish_Finish_Color'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvWorkLoadTask_Type: TcxGridDBColumn
          Caption = 'Task Type'
          DataBinding.FieldName = 'Task_Type'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object tvWorkLoadConstruction_Type: TcxGridDBColumn
          Caption = 'Construction Type'
          DataBinding.FieldName = 'Construction_Type'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvWorkLoadDepartment: TcxGridDBColumn
          DataBinding.FieldName = 'Department'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object tvWorkLoadSort_Dept: TcxGridDBColumn
          AlternateCaption = 'Department'
          Caption = 'Department'
          DataBinding.FieldName = 'Sort_Dept'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvWorkLoadWorkCell: TcxGridDBColumn
          Caption = 'Workcell'
          DataBinding.FieldName = 'WorkCell'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvWorkLoadWorkGroup: TcxGridDBColumn
          Caption = 'Workgroup'
          DataBinding.FieldName = 'WorkGroup'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvWorkLoadTask_Group: TcxGridDBColumn
          Caption = 'Workstation'
          DataBinding.FieldName = 'Task_Group'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          Visible = False
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 180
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
        object tvWorkLoadFinish_Type: TcxGridDBColumn
          Caption = 'Job Finish Type'
          DataBinding.FieldName = 'Finish_Type'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 80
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
          Width = 75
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
        object tvWorkLoadTask_Hours_Remaining: TcxGridDBColumn
          Caption = 'Remaining Task Hours'
          DataBinding.FieldName = 'TaskTime'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          Visible = False
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWorkLoadBaselineHrs_Remaining: TcxGridDBColumn
          Caption = 'Remaining Baseline'
          DataBinding.FieldName = 'Baseline'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.0 0)'
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 67
        end
        object tvWorkLoadActualBaseline: TcxGridDBColumn
          Caption = 'Adjusted Remaining Baseline'
          DataBinding.FieldName = 'ActualBaseline'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.0 0)'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvWorkLoadJobSchedule: TcxGridDBColumn
          Caption = 'Job Schedule'
          DataBinding.FieldName = 'JobSchedule'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvWorkLoadStartRange: TcxGridDBColumn
          Caption = 'Task Start'
          DataBinding.FieldName = 'StartRange'
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvWorkLoadJobSchedule_Adj: TcxGridDBColumn
          Caption = 'Task Schedule'
          DataBinding.FieldName = 'JobSchedule_Adj'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.0;-0.0'
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvWorkLoadWeekDays: TcxGridDBColumn
          DataBinding.FieldName = 'WeekDays'
          Visible = False
          Width = 100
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
        object tvWorkLoadSchedule: TcxGridDBColumn
          DataBinding.FieldName = 'Schedule'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvWorkLoadScheduleStylesGetContentStyle
          Width = 81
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
        object tvWorkLoadMfgWorkHours: TcxGridDBColumn
          Caption = 'Mfg Hours'
          DataBinding.FieldName = 'MfgWorkHours'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvWorkLoadMfgEng_Comments: TcxGridDBColumn
          Caption = 'Mfg Eng Comments'
          DataBinding.FieldName = 'MfgEng_Comments'
          PropertiesClassName = 'TcxMemoProperties'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvWorkLoadNum_of_Cabs: TcxGridDBColumn
          Caption = '# of Cabs'
          DataBinding.FieldName = 'Num_of_Cabs'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvWorkLoadNum_of_cabs_grey: TcxGridDBColumn
          Caption = '# of Grey Cabs'
          DataBinding.FieldName = 'Num_of_cabs_grey'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvWorkLoadNum_of_cabs_yellow: TcxGridDBColumn
          Caption = '# of Yellow Cabs'
          DataBinding.FieldName = 'Num_of_cabs_yellow'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvWorkLoadCumulativeTask: TcxGridDBColumn
          Caption = 'Task Cumulative Total'
          DataBinding.FieldName = 'CumulativeTask'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvWorkLoadActualCumulativeTask: TcxGridDBColumn
          Caption = 'Adjusted Task Cumulative Total'
          DataBinding.FieldName = 'TrueCumulative'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 1
          SortOrder = soAscending
        end
        object tvWorkLoadDeptCumulativeTask: TcxGridDBColumn
          Caption = 'Cumulative by Dept'
          DataBinding.FieldName = 'DeptCumulativeTask'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taRightJustify
          Properties.DisplayFormat = ',0.00;(,0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 82
        end
        object tvWorkLoadActualDeptCumulativeTask: TcxGridDBColumn
          Caption = 'Adjusted Cumulative by Dept'
          DataBinding.FieldName = 'ActualDeptCumulativeTask'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 82
        end
        object tvWorkLoadCumulativeTaskExclEng: TcxGridDBColumn
          Caption = 'Shop Floor Cumulative Total'
          DataBinding.FieldName = 'CumulativeTaskExclEng'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvWorkLoadActualCumulativeTaskExclEng: TcxGridDBColumn
          Caption = 'Adjusted Shop Cumulative Total'
          DataBinding.FieldName = 'ActualCumulativeTaskExclEng'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvWorkLoadCheckThis: TcxGridDBColumn
          Caption = 'Check'
          DataBinding.FieldName = 'CheckThis'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvWorkLoadGroup_Comments: TcxGridDBColumn
          Caption = 'Comments'
          DataBinding.FieldName = 'Group_Comments'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvWorkLoadwoDescription: TcxGridDBColumn
          Caption = 'WO Missing Items'
          DataBinding.FieldName = 'woDescription'
          PropertiesClassName = 'TcxMemoProperties'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 200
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
        object tvWorkLoadNum_of_Cabs_Finishing: TcxGridDBColumn
          Caption = '# of Cabs Finishing'
          DataBinding.FieldName = 'Num_of_Cabs_Finishing'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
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
        object tvWorkLoadJobComments: TcxGridDBColumn
          Caption = 'Job Comments'
          DataBinding.FieldName = 'JobComments'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvWorkLoadProductivityPercent: TcxGridDBColumn
          Caption = 'Productivity %'
          DataBinding.FieldName = 'ProductivityPercent'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          Visible = False
          OnGetDisplayText = tvWorkLoadProductivityPercentGetDisplayText
          HeaderAlignmentHorz = taCenter
        end
        object tvWorkLoadPartType: TcxGridDBColumn
          Caption = 'Part Type'
          DataBinding.FieldName = 'PartType'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvWorkLoadPartID: TcxGridDBColumn
          Caption = 'Part ID'
          DataBinding.FieldName = 'PartID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvWorkLoadPartDescription: TcxGridDBColumn
          Caption = 'Part Description'
          DataBinding.FieldName = 'PartDescription'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvWorkLoadMasterSchedule_Comment: TcxGridDBColumn
          Caption = 'Master Schedule Comment'
          DataBinding.FieldName = 'MasterSchedule_Comment'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvWorkLoadFinalized_Sales: TcxGridDBColumn
          Caption = 'Finalized Sales Date'
          DataBinding.FieldName = 'Finalized_Sales'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWorkLoadDoor_Vendor: TcxGridDBColumn
          Caption = 'Door Vendor'
          DataBinding.FieldName = 'Door_Vendor'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvWorkLoadDoors_Due: TcxGridDBColumn
          Caption = 'Doors Due Date'
          DataBinding.FieldName = 'Doors_Due'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.SaveTime = False
          Properties.ShowTime = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 69
        end
        object tvWorkLoadLateReason: TcxGridDBColumn
          Caption = 'Late Reason'
          DataBinding.FieldName = 'LateReason'
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'Bad Material'
            'Employee Error'
            'Late in Department'
            'Machinery Problems'
            'Quality Problem'
            'Staffing'
            'Waiting on Material'
            'Other')
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvWorkLoadCommitted_Delivery_Date: TcxGridDBColumn
          Caption = 'Committed Delivery Date'
          DataBinding.FieldName = 'Committed_Delivery_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          OnGetDisplayText = tvWorkLoadCommitted_Delivery_DateGetDisplayText
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvWorkLoadCommitted_Delivery_DateStylesGetContentStyle
          Width = 75
        end
        object tvWorkLoadCADTool: TcxGridDBColumn
          Caption = 'CAD Tool'
          DataBinding.FieldName = 'CADTool'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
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
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1558
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 0
    DesignSize = (
      1558
      41)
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
        GridLink = grdWorkLoad
      end
      object btnResetGrid: TPCTResetGrid
        Left = 49
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'btnResetGrid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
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
      object btnExpandAll: TPCTExpandAll
        Left = 270
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'btnExpandAll'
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
        Visible = False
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
      TabOrder = 3
      Height = 39
      Width = 121
      AnchorX = 471
      AnchorY = 21
    end
    object btnPrint: TcxButton
      Left = 1490
      Top = 10
      Width = 58
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Print'
      PopupMenu = PopupMenu1
      TabOrder = 4
      OnClick = btnPrintClick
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
      Component = grdWorkLoad
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 250
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 250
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
      ReportDocument.CreationDate = 45659.289126701390000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdWorkLoad
    PopupMenus = <>
    Left = 170
    Top = 154
  end
  object SaveDialog1: TSaveDialog
    Left = 212
    Top = 154
  end
  object PopupMenu1: TPopupMenu
    Left = 952
    Top = 169
    object Preview1: TMenuItem
      Caption = 'Preview'
      OnClick = Preview1Click
    end
    object Preview2: TMenuItem
      Caption = 'Print'
      Checked = True
      Default = True
      OnClick = Preview2Click
    end
  end
end
