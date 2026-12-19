object frmJobScheduleDEF: TfrmJobScheduleDEF
  Left = 0
  Top = 0
  Caption = 'Job Schedule Data Entry'
  ClientHeight = 234
  ClientWidth = 942
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object pnlTaskInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 942
    Height = 82
    Align = alTop
    Buttons = []
    Caption = 'Task Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object Label12: TLabel
      Left = 39
      Top = 26
      Width = 34
      Height = 13
      Alignment = taRightJustify
      Caption = 'Project'
    end
    object Label11: TLabel
      Left = 277
      Top = 26
      Width = 25
      Height = 13
      Caption = 'Job#'
    end
    object Label1: TLabel
      Left = 11
      Top = 53
      Width = 62
      Height = 13
      Alignment = taRightJustify
      Caption = 'Builder Name'
    end
    object Label2: TLabel
      Left = 425
      Top = 26
      Width = 47
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job Name'
    end
    object Label3: TLabel
      Left = 412
      Top = 53
      Width = 60
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job Location'
    end
    object Label4: TLabel
      Left = 722
      Top = 20
      Width = 72
      Height = 26
      Alignment = taRightJustify
      Caption = 'Cab. Commttd Delv Date'
      WordWrap = True
    end
    object edtProjectName: TcxDBTextEdit
      Left = 79
      Top = 23
      DataBinding.DataField = 'ProjectName'
      DataBinding.DataSource = dsTaskInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 175
    end
    object edtJobNumPart: TcxDBTextEdit
      Left = 308
      Top = 23
      DataBinding.DataField = 'JobNumPart'
      DataBinding.DataSource = dsTaskInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 82
    end
    object edtBuilderName: TcxDBTextEdit
      Left = 79
      Top = 50
      DataBinding.DataField = 'BuilderName'
      DataBinding.DataSource = dsTaskInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 175
    end
    object edtJobName: TcxDBTextEdit
      Left = 478
      Top = 23
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsTaskInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 220
    end
    object edtJobLocation: TcxDBTextEdit
      Left = 478
      Top = 50
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsTaskInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 220
    end
    object edtCommittedDeliveryDate: TcxDBDateEdit
      Left = 800
      Top = 23
      DataBinding.DataField = 'Committed_Delivery_Date'
      DataBinding.DataSource = dsTaskInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 97
    end
  end
  object pnlSchedule: TJvCaptionPanel
    Left = 0
    Top = 123
    Width = 942
    Height = 111
    Align = alClient
    Buttons = []
    Caption = 'Schedule Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label5: TLabel
      Left = 629
      Top = 25
      Width = 87
      Height = 13
      Alignment = taRightJustify
      Caption = 'Task Started Date'
    end
    object Label6: TLabel
      Left = 614
      Top = 52
      Width = 102
      Height = 13
      Alignment = taRightJustify
      Caption = 'Task Completed Date'
    end
    object Label7: TLabel
      Left = 239
      Top = 52
      Width = 55
      Height = 13
      Alignment = taRightJustify
      Caption = 'Adjustment'
    end
    object Label8: TLabel
      Left = 28
      Top = 52
      Width = 83
      Height = 13
      Alignment = taRightJustify
      Caption = 'Task Start (days)'
    end
    object Label9: TLabel
      Left = 11
      Top = 79
      Width = 100
      Height = 13
      Alignment = taRightJustify
      Caption = 'Task Duration (days)'
    end
    object Label10: TLabel
      Left = 394
      Top = 52
      Width = 69
      Height = 13
      Alignment = taRightJustify
      Caption = 'Schedule Date'
    end
    object Label13: TLabel
      Left = 89
      Top = 25
      Width = 22
      Height = 13
      Alignment = taRightJustify
      Caption = 'Task'
    end
    object Label14: TLabel
      Left = 306
      Top = 25
      Width = 59
      Height = 13
      Alignment = taRightJustify
      Caption = 'Product Line'
    end
    object Label15: TLabel
      Left = 826
      Top = 25
      Width = 12
      Height = 13
      Caption = 'by'
    end
    object Label16: TLabel
      Left = 826
      Top = 52
      Width = 12
      Height = 13
      Caption = 'by'
    end
    object edtTaskDuration: TcxDBCurrencyEdit
      Left = 117
      Top = 76
      DataBinding.DataField = 'TaskDuration'
      DataBinding.DataSource = dsTaskInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 65
    end
    object edtTaskStart: TcxDBCurrencyEdit
      Left = 117
      Top = 49
      DataBinding.DataField = 'TaskStart'
      DataBinding.DataSource = dsTaskInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 65
    end
    object edtAdjustment: TcxDBCurrencyEdit
      Left = 300
      Top = 49
      DataBinding.DataField = 'Adjustment'
      DataBinding.DataSource = dsSchedule
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      TabOrder = 2
      Width = 65
    end
    object edtTaskStarted: TcxDBDateEdit
      Left = 722
      Top = 22
      DataBinding.DataField = 'TaskStarted'
      DataBinding.DataSource = dsSchedule
      Properties.Alignment.Horz = taCenter
      Properties.OnCloseUp = edtTaskStartedPropertiesCloseUp
      TabOrder = 3
      OnExit = edtTaskStartedPropertiesCloseUp
      Width = 95
    end
    object edtTaskComplete: TcxDBDateEdit
      Left = 722
      Top = 49
      DataBinding.DataField = 'TaskComplete'
      DataBinding.DataSource = dsSchedule
      Properties.Alignment.Horz = taCenter
      Properties.OnCloseUp = edtTaskStartedPropertiesCloseUp
      TabOrder = 4
      OnExit = edtTaskCompletePropertiesCloseUp
      Width = 95
    end
    object edtCalcSchedule: TcxDBDateEdit
      Left = 468
      Top = 49
      DataBinding.DataField = 'CalcSchedule'
      DataBinding.DataSource = dsSchedule
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 93
    end
    object edtTaskName: TcxDBTextEdit
      Left = 117
      Top = 22
      DataBinding.DataField = 'TaskName'
      DataBinding.DataSource = dsTaskInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 175
    end
    object edtProductLine: TcxDBTextEdit
      Left = 371
      Top = 22
      DataBinding.DataField = 'ProductLine'
      DataBinding.DataSource = dsTaskInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 175
    end
    object edtTaskStartedBy: TcxDBTextEdit
      Left = 844
      Top = 22
      DataBinding.DataField = 'TaskStartedBy'
      DataBinding.DataSource = dsSchedule
      Properties.Alignment.Horz = taCenter
      TabOrder = 8
      Width = 57
    end
    object edtTaskCompleteBy: TcxDBTextEdit
      Left = 844
      Top = 49
      DataBinding.DataField = 'TaskCompleteBy'
      DataBinding.DataSource = dsSchedule
      Properties.Alignment.Horz = taCenter
      TabOrder = 9
      Width = 57
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 942
    Height = 41
    Align = alTop
    TabOrder = 2
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmProductProjectSchedule.ButtonImageList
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
    end
  end
  object qryTaskInfo: TFDQuery
    Connection = dmProductProjectSchedule.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'JTS.ProjectID'
      #9',JTS.TaskID'
      #9',PP.BuilderID'
      #9',C.Name AS BuilderName'
      #9',PP.ProjectName'
      #9',PPT.ProductLineID'
      #9',PPT.TaskName'
      #9',PPT.TaskReferenceStart'
      #9',PTS.TaskStart'
      #9',PTS.TaskDuration'
      #9',PL.ProductLine'
      
        #9',CASE WHEN LEN(Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10)) EL' +
        'SE CAST(JD.JobNum AS VARCHAR(10)) + '#39'-'#39'+JD.Part END AS JobNumPar' +
        't'
      #9',JD.Committed_Delivery_Date'
      #9',JD.ID'
      'FROM ProjectJobTaskSchedule JTS'
      #9'INNER JOIN ProductProjects PP ON PP.ID = JTS.ProjectID'
      #9'INNER JOIN ProductProjectTasks PPT ON PPT.ID = JTS.TaskID'
      
        #9'INNER JOIN ProductProjectTasksSchedule PTS ON PTS.ProjectID = J' +
        'TS.ProjectID AND PTS.TaskID = JTS.TaskID'
      #9'INNER JOIN ProductLine PL ON PL.ID = PPT.ProductLineID'
      
        #9'INNER JOIN (SELECT ID, JobNum, Part, Committed_Delivery_Date FR' +
        'OM PCJobData) JD ON JD.ID = JTS.JobID'
      #9'INNER JOIN Contractor C ON C.ID = PP.BuilderID'
      'WHERE JTS.JobID = :JobID '
      #9'AND JTS.TaskID = :TaskID')
    Left = 472
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 404496
      end
      item
        Name = 'TASKID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 10
      end>
  end
  object datSchedule: TFDQuery
    OnCalcFields = datScheduleCalcFields
    Connection = dmProductProjectSchedule.conMPCS
    SQL.Strings = (
      'SELECT ID'
      #9',ProjectID'
      #9',JobID'
      #9',TaskID'
      #9',TaskStarted'
      #9',TaskStartedBy'
      #9',TaskComplete'
      #9',TaskCompleteBy'
      #9',ScheduleTaskStart'
      #9',Adjustment'
      'FROM ProjectJobTaskSchedule'
      
        'WHERE ProjectID = :ProjectID AND JobID = :JobID AND TaskID = :Ta' +
        'skID')
    Left = 328
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 4
      end
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 404496
      end
      item
        Name = 'TASKID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
    object datScheduleID: TFDAutoIncField
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object datScheduleProjectID: TIntegerField
      FieldName = 'ProjectID'
      Origin = 'ProjectID'
    end
    object datScheduleJobID: TIntegerField
      FieldName = 'JobID'
      Origin = 'JobID'
    end
    object datScheduleTaskID: TIntegerField
      FieldName = 'TaskID'
      Origin = 'TaskID'
    end
    object datScheduleTaskStarted: TSQLTimeStampField
      FieldName = 'TaskStarted'
      Origin = 'TaskStarted'
    end
    object datScheduleTaskComplete: TSQLTimeStampField
      FieldName = 'TaskComplete'
      Origin = 'TaskComplete'
    end
    object datScheduleScheduleTaskStart: TSQLTimeStampField
      FieldName = 'ScheduleTaskStart'
      Origin = 'ScheduleTaskStart'
    end
    object datScheduleAdjustment: TIntegerField
      FieldName = 'Adjustment'
      Origin = 'Adjustment'
    end
    object datScheduleCalcSchedule: TDateTimeField
      FieldKind = fkInternalCalc
      FieldName = 'CalcSchedule'
    end
    object datScheduleTaskStartedBy: TStringField
      FieldName = 'TaskStartedBy'
      Size = 50
    end
    object datScheduleTaskCompleteBy: TStringField
      FieldName = 'TaskCompleteBy'
      Size = 50
    end
  end
  object dsTaskInfo: TDataSource
    DataSet = qryTaskInfo
    Left = 504
  end
  object dsSchedule: TDataSource
    DataSet = datSchedule
    Left = 360
  end
  object alDB: TActionList
    Images = dmProductProjectSchedule.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 208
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
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      ImageIndex = 2
    end
  end
end
