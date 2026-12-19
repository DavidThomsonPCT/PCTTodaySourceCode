object frmSelectSpecialtyTasks: TfrmSelectSpecialtyTasks
  Left = 0
  Top = 0
  Caption = 'Select Specialty Tasks'
  ClientHeight = 821
  ClientWidth = 556
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object pnlTasks: TJvCaptionPanel
    Left = 0
    Top = 129
    Width = 556
    Height = 692
    Align = alClient
    Buttons = []
    Caption = 'Select Specialty Task...'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object grdTasks: TcxGrid
      Left = 1
      Top = 24
      Width = 548
      Height = 661
      Align = alClient
      TabOrder = 0
      object tvTasks: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvTasksEditing
        DataController.DataSource = dsTasks
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
          end
          item
            Format = ',0'
            Kind = skCount
            Column = tvTasksTask
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvTasksTaskQty
          end>
        DataController.Summary.SummaryGroups = <>
        DataController.Summary.Options = [soNullIgnore]
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmInstallTaskTracking.styOddRow
        object tvTasksRoomTypeID: TcxGridDBColumn
          Caption = 'Room Type ID'
          DataBinding.FieldName = 'RoomTypeID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Options.Focusing = False
          Width = 55
        end
        object tvTasksTaskID: TcxGridDBColumn
          DataBinding.FieldName = 'TaskID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Options.Focusing = False
          Width = 55
        end
        object tvTasksRoomType: TcxGridDBColumn
          DataBinding.FieldName = 'RoomType'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Options.Focusing = False
          Width = 150
        end
        object tvTasksTask: TcxGridDBColumn
          DataBinding.FieldName = 'Task'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Options.Focusing = False
          Width = 263
        end
        object tvTasksAlreadySelected: TcxGridDBColumn
          Caption = 'Select'
          DataBinding.FieldName = 'AlreadySelected'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvTasksTaskQty: TcxGridDBColumn
          Caption = 'Task Qty'
          DataBinding.FieldName = 'TaskQty'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          Properties.OnEditValueChanged = tvTasksTaskQtyPropertiesEditValueChanged
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvTasksUOM: TcxGridDBColumn
          DataBinding.FieldName = 'UOM'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 101
        end
      end
      object lvTasks: TcxGridLevel
        GridView = tvTasks
      end
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 556
    Height = 41
    Align = alTop
    TabOrder = 1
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
  object pnlRoomInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 556
    Height = 88
    Align = alTop
    Buttons = []
    Caption = 'Room Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object cxLabel2: TcxLabel
      Left = 42
      Top = 28
      Caption = 'Room'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 78
    end
    object cxLabel3: TcxLabel
      Left = 332
      Top = 25
      Caption = 'Room #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 378
    end
    object cxLabel4: TcxLabel
      Left = 15
      Top = 53
      Caption = 'Room Type'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 78
    end
    object edtRoomType: TcxDBTextEdit
      Left = 84
      Top = 52
      DataBinding.DataField = 'RoomType'
      DataBinding.DataSource = dsRooms
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 213
    end
    object cbJobRoom: TcxComboBox
      Left = 84
      Top = 24
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.OnChange = cbJobRoomPropertiesChange
      TabOrder = 4
      Visible = False
      Width = 242
    end
    object edtRoomName: TcxDBTextEdit
      Left = 84
      Top = 24
      DataBinding.DataField = 'RoomName'
      DataBinding.DataSource = dsRooms
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 213
    end
    object edtRoomNumber: TcxDBCurrencyEdit
      Left = 384
      Top = 24
      DataBinding.DataField = 'RoomNumber'
      DataBinding.DataSource = dsRooms
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 1
      Properties.DisplayFormat = ',0.0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 57
    end
  end
  object alDB: TActionList
    Images = dmInstallTaskTracking.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 48
    Top = 184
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
  object datTasks: TFDQuery
    CachedUpdates = True
    Connection = dmInstallTaskTracking.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'TS.RoomTypeID'
      #9',TS.TaskID'
      #9',RT.Description AS RoomType'
      #9',T.Description AS Task'
      
        #9',CAST((CASE WHEN JT.ID IS NULL THEN 0 ELSE 1 END) AS BIT) AS Al' +
        'readySelected'
      ' '#9',JT.TaskQty'
      #9',U.Description AS UOM'
      'FROM InstallRoomTaskSetup TS'
      #9'INNER JOIN InstallRoomTypes RT ON RT.ID = TS.RoomTypeID'
      
        #9'INNER JOIN InstallTasks T ON T.ID = TS.TaskID AND ISNULL(T.Spec' +
        'ialty,0) = 1'
      
        #9'LEFT OUTER JOIN InstallJobTasks JT ON JT.TaskID = TS.TaskID AND' +
        ' JT.JobRoomID = :JobRoomID'
      #9'LEFT OUTER JOIN InstallUOM U ON U.ID = T.UOMID'
      'WHERE TS.RoomTypeID = :RoomTypeID'
      'ORDER BY T.Description'
      '')
    Left = 208
    Top = 192
    ParamData = <
      item
        Name = 'JOBROOMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ROOMTYPEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
    object datTasksRoomTypeID: TIntegerField
      FieldName = 'RoomTypeID'
      Origin = 'RoomTypeID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object datTasksTaskID: TIntegerField
      FieldName = 'TaskID'
      Origin = 'TaskID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object datTasksRoomType: TStringField
      FieldName = 'RoomType'
      Origin = 'RoomType'
      Size = 150
    end
    object datTasksTask: TStringField
      FieldName = 'Task'
      Origin = 'Task'
      Size = 150
    end
    object datTasksAlreadySelected: TBooleanField
      FieldName = 'AlreadySelected'
      Origin = 'AlreadySelected'
    end
    object datTasksTaskQty: TIntegerField
      FieldName = 'TaskQty'
      Origin = 'TaskQty'
    end
    object datTasksUOM: TStringField
      FieldName = 'UOM'
      Origin = 'UOM'
      Size = 150
    end
  end
  object dsTasks: TDataSource
    DataSet = datTasks
    Left = 208
    Top = 248
  end
  object updJobTasks: TFDCommand
    Connection = dmInstallTaskTracking.conMPCS
    CommandText.Strings = (
      'DECLARE @JOBROOMID INT = :JobRoomID'
      'DECLARE @TASKID INT = :TaskID'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      'DECLARE @TASKQTY INT = :TaskQty'
      ''
      
        ';WITH RoomTasks AS (SELECT @JOBROOMID AS JobRoomID, @TASKID AS T' +
        'askID, @USERID AS UserID, @TASKQTY AS TaskQty)'
      ''
      ' MERGE InstallJobTasks su'
      ' USING RoomTasks sa'
      #9'ON su.JobRoomID = sa.JobRoomID AND su.TaskID = sa.TaskID'
      ''
      ' WHEN MATCHED THEN'
      #9#9'UPDATE SET su.TaskQty = sa.TaskQty'
      ' '
      ' WHEN NOT MATCHED BY TARGET THEN'
      #9'INSERT (JobRoomID, TaskID, LoggedBy, LoggedDate, TaskQty)'
      
        #9'VALUES (sa.JobRoomID, sa.TaskID, sa.UserID, GETDATE(), sa.TaskQ' +
        'ty)'
      ';'
      '')
    ParamData = <
      item
        Name = 'JOBROOMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TASKID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TASKQTY'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 56
    Top = 273
  end
  object qryRooms: TFDQuery
    Connection = dmInstallTaskTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'JR.ID'
      #9',JR.JobID'
      #9',JR.RoomNumber'
      #9',JR.RoomName'
      #9',JR.RoomTypeID'
      #9',RT.Description AS RoomType'
      'FROM InstallJobRooms JR'
      #9'INNER JOIN InstallRoomTypes RT ON RT.ID = JR.RoomTypeID'#9
      'WHERE JR.ID = :RoomID')
    Left = 208
    Top = 328
    ParamData = <
      item
        Name = 'ROOMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsRooms: TDataSource
    DataSet = qryRooms
    Left = 208
    Top = 376
  end
  object delJobTasks: TFDCommand
    Connection = dmInstallTaskTracking.conMPCS
    CommandText.Strings = (
      'DECLARE @TASKID INT = :TaskID'
      'DECLARE @JOBROOMID INT = :JobRoomID'
      'DECLARE @ROOMTYPEID INT = :RoomTypeID'
      ''
      'DELETE FROM InstallJobTasks'
      'WHERE JobRoomID = @JOBROOMID '
      #9'AND TaskID = @TASKID'
      ''
      '--DELETE FROM InstallRoomTaskSetup '
      '--WHERE TaskID = @TASKID '
      '--'#9'AND RoomTypeID = @ROOMTYPEID')
    ParamData = <
      item
        Name = 'TASKID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'JOBROOMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ROOMTYPEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 56
    Top = 337
  end
end
