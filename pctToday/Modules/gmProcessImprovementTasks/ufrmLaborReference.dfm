object frmLaborReference: TfrmLaborReference
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Labor Reference'
  ClientHeight = 386
  ClientWidth = 914
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 914
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 1
    ExplicitWidth = 570
    object pnlTop: TPanel
      Left = 1
      Top = 1
      Width = 912
      Height = 41
      Align = alTop
      ParentBackground = False
      TabOrder = 0
      ExplicitWidth = 568
      object tbPCT: TToolBar
        Left = 1
        Top = 1
        Width = 102
        Height = 39
        Align = alLeft
        AutoSize = True
        ButtonHeight = 38
        ButtonWidth = 39
        DrawingStyle = dsGradient
        Images = dmProcessImprovementTasks.ButtonImageList
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        object Separator1: TToolButton
          Left = 0
          Top = 0
          Width = 8
          Caption = 'Separator1'
          Style = tbsSeparator
        end
        object btnSave: TToolButton
          Left = 8
          Top = 0
          Action = acSave
        end
        object btnCancel: TToolButton
          Left = 47
          Top = 0
          Action = acCancel
        end
        object ToolButton3: TToolButton
          Left = 86
          Top = 0
          Width = 8
          Caption = 'ToolButton3'
          ImageIndex = 2
          Style = tbsSeparator
        end
        object ToolButton2: TToolButton
          Left = 94
          Top = 0
          Width = 8
          Caption = 'ToolButton2'
          ImageIndex = 3
          Style = tbsSeparator
        end
      end
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 41
    Width = 914
    Height = 345
    Align = alClient
    ParentBackground = False
    TabOrder = 0
    ExplicitWidth = 570
    object cxPageControl1: TcxPageControl
      Left = 1
      Top = 1
      Width = 912
      Height = 343
      Align = alClient
      Color = clBtnFace
      ParentBackground = False
      ParentColor = False
      TabOrder = 0
      Properties.ActivePage = tsEssential
      Properties.CustomButtons.Buttons = <>
      ExplicitWidth = 568
      ClientRectBottom = 343
      ClientRectRight = 912
      ClientRectTop = 24
      object tsEssential: TcxTabSheet
        Caption = 'Essential'
        ImageIndex = 0
        PopupMenu = pmLookUps
        ExplicitWidth = 568
        object Label1: TLabel
          Left = 75
          Top = 13
          Width = 38
          Height = 13
          Caption = 'LaborID'
          FocusControl = edLaborID
        end
        object Label8: TLabel
          Left = 64
          Top = 64
          Width = 49
          Height = 13
          Caption = 'Task Type'
          FocusControl = edTaskType
        end
        object Label29: TLabel
          Left = 30
          Top = 92
          Width = 83
          Height = 13
          Caption = 'Productivity Dept'
        end
        object Label4: TLabel
          Left = 56
          Top = 119
          Width = 57
          Height = 13
          Caption = 'Department'
          FocusControl = edDepartment
        end
        object Label2: TLabel
          Left = 67
          Top = 146
          Width = 46
          Height = 13
          Caption = 'Sort Dept'
        end
        object Label33: TLabel
          Left = 34
          Top = 173
          Width = 79
          Height = 13
          Caption = 'Master Schedule'
        end
        object Label13: TLabel
          Left = 12
          Top = 213
          Width = 101
          Height = 13
          Caption = 'Task Time Units/Hour'
          FocusControl = edTaskTimeUnitsPerHour
        end
        object Label15: TLabel
          Left = 20
          Top = 240
          Width = 93
          Height = 13
          Caption = 'Baseline Units/Hour'
          FocusControl = edBaselineUnitsPerHour
        end
        object Label16: TLabel
          Left = 290
          Top = 267
          Width = 79
          Height = 13
          Caption = 'Labor Rate Date'
        end
        object Label6: TLabel
          Left = 327
          Top = 92
          Width = 42
          Height = 13
          Caption = 'WorkCell'
          FocusControl = edWorkcell
        end
        object Label7: TLabel
          Left = 310
          Top = 119
          Width = 59
          Height = 13
          Caption = 'WorkStation'
          FocusControl = edTaskGroup
        end
        object Label30: TLabel
          Left = 324
          Top = 145
          Width = 45
          Height = 13
          Caption = 'Calc Field'
          FocusControl = edCalcField
        end
        object Label31: TLabel
          Left = 308
          Top = 172
          Width = 61
          Height = 13
          Caption = 'Calc Variable'
          FocusControl = edCalcVariable
        end
        object Label23: TLabel
          Left = 55
          Top = 267
          Width = 58
          Height = 13
          Caption = 'Start Range'
          FocusControl = edStartRange0
        end
        object Label27: TLabel
          Left = 323
          Top = 199
          Width = 46
          Height = 13
          Caption = 'Unit Type'
        end
        object Label34: TLabel
          Left = 205
          Top = 13
          Width = 30
          Height = 13
          Caption = 'Active'
        end
        object Label37: TLabel
          Left = 59
          Top = 39
          Width = 54
          Height = 13
          Caption = 'Task Group'
          FocusControl = edTaskGroup1
        end
        object edLaborID: TcxDBTextEdit
          Left = 119
          Top = 10
          DataBinding.DataField = 'LaborID'
          DataBinding.DataSource = dsManufReferenceLabor
          Enabled = False
          TabOrder = 0
          Width = 64
        end
        object edTaskType: TcxDBTextEdit
          Left = 119
          Top = 61
          DataBinding.DataField = 'Task_Type'
          DataBinding.DataSource = dsManufReferenceLabor
          TabOrder = 3
          Width = 401
        end
        object lkTaskDepartment: TcxDBLookupComboBox
          Left = 119
          Top = 89
          DataBinding.DataField = 'TaskDepartmentID'
          DataBinding.DataSource = dsManufReferenceLabor
          Properties.ClearKey = 46
          Properties.KeyFieldNames = 'TaskDepartmentID'
          Properties.ListColumns = <
            item
              FieldName = 'DeptProductivity'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsTaskDepartment
          Properties.OnCloseUp = lkTaskDepartmentPropertiesCloseUp
          TabOrder = 4
          Width = 145
        end
        object lkMasterSchedule: TcxDBLookupComboBox
          Left = 119
          Top = 170
          DataBinding.DataField = 'Master_Schedule_ID'
          DataBinding.DataSource = dsManufReferenceLabor
          Properties.ClearKey = 46
          Properties.KeyFieldNames = 'Master_Schedule_ID'
          Properties.ListColumns = <
            item
              FieldName = 'Caption'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsMasterSchedule
          TabOrder = 9
          Width = 145
        end
        object edTaskTimeUnitsPerHour: TcxDBTextEdit
          Left = 119
          Top = 210
          DataBinding.DataField = 'Task_Time_UnitsPerHour'
          DataBinding.DataSource = dsManufReferenceLabor
          TabOrder = 16
          Width = 45
        end
        object edBaselineUnitsPerHour: TcxDBTextEdit
          Left = 119
          Top = 237
          DataBinding.DataField = 'Baseline_UnitsPerHour'
          DataBinding.DataSource = dsManufReferenceLabor
          TabOrder = 17
          Width = 45
        end
        object edLaborRateDate: TcxDBDateEdit
          Left = 375
          Top = 264
          TabStop = False
          DataBinding.DataField = 'LaborRateDate'
          DataBinding.DataSource = dsManufReferenceLabor
          Enabled = False
          TabOrder = 19
          Width = 145
        end
        object edWorkcell: TcxDBTextEdit
          Left = 375
          Top = 89
          DataBinding.DataField = 'WorkCell'
          DataBinding.DataSource = dsManufReferenceLabor
          TabOrder = 10
          Width = 145
        end
        object edTaskGroup: TcxDBTextEdit
          Left = 375
          Top = 116
          DataBinding.DataField = 'Task_Group'
          DataBinding.DataSource = dsManufReferenceLabor
          TabOrder = 11
          Width = 145
        end
        object edCalcField: TcxDBTextEdit
          Left = 375
          Top = 142
          DataBinding.DataField = 'Calc_Field'
          DataBinding.DataSource = dsManufReferenceLabor
          TabOrder = 12
          Width = 145
        end
        object edCalcVariable: TcxDBTextEdit
          Left = 375
          Top = 169
          DataBinding.DataField = 'Calc_Variable'
          DataBinding.DataSource = dsManufReferenceLabor
          TabOrder = 13
          Width = 45
        end
        object edStartRange0: TcxDBTextEdit
          Left = 119
          Top = 264
          DataBinding.DataField = 'StartRange0'
          DataBinding.DataSource = dsManufReferenceLabor
          TabOrder = 18
          Width = 45
        end
        object lkUnitType: TcxDBLookupComboBox
          Left = 375
          Top = 188
          DataBinding.DataField = 'UnitType'
          DataBinding.DataSource = dsManufReferenceLabor
          Properties.KeyFieldNames = 'UnitType'
          Properties.ListColumns = <
            item
              FieldName = 'UnitTypeName'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsUnitType
          TabOrder = 14
          Width = 57
        end
        object lkSortDept: TcxDBLookupComboBox
          Left = 119
          Top = 143
          DataBinding.DataField = 'Sort_Dept'
          DataBinding.DataSource = dsManufReferenceLabor
          Properties.KeyFieldNames = 'Sort_Dept'
          Properties.ListColumns = <
            item
              FieldName = 'SortDeptName'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsSortDept
          TabOrder = 7
          Width = 145
        end
        object edSortDept: TcxDBTextEdit
          Left = 119
          Top = 143
          DataBinding.DataField = 'Sort_Dept'
          DataBinding.DataSource = dsManufReferenceLabor
          TabOrder = 8
          Visible = False
          Width = 145
        end
        object lkDept: TcxDBLookupComboBox
          Left = 119
          Top = 116
          DataBinding.DataField = 'Department'
          DataBinding.DataSource = dsManufReferenceLabor
          Properties.KeyFieldNames = 'Department'
          Properties.ListColumns = <
            item
              FieldName = 'DepartmentName'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsDept
          TabOrder = 5
          Width = 145
        end
        object edDepartment: TcxDBTextEdit
          Left = 119
          Top = 116
          DataBinding.DataField = 'Department'
          DataBinding.DataSource = dsManufReferenceLabor
          TabOrder = 6
          Visible = False
          Width = 145
        end
        object edUnitType: TcxDBTextEdit
          Left = 375
          Top = 196
          DataBinding.DataField = 'UnitType'
          DataBinding.DataSource = dsManufReferenceLabor
          TabOrder = 15
          Visible = False
          Width = 57
        end
        object edtActive: TcxDBImageComboBox
          Left = 241
          Top = 10
          DataBinding.DataField = 'Active'
          DataBinding.DataSource = dsManufReferenceLabor
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Yes'
              ImageIndex = 0
              Value = True
            end
            item
              Description = 'No'
              Value = False
            end
            item
            end>
          TabOrder = 1
          Width = 55
        end
        object edTaskGroup1: TcxDBTextEdit
          Left = 119
          Top = 36
          DataBinding.DataField = 'Task_Group'
          DataBinding.DataSource = dsManufReferenceLabor
          TabOrder = 2
          Width = 401
        end
      end
      object tsNonEssential: TcxTabSheet
        Caption = 'NonEssential'
        ImageIndex = 1
        ExplicitWidth = 568
        object Label3: TLabel
          Left = 70
          Top = 21
          Width = 48
          Height = 13
          Caption = 'Sort_Task'
          FocusControl = edSortTask
        end
        object Label5: TLabel
          Left = 64
          Top = 48
          Width = 54
          Height = 13
          Caption = 'WorkGroup'
          FocusControl = edWorkGroup
        end
        object Label10: TLabel
          Left = 53
          Top = 75
          Width = 65
          Height = 13
          Caption = 'Task_Caption'
          FocusControl = edTaskCaption
        end
        object Label9: TLabel
          Left = 65
          Top = 102
          Width = 53
          Height = 13
          Caption = 'Task_Code'
          FocusControl = edTaskCode
        end
        object Label11: TLabel
          Left = 70
          Top = 131
          Width = 48
          Height = 13
          Caption = 'Task_Split'
          FocusControl = edTaskSplit
        end
        object Label12: TLabel
          Left = 6
          Top = 153
          Width = 112
          Height = 13
          Caption = 'Task_Time_MinsPerUnit'
          FocusControl = edTaskTimeMinsPerunit
        end
        object Label14: TLabel
          Left = 17
          Top = 180
          Width = 101
          Height = 13
          Caption = 'Baseline_MinsPerUnit'
          FocusControl = edBaselineMinsPerUnit
        end
        object Label18: TLabel
          Left = 46
          Top = 207
          Width = 72
          Height = 13
          Caption = 'Quantity_Type'
          FocusControl = edQuantityType
        end
        object Label19: TLabel
          Left = 65
          Top = 237
          Width = 53
          Height = 13
          Caption = 'QuantityID'
          FocusControl = edQuantityID
        end
        object Label20: TLabel
          Left = 53
          Top = 263
          Width = 65
          Height = 13
          Caption = 'Job_Quantity'
          FocusControl = edJobQuantity
        end
        object Label21: TLabel
          Left = 43
          Top = 290
          Width = 75
          Height = 13
          Caption = 'Finish_Quantity'
          FocusControl = edFinishQuantity
        end
        object Label22: TLabel
          Left = 312
          Top = 21
          Width = 78
          Height = 13
          Caption = 'Finish_Complete'
          FocusControl = edFinishComplete
        end
        object Label24: TLabel
          Left = 338
          Top = 48
          Width = 52
          Height = 13
          Caption = 'End Range'
          FocusControl = edEndRange0
        end
        object Label25: TLabel
          Left = 332
          Top = 75
          Width = 58
          Height = 13
          Caption = 'LateRange0'
          FocusControl = edLateRange0
        end
        object Label26: TLabel
          Left = 343
          Top = 102
          Width = 47
          Height = 13
          Caption = 'AdjRange'
          FocusControl = DBEdit26
        end
        object Label28: TLabel
          Left = 315
          Top = 129
          Width = 75
          Height = 13
          Caption = 'CompletedType'
          FocusControl = edCompletedType
        end
        object Label32: TLabel
          Left = 346
          Top = 156
          Width = 44
          Height = 13
          Caption = 'wlWeight'
          FocusControl = edwlWeight
        end
        object Label35: TLabel
          Left = 309
          Top = 237
          Width = 81
          Height = 13
          Caption = 'Last Changed By'
        end
        object Label36: TLabel
          Left = 298
          Top = 210
          Width = 92
          Height = 13
          Caption = 'Last Changed Date'
        end
        object Label17: TLabel
          Left = 302
          Top = 183
          Width = 88
          Height = 13
          Caption = 'Construction Type'
          FocusControl = edConstructionType
        end
        object edSortTask: TcxDBTextEdit
          Left = 124
          Top = 18
          DataBinding.DataField = 'Sort_Task'
          DataBinding.DataSource = dsManufReferenceLabor
          TabOrder = 0
          Width = 45
        end
        object edWorkGroup: TcxDBTextEdit
          Left = 124
          Top = 45
          DataBinding.DataField = 'WorkGroup'
          DataBinding.DataSource = dsManufReferenceLabor
          TabOrder = 1
          Width = 45
        end
        object edTaskCaption: TcxDBTextEdit
          Left = 124
          Top = 72
          DataBinding.DataField = 'Task_Caption'
          DataBinding.DataSource = dsManufReferenceLabor
          TabOrder = 2
          Width = 134
        end
        object edTaskCode: TcxDBTextEdit
          Left = 124
          Top = 99
          DataBinding.DataField = 'Task_Code'
          DataBinding.DataSource = dsManufReferenceLabor
          TabOrder = 3
          Width = 134
        end
        object edTaskSplit: TcxDBTextEdit
          Left = 124
          Top = 126
          DataBinding.DataField = 'Task_Split'
          DataBinding.DataSource = dsManufReferenceLabor
          TabOrder = 4
          Width = 134
        end
        object edTaskTimeMinsPerunit: TcxDBTextEdit
          Left = 124
          Top = 150
          DataBinding.DataField = 'Task_Time_MinsPerUnit'
          DataBinding.DataSource = dsManufReferenceLabor
          TabOrder = 5
          Width = 45
        end
        object edBaselineMinsPerUnit: TcxDBTextEdit
          Left = 124
          Top = 177
          DataBinding.DataField = 'Baseline_MinsPerUnit'
          DataBinding.DataSource = dsManufReferenceLabor
          TabOrder = 6
          Width = 45
        end
        object edQuantityType: TcxDBTextEdit
          Left = 124
          Top = 204
          DataBinding.DataField = 'Quantity_Type'
          DataBinding.DataSource = dsManufReferenceLabor
          TabOrder = 7
          Width = 145
        end
        object edQuantityID: TcxDBTextEdit
          Left = 124
          Top = 234
          DataBinding.DataField = 'QuantityID'
          DataBinding.DataSource = dsManufReferenceLabor
          TabOrder = 8
          Width = 145
        end
        object edJobQuantity: TcxDBTextEdit
          Left = 124
          Top = 261
          DataBinding.DataField = 'Job_Quantity'
          DataBinding.DataSource = dsManufReferenceLabor
          TabOrder = 9
          Width = 145
        end
        object edFinishQuantity: TcxDBTextEdit
          Left = 124
          Top = 288
          DataBinding.DataField = 'Finish_Quantity'
          DataBinding.DataSource = dsManufReferenceLabor
          TabOrder = 10
          Width = 145
        end
        object edFinishComplete: TcxDBTextEdit
          Left = 396
          Top = 18
          DataBinding.DataField = 'Finish_Complete'
          DataBinding.DataSource = dsManufReferenceLabor
          TabOrder = 11
          Width = 145
        end
        object edEndRange0: TcxDBTextEdit
          Left = 396
          Top = 45
          DataBinding.DataField = 'EndRange0'
          DataBinding.DataSource = dsManufReferenceLabor
          TabOrder = 12
          Width = 45
        end
        object edLateRange0: TcxDBTextEdit
          Left = 396
          Top = 72
          DataBinding.DataField = 'LateRange0'
          DataBinding.DataSource = dsManufReferenceLabor
          TabOrder = 13
          Width = 45
        end
        object DBEdit26: TcxDBTextEdit
          Left = 396
          Top = 99
          TabOrder = 14
          Width = 134
        end
        object edCompletedType: TcxDBTextEdit
          Left = 396
          Top = 126
          DataBinding.DataField = 'CompletedType'
          DataBinding.DataSource = dsManufReferenceLabor
          TabOrder = 15
          Width = 145
        end
        object edwlWeight: TcxDBTextEdit
          Left = 396
          Top = 153
          DataBinding.DataField = 'wlWeight'
          DataBinding.DataSource = dsManufReferenceLabor
          TabOrder = 16
          Width = 45
        end
        object edLastChangedBy: TcxDBTextEdit
          Left = 396
          Top = 234
          DataBinding.DataField = 'LastChangedBy'
          DataBinding.DataSource = dsManufReferenceLabor
          Enabled = False
          TabOrder = 17
          Width = 145
        end
        object edLastChangedDate: TcxDBDateEdit
          Left = 396
          Top = 207
          DataBinding.DataField = 'LastChangedDate'
          DataBinding.DataSource = dsManufReferenceLabor
          Enabled = False
          TabOrder = 18
          Width = 145
        end
        object edConstructionType: TcxDBTextEdit
          Left = 396
          Top = 180
          DataBinding.DataField = 'Construction_Type'
          DataBinding.DataSource = dsManufReferenceLabor
          TabOrder = 19
          Width = 145
        end
        object DBCheckBox2: TDBCheckBox
          Left = 356
          Top = 261
          Width = 58
          Height = 17
          Alignment = taLeftJustify
          Caption = 'Critical'
          DataField = 'Critical'
          DataSource = dsManufReferenceLabor
          TabOrder = 20
        end
      end
    end
  end
  object dsManufReferenceLabor: TDataSource
    DataSet = cdsManufReferenceLabor
    Left = 672
    Top = 216
  end
  object alDB: TActionList
    Images = dmProcessImprovementTasks.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 656
    Top = 284
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object dsTaskDepartment: TDataSource
    DataSet = qryTaskDepartment
    Left = 200
    Top = 20
  end
  object dsMasterSchedule: TDataSource
    DataSet = qryMasterSchedule
    Left = 744
    Top = 281
  end
  object dspManufReferenceLabor: TDataSetProvider
    DataSet = datManufReferenceLabor
    UpdateMode = upWhereKeyOnly
    Left = 608
    Top = 216
  end
  object cdsManufReferenceLabor: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspManufReferenceLabor'
    BeforePost = cdsManufReferenceLaborBeforePost
    AfterPost = cdsManufReferenceLaborAfterPost
    Left = 640
    Top = 216
  end
  object dsLKTaskDept: TDataSource
    Left = 352
    Top = 4
  end
  object dspLKTaskDept: TDataSetProvider
    DataSet = qryLKTaskDept
    Left = 296
    Top = 4
  end
  object cdsLKTaskDept: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspLKTaskDept'
    Left = 323
    Top = 4
  end
  object dsUnitType: TDataSource
    DataSet = qryUnitType
    Left = 648
    Top = 112
  end
  object dsSortDept: TDataSource
    DataSet = qrySortDept
    Left = 712
    Top = 112
  end
  object dsDept: TDataSource
    DataSet = qryDept
    Left = 512
    Top = 8
  end
  object pmLookUps: TPopupMenu
    Images = dmProcessImprovementTasks.ButtonImageList
    Left = 32
    Top = 96
    object ShowEdit1: TMenuItem
      Caption = 'Show Edit'
      OnClick = ShowEdit1Click
    end
    object ShowLookup1: TMenuItem
      Caption = 'Show Lookup'
      OnClick = ShowLookup1Click
    end
  end
  object qryMasterSchedule: TFDQuery
    Connection = dmProcessImprovementTasks.conMPCS
    SQL.Strings = (
      'SELECT * FROM Manuf_Master_Schedule_Columns')
    Left = 745
    Top = 234
  end
  object qryUnitType: TFDQuery
    Connection = dmProcessImprovementTasks.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT UnitType, UnitType AS UnitTypeName '
      'FROM Manuf_Reference_Labor '
      'WHERE Active = 1 '
      'ORDER BY UnitType')
    Left = 657
    Top = 74
  end
  object qryDept: TFDQuery
    Connection = dmProcessImprovementTasks.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvLockWait]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT Department, Department AS DepartmentName '
      'FROM Manuf_Reference_Labor '
      'WHERE Active = 1 '
      'ORDER BY Department ')
    Left = 481
    Top = 9
  end
  object qryTaskDepartment: TFDQuery
    Connection = dmProcessImprovementTasks.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT'
      #9' TaskDepartmentID'
      #9',TaskDepartment'
      #9',ProductivityPercent'
      #9',SortSequence'
      #9',SortDepartment'
      
        #9',TaskDepartment + '#39' - '#39'+ CAST((ProductivityPercent * 100) AS VA' +
        'RCHAR(10)) +'#39'%'#39'AS DeptProductivity'
      'FROM Manuf_Task_Department')
    Left = 169
    Top = 18
  end
  object qryLKTaskDept: TFDQuery
    Connection = dmProcessImprovementTasks.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT'
      #9' TaskDepartmentID'
      #9',TaskDepartment'
      #9',ProductivityPercent'
      #9',SortSequence'
      #9',SortDepartment'
      
        #9',TaskDepartment + '#39' - '#39'+ CAST((ProductivityPercent * 100) AS VA' +
        'RCHAR(10)) +'#39'%'#39'AS DeptProductivity'
      'FROM Manuf_Task_Department')
    Left = 265
    Top = 2
  end
  object datChangeLog: TFDQuery
    Connection = dmProcessImprovementTasks.conMPCS
    SQL.Strings = (
      'SELECT * FROM ChangeLog_Manuf_Reference_Labor')
    Left = 577
    Top = 282
  end
  object qrySortDept: TFDQuery
    Connection = dmProcessImprovementTasks.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT Sort_Dept, Sort_Dept AS SortDeptName '
      'FROM Manuf_Reference_Labor '
      'WHERE Active = 1'
      ' ORDER BY Sort_Dept')
    Left = 713
    Top = 74
  end
  object datManufReferenceLabor: TFDQuery
    AfterOpen = datManufReferenceLaborAfterOpen
    Connection = dmProcessImprovementTasks.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'LaborID'
      #9',Sort_Dept'
      #9',Sort_Task'
      #9',Department'
      #9',WorkGroup'
      #9',WorkCell'
      #9',Task_Group'
      #9',Task_Type'
      #9',Task_Code'
      #9',Task_Caption'
      #9',Task_Split'
      #9',Task_Time_MinsPerUnit'
      #9',Task_Time_UnitsPerHour'
      #9',Baseline_MinsPerUnit'
      #9',Baseline_UnitsPerHour'
      #9',LaborRateDate'
      #9',Construction_Type'
      #9',Quantity_Type'
      #9',QuantityID'
      #9',Job_Quantity'
      #9',Finish_Quantity'
      #9',Finish_Complete'
      #9',StartRange0'
      #9',EndRange0'
      #9',LateRange0'
      #9',AdjRange'
      #9',UnitType'
      #9',CompletedType'
      #9',Calc_Field'
      #9',Calc_Variable'
      #9',wlWeight'
      #9',Master_Schedule_ID'
      #9',Active'
      #9',Critical'
      #9',LastChangedBy'
      #9',LastChangedDate'
      #9',TaskDepartmentID'
      ''
      'FROM Manuf_Reference_Labor '
      'WHERE LaborID = :LaborID')
    Left = 577
    Top = 218
    ParamData = <
      item
        Name = 'LABORID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
