object frmTaskRoomSetup: TfrmTaskRoomSetup
  Left = 0
  Top = 0
  Caption = 'Task Rooms Setup'
  ClientHeight = 420
  ClientWidth = 912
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
    Width = 912
    Height = 41
    Align = alTop
    TabOrder = 0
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
      Images = dmInstallTaskTracking.ButtonImageList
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
  object pnlSetup: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 912
    Height = 379
    Align = alClient
    Buttons = []
    Caption = 'Task Rooms'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    DesignSize = (
      906
      373)
    object cxLabel1: TcxLabel
      Left = 43
      Top = 32
      Caption = 'Task'
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      AnchorX = 56
    end
    object cxDBTextEdit1: TcxDBTextEdit
      Left = 93
      Top = 31
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = sdTask
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 140
    end
    object cgRooms: TcxCheckGroup
      Left = 264
      Top = 25
      Anchors = [akLeft, akTop, akRight, akBottom]
      Caption = 'Specialty Rooms'
      Properties.Columns = 2
      Properties.Items = <>
      Properties.OnEditValueChanged = cgTasksPropertiesEditValueChanged
      TabOrder = 2
      Height = 168
      Width = 337
    end
  end
  object alDB: TActionList
    Images = dmInstallTaskTracking.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 232
    Top = 8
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
  object qryTask: TFDQuery
    Connection = dmInstallTaskTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM InstallTasks'
      'WHERE ID = :TaskID'
      'ORDER BY Description')
    Left = 72
    Top = 128
    ParamData = <
      item
        Name = 'TASKID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object sdTask: TDataSource
    DataSet = qryTask
    Left = 72
    Top = 184
  end
  object qryRooms: TFDQuery
    Connection = dmInstallTaskTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT R.ID'
      #9',R.Description'
      #9',TS.TaskID'
      'FROM InstallRoomTypes R'
      
        #9'LEFT OUTER JOIN InstallRoomTaskSetup TS ON TS.TaskID = :TaskID ' +
        'AND RoomTypeID = R.ID'
      '')
    Left = 408
    Top = 207
    ParamData = <
      item
        Name = 'TASKID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object dsRooms: TDataSource
    DataSet = qryRooms
    Left = 408
    Top = 271
  end
  object datSetup: TFDQuery
    Connection = dmInstallTaskTracking.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM InstallRoomTaskSetup'
      'WHERE RoomTypeID = :RoomTypeID')
    Left = 152
    Top = 191
    ParamData = <
      item
        Name = 'ROOMTYPEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object dsSetup: TDataSource
    DataSet = datSetup
    Left = 152
    Top = 247
  end
  object updTaskRoomSetup: TFDCommand
    Connection = dmInstallTaskTracking.conMPCS
    CommandText.Strings = (
      'DECLARE @ROOMTYPEID INT = :RoomTypeID'
      'DECLARE @TASKID INT = :TaskID'
      'DECLARE @CHECKED BIT = :Checked'
      ''
      'IF @CHECKED = 1'
      'BEGIN'
      #9'BEGIN TRY'
      
        #9#9#9'INSERT INTO InstallRoomTaskSetup VALUES (@ROOMTYPEID, @TASKID' +
        ')'
      #9'END TRY'
      #9'BEGIN CATCH'
      #9#9#9'-- '#39'Already Exisits'
      #9'END CATCH'#9
      'END'
      'ELSE'
      'BEGIN'
      
        #9'DELETE FROM InstallRoomTaskSetup WHERE RoomTypeID = @ROOMTYPEID' +
        ' AND TaskID = @TASKID'
      'END')
    ParamData = <
      item
        Name = 'ROOMTYPEID'
        ParamType = ptInput
      end
      item
        Name = 'TASKID'
        ParamType = ptInput
      end
      item
        Name = 'CHECKED'
        ParamType = ptInput
      end>
    Left = 288
    Top = 183
  end
end
