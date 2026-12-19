object frmTasks: TfrmTasks
  Left = 0
  Top = 0
  Caption = 'Tasks'
  ClientHeight = 823
  ClientWidth = 1829
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 15
  object grdTasks: TcxGrid
    Left = 0
    Top = 42
    Width = 1829
    Height = 781
    Align = alClient
    TabOrder = 0
    object tvTasks: TcxGridDBTableView
      OnEditing = tvTasksEditing
      DataController.DataSource = dsTasks
      DataController.KeyFieldNames = 'ManufID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvTasksSort_Dept
        end
        item
          Format = ',0.00'
          Kind = skSum
          Position = spFooter
          Column = tvTasksTotalBaselineHours
        end
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvTasksDepartment
        end
        item
          Format = ',0;-0'
          Kind = skSum
          Position = spFooter
          Column = tvTasksAdjTask
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvTasksTotalTaskQty
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvTasksCompletedTaskQty
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvTasksSort_Dept
        end
        item
          Format = ',0.00'
          Kind = skSum
          Column = tvTasksTotalBaselineHours
        end
        item
          Format = ',0'
          Kind = skCount
          Column = tvTasksDepartment
        end
        item
          Format = ',0;,-0'
          Kind = skSum
          Column = tvTasksAdjTask
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvTasksTotalTaskQty
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvTasksCompletedTaskQty
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.ColumnAutoWidth = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmMixedConstruction.styOdd
      Styles.Header = dmMixedConstruction.styBold
      object tvTasksManufID: TcxGridDBColumn
        Caption = 'Manuf ID'
        DataBinding.FieldName = 'ManufID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvTasksJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvTasksPartID: TcxGridDBColumn
        DataBinding.FieldName = 'PartID'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvTasksConstructionType: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'ConstructionType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvTasksPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 145
      end
      object tvTasksFinishType: TcxGridDBColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'FinishType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvTasksLaborID: TcxGridDBColumn
        Caption = 'Labor ID'
        DataBinding.FieldName = 'LaborID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvTasksDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 140
      end
      object tvTasksSort_Dept: TcxGridDBColumn
        Caption = 'Department(Sort)'
        DataBinding.FieldName = 'Sort_Dept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupIndex = 0
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 141
      end
      object tvTasksComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvTasksWorkCell: TcxGridDBColumn
        Caption = 'Work Cell'
        DataBinding.FieldName = 'WorkCell'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 69
      end
      object tvTasksTask_Group: TcxGridDBColumn
        Caption = 'Work Station'
        DataBinding.FieldName = 'Task_Group'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvTasksTask_Type: TcxGridDBColumn
        Caption = 'Task Type'
        DataBinding.FieldName = 'Task_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 137
      end
      object tvTasksTotalTaskQty: TcxGridDBColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'TotalTaskQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 92
      end
      object tvTasksCompletedTaskQty: TcxGridDBColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'CompletedTaskQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 87
      end
      object tvTasksRemainingTaskQty: TcxGridDBColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'RemainingTaskQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvTasksPercentComplete: TcxGridDBColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 88
      end
      object tvTasksTotalBaselineMins: TcxGridDBColumn
        Caption = 'Total Baseline Mins'
        DataBinding.FieldName = 'TotalBaselineMins'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 88
      end
      object tvTasksTotalBaselineHours: TcxGridDBColumn
        Caption = 'Total Baseline Hours'
        DataBinding.FieldName = 'TotalBaselineHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 89
      end
      object tvTasksPartType: TcxGridDBColumn
        DataBinding.FieldName = 'PartType'
        Visible = False
        Width = 100
      end
      object tvTasksWorkStation: TcxGridDBColumn
        DataBinding.FieldName = 'WorkStation'
        Visible = False
        Width = 100
      end
      object tvTasksSchedule: TcxGridDBColumn
        DataBinding.FieldName = 'Schedule'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvTasksStartRange: TcxGridDBColumn
        Caption = 'Task Start'
        DataBinding.FieldName = 'StartRange'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 66
      end
      object tvTasksJobSchedule_Adj: TcxGridDBColumn
        Caption = 'Task Schedule'
        DataBinding.FieldName = 'JobSchedule_Adj'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 66
      end
      object tvTasksActualCumulativeTaskExclEng: TcxGridDBColumn
        Caption = 'Adjusted Cumulative Total'
        DataBinding.FieldName = 'ActualCumulativeTaskExclEng'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 89
      end
      object tvTasksAdjTask: TcxGridDBColumn
        Caption = 'Adj. Task'
        DataBinding.FieldName = 'Adj_Task'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;-,0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 66
      end
    end
    object lvTasks: TcxGridLevel
      Caption = 'Tasks'
      GridView = tvTasks
    end
  end
  object ActionToolBar1: TActionToolBar
    Left = 0
    Top = 0
    Width = 1829
    Height = 42
    ActionManager = ActionManager1
    Caption = 'ActionToolBar1'
    Color = clMenuBar
    ColorMap.DisabledFontColor = 10461087
    ColorMap.HighlightColor = clWhite
    ColorMap.BtnSelectedFont = clBlack
    ColorMap.UnusedColor = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    Spacing = 0
  end
  object qryTasks: TFDQuery
    Connection = dmMixedConstruction.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'SELECT '
      #9'TQ.ManufID'
      #9',TQ.JobID'
      #9',TQ.PartID'
      #9',CAST(TQ.Task_ID AS INT) AS LaborID'
      #9',TQ.TotalQty AS TotalTaskQty'
      #9',TQ.RemainingQty AS RemainingTaskQty'
      #9',TQ.PercentComplete'
      #9',TQ.Schedule'
      #9',TQ.Adj_Task'
      #9',TQ.CompletedQty AS CompletedTaskQty'
      #9',CP.Part'
      #9',CP.PartType'
      #9',CP.FinishType'
      #9',CP.ConstructionType'
      #9',MT.Sort_Dept'
      #9',MT.WorkStation'
      #9',MT.Task_Type'
      #9',MT.WorkCell'
      #9',MT.Task_Group'
      #9',MT.Department'
      #9',TQ.TotalQty / MT.Baseline_UnitsPerHour AS TotalBaselineHours'
      
        #9',(TQ.TotalQty / MT.Baseline_UnitsPerHour) * 60 AS TotalBaseline' +
        'Mins'
      #9',TQ.ActualCumulativeTaskExclEng'
      #9',MT.StartRange'
      
        #9',(SELECT JobSchedule FROM PCJObData WHERE ID = TQ.JobID) - MT.S' +
        'tartRange - ISNULL(TQ.Adj_Task, 0) AS JobSchedule_Adj'
      #9',CAST(PQ.Comments AS VARCHAR(500)) AS Comments'
      'FROM [Manuf_Task_Quantities]  TQ'
      
        #9'LEFT OUTER JOIN _vMfgConstructionParts CP ON CP.PartID = TQ.Par' +
        'tID'
      #9'INNER JOIN _vMfgTasks MT ON MT.LaborID = TQ.Task_ID'
      
        #9'LEFT OUTER JOIN _MfgPartsQty PQ ON PQ.PartsQtyID = TQ.PartsQtyI' +
        'D'
      'WHERE TQ.JobID  = @JOBID')
    Left = 248
    Top = 144
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 408731
      end>
  end
  object dsTasks: TDataSource
    DataSet = qryTasks
    Left = 328
    Top = 144
  end
  object ActionManager1: TActionManager
    ActionBars = <
      item
        Items = <
          item
            Action = acExpandAll
            Caption = '&Expand All'
            ImageIndex = 1
          end
          item
            Action = acCollapseAll
            Caption = '&Collapse All'
            ImageIndex = 0
          end>
        ActionBar = ActionToolBar1
      end>
    Images = dmMixedConstruction.cxImageList1
    Left = 152
    Top = 216
    StyleName = 'Platform Default'
    object acExpandAll: TAction
      Caption = 'Expand All'
      ImageIndex = 1
      OnExecute = acExpandAllExecute
    end
    object acCollapseAll: TAction
      Caption = 'Collapse All'
      ImageIndex = 0
      OnExecute = acCollapseAllExecute
    end
  end
end
