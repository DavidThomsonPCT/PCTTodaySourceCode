object frmTimeTasksDEF: TfrmTimeTasksDEF
  Left = 0
  Top = 0
  Caption = 'Time Tasks DEF'
  ClientHeight = 349
  ClientWidth = 605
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
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 605
    Height = 308
    Align = alClient
    Buttons = []
    Caption = 'Time Task'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object Label2: TLabel
      Left = 35
      Top = 85
      Width = 60
      Height = 15
      Caption = 'Description'
    end
    object Label3: TLabel
      Left = 32
      Top = 27
      Width = 63
      Height = 15
      Caption = 'Department'
    end
    object Label5: TLabel
      Left = 47
      Top = 56
      Width = 48
      Height = 15
      Caption = 'Category'
    end
    object Label6: TLabel
      Left = 63
      Top = 114
      Width = 32
      Height = 15
      Caption = 'Status'
    end
    object Label7: TLabel
      Left = 331
      Top = 27
      Width = 56
      Height = 15
      Caption = 'Logged By'
    end
    object Label8: TLabel
      Left = 320
      Top = 56
      Width = 67
      Height = 15
      Caption = 'Logged Date'
    end
    object Label9: TLabel
      Left = 36
      Top = 208
      Width = 59
      Height = 15
      Caption = 'Comments'
    end
    object Label1: TLabel
      Left = 61
      Top = 150
      Width = 181
      Height = 15
      Caption = 'Process Improvement Closed Date'
    end
    object Label4: TLabel
      Left = 104
      Top = 179
      Width = 138
      Height = 15
      Caption = 'Time tracking Closed Date'
    end
    object Label10: TLabel
      Left = 387
      Top = 150
      Width = 13
      Height = 15
      Caption = 'By'
    end
    object Label11: TLabel
      Left = 387
      Top = 179
      Width = 13
      Height = 15
      Caption = 'By'
    end
    object cbDepartmentID: TcxDBLookupComboBox
      Left = 101
      Top = 24
      DataBinding.DataField = 'DepartmentID'
      DataBinding.DataSource = dsTasks
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Department'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsDepartments
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 145
    end
    object cbTaskCategoryID: TcxDBLookupComboBox
      Left = 101
      Top = 53
      DataBinding.DataField = 'TaskCategoryID'
      DataBinding.DataSource = dsTasks
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsCategories
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 145
    end
    object cbStatus: TcxDBComboBox
      Left = 101
      Top = 111
      DataBinding.DataField = 'Status'
      DataBinding.DataSource = dsTasks
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Active'
        'Inactive')
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 145
    end
    object edtDescription: TcxDBTextEdit
      Left = 101
      Top = 82
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsTasks
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 400
    end
    object edtLoggedBy: TcxDBTextEdit
      Left = 393
      Top = 24
      DataBinding.DataField = 'LoggedBy'
      DataBinding.DataSource = dsTasks
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 108
    end
    object edtLoggedDate: TcxDBDateEdit
      Left = 393
      Top = 53
      DataBinding.DataField = 'LoggedDate'
      DataBinding.DataSource = dsTasks
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 108
    end
    object mComments: TcxDBMemo
      Left = 101
      Top = 205
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dsTasks
      Properties.ScrollBars = ssBoth
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Height = 89
      Width = 400
    end
    object edtProcessImprovementClosedDate: TcxDBDateEdit
      Left = 248
      Top = 147
      DataBinding.DataField = 'ProcessImprovementClosedDate'
      DataBinding.DataSource = dsTasks
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnChange = edtProcessImprovementClosedDatePropertiesChange
      TabOrder = 7
      Width = 121
    end
    object edtTimeTrackingClosedDate: TcxDBDateEdit
      Left = 248
      Top = 176
      DataBinding.DataField = 'TimeTrackingClosedDate'
      DataBinding.DataSource = dsTasks
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnChange = edtTimeTrackingClosedDatePropertiesChange
      TabOrder = 8
      Width = 121
    end
    object edtProcessImprovementClosedBy: TcxDBTextEdit
      Left = 406
      Top = 147
      DataBinding.DataField = 'ProcessImprovementClosedBy'
      DataBinding.DataSource = dsTasks
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 95
    end
    object edtTimeTrackingClosedBy: TcxDBTextEdit
      Left = 406
      Top = 176
      DataBinding.DataField = 'TimeTrackingClosedBy'
      DataBinding.DataSource = dsTasks
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 95
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 605
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 216
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmTaskSchedule.ButtonImageList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object ToolButton2: TToolButton
        Left = 39
        Top = 0
        Action = acCancel
      end
      object ToolButton3: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object ToolButton4: TToolButton
        Left = 86
        Top = 0
        Action = acNew
      end
      object ToolButton5: TToolButton
        Left = 125
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object btnAdmin: TToolButton
        Left = 133
        Top = 0
        Caption = 'btnAdmin'
        ImageIndex = 11
        Style = tbsCheck
        OnClick = btnAdminClick
      end
    end
  end
  object datTasks: TFDQuery
    AfterOpen = datTasksAfterOpen
    OnNewRecord = datTasksNewRecord
    Connection = dmTaskSchedule.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM TimeTasks'
      'WHERE ID = :TaskID')
    Left = 264
    Top = 112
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
    Left = 296
    Top = 112
  end
  object qryDepartments: TFDQuery
    Connection = dmTaskSchedule.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM TimeDepartments')
    Left = 264
    Top = 2
  end
  object dsDepartments: TDataSource
    DataSet = qryDepartments
    Left = 296
    Top = 2
  end
  object qryCategories: TFDQuery
    Connection = dmTaskSchedule.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM TimeTaskCategories'
      'ORDER BY Description')
    Left = 264
    Top = 34
  end
  object dsCategories: TDataSource
    DataSet = qryCategories
    Left = 296
    Top = 34
  end
  object ActionList1: TActionList
    Images = dmTaskSchedule.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 424
    Top = 138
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
    object acNew: TAction
      Caption = 'New'
      Hint = 'New Task'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
  end
  object qryAllowTimeTasks: TFDQuery
    Connection = dmTaskSchedule.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT UserID, ISNULL(AllowTimeTasks,0) AS AllowTimeTasks'
      'FROM gasBinder.dbo.Users'
      'WHERE UserID = :UserID')
    Left = 528
    Top = 145
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
end
