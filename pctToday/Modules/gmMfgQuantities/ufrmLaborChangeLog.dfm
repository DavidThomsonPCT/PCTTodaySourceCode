object frmLaborChangeLog: TfrmLaborChangeLog
  Left = 0
  Top = 0
  Caption = 'Task Reference Change Log'
  ClientHeight = 802
  ClientWidth = 1087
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
    Width = 1087
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 1083
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 120
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmMfgQuantities.imgList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnPost: TToolButton
        Left = 8
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton4: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 1
        Style = tbsSeparator
      end
    end
  end
  object grdChangeLog: TcxGrid
    Left = 0
    Top = 41
    Width = 1087
    Height = 761
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 1083
    ExplicitHeight = 760
    object tvChangeLog: TcxGridDBTableView
      OnKeyDown = tvChangeLogKeyDown
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnCanFocusRecord = tvChangeLogCanFocusRecord
      OnEditing = tvChangeLogEditing
      OnEditKeyDown = tvChangeLogEditKeyDown
      DataController.DataSource = dsChangeLog
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      NewItemRow.Visible = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsView.CellAutoHeight = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmMfgQuantities.styOdder
      OnColumnHeaderClick = tvChangeLogColumnHeaderClick
      OnCustomDrawColumnHeader = tvChangeLogCustomDrawColumnHeader
      object tvChangeLogID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvChangeLogLaborID: TcxGridDBColumn
        Caption = 'Labor ID '
        DataBinding.FieldName = 'LaborID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvChangeLogComments: TcxGridDBColumn
        Caption = 'Task Reference Comments'
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvChangeLogDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvChangeLogSort_Dept: TcxGridDBColumn
        Caption = 'Sort Dept'
        DataBinding.FieldName = 'Sort_Dept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvChangeLogWorkGroup: TcxGridDBColumn
        Caption = 'Workgroup'
        DataBinding.FieldName = 'WorkGroup'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvChangeLogTask_Group: TcxGridDBColumn
        Caption = 'Workstation'
        DataBinding.FieldName = 'Task_Group'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvChangeLogWorkCell: TcxGridDBColumn
        Caption = 'Workcell'
        DataBinding.FieldName = 'WorkCell'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvChangeLogTask_Type: TcxGridDBColumn
        Caption = 'Task Type'
        DataBinding.FieldName = 'Task_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvChangeLogSort_Task: TcxGridDBColumn
        Caption = 'Sort Task'
        DataBinding.FieldName = 'Sort_Task'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvChangeLogTask_Time_MinsPerUnit: TcxGridDBColumn
        Caption = 'Task Time (Mins/Unit)'
        DataBinding.FieldName = 'Task_Time_MinsPerUnit'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvChangeLogTask_Time_UnitsPerHour: TcxGridDBColumn
        Caption = 'Task Time (Units/Hour)'
        DataBinding.FieldName = 'Task_Time_UnitsPerHour'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvChangeLogBaseline_UnitsPerHour: TcxGridDBColumn
        Caption = 'Baseline (Units/Hour)'
        DataBinding.FieldName = 'Baseline_UnitsPerHour'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvChangeLogStartRange: TcxGridDBColumn
        Caption = 'Start Range'
        DataBinding.FieldName = 'StartRange'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvChangeLogEndRange: TcxGridDBColumn
        Caption = 'End Range'
        DataBinding.FieldName = 'EndRange'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvChangeLogLateRange: TcxGridDBColumn
        Caption = 'Late Range'
        DataBinding.FieldName = 'LateRange'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvChangeLogJob_Quantity: TcxGridDBColumn
        Caption = 'Job Quantity'
        DataBinding.FieldName = 'Job_Quantity'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'Column Name'
        Properties.ListColumns = <
          item
            FieldName = 'Column Name'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsJobQuantites
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvChangeLogFinish_Quantity: TcxGridDBColumn
        Caption = 'Finish Quantity'
        DataBinding.FieldName = 'Finish_Quantity'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvChangeLogTask_Caption: TcxGridDBColumn
        Caption = 'Task Caption'
        DataBinding.FieldName = 'Task_Caption'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvChangeLogTask_Code: TcxGridDBColumn
        Caption = 'Task Code'
        DataBinding.FieldName = 'Task_Code'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvChangeLogTask_Split: TcxGridDBColumn
        Caption = 'Task Split'
        DataBinding.FieldName = 'Task_Split'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvChangeLogConstruction_Type: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvChangeLogUnitType: TcxGridDBColumn
        Caption = 'Unit Type'
        DataBinding.FieldName = 'UnitType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvChangeLogCompletedType: TcxGridDBColumn
        Caption = 'Completed Type'
        DataBinding.FieldName = 'CompletedType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvChangeLogSchedule_Field: TcxGridDBColumn
        Caption = 'Schedule Field'
        DataBinding.FieldName = 'Schedule_Field'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvChangeLogSchedule_Var: TcxGridDBColumn
        Caption = 'Schedule Variable'
        DataBinding.FieldName = 'Schedule_Var'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvChangeLogMaster_Schedule_ID: TcxGridDBColumn
        Caption = 'Master Schedule Caption'
        DataBinding.FieldName = 'Master_Schedule_ID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'Master_Schedule_ID'
        Properties.ListColumns = <
          item
            FieldName = 'Caption'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsMasterScheduleColumns
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvChangeLogLast_Changed_By: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'Last_Changed_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvChangeLogLast_Changed_Date: TcxGridDBColumn
        Caption = 'Logged In Date'
        DataBinding.FieldName = 'Last_Changed_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AssignedValues.DisplayFormat = True
        Properties.DateButtons = [btnClear, btnToday]
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvChangeLogActive: TcxGridDBColumn
        DataBinding.FieldName = 'Active'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvChangeLogTaskDepartmentID: TcxGridDBColumn
        Caption = 'Productivity Department'
        DataBinding.FieldName = 'TaskDepartmentID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'TaskDepartmentID'
        Properties.ListColumns = <
          item
            FieldName = 'TaskDepartment'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsDepartment
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvChangeLogLabor_Ref_Comment: TcxGridDBColumn
        Caption = 'Comments'
        DataBinding.FieldName = 'Labor_Ref_Comment'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvChangeLogCritical: TcxGridDBColumn
        Caption = 'Critical Task'
        DataBinding.FieldName = 'Critical'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
    end
    object lvChangeLog: TcxGridLevel
      GridView = tvChangeLog
    end
  end
  object ActionList1: TActionList
    Images = dmMfgQuantities.imgList
    OnUpdate = ActionList1Update
    Left = 432
    Top = 8
    object acSave: TAction
      Caption = 'Save Changes'
      Hint = 'Save Changes'
      ImageIndex = 11
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel Changes'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      OnExecute = acCancelExecute
    end
  end
  object datChangeLog: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    AfterPost = datChangeLogAfterPost
    OnNewRecord = datChangeLogNewRecord
    CommandText = 
      'SELECT *'#13#10'FROM ChangeLog_Manuf_Reference_Labor'#13#10'WHERE LaborID = ' +
      ':LaborID'#13#10'ORDER BY ID DESC'
    Parameters = <
      item
        Name = 'LaborID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = '261'
      end>
    Left = 184
    Top = 160
  end
  object qryJobQuantities: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'[Column Name] = ColumnInfo.COLUMN_NAME'#13#10'FROM INFORMATI' +
      'ON_SCHEMA.COLUMNS ColumnInfo '#13#10#9'LEFT OUTER JOIN sys.extended_pro' +
      'perties Properties ON Properties.major_id = OBJECT_ID(ColumnInfo' +
      '.TABLE_SCHEMA+'#39'.'#39'+ColumnInfo.TABLE_NAME) '#13#10#9#9'AND Properties.mino' +
      'r_id = ColumnInfo.ORDINAL_POSITION '#13#10#9#9'AND Properties.name = '#39'MS' +
      '_Description'#39' '#13#10'WHERE '#13#10#9'ColumnInfo.TABLE_NAME = '#39'Manuf_Job_Quan' +
      'tities'#39#13#10#9'AND ISNULL(Properties.value,'#39#39') <> '#39'Exclude'#39#13#10'UNION AL' +
      'L'#13#10'SELECT '#39' '#39#13#10'ORDER BY '#13#10#9'ColumnInfo.COLUMN_NAME'
    Parameters = <>
    Left = 648
    Top = 208
  end
  object qryMasterScheduleColumns: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM Manuf_Master_Schedule_Columns'
    Parameters = <>
    Left = 728
    Top = 208
  end
  object dsChangeLog: TDataSource
    DataSet = datChangeLog
    Left = 184
    Top = 224
  end
  object dsJobQuantites: TDataSource
    DataSet = qryJobQuantities
    Left = 648
    Top = 256
  end
  object dsMasterScheduleColumns: TDataSource
    DataSet = qryMasterScheduleColumns
    Left = 736
    Top = 256
  end
  object qryDepartment: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM Manuf_Task_Department'
    Parameters = <>
    Left = 664
    Top = 344
  end
  object dsDepartment: TDataSource
    DataSet = qryDepartment
    Left = 664
    Top = 408
  end
  object qryMostRecent: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT TOP 1 '#13#10#9'[ID]'#13#10#9',[Sort_Dept]'#13#10#9',[Sort_Task]'#13#10#9',[Departmen' +
      't]'#13#10#9',[WorkGroup]'#13#10#9',[WorkCell]'#13#10#9',[Task_Caption]'#13#10#9',[Task_Group' +
      ']'#13#10#9',[Task_Code]'#13#10#9',[Task_Type]'#13#10#9',[Task_Split]'#13#10#9',[Task_Time_Mi' +
      'nsPerUnit]'#13#10#9',[Task_Time_UnitsPerHour]'#13#10#9',[Baseline_MinsPerUnit]' +
      #13#10#9',[Baseline_UnitsPerHour]'#13#10#9',[LaborRateDate]'#13#10#9',[Construction_' +
      'Type]'#13#10#9',[Quantity_Type]'#13#10#9',[Quantity_ID]'#13#10#9',[Job_Quantity]'#13#10#9',[' +
      'Finish_Quantity]'#13#10#9',[Finish_Complete]'#13#10#9',[StartRange]'#13#10#9',[EndRan' +
      'ge]'#13#10#9',[LateRange]'#13#10#9',[UnitType]'#13#10#9',[CompletedType]'#13#10#9',[Task_Tim' +
      'e_MinsPerUnit_NEW]'#13#10#9',[Last_Changed_By]'#13#10#9',[Last_Changed_Date]'#13#10 +
      #9',[Comments]'#13#10#9',[LaborID]'#13#10#9',[Schedule_Field]'#13#10#9',[Schedule_Var]'#13 +
      #10#9',[Master_Schedule_ID]'#13#10#9',[Active]'#13#10#9',[Labor_Ref_Comment]'#13#10#9',[C' +
      'ritical]'#13#10#9',[TaskDepartmentID]'#13#10'FROM ChangeLog_Manuf_Reference_L' +
      'abor'#13#10'WHERE LaborID = :LaborID'#13#10'ORDER BY ID DESC'
    Parameters = <
      item
        Name = 'LaborID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = '261'
      end>
    Left = 248
    Top = 360
  end
  object datLabor: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CommandText = 'SELECT *'#13#10'FROM Manuf_Reference_Labor'#13#10'WHERE LaborID = :LaborID'
    Parameters = <
      item
        Name = 'LaborID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 176
    Top = 360
  end
  object cmdDisableTrigger: TADOCommand
    CommandText = 
      'DISABLE TRIGGER tManufRefLaborChangelog ON Manuf_Reference_Labor' +
      #13#10
    Connection = dmMfgQuantities.dbMPCS
    Parameters = <>
    Left = 328
    Top = 488
  end
  object cmdEnableTrigger: TADOCommand
    CommandText = 
      'ENABLE Trigger tManufRefLaborChangelog ON Manuf_Reference_Labor'#13 +
      #10
    Connection = dmMfgQuantities.dbMPCS
    Parameters = <>
    Left = 328
    Top = 568
  end
end
