object frmTaskDEF: TfrmTaskDEF
  Left = 0
  Top = 0
  Caption = 'Task DEF'
  ClientHeight = 387
  ClientWidth = 945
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
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 945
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
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 945
    Height = 346
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Task Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitHeight = 407
    object cxLabel1: TcxLabel
      Left = 75
      Top = 24
      Caption = 'Task'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 101
    end
    object cxLabel2: TcxLabel
      Left = 69
      Top = 57
      Caption = 'UOM'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 101
    end
    object cxLabel3: TcxLabel
      Left = 6
      Top = 82
      Caption = 'UOM Description'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 101
    end
    object cxLabel5: TcxLabel
      Left = 45
      Top = 216
      Caption = 'Task Level'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 3
      AnchorX = 101
    end
    object cxLabel6: TcxLabel
      Left = 43
      Top = 246
      Caption = 'Sort Order'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 101
    end
    object cxLabel7: TcxLabel
      Left = 25
      Top = 275
      Caption = 'Specialty Task'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 5
      AnchorX = 101
    end
    object cxLabel8: TcxLabel
      Left = 64
      Top = 306
      Caption = 'Active'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 6
      AnchorX = 101
    end
    object edtDescription: TcxDBTextEdit
      Left = 107
      Top = 23
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsTask
      Properties.Alignment.Horz = taCenter
      TabOrder = 7
      Width = 300
    end
    object cbUOM: TcxDBLookupComboBox
      Left = 107
      Top = 52
      DataBinding.DataField = 'UOMID'
      DataBinding.DataSource = dsTask
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsUOM
      TabOrder = 8
      Width = 300
    end
    object cbTaskLevelID: TcxDBLookupComboBox
      Left = 107
      Top = 216
      DataBinding.DataField = 'TaskLevelID'
      DataBinding.DataSource = dsTask
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsLevels
      TabOrder = 9
      Width = 300
    end
    object mUOMDescription: TcxDBMemo
      Left = 107
      Top = 81
      DataBinding.DataField = 'UOMDescription'
      DataBinding.DataSource = dsTask
      TabOrder = 10
      Height = 129
      Width = 300
    end
    object edtSotOrder: TcxDBCurrencyEdit
      Left = 107
      Top = 245
      DataBinding.DataField = 'SortOrder'
      DataBinding.DataSource = dsTask
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      TabOrder = 11
      Width = 90
    end
    object cbSpecialty: TcxDBImageComboBox
      Left = 107
      Top = 274
      DataBinding.DataField = 'Specialty'
      DataBinding.DataSource = dsTask
      Properties.Alignment.Horz = taCenter
      Properties.Items = <
        item
          Description = 'No'
          Value = False
        end
        item
          Description = 'Yes'
          ImageIndex = 0
          Value = True
        end>
      TabOrder = 12
      Width = 90
    end
    object cxDBImageComboBox1: TcxDBImageComboBox
      Left = 107
      Top = 303
      DataBinding.DataField = 'Active'
      DataBinding.DataSource = dsTask
      Properties.Alignment.Horz = taCenter
      Properties.Items = <
        item
          Description = 'No'
          Value = False
        end
        item
          Description = 'Yes'
          ImageIndex = 0
          Value = True
        end>
      TabOrder = 13
      Width = 90
    end
    object cgRooms: TcxCheckGroup
      Left = 432
      Top = 21
      Caption = 'Specialty Rooms'
      Properties.Columns = 2
      Properties.Items = <>
      Properties.OnEditValueChanged = cgRoomsPropertiesEditValueChanged
      TabOrder = 14
      Height = 100
      Width = 497
    end
    object pnlTimes: TJvCaptionPanel
      Left = 432
      Top = 127
      Width = 497
      Height = 202
      AutoDrag = False
      Buttons = []
      Caption = 'Task Times'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 15
      object grdTimes: TcxGrid
        Left = 1
        Top = 24
        Width = 489
        Height = 171
        Align = alClient
        TabOrder = 0
        ExplicitHeight = 186
        object tvTimes: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnEditing = tvTimesEditing
          DataController.DataSource = dsTaskTimes
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.KeyFieldNames = 'ID'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvTimesDescription
            end>
          DataController.Summary.SummaryGroups = <>
          NewItemRow.InfoText = 'Click here to add a new Task Time'
          NewItemRow.Visible = True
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
          OnCustomDrawColumnHeader = tvTimesCustomDrawColumnHeader
          object tvTimesID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvTimesTaskID: TcxGridDBColumn
            Caption = 'Task ID'
            DataBinding.FieldName = 'TaskID'
            DataBinding.IsNullValueType = True
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvTimesDescription: TcxGridDBColumn
            Caption = 'Task Time'
            DataBinding.FieldName = 'Description'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 198
          end
          object tvTimesTimePerTask: TcxGridDBColumn
            Caption = 'Time Per Unit (mins)'
            DataBinding.FieldName = 'TimePerTask'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0'
            HeaderAlignmentHorz = taCenter
            Width = 70
          end
          object tvTimesActive: TcxGridDBColumn
            DataBinding.FieldName = 'Active'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxImageComboBoxProperties'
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
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvTimesLoggedBy: TcxGridDBColumn
            Caption = 'Logged By'
            DataBinding.FieldName = 'LoggedBy'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvTimesLoggedDate: TcxGridDBColumn
            Caption = 'Logged Date'
            DataBinding.FieldName = 'LoggedDate'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 70
          end
        end
        object lvTimes: TcxGridLevel
          Caption = 'Type'
          GridView = tvTimes
        end
      end
    end
  end
  object ActionList1: TActionList
    Images = dmInstallTaskTracking.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 128
    Top = 8
    object acSave: TAction
      Caption = 'Save Changes'
      Hint = 'Save Changes'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel Changes'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
  end
  object datTask: TFDQuery
    AfterOpen = datTaskAfterOpen
    AfterPost = datTaskAfterPost
    OnNewRecord = datTaskNewRecord
    Connection = dmInstallTaskTracking.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM InstallTasks T'
      'WHERE ID = :TaskID'
      '')
    Left = 128
    Top = 144
    ParamData = <
      item
        Name = 'TASKID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object dsTask: TDataSource
    DataSet = datTask
    OnStateChange = dsTaskStateChange
    Left = 160
    Top = 144
  end
  object qryUOM: TFDQuery
    Connection = dmInstallTaskTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM InstallUOM'
      'ORDER BY Description')
    Left = 224
    Top = 8
  end
  object qryLevels: TFDQuery
    Connection = dmInstallTaskTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM InstallTaskLevels'
      'ORDER BY Description')
    Left = 336
    Top = 136
  end
  object dsUOM: TDataSource
    DataSet = qryUOM
    Left = 256
    Top = 8
  end
  object dsLevels: TDataSource
    DataSet = qryLevels
    Left = 368
    Top = 136
  end
  object datSetup: TFDQuery
    Connection = dmInstallTaskTracking.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM InstallRoomTaskSetup'
      'WHERE RoomTypeID = :RoomTypeID')
    Left = 504
    Top = 143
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
    Left = 536
    Top = 143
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
    Left = 568
    Top = 143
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
    Left = 704
    Top = 95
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
    Left = 736
    Top = 95
  end
  object datTaskTimes: TFDQuery
    OnNewRecord = datTaskTimesNewRecord
    Connection = dmInstallTaskTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT *'
      'FROM InstallTaskTimes'
      'WHERE TaskID = :TaskID')
    Left = 552
    Top = 289
    ParamData = <
      item
        Name = 'TASKID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsTaskTimes: TDataSource
    DataSet = datTaskTimes
    Left = 584
    Top = 289
  end
end
