object frmUncompletedTasks: TfrmUncompletedTasks
  Left = 0
  Top = 0
  Caption = 'Uncompleted Tasks'
  ClientHeight = 487
  ClientWidth = 1193
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1193
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 1048
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 78
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmMfgQuantities.imgList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object ToolButton2: TToolButton
        Left = 39
        Top = 0
        Action = acCancel
      end
    end
  end
  object grdTasks: TcxGrid
    Left = 0
    Top = 41
    Width = 1193
    Height = 446
    Align = alClient
    TabOrder = 1
    ExplicitLeft = 8
    ExplicitTop = 47
    ExplicitWidth = 985
    ExplicitHeight = 537
    object tvTasks: TcxGridDBTableView
      OnEditing = tvTasksEditing
      DataController.DataSource = dsTasks
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ManufID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvTasksSort_Dept
        end>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmMfgQuantities.styOdder
      OnCustomDrawColumnHeader = tvTasksCustomDrawColumnHeader
      object tvTasksManufID: TcxGridDBColumn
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
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvTasksPartID: TcxGridDBColumn
        DataBinding.FieldName = 'PartID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvTasksLaborID: TcxGridDBColumn
        DataBinding.FieldName = 'LaborID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvTasksSort_Dept: TcxGridDBColumn
        Caption = 'Department'
        DataBinding.FieldName = 'Sort_Dept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 155
      end
      object tvTasksWorkStation: TcxGridDBColumn
        DataBinding.FieldName = 'WorkStation'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 200
      end
      object tvTasksTask_Type: TcxGridDBColumn
        Caption = 'Task Type'
        DataBinding.FieldName = 'Task_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 2
        SortOrder = soAscending
        Width = 160
      end
      object tvTasksTotalTaskQty: TcxGridDBColumn
        Caption = 'Total Task Qty'
        DataBinding.FieldName = 'TotalTaskQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvTasksRemainingTaskQty: TcxGridDBColumn
        Caption = 'Remaining Task Qty'
        DataBinding.FieldName = 'RemainingTaskQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvTasksCompletedTaskQty: TcxGridDBColumn
        Caption = 'Completed Task Qty'
        DataBinding.FieldName = 'CompletedTaskQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvTasksComplete: TcxGridDBColumn
        DataBinding.FieldName = 'Complete'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        Width = 63
      end
      object tvTasksPercentComplete: TcxGridDBColumn
        Caption = 'Percent Complete'
        DataBinding.FieldName = 'PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = tvTasksPercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvTasksTaskCompleteDate: TcxGridDBColumn
        Caption = 'Task Complete Date'
        DataBinding.FieldName = 'TaskCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvTasksPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 220
      end
      object tvTasksFinishType: TcxGridDBColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'FinishType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 113
      end
      object tvTasksTask_Group: TcxGridDBColumn
        Caption = 'Task Group'
        DataBinding.FieldName = 'Task_Group'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 170
      end
      object tvTasksStartRange: TcxGridDBColumn
        Caption = 'Start Range'
        DataBinding.FieldName = 'StartRange'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvTasksComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        HeaderAlignmentHorz = taCenter
        Width = 140
      end
    end
    object lvTasks: TcxGridLevel
      GridView = tvTasks
    end
  end
  object datTasks: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT '#13#10#9'TQ.ManufID'#13#10#9',TQ.JobID'#13#10#9',TQ.PartID'#13#10#9',CAST(TQ.Task_ID' +
      ' AS INT) AS LaborID'#13#10#9',TQ.TotalQty AS TotalTaskQty'#13#10#9',TQ.Remaini' +
      'ngQty AS RemainingTaskQty'#13#10#9',TQ.CompletedQty AS CompletedTaskQty' +
      #13#10#9',TQ.PercentComplete'#13#10#9',TQ.TaskCompleteDate'#13#10#9',CP.Part'#13#10#9',CP.F' +
      'inishType'#13#10#9',MT.Sort_Dept'#13#10#9',MT.WorkStation'#13#10#9',MT.Task_Type'#13#10#9',M' +
      'T.Task_Group'#13#10#9',MT.StartRange'#13#10#9',CAST(PQ.Comments AS VARCHAR(500' +
      ')) AS Comments'#13#10'FROM [Manuf_Task_Quantities]  TQ'#13#10#9'LEFT OUTER JO' +
      'IN _vMfgConstructionParts CP ON CP.PartID = TQ.PartID'#13#10#9'INNER JO' +
      'IN _vMfgTasks MT ON MT.LaborID = TQ.Task_ID'#13#10#9'LEFT OUTER JOIN _M' +
      'fgPartsQty PQ ON PQ.PartsQtyID = TQ.PartsQtyID'#13#10'WHERE TQ.JobID  ' +
      '= :JobID'#13#10#9'AND TQ.RemainingQty <> 0'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = '422223'
      end>
    Left = 552
    Top = 88
  end
  object dsTasks: TDataSource
    DataSet = cdsTasks
    Left = 552
    Top = 264
  end
  object ActionList1: TActionList
    Images = dmMfgQuantities.imgList
    OnUpdate = ActionList1Update
    Left = 392
    Top = 152
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 11
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      OnExecute = acCancelExecute
    end
  end
  object dspTasks: TDataSetProvider
    DataSet = datTasks
    Left = 552
    Top = 144
  end
  object cdsTasks: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTasks'
    Left = 552
    Top = 208
    object cdsTasksManufID: TAutoIncField
      FieldName = 'ManufID'
      ReadOnly = True
    end
    object cdsTasksJobID: TWideStringField
      FieldName = 'JobID'
      ReadOnly = True
      Size = 50
    end
    object cdsTasksPartID: TIntegerField
      FieldName = 'PartID'
      ReadOnly = True
    end
    object cdsTasksLaborID: TIntegerField
      FieldName = 'LaborID'
      ReadOnly = True
    end
    object cdsTasksTotalTaskQty: TFloatField
      FieldName = 'TotalTaskQty'
      ReadOnly = True
    end
    object cdsTasksRemainingTaskQty: TFloatField
      FieldName = 'RemainingTaskQty'
      ReadOnly = True
    end
    object cdsTasksCompletedTaskQty: TFloatField
      FieldName = 'CompletedTaskQty'
      ReadOnly = True
    end
    object cdsTasksPercentComplete: TFloatField
      FieldName = 'PercentComplete'
      ReadOnly = True
    end
    object cdsTasksTaskCompleteDate: TDateTimeField
      FieldName = 'TaskCompleteDate'
      ReadOnly = True
    end
    object cdsTasksPart: TStringField
      FieldName = 'Part'
      ReadOnly = True
      Size = 150
    end
    object cdsTasksFinishType: TWideStringField
      FieldName = 'FinishType'
      ReadOnly = True
      Size = 150
    end
    object cdsTasksSort_Dept: TWideStringField
      FieldName = 'Sort_Dept'
      ReadOnly = True
      Size = 150
    end
    object cdsTasksWorkStation: TWideStringField
      FieldName = 'WorkStation'
      ReadOnly = True
      Size = 150
    end
    object cdsTasksTask_Type: TWideStringField
      FieldName = 'Task_Type'
      ReadOnly = True
      Size = 150
    end
    object cdsTasksTask_Group: TWideStringField
      FieldName = 'Task_Group'
      ReadOnly = True
      Size = 150
    end
    object cdsTasksStartRange: TFloatField
      FieldName = 'StartRange'
      ReadOnly = True
    end
    object cdsTasksComments: TStringField
      FieldName = 'Comments'
      ReadOnly = True
      Size = 500
    end
    object cdsTasksComplete: TBooleanField
      FieldKind = fkInternalCalc
      FieldName = 'Complete'
    end
  end
  object updCompleteTasks: TADOCommand
    CommandText = 
      'DECLARE @MANUFID INT = :ManufID'#13#10'DECLARE @USERID VARCHAR(20) = :' +
      'UserID'#13#10#13#10'UPDATE Manuf_Task_Quantities SET '#13#10'    CompletedQty = ' +
      'TotalQty'#13#10'    ,OldValue = TotalQty'#13#10'    ,LastUpdatedBy = @USERID' +
      #13#10'    ,LastUpdated_Date = GETDATE()'#13#10'    ,OldCompletedQty =  Tot' +
      'alQty'#13#10'    ,TaskCompleteDate = GETDATE()'#13#10'    ,PercentComplete =' +
      ' 1'#13#10'WHERE ManufID = @MANUFID '#13#10
    Connection = dmMfgQuantities.dbMPCS
    Parameters = <
      item
        Name = 'ManufID'
        Size = -1
        Value = Null
      end
      item
        Name = 'UserID'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 336
    Top = 304
  end
end
