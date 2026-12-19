object frmJobSchedule: TfrmJobSchedule
  Left = 0
  Top = 0
  Caption = 'Project Job Schedule'
  ClientHeight = 622
  ClientWidth = 1061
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
    Width = 1061
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 1057
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 456
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmProductProjectSchedule.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSchedule
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSchedule
      end
      object ToolButton1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object ToolButton4: TToolButton
        Left = 86
        Top = 0
        Action = acSave
      end
      object ToolButton5: TToolButton
        Left = 125
        Top = 0
        Action = acCancel
      end
      object ToolButton6: TToolButton
        Left = 164
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 172
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSchedule
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 211
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSchedule
      end
    end
    object btnAddTask: TButton
      Left = 688
      Top = 8
      Width = 105
      Height = 25
      Caption = 'Add Project Tasks'
      TabOrder = 1
      OnClick = btnAddTaskClick
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 105
    Width = 1061
    Height = 517
    Align = alClient
    Buttons = []
    Caption = 'Project Job Schedule'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 1057
    ExplicitHeight = 516
    object grdSchedule: TcxGrid
      Left = 1
      Top = 24
      Width = 1053
      Height = 486
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 1049
      ExplicitHeight = 485
      object tvSchedule: TcxGridDBTableView
        OnDblClick = tvScheduleDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvScheduleEditing
        DataController.DataSource = dsJobSchedule
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvScheduleTaskName
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProductProjectSchedule.styOddRow
        object tvScheduleID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvScheduleProjectID: TcxGridDBColumn
          DataBinding.FieldName = 'ProjectID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvScheduleJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvScheduleTaskID: TcxGridDBColumn
          DataBinding.FieldName = 'TaskID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvScheduleProductLine: TcxGridDBColumn
          Caption = 'Product Line'
          DataBinding.FieldName = 'ProductLine'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvScheduleProductLineStylesGetContentStyle
          Width = 120
        end
        object tvScheduleTaskName: TcxGridDBColumn
          Caption = 'Task Name'
          DataBinding.FieldName = 'TaskName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvScheduleStartTask: TcxGridDBColumn
          Caption = 'Start Task'
          DataBinding.FieldName = 'StartTask'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvScheduleAdjustment: TcxGridDBColumn
          DataBinding.FieldName = 'Adjustment'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvScheduleCalcSchedule: TcxGridDBColumn
          Caption = 'Schedule Task Start'
          DataBinding.FieldName = 'CalcSchedule'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvScheduleTaskStarted: TcxGridDBColumn
          Caption = 'Task Started'
          DataBinding.FieldName = 'TaskStarted'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvScheduleTaskStartedBy: TcxGridDBColumn
          Caption = 'Task Started By'
          DataBinding.FieldName = 'TaskStartedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvScheduleTaskComplete: TcxGridDBColumn
          Caption = 'Task Complete'
          DataBinding.FieldName = 'TaskComplete'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvScheduleTaskCompleteBy: TcxGridDBColumn
          Caption = 'Task Complete By'
          DataBinding.FieldName = 'TaskCompleteBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
      end
      object lvSchedule: TcxGridLevel
        GridView = tvSchedule
      end
    end
  end
  object pnlProjectInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1061
    Height = 64
    Align = alTop
    Buttons = []
    Caption = 'Project Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 1057
    object Label12: TLabel
      Left = 19
      Top = 30
      Width = 34
      Height = 13
      Alignment = taRightJustify
      Caption = 'Project'
    end
    object Label11: TLabel
      Left = 248
      Top = 30
      Width = 25
      Height = 13
      Caption = 'Job#'
    end
    object Label10: TLabel
      Left = 688
      Top = 25
      Width = 77
      Height = 26
      Alignment = taRightJustify
      Caption = 'Cab. Committed Delv. Date'
      WordWrap = True
    end
    object btnCreateJobTasks: TButton
      Left = 408
      Top = 25
      Width = 115
      Height = 25
      Caption = 'Create Job Tasks'
      Enabled = False
      TabOrder = 0
      OnClick = btnCreateJobTasksClick
    end
    object cxDateEdit1: TcxDateEdit
      Left = 773
      Top = 27
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      TabOrder = 1
      Width = 89
    end
    object btnAdjust: TButton
      Left = 884
      Top = 25
      Width = 154
      Height = 25
      Caption = 'Adjust Schedule Task Start'
      TabOrder = 2
      OnClick = btnAdjustClick
    end
    object edtProjectName: TcxDBTextEdit
      Left = 59
      Top = 27
      DataBinding.DataField = 'ProjectName'
      DataBinding.DataSource = dsProjectInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 150
    end
    object edtJobNumPart: TcxDBTextEdit
      Left = 279
      Top = 27
      DataBinding.DataField = 'JobNumPart'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 82
    end
  end
  object qryJobScheduleList: TFDQuery
    Connection = dmProductProjectSchedule.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'JTS.ID'
      #9',JTS.ProjectID'
      #9',JTS.JobID'
      #9',JTS.TaskID'
      #9',JTS.TaskStarted'
      #9',JTS.TaskComplete'
      #9',JTS.TaskStartedBy'
      #9',JTS.TaskCompleteBy'
      #9',JTS.ScheduleTaskStart'
      #9',PP.BuilderID'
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
      'FROM ProjectJobTaskSchedule JTS'
      #9'INNER JOIN ProductProjects PP ON PP.ID = JTS.ProjectID'
      #9'INNER JOIN ProductProjectTasks PPT ON PPT.ID = JTS.TaskID'
      
        #9'INNER JOIN ProductProjectTasksSchedule PTS ON PTS.ProjectID = J' +
        'TS.ProjectID AND PTS.TaskID = JTS.TaskID'
      #9'INNER JOIN ProductLine PL ON PL.ID = PPT.ProductLineID'
      
        #9'INNER JOIN (SELECT ID, JobNum, Part, Committed_Delivery_Date FR' +
        'OM PCJobData) JD ON JD.ID = JTS.JobID'
      'WHERE JTS.JobID = :JobID')
    Left = 284
    Top = 224
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 349297
      end>
  end
  object dsJobScheduleList: TDataSource
    DataSet = qryJobScheduleList
    Left = 380
    Top = 224
  end
  object qryProjectInfo: TFDQuery
    Connection = dmProductProjectSchedule.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM ProductProjects'
      'WHERE ID = :ProjectID'
      'ORDER BY ProjectName')
    Left = 108
    Top = 456
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datJobSchedule: TFDQuery
    AfterOpen = datJobScheduleAfterOpen
    OnCalcFields = datJobScheduleCalcFields
    CachedUpdates = True
    Connection = dmProductProjectSchedule.conMPCS
    SQL.Strings = (
      'SELECT ID'
      #9',ProjectID'
      #9',JobID'
      #9',TaskID'
      #9',TaskStarted'
      #9',TaskComplete'
      #9',TaskStartedBy'
      #9',TaskCompleteBy'
      #9',ScheduleTaskStart'
      #9',Adjustment'
      'FROM ProjectJobTaskSchedule'
      'WHERE ProjectID = :ProjectID AND JobID = :JobID')
    Left = 72
    Top = 287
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
        Value = Null
      end>
    object datJobScheduleID: TFDAutoIncField
      FieldName = 'ID'
      ReadOnly = True
    end
    object datJobScheduleProjectID: TIntegerField
      FieldName = 'ProjectID'
    end
    object datJobScheduleJobID: TIntegerField
      FieldName = 'JobID'
    end
    object datJobScheduleTaskID: TIntegerField
      FieldName = 'TaskID'
    end
    object datJobScheduleTaskStarted: TSQLTimeStampField
      FieldName = 'TaskStarted'
    end
    object datJobScheduleTaskComplete: TSQLTimeStampField
      FieldName = 'TaskComplete'
    end
    object datJobScheduleScheduleTaskStart: TSQLTimeStampField
      FieldName = 'ScheduleTaskStart'
    end
    object datJobScheduleProductLine: TStringField
      FieldKind = fkLookup
      FieldName = 'ProductLine'
      LookupDataSet = qryTasks
      LookupKeyFields = 'ID'
      LookupResultField = 'ProductLine'
      KeyFields = 'TaskID'
      Size = 50
      Lookup = True
    end
    object datJobScheduleTaskName: TStringField
      FieldKind = fkLookup
      FieldName = 'TaskName'
      LookupDataSet = qryTasks
      LookupKeyFields = 'ID'
      LookupResultField = 'TaskName'
      KeyFields = 'TaskID'
      Size = 50
      Lookup = True
    end
    object datJobScheduleAdjustment: TIntegerField
      FieldName = 'Adjustment'
      Origin = 'Adjustment'
    end
    object datJobScheduleStartTask: TIntegerField
      FieldKind = fkLookup
      FieldName = 'StartTask'
      LookupDataSet = qryTasks
      LookupKeyFields = 'ID'
      LookupResultField = 'TaskStart'
      KeyFields = 'TaskID'
      Lookup = True
    end
    object datJobScheduleCalcSchedule: TDateTimeField
      FieldKind = fkInternalCalc
      FieldName = 'CalcSchedule'
    end
    object datJobScheduleTaskStartedBy: TStringField
      FieldName = 'TaskStartedBy'
      Origin = 'TaskStartedBy'
      Size = 50
    end
    object datJobScheduleTaskCompleteBy: TStringField
      FieldName = 'TaskCompleteBy'
      Origin = 'TaskCompleteBy'
      Size = 50
    end
  end
  object dsJobSchedule: TDataSource
    DataSet = datJobSchedule
    Left = 152
    Top = 287
  end
  object qryJobInfo: TFDQuery
    Connection = dmProductProjectSchedule.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'ID'
      #9',JobNum'
      #9',Part'
      #9',Committed_Delivery_Date'
      
        #9',CASE WHEN LEN(Part) = 0 THEN CAST(JobNum AS VARCHAR(10)) ELSE ' +
        'CAST(JobNum AS VARCHAR(10)) + '#39'-'#39'+Part END AS JobNumPart '
      'FROM PCJobData'
      'WHERE ID = :JobID')
    Left = 72
    Top = 383
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 404496
      end>
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 152
    Top = 383
  end
  object qryProjectTasks: TFDQuery
    Connection = dmProductProjectSchedule.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @PROJECTID INT = :ProjectID'
      'DECLARE @STARTDATE DATETIME'
      ''
      
        'SELECT @STARTDATE = (SELECT Committed_Delivery_Date FROM PCJobDa' +
        'ta WHERE ID = @JOBID)'
      ''
      'SELECT '
      ' '#9'PTS.ProjectID'
      #9',@JOBID AS JobID'
      #9',PTS.TaskID'
      #9',DATEADD(dd,PTS.TaskStart, @STARTDATE) AS Schedule'
      'FROM ProductProjectTasksSchedule PTS'
      #9'INNER JOIN ProductProjects PP ON PP.ID = PTS.ProjectID'
      #9'INNER JOIN ProductProjectTasks PPT ON PPT.ID = PTS.TaskID'
      #9'INNER JOIN ProductLine PL ON PL.ID = PPT.ProductLineID'
      'WHERE PTS.ProjectID = @PROJECTID')
    Left = 280
    Top = 287
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryTasks: TFDQuery
    CachedUpdates = True
    Connection = dmProductProjectSchedule.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'PT.*'
      #9',PTS.*'
      #9',PL.ProductLine'
      'FROM ProductProjectTasks PT'
      #9'INNER JOIN ProductLine PL ON PL.ID = PT.ProductLineID'
      
        #9'INNER JOIN ProductProjectTasksSchedule PTS ON PTS.TaskID = PT.I' +
        'D')
    Left = 72
    Top = 335
  end
  object dsTasks: TDataSource
    DataSet = qryTasks
    Left = 152
    Top = 335
  end
  object ActionList1: TActionList
    Images = dmProductProjectSchedule.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 280
    Top = 343
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
  end
  object dsProjectInfo: TDataSource
    DataSet = qryProjectInfo
    Left = 112
    Top = 505
  end
  object updScheduleTaskStart: TFDCommand
    Connection = dmProductProjectSchedule.conMPCS
    CommandText.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @STARTDATE DATETIME = :StartDate'
      ''
      
        'UPDATE ProjectJobTaskSchedule SET ScheduleTaskStart = DATEADD(dd' +
        ',PTS.TaskStart+PTS.Adjustment, @STARTDATE)'
      'FROM ProjectJobTaskSchedule JTS'
      
        #9'INNER JOIN ProductProjectTasksSchedule PTS ON PTS.TaskID = JTS.' +
        'TaskID'
      #9'INNER JOIN ProductProjectTasks PPT ON PPT.ID = PTS.TaskID'
      'WHERE JTS.JobID = @JOBID AND JTS.ScheduleTaskStart > GETDATE()')
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
    Left = 428
    Top = 288
  end
end
