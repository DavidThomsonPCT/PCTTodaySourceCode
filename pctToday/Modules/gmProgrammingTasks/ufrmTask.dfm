object frmTask: TfrmTask
  Left = 0
  Top = 0
  Caption = 'Task'
  ClientHeight = 726
  ClientWidth = 935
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
  object pnlMain: TPanel
    Left = 0
    Top = 25
    Width = 935
    Height = 701
    Align = alClient
    TabOrder = 0
    ExplicitLeft = 8
    ExplicitTop = 105
    ExplicitWidth = 931
    ExplicitHeight = 696
    DesignSize = (
      935
      701)
    object Label1: TLabel
      Left = 60
      Top = 11
      Width = 38
      Height = 13
      Caption = 'Project:'
    end
    object Label2: TLabel
      Left = 63
      Top = 38
      Width = 35
      Height = 13
      Caption = 'Status:'
    end
    object Label3: TLabel
      Left = 41
      Top = 65
      Width = 57
      Height = 13
      Caption = 'Description:'
      FocusControl = edtDescription
    end
    object Label4: TLabel
      Left = 44
      Top = 145
      Width = 54
      Height = 13
      Caption = 'Start Date:'
      FocusControl = deStart
    end
    object Label5: TLabel
      Left = 248
      Top = 173
      Width = 62
      Height = 13
      Caption = 'Closed Date:'
      FocusControl = deClosed
    end
    object Label6: TLabel
      Left = 28
      Top = 92
      Width = 70
      Height = 13
      Caption = 'Request Date:'
      FocusControl = deRequest
    end
    object Label7: TLabel
      Left = 248
      Top = 92
      Width = 59
      Height = 13
      Caption = 'Request By:'
    end
    object Label8: TLabel
      Left = 25
      Top = 119
      Width = 73
      Height = 13
      Caption = 'Assigned Date:'
      FocusControl = deAssigned
    end
    object Label9: TLabel
      Left = 248
      Top = 119
      Width = 62
      Height = 13
      Caption = 'Assigned To:'
    end
    object Bevel1: TBevel
      Left = 8
      Top = 200
      Width = 921
      Height = 5
    end
    object Label10: TLabel
      Left = 19
      Top = 212
      Width = 79
      Height = 13
      Caption = 'Task Comments:'
    end
    object Label11: TLabel
      Left = 49
      Top = 173
      Width = 49
      Height = 13
      Caption = 'Due Date:'
      FocusControl = deDueDate
    end
    object edtDescription: TcxDBTextEdit
      Left = 104
      Top = 62
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsTask
      TabOrder = 2
      Width = 489
    end
    object deStart: TcxDBDateEdit
      Left = 104
      Top = 143
      DataBinding.DataField = 'StartDateTime'
      DataBinding.DataSource = dsTask
      Properties.DateButtons = [btnClear, btnToday]
      Properties.ShowTime = False
      TabOrder = 7
      Width = 121
    end
    object deClosed: TcxDBDateEdit
      Left = 316
      Top = 170
      DataBinding.DataField = 'ClosedDateTime'
      DataBinding.DataSource = dsTask
      Properties.DateButtons = [btnClear, btnToday]
      Properties.ShowTime = False
      TabOrder = 9
      Width = 121
    end
    object deRequest: TcxDBDateEdit
      Left = 104
      Top = 89
      DataBinding.DataField = 'RequestDate'
      DataBinding.DataSource = dsTask
      Properties.DateButtons = [btnClear, btnToday]
      Properties.ShowTime = False
      TabOrder = 3
      Width = 121
    end
    object deAssigned: TcxDBDateEdit
      Left = 104
      Top = 116
      DataBinding.DataField = 'AssignedDate'
      DataBinding.DataSource = dsTask
      Properties.DateButtons = [btnClear, btnToday]
      Properties.ShowTime = False
      TabOrder = 5
      Width = 121
    end
    object cblProject: TcxDBLookupComboBox
      Left = 104
      Top = 8
      DataBinding.DataField = 'ProjectID'
      DataBinding.DataSource = dsTask
      Properties.KeyFieldNames = 'ProjectID'
      Properties.ListColumns = <
        item
          FieldName = 'Project'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsProject
      TabOrder = 0
      Width = 217
    end
    object cblStatus: TcxDBLookupComboBox
      Left = 104
      Top = 35
      DataBinding.DataField = 'StatusID'
      DataBinding.DataSource = dsTask
      Properties.KeyFieldNames = 'StatusID'
      Properties.ListColumns = <
        item
          FieldName = 'Status'
        end>
      Properties.ListSource = dsStatus
      TabOrder = 1
      Width = 145
    end
    object cblRequestBy: TcxDBLookupComboBox
      Left = 316
      Top = 89
      DataBinding.DataField = 'RequestBy'
      DataBinding.DataSource = dsTask
      Properties.KeyFieldNames = 'UserID'
      Properties.ListColumns = <
        item
          FieldName = 'FullName'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsRequestBy
      TabOrder = 4
      Width = 145
    end
    object cblAssignedTo: TcxDBLookupComboBox
      Left = 316
      Top = 116
      DataBinding.DataField = 'AssignedTo'
      DataBinding.DataSource = dsTask
      Properties.KeyFieldNames = 'UserID'
      Properties.ListColumns = <
        item
          FieldName = 'FullName'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsAssignedTo
      TabOrder = 6
      Width = 145
    end
    object grdComments: TcxGrid
      Left = 8
      Top = 231
      Width = 921
      Height = 457
      TabOrder = 10
      OnEnter = grdCommentsEnter
      object tvComments: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsTaskComments
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add Comment'
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.ColumnAutoWidth = True
        Styles.ContentOdd = dmProgrammingTasks.styOdd
        Styles.Footer = dmProgrammingTasks.styBold
        Styles.Header = dmProgrammingTasks.styBold
        object tvCommentsCommentID: TcxGridDBColumn
          DataBinding.FieldName = 'CommentID'
          DataBinding.IsNullValueType = True
          Visible = False
        end
        object tvCommentsTaskID: TcxGridDBColumn
          DataBinding.FieldName = 'TaskID'
          DataBinding.IsNullValueType = True
          Visible = False
        end
        object tvCommentsComment: TcxGridDBColumn
          DataBinding.FieldName = 'Comment'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxBlobEditProperties'
          Properties.BlobEditKind = bekMemo
          Properties.BlobPaintStyle = bpsText
          Width = 600
        end
        object tvCommentsCommentDate: TcxGridDBColumn
          Caption = 'Comment Date'
          DataBinding.FieldName = 'CommentDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Width = 146
        end
        object tvCommentsCommentBy: TcxGridDBColumn
          Caption = 'Comment By'
          DataBinding.FieldName = 'CommentBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'UserID'
          Properties.ListColumns = <
            item
              FieldName = 'FullName'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsCommentBy
          HeaderAlignmentHorz = taCenter
          Width = 145
        end
      end
      object lvComments: TcxGridLevel
        GridView = tvComments
      end
    end
    object deDueDate: TcxDBDateEdit
      Left = 104
      Top = 170
      DataBinding.DataField = 'DueDate'
      DataBinding.DataSource = dsTask
      Properties.DateButtons = [btnClear, btnToday]
      Properties.ShowTime = False
      TabOrder = 8
      Width = 121
    end
    object Button1: TButton
      Left = 789
      Top = 6
      Width = 120
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Create Outlook Task'
      TabOrder = 11
      OnClick = Button1Click
      ExplicitLeft = 785
    end
  end
  object ActionToolBar1: TActionToolBar
    Left = 0
    Top = 0
    Width = 935
    Height = 25
    ActionManager = ActionManager1
    Caption = 'ActionToolBar1'
    Color = clMenuBar
    ColorMap.DisabledFontColor = 7171437
    ColorMap.HighlightColor = clWhite
    ColorMap.BtnSelectedFont = clBlack
    ColorMap.UnusedColor = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    Spacing = 0
  end
  object datTask: TFDQuery
    OnNewRecord = datTaskNewRecord
    CachedUpdates = True
    Connection = dmProgrammingTasks.conITAssests
    SQL.Strings = (
      
        'SELECT * FROM Task WHERE ProjectID = :ProjectID AND TaskID = :Ta' +
        'skID')
    Left = 320
    Top = 56
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'TASKID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
    object datTaskTaskID: TFDAutoIncField
      FieldName = 'TaskID'
      Origin = 'TaskID'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object datTaskProjectID: TIntegerField
      FieldName = 'ProjectID'
      Origin = 'ProjectID'
      Required = True
    end
    object datTaskStatusID: TIntegerField
      FieldName = 'StatusID'
      Origin = 'StatusID'
      Required = True
    end
    object datTaskDescription: TStringField
      FieldName = 'Description'
      Origin = 'Description'
      Size = 250
    end
    object datTaskStartDateTime: TSQLTimeStampField
      FieldName = 'StartDateTime'
      Origin = 'StartDateTime'
    end
    object datTaskClosedDateTime: TSQLTimeStampField
      FieldName = 'ClosedDateTime'
      Origin = 'ClosedDateTime'
    end
    object datTaskRequestDate: TSQLTimeStampField
      FieldName = 'RequestDate'
      Origin = 'RequestDate'
    end
    object datTaskRequestBy: TStringField
      FieldName = 'RequestBy'
      Origin = 'RequestBy'
      Size = 50
    end
    object datTaskAssignedDate: TSQLTimeStampField
      FieldName = 'AssignedDate'
      Origin = 'AssignedDate'
    end
    object datTaskAssignedTo: TStringField
      FieldName = 'AssignedTo'
      Origin = 'AssignedTo'
      Size = 50
    end
    object datTaskDueDate: TSQLTimeStampField
      FieldName = 'DueDate'
      Origin = 'DueDate'
    end
  end
  object dsTask: TDataSource
    DataSet = datTask
    Left = 368
    Top = 56
  end
  object qryUser: TFDQuery
    Connection = dmProgrammingTasks.conITAssests
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      
        'SELECT UserID, FullName FROM gasBinder.dbo.Users WHERE Status = ' +
        #39'ENABLED'#39' ORDER BY FullName')
    Left = 680
    Top = 35
  end
  object dsUser: TDataSource
    DataSet = qryUser
    Left = 768
    Top = 35
  end
  object qryProject: TFDQuery
    Connection = dmProgrammingTasks.conITAssests
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ProjectID, Description AS Project '
      'FROM Project'
      'ORDER BY Description')
    Left = 680
    Top = 86
  end
  object qryStatus: TFDQuery
    Connection = dmProgrammingTasks.conITAssests
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT StatusID, Description AS Status FROM TaskStatus')
    Left = 680
    Top = 138
  end
  object dsProject: TDataSource
    DataSet = qryProject
    Left = 768
    Top = 86
  end
  object dsStatus: TDataSource
    DataSet = qryStatus
    Left = 768
    Top = 138
  end
  object qryRequestBy: TFDQuery
    Connection = dmProgrammingTasks.conITAssests
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      
        'SELECT UserID, FullName FROM gasBinder.dbo.Users WHERE Status = ' +
        #39'ENABLED'#39' ORDER BY FullName')
    Left = 680
    Top = 189
  end
  object dsRequestBy: TDataSource
    DataSet = qryRequestBy
    Left = 768
    Top = 189
  end
  object qryAssignedTo: TFDQuery
    Connection = dmProgrammingTasks.conITAssests
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      
        'SELECT UserID, FullName FROM gasBinder.dbo.Users WHERE Status = ' +
        #39'ENABLED'#39' AND AllowHelpdesk = 1 ORDER BY FullName')
    Left = 680
    Top = 241
  end
  object dsAssignedTo: TDataSource
    DataSet = qryAssignedTo
    Left = 768
    Top = 241
  end
  object datTaskComments: TFDQuery
    OnNewRecord = datTaskCommentsNewRecord
    CachedUpdates = True
    MasterSource = dsTask
    MasterFields = 'TaskID'
    Connection = dmProgrammingTasks.conITAssests
    SQL.Strings = (
      'SELECT'
      #9' CommentID'
      #9',TaskID'
      #9',Comment'
      #9',CommentDate'
      #9',CommentBy'
      'FROM TaskComments'
      'WHERE TaskID = :TaskID')
    Left = 520
    Top = 385
    ParamData = <
      item
        Name = 'TASKID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsTaskComments: TDataSource
    DataSet = datTaskComments
    Left = 520
    Top = 433
  end
  object qryCommentBy: TFDQuery
    Connection = dmProgrammingTasks.conITAssests
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      
        'SELECT UserID, FullName FROM gasBinder.dbo.Users WHERE Status = ' +
        #39'ENABLED'#39' ORDER BY FullName')
    Left = 680
    Top = 369
  end
  object dsCommentBy: TDataSource
    DataSet = qryCommentBy
    Left = 768
    Top = 369
  end
  object ActionManager1: TActionManager
    ActionBars = <
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 1
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 2
          end
          item
            Caption = '-'
          end
          item
            Action = acNew
            Caption = '&New'
            ImageIndex = 0
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 1
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 1
          end
          item
            Caption = '-'
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 2
          end
          item
            Caption = '-'
          end
          item
            Action = acNew
            Caption = '&New'
            ImageIndex = 0
          end>
      end
      item
        Items = <
          item
            Caption = '-'
          end
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 1
          end
          item
            Caption = '-'
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 2
          end
          item
            Caption = '-'
          end
          item
            Action = acNew
            Caption = '&New'
            ImageIndex = 0
          end>
        ActionBar = ActionToolBar1
      end>
    OnUpdate = ActionManager1Update
    Left = 168
    Top = 432
    StyleName = 'Platform Default'
    object acNew: TAction
      Caption = 'New'
      ImageIndex = 0
      OnExecute = acNewExecute
    end
    object acSave: TAction
      Caption = 'Save'
      ImageIndex = 1
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      ImageIndex = 2
      OnExecute = acCancelExecute
    end
  end
end
