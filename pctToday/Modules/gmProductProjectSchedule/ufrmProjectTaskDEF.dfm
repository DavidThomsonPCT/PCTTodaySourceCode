object frmProjectTaskDEF: TfrmProjectTaskDEF
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Project Task DEF'
  ClientHeight = 168
  ClientWidth = 669
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 669
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitLeft = -150
    ExplicitWidth = 785
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 133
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
      object btnNew: TToolButton
        Left = 94
        Top = 0
        Action = acNew
      end
    end
  end
  object pnlProjectTask: TJvCaptionPanel
    Left = 0
    Top = 100
    Width = 669
    Height = 68
    Align = alClient
    Buttons = []
    Caption = 'Project Task'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitLeft = 8
    ExplicitTop = 106
    ExplicitWidth = 929
    ExplicitHeight = 79
    object Label7: TLabel
      Left = 50
      Top = 29
      Width = 22
      Height = 13
      Alignment = taRightJustify
      Caption = 'Task'
    end
    object Label8: TLabel
      Left = 264
      Top = 29
      Width = 49
      Height = 13
      Alignment = taRightJustify
      Caption = 'Task Start'
    end
    object Label9: TLabel
      Left = 445
      Top = 29
      Width = 66
      Height = 13
      Alignment = taRightJustify
      Caption = 'Task Duration'
    end
    object cbTaskID: TcxDBLookupComboBox
      Left = 78
      Top = 26
      DataBinding.DataField = 'TaskID'
      DataBinding.DataSource = dsProjectTasks
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          Caption = 'Product Line'
          Width = 95
          FieldName = 'ProductLine'
        end
        item
          Width = 115
          FieldName = 'TaskName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsTaskList
      TabOrder = 0
      Width = 145
    end
    object edtTaskStart: TcxDBCurrencyEdit
      Left = 319
      Top = 26
      DataBinding.DataField = 'TaskStart'
      DataBinding.DataSource = dsProjectTasks
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0 days'
      TabOrder = 1
      Width = 83
    end
    object edtTaskDuration: TcxDBCurrencyEdit
      Left = 517
      Top = 26
      DataBinding.DataField = 'TaskDuration'
      DataBinding.DataSource = dsProjectTasks
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0 days'
      TabOrder = 2
      Width = 83
    end
  end
  object pnlBuilder: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 669
    Height = 59
    Align = alTop
    Buttons = []
    Caption = 'Builder'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 870
    object Label1: TLabel
      Left = 370
      Top = 29
      Width = 32
      Height = 13
      Alignment = taRightJustify
      Caption = 'Builder'
    end
    object Label2: TLabel
      Left = 32
      Top = 29
      Width = 64
      Height = 13
      Caption = 'Project Name'
    end
    object edtBuilder: TcxDBTextEdit
      Left = 408
      Top = 26
      DataBinding.DataField = 'Builder'
      DataBinding.DataSource = dsProject
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 200
    end
    object edtProjectName: TcxDBTextEdit
      Left = 102
      Top = 26
      DataBinding.DataField = 'ProjectName'
      DataBinding.DataSource = dsProject
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 200
    end
  end
  object alDB: TActionList
    Images = dmProductProjectSchedule.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 152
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
      OnExecute = acNewExecute
    end
  end
  object dsProjectTasks: TDataSource
    DataSet = datProjectTasks
    Left = 292
  end
  object datProjectTasks: TFDQuery
    BeforePost = datProjectTasksBeforePost
    OnNewRecord = datProjectTasksNewRecord
    Connection = dmProductProjectSchedule.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM ProductProjectTasksSchedule'
      'WHERE ID = :TaskScheduleID')
    Left = 260
    ParamData = <
      item
        Name = 'TASKSCHEDULEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 10
      end>
  end
  object qryTaskList: TFDQuery
    Connection = dmProductProjectSchedule.conMPCS
    SQL.Strings = (
      'SELECT '
      #9' T.ID'
      #9',T.ProductLineID'
      #9',T.TaskName'
      #9',T.TaskReferenceStart'
      #9',P.ProductLine'
      'FROM ProductProjectTasks T'
      #9'INNER JOIN ProductLine P ON P.ID = T.ProductLineID')
    Left = 468
  end
  object dsTaskList: TDataSource
    DataSet = qryTaskList
    Left = 500
  end
  object qryProject: TFDQuery
    Connection = dmProductProjectSchedule.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'P.*'
      #9',C.Name As Builder'
      'FROM ProductProjects P'
      #9'INNER JOIN Contractor C ON C.ID = P.BuilderID'
      'WHERE P.ID = :ProjectID')
    Left = 368
    Top = 1
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsProject: TDataSource
    DataSet = qryProject
    Left = 400
  end
  object qryTaskExists: TFDQuery
    Connection = dmProductProjectSchedule.conMPCS
    SQL.Strings = (
      'SELECT COUNT(*) AS Count'
      'FROM ProductProjectTasksSchedule'
      'WHERE ProjectID = :ProjectID'
      #9'AND TaskID = :TaskID')
    Left = 584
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
