object frmEmployeeTrainingTime: TfrmEmployeeTrainingTime
  Left = 0
  Top = 0
  Caption = 'Employee Training'
  ClientHeight = 416
  ClientWidth = 681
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
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 681
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 141
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmTrainingMain.imgList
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
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnNew: TToolButton
        Left = 94
        Top = 0
        Action = acNew
      end
      object ToolButton2: TToolButton
        Left = 133
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 3
        Style = tbsSeparator
      end
    end
  end
  object pnlTraining: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 681
    Height = 375
    Align = alClient
    Buttons = []
    Caption = 'Employee Training'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label2: TLabel
      Left = 32
      Top = 29
      Width = 46
      Height = 13
      Alignment = taRightJustify
      Caption = 'Employee'
    end
    object Label3: TLabel
      Left = 306
      Top = 29
      Width = 50
      Height = 13
      Caption = 'Emp. Dept'
    end
    object Label4: TLabel
      Left = 56
      Top = 83
      Width = 22
      Height = 13
      Alignment = taRightJustify
      Caption = 'Task'
    end
    object Label5: TLabel
      Left = 44
      Top = 110
      Width = 34
      Height = 13
      Alignment = taRightJustify
      Caption = 'Trainer'
    end
    object Label6: TLabel
      Left = 50
      Top = 137
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Hours'
    end
    object Label7: TLabel
      Left = 14
      Top = 164
      Width = 64
      Height = 13
      Alignment = taRightJustify
      Caption = 'Training Date'
      FocusControl = edtTrainingDate
    end
    object Label9: TLabel
      Left = 32
      Top = 208
      Width = 83
      Height = 13
      Caption = 'Trainer Feedback'
      FocusControl = edtTrainerFeedback
    end
    object Label10: TLabel
      Left = 328
      Top = 208
      Width = 95
      Height = 13
      Caption = 'Employee Feedback'
      FocusControl = edtEmployeeFeedback
    end
    object Label8: TLabel
      Left = 10
      Top = 56
      Width = 68
      Height = 13
      Alignment = taRightJustify
      Caption = 'Training Dept.'
    end
    object edtTrainingDate: TcxDBDateEdit
      Left = 84
      Top = 161
      DataBinding.DataField = 'TrainingDate'
      DataBinding.DataSource = dsTrainingTime
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.ShowTime = False
      Properties.OnChange = edtTrainingDatePropertiesChange
      TabOrder = 6
      Width = 121
    end
    object edtTrainerFeedback: TcxDBMemo
      Left = 32
      Top = 227
      DataBinding.DataField = 'TrainerFeedback'
      DataBinding.DataSource = dsTrainingTime
      TabOrder = 7
      Height = 118
      Width = 273
    end
    object edtEmployeeFeedback: TcxDBMemo
      Left = 362
      Top = 227
      DataBinding.DataField = 'EmployeeFeedback'
      DataBinding.DataSource = dsTrainingTime
      TabOrder = 8
      Height = 118
      Width = 263
    end
    object edtTaskID: TcxDBLookupComboBox
      Left = 84
      Top = 80
      DataBinding.DataField = 'TaskID'
      DataBinding.DataSource = dsTrainingTime
      Properties.Alignment.Horz = taCenter
      Properties.GridMode = True
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Task'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsTrainingTasks
      TabOrder = 3
      Width = 200
    end
    object edtTrainerID: TcxDBLookupComboBox
      Left = 84
      Top = 107
      DataBinding.DataField = 'TrainerID'
      DataBinding.DataSource = dsTrainingTime
      Properties.Alignment.Horz = taCenter
      Properties.GridMode = True
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'FullName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsTrainer
      TabOrder = 4
      Width = 200
    end
    object edtEmployeeID: TcxDBLookupComboBox
      Left = 84
      Top = 26
      DataBinding.DataField = 'EmployeeID'
      DataBinding.DataSource = dsTrainingTime
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.GridMode = True
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'FullName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsEmployee
      Properties.OnCloseUp = edtEmployeeIDPropertiesCloseUp
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 200
    end
    object edtHours: TcxDBCurrencyEdit
      Left = 84
      Top = 134
      DataBinding.DataField = 'Hours'
      DataBinding.DataSource = dsTrainingTime
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '0.00'
      TabOrder = 5
      Width = 121
    end
    object edtEmpDepartment: TcxDBTextEdit
      Left = 362
      Top = 26
      DataBinding.DataField = 'EmpDepartment'
      DataBinding.DataSource = dsTrainingTime
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 263
    end
    object edtDepartmentID: TcxDBLookupComboBox
      Left = 84
      Top = 53
      DataBinding.DataField = 'DepartmentID'
      DataBinding.DataSource = dsTrainingTime
      Properties.Alignment.Horz = taCenter
      Properties.GridMode = True
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Department'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsTrainingDept
      TabOrder = 2
      Width = 200
    end
  end
  object alDB: TActionList
    Images = dmTrainingMain.imgList
    OnUpdate = alDBUpdate
    Left = 424
    Top = 312
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 11
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      ImageIndex = 21
      OnExecute = acNewExecute
    end
  end
  object datTrainingTime: TADODataSet
    Connection = dmTrainingMain.dbMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT '#13#10#9'ID'#13#10#9',EmployeeID'#13#10#9',EmpDepartment'#13#10#9',DepartmentID'#13#10#9',T' +
      'askID'#13#10#9',TrainerID'#13#10#9',Hours'#13#10#9',TrainingDate'#13#10#9',TransferedBy'#13#10#9',T' +
      'rainerFeedback'#13#10#9',EmployeeFeedback'#13#10'FROM Training_Time'#13#10'WHERE ID' +
      ' = :ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 240
    Top = 230
  end
  object qryTrainer: TADODataSet
    Connection = dmTrainingMain.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT TQ.TaskID, TQ.EmployeeID, E.FullName, E.ID'#13#10'FROM Training' +
      '_Time_Qualified TQ'#13#10#9'INNER JOIN Training_Employees E ON E.ID = T' +
      'Q.EmployeeID'#13#10'WHERE TQ.TaskID = :ID'
    DataSource = dsTrainingTasks
    IndexFieldNames = 'TaskID'
    MasterFields = 'ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 488
    Top = 175
  end
  object qryTrainingTasks: TADODataSet
    Connection = dmTrainingMain.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM Training_Time_Tasks'#13#10'WHERE DepartmentID = :ID'
    DataSource = dsTrainingDept
    IndexFieldNames = 'DepartmentID'
    MasterFields = 'ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 328
    Top = 167
  end
  object qryTrainingDept: TADODataSet
    Connection = dmTrainingMain.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM Training_Time_Departments'#13#10'ORDER BY ID'
    Parameters = <>
    Left = 328
    Top = 111
  end
  object dsTrainingTime: TDataSource
    DataSet = datTrainingTime
    Left = 304
    Top = 231
  end
  object dsTrainer: TDataSource
    DataSet = qryTrainer
    Left = 568
    Top = 175
  end
  object dsTrainingTasks: TDataSource
    DataSet = qryTrainingTasks
    Left = 416
    Top = 167
  end
  object dsTrainingDept: TDataSource
    DataSet = qryTrainingDept
    Left = 416
    Top = 111
  end
  object qryEmployee: TADODataSet
    Connection = dmTrainingMain.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID, FullName '#13#10'FROM Training_Employees'#13#10'WHERE TermDate IS' +
      ' NULL'#13#10'ORDER BY FullName'
    Parameters = <>
    Left = 488
    Top = 231
  end
  object dsEmployee: TDataSource
    DataSet = qryEmployee
    Left = 568
    Top = 231
  end
  object qryEmployeeDept: TADODataSet
    Connection = dmTrainingMain.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT SubDept '#13#10'FROM Training_Employees '#13#10'WHERE ID = :EmployeeI' +
      'D'#13#10
    Parameters = <
      item
        Name = 'EmployeeID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 528
    Top = 105
  end
end
