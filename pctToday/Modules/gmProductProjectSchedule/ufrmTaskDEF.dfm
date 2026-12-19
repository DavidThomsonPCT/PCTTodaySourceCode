object frmTaskDEF: TfrmTaskDEF
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Tasks Data Entry'
  ClientHeight = 99
  ClientWidth = 785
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
    Width = 785
    Height = 41
    Align = alTop
    TabOrder = 0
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
  object pnlTask: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 785
    Height = 58
    Align = alClient
    Buttons = []
    Caption = 'Task'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitHeight = 68
    object Label3: TLabel
      Left = 13
      Top = 29
      Width = 59
      Height = 13
      Alignment = taRightJustify
      Caption = 'Product Line'
    end
    object Label4: TLabel
      Left = 238
      Top = 29
      Width = 52
      Height = 13
      Alignment = taRightJustify
      Caption = 'Task Name'
    end
    object Label5: TLabel
      Left = 537
      Top = 29
      Width = 73
      Height = 13
      Alignment = taRightJustify
      Caption = 'Task Ref. Start'
    end
    object cbProductLineID: TcxDBLookupComboBox
      Left = 78
      Top = 26
      DataBinding.DataField = 'ProductLineID'
      DataBinding.DataSource = dsTasks
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'ProductLine'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsProductLine
      TabOrder = 0
      Width = 145
    end
    object edtTaskName: TcxDBTextEdit
      Left = 296
      Top = 26
      DataBinding.DataField = 'TaskName'
      DataBinding.DataSource = dsTasks
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      Width = 225
    end
    object cbTaskReferenceStart: TcxDBLookupComboBox
      Left = 616
      Top = 26
      DataBinding.DataField = 'TaskReferenceStart'
      DataBinding.DataSource = dsTasks
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'TaskReferenceStart'
      Properties.ListColumns = <
        item
          FieldName = 'TaskReferenceStart'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsStartReference
      TabOrder = 2
      Width = 145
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
  object datTasks: TFDQuery
    BeforePost = datTasksBeforePost
    Connection = dmProductProjectSchedule.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM ProductProjectTasks'
      'WHERE ID = :TaskID')
    Left = 364
    ParamData = <
      item
        Name = 'TASKID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsTasks: TDataSource
    DataSet = datTasks
    Left = 396
  end
  object qryTaskNameExists: TFDQuery
    Connection = dmProductProjectSchedule.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS Count'
      'FROM ProductProjectTasks T'
      'WHERE T.ProductLineID = :ProductLineID'
      #9'AND T.TaskName = :TaskName')
    Left = 208
    ParamData = <
      item
        Name = 'PRODUCTLINEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TASKNAME'
        DataType = ftString
        ParamType = ptInput
        Value = 'Task 1 '
      end>
  end
  object qryProductLine: TFDQuery
    Connection = dmProductProjectSchedule.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM ProductLine')
    Left = 268
  end
  object dsProductLine: TDataSource
    DataSet = qryProductLine
    Left = 300
  end
  object qryStartReference: TFDQuery
    Connection = dmProductProjectSchedule.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM ProductProjectReferenceStart'
      'ORDER BY TaskReferenceStart')
    Left = 528
    Top = 8
  end
  object dsStartReference: TDataSource
    DataSet = qryStartReference
    Left = 568
    Top = 8
  end
end
