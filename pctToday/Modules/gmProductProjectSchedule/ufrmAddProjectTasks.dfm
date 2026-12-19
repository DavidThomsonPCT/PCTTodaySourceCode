object frmAddProjectTasks: TfrmAddProjectTasks
  Left = 0
  Top = 0
  Caption = 'Project Tasks'
  ClientHeight = 433
  ClientWidth = 637
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlProjectTasks: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 637
    Height = 392
    Align = alClient
    Buttons = []
    Caption = 'Select Project Tasks to add'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object grdTasks: TcxGrid
      Left = 1
      Top = 24
      Width = 629
      Height = 361
      Align = alClient
      TabOrder = 0
      object tvTasks: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvTasksEditing
        DataController.DataSource = dsProjectTasks
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsSelection.CellSelect = False
        OptionsSelection.MultiSelect = True
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProductProjectSchedule.styOddRow
        object tvTasksID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvTasksProjectID: TcxGridDBColumn
          Caption = 'Project ID'
          DataBinding.FieldName = 'ProjectID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvTasksTaskID: TcxGridDBColumn
          Caption = 'Task ID'
          DataBinding.FieldName = 'TaskID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvTasksProjectName: TcxGridDBColumn
          Caption = 'Project Name'
          DataBinding.FieldName = 'ProjectName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvTasksProductLine: TcxGridDBColumn
          Caption = 'Product Line'
          DataBinding.FieldName = 'ProductLine'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvTasksTaskStart: TcxGridDBColumn
          Caption = 'Task Start'
          DataBinding.FieldName = 'TaskStart'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0 days'
          HeaderAlignmentHorz = taCenter
        end
        object tvTasksTaskDuration: TcxGridDBColumn
          Caption = 'Task Duration'
          DataBinding.FieldName = 'TaskDuration'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0 days'
          HeaderAlignmentHorz = taCenter
        end
        object tvTasksTaskName: TcxGridDBColumn
          Caption = 'Task Name'
          DataBinding.FieldName = 'TaskName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
      end
      object lvTasks: TcxGridLevel
        GridView = tvTasks
      end
    end
  end
  object pnlButtons: TPanel
    Left = 0
    Top = 392
    Width = 637
    Height = 41
    Align = alBottom
    TabOrder = 1
    DesignSize = (
      637
      41)
    object btnAdd: TButton
      Left = 32
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Add'
      TabOrder = 0
      OnClick = btnAddClick
    end
    object btnCancel: TButton
      Left = 528
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Cancel'
      TabOrder = 1
      OnClick = btnCancelClick
    end
  end
  object qryProjectTasks: TFDQuery
    Connection = dmProductProjectSchedule.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      'DECLARE @JOBID INT = :JobID'
      ''
      ''
      'SELECT PTS.ID'
      #9',PTS.ProjectID'
      #9',PTS.TaskID'
      #9',PTS.TaskStart'
      #9',PTS.TaskDuration'
      #9',PP.ProjectName'
      #9',PPT.TaskName'
      #9',PL.ProductLine'
      'FROM ProductProjectTasksSchedule PTS'
      #9'INNER JOIN ProductProjects PP ON PP.ID = PTS.ProjectID'
      #9'INNER JOIN ProductProjectTasks PPT ON PPT.ID = PTS.TaskID'
      #9'INNER JOIN ProductLine PL ON PL.ID = PPT.ProductLineID'
      'WHERE PTS.ProjectID = @PROJECTID'
      #9'AND PTS.TaskID NOT IN '
      #9'(SELECT'
      #9#9'JTS.TaskID'
      #9' FROM ProjectJobTaskSchedule JTS'
      #9' WHERE JTS.JobID = @JOBID)')
    Left = 286
    Top = 144
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2
      end
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 349297
      end>
  end
  object dsProjectTasks: TDataSource
    DataSet = qryProjectTasks
    Left = 286
    Top = 192
  end
  object datJobSchedule: TFDQuery
    Connection = dmProductProjectSchedule.conMPCS
    SQL.Strings = (
      'SELECT ID'
      #9',ProjectID'
      #9',JobID'
      #9',TaskID'
      #9',TaskStarted'
      #9',TaskComplete'
      #9',ScheduleTaskStart'
      #9',Adjustment'
      'FROM ProjectJobTaskSchedule'
      'WHERE ProjectID = :ProjectID AND JobID = :JobID')
    Left = 112
    Top = 223
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryTaskExists: TFDQuery
    Connection = dmProductProjectSchedule.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      'DECLARE @TASKID INT = :TaskID'
      ''
      'SELECT COUNT(*) AS Count'
      'FROM ProjectJobTaskSchedule'
      'WHERE ProjectID = @PROJECTID AND TaskID = @TASKID')
    Left = 72
    Top = 128
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TASKID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
