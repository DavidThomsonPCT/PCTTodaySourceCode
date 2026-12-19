object frmTimeTracker: TfrmTimeTracker
  Left = 0
  Top = 0
  Caption = 'Time Tracker'
  ClientHeight = 686
  ClientWidth = 1415
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Menu = MainMenu1
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1415
    Height = 62
    Align = alTop
    Buttons = []
    Caption = 'User Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object cxLabel2: TcxLabel
      Left = 9
      Top = 26
      Caption = 'UserID'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 47
    end
    object cbUserID: TcxLookupComboBox
      Left = 53
      Top = 25
      Properties.Alignment.Horz = taCenter
      Properties.GridMode = True
      Properties.KeyFieldNames = 'UserID'
      Properties.ListColumns = <
        item
          FieldName = 'UserID'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsUsers
      Properties.OnCloseUp = cbUserIDPropertiesCloseUp
      TabOrder = 1
      OnExit = cbUserIDPropertiesCloseUp
      Width = 145
    end
    object edtDate: TcxDateEdit
      Left = 297
      Top = 25
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnEditValueChanged = edtDatePropertiesEditValueChanged
      TabOrder = 2
      Width = 121
    end
    object cxLabel13: TcxLabel
      Left = 263
      Top = 26
      Caption = 'Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 3
      AnchorX = 291
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 103
    Width = 1415
    Height = 583
    Align = alClient
    Buttons = []
    Caption = 'Time Tracking Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdTime: TcxGrid
      Left = 1
      Top = 73
      Width = 1407
      Height = 503
      Align = alClient
      TabOrder = 0
      object tvTime: TcxGridDBTableView
        PopupMenu = pmDelete
        OnEditing = tvTimeEditing
        DataController.DataSource = dsTime
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvTimeTrackingType
          end
          item
            Format = ',0.00'
            Kind = skSum
            Column = tvTimeTimeOnTask
          end>
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmTaskSchedule.styOddRow
        object tvTimeID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvTimeUserID: TcxGridDBColumn
          Caption = 'User ID'
          DataBinding.FieldName = 'UserID'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvTimeJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvTimeProjectID: TcxGridDBColumn
          Caption = 'Project ID'
          DataBinding.FieldName = 'ProjectID'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvTimeTaskID: TcxGridDBColumn
          Caption = 'Task ID'
          DataBinding.FieldName = 'TaskID'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvTimeTrackingType: TcxGridDBColumn
          Caption = 'Tracking Type'
          DataBinding.FieldName = 'TrackingType'
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.Items.Strings = (
            'General'
            'Job'
            'Project')
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvTimeJobNum: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvTimePart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvTimeContractor: TcxGridDBColumn
          DataBinding.FieldName = 'Contractor'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvTimeOwner: TcxGridDBColumn
          DataBinding.FieldName = 'Owner'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvTimeJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvTimeDepartment: TcxGridDBColumn
          Caption = 'Department'
          DataBinding.FieldName = 'DepartmentID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.GridMode = True
          Properties.KeyFieldNames = 'DepartmentID'
          Properties.ListColumns = <
            item
              FieldName = 'Department'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsGridDepartments
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvTimeTask: TcxGridDBColumn
          Caption = 'Task'
          DataBinding.FieldName = 'TaskID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Task'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsGridTasks
          Properties.OnCloseUp = tvTimeTaskPropertiesCloseUp
          Properties.OnInitPopup = tvTimeTaskPropertiesInitPopup
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvTimeTimeOnTask: TcxGridDBColumn
          Caption = 'Time On Task'
          DataBinding.FieldName = 'TimeOnTask'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvTimeLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.AssignedValues.DisplayFormat = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 72
        end
        object tvTimeLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvTimeDateOfTask: TcxGridDBColumn
          Caption = 'Date Of Task'
          DataBinding.FieldName = 'DateOfTask'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvTimeComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 185
        end
      end
      object lvTime: TcxGridLevel
        GridView = tvTime
      end
    end
    object pnlHeader: TPanel
      Left = 1
      Top = 24
      Width = 1407
      Height = 49
      Align = alTop
      TabOrder = 1
      object edtJobNum: TcxCurrencyEdit
        Tag = 5
        Left = 122
        Top = 24
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        TabOrder = 1
        OnEnter = edtJobNumEnter
        OnExit = edtJobNumExit
        OnKeyDown = edtJobNumKeyDown
        Width = 65
      end
      object cbParts: TcxComboBox
        Left = 187
        Top = 24
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.ImmediateDropDownWhenActivated = True
        Properties.PopupAlignment = taCenter
        Properties.OnCloseUp = cbPartsPropertiesCloseUp
        TabOrder = 2
        OnExit = cbPartsPropertiesCloseUp
        Width = 65
      end
      object edtContractor: TcxDBTextEdit
        Left = 252
        Top = 24
        TabStop = False
        DataBinding.DataField = 'Contractor'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 150
      end
      object edtOwner: TcxDBTextEdit
        Left = 402
        Top = 24
        TabStop = False
        DataBinding.DataField = 'Owner'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 8
        Width = 150
      end
      object edtJobName: TcxDBTextEdit
        Left = 552
        Top = 24
        TabStop = False
        DataBinding.DataField = 'Job_Name'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 9
        Width = 150
      end
      object btnSave: TButton
        Left = 1334
        Top = 22
        Width = 51
        Height = 21
        Action = acSaveInput
        Images = dmTimeTracking.ImageList1
        TabOrder = 6
      end
      object cbTrackingType: TcxDBComboBox
        Left = 13
        Top = 24
        DataBinding.DataField = 'TrackingType'
        DataBinding.DataSource = dsInput
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'General'
          'Job'
          'Project')
        Properties.OnChange = cbTrackingTypePropertiesChange
        TabOrder = 0
        Width = 110
      end
      object cbDepartmentID: TcxDBLookupComboBox
        Left = 702
        Top = 24
        DataBinding.DataField = 'DepartmentID'
        DataBinding.DataSource = dsInput
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.GridMode = True
        Properties.KeyFieldNames = 'DepartmentID'
        Properties.ListColumns = <
          item
            FieldName = 'Department'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsDepartments
        TabOrder = 3
        Width = 125
      end
      object cbTaskID: TcxDBLookupComboBox
        Left = 827
        Top = 24
        DataBinding.DataField = 'TaskID'
        DataBinding.DataSource = dsInput
        Properties.Alignment.Horz = taCenter
        Properties.GridMode = True
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Task'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsTasks
        TabOrder = 4
        Width = 150
      end
      object edtTimeOnTask: TcxDBCurrencyEdit
        Left = 977
        Top = 24
        DataBinding.DataField = 'TimeOnTask'
        DataBinding.DataSource = dsInput
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        TabOrder = 5
        Width = 75
      end
      object cxLabel1: TcxLabel
        Left = 13
        Top = 2
        AutoSize = False
        Caption = 'Tracking Type'
        Style.BorderStyle = ebsSingle
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        TabOrder = 10
        Height = 23
        Width = 111
        AnchorX = 69
        AnchorY = 14
      end
      object cxLabel3: TcxLabel
        Left = 122
        Top = 2
        AutoSize = False
        Caption = 'Job #'
        Style.BorderStyle = ebsSingle
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        TabOrder = 11
        Height = 23
        Width = 66
        AnchorX = 155
        AnchorY = 14
      end
      object cxLabel4: TcxLabel
        Left = 186
        Top = 2
        AutoSize = False
        Caption = 'Part'
        Style.BorderStyle = ebsSingle
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        TabOrder = 12
        Height = 23
        Width = 68
        AnchorX = 220
        AnchorY = 14
      end
      object cxLabel5: TcxLabel
        Left = 252
        Top = 2
        AutoSize = False
        Caption = 'Contractor'
        Style.BorderStyle = ebsSingle
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        TabOrder = 13
        Height = 23
        Width = 151
        AnchorX = 328
        AnchorY = 14
      end
      object cxLabel6: TcxLabel
        Left = 401
        Top = 2
        AutoSize = False
        Caption = 'Owner'
        Style.BorderStyle = ebsSingle
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        TabOrder = 14
        Height = 23
        Width = 152
        AnchorX = 477
        AnchorY = 14
      end
      object cxLabel7: TcxLabel
        Left = 551
        Top = 2
        AutoSize = False
        Caption = 'Job Name'
        Style.BorderStyle = ebsSingle
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        TabOrder = 15
        Height = 23
        Width = 152
        AnchorX = 627
        AnchorY = 14
      end
      object cxLabel8: TcxLabel
        Left = 701
        Top = 2
        AutoSize = False
        Caption = 'Department'
        Style.BorderStyle = ebsSingle
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        TabOrder = 16
        Height = 23
        Width = 127
        AnchorX = 765
        AnchorY = 14
      end
      object cxLabel9: TcxLabel
        Left = 826
        Top = 2
        AutoSize = False
        Caption = 'Task'
        Style.BorderStyle = ebsSingle
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        TabOrder = 17
        Height = 23
        Width = 152
        AnchorX = 902
        AnchorY = 14
      end
      object cxLabel10: TcxLabel
        Left = 976
        Top = 2
        AutoSize = False
        Caption = 'Time on Task'
        Style.BorderStyle = ebsSingle
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        TabOrder = 18
        Height = 23
        Width = 76
        AnchorX = 1014
        AnchorY = 14
      end
      object cxLabel11: TcxLabel
        Left = 1050
        Top = 2
        AutoSize = False
        Caption = 'Date of Task'
        Style.BorderStyle = ebsSingle
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        TabOrder = 19
        Height = 23
        Width = 78
        AnchorX = 1089
        AnchorY = 14
      end
      object edtDateOfTask: TcxDBDateEdit
        Left = 1051
        Top = 24
        DataBinding.DataField = 'DateOfTask'
        DataBinding.DataSource = dsInput
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        TabOrder = 20
        Width = 77
      end
      object cxLabel12: TcxLabel
        Left = 1126
        Top = 2
        AutoSize = False
        Caption = 'Comments'
        Style.BorderStyle = ebsSingle
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        TabOrder = 21
        Height = 23
        Width = 189
        AnchorX = 1221
        AnchorY = 14
      end
      object edtComments: TcxDBTextEdit
        Left = 1127
        Top = 24
        DataBinding.DataField = 'Comments'
        DataBinding.DataSource = dsInput
        TabOrder = 22
        Width = 188
      end
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1415
    Height = 41
    Align = alTop
    TabOrder = 2
    OnDblClick = pnlToolBarDblClick
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 139
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmTimeTracking.ImageList1
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnPost: TToolButton
        Left = 8
        Top = 0
        Action = acSave
        ParentShowHint = False
        ShowHint = True
      end
      object btnCancel: TToolButton
        Left = 49
        Top = 0
        Action = acCancel
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton2: TToolButton
        Left = 90
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnAdmin: TToolButton
        Left = 98
        Top = 0
        Caption = 'Admin'
        ImageIndex = 4
        Style = tbsCheck
        OnClick = btnAdminClick
      end
    end
  end
  object qryJobInfo: TFDQuery
    Connection = dmTimeTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Job_Name'
      #9',JD.Owner'
      #9',C.Name AS Contractor '
      'FROM PCJobData JD'
      #9'INNER JOIN Contractor C ON C.ID = JD.ContractorID'
      'WHERE JD.ID = :JobID')
    Left = 288
    Top = 240
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 288
    Top = 272
  end
  object datTime: TFDQuery
    BeforePost = datTimeBeforePost
    OnNewRecord = datTimeNewRecord
    CachedUpdates = True
    Connection = dmTimeTracking.conMPCS
    SQL.Strings = (
      'DECLARE @USERID VARCHAR(50) = :UserID'
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      ''
      'SELECT TT.ID'
      #9',TT.UserID'
      #9',TT.JobID'
      #9',TT.ProjectID'
      #9',TT.TaskID'
      #9',T.Task'
      #9',T.DepartmentID'
      #9',D.Department'
      #9',TT.TimeOnTask'
      #9',TT.DateOfTask'
      #9',TT.LoggedDate'
      #9',TT.LoggedBy'
      #9',TT.TrackingType'
      #9',TT.Comments'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Job_Name'
      #9',JD.Contractor'
      #9',JD.Owner'
      'FROM TimeTracking TT'
      #9'LEFT OUTER JOIN TimeTasks T ON T.ID = TT.taskID'
      #9'LEFT OUTER JOIN TimeDepartments D ON D.ID = T.DepartmentID'
      #9'LEFT OUTER JOIN '
      
        #9#9#9'(SELECT JDI.ID, JDI.JobNum, JDI.Part, JDI.Job_Name, JDI.Owner' +
        ', C.Name AS Contractor '
      #9#9#9' FROM PCJobData JDI '
      #9#9#9#9'INNER JOIN Contractor C ON C.ID = JDI.ContractorID'
      
        #9#9#9') JD ON JD.ID = CASE WHEN TT.JobID = 0 THEN TT.ProjectID ELSE' +
        ' TT.JobID END'
      
        'WHERE TT.UserID = @USERID AND CONVERT(VARCHAR(10),TT.DateOfTask,' +
        '120) BETWEEN CONVERT(VARCHAR(10),@STARTDATE,120) AND CONVERT(VAR' +
        'CHAR(10),@ENDDATE,120)'
      ''
      '')
    Left = 168
    Top = 237
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = ''
      end
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
    object datTimeID: TFDAutoIncField
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object datTimeUserID: TWideStringField
      FieldName = 'UserID'
      Origin = 'UserID'
      Size = 50
    end
    object datTimeJobID: TIntegerField
      FieldName = 'JobID'
      Origin = 'JobID'
    end
    object datTimeProjectID: TIntegerField
      FieldName = 'ProjectID'
      Origin = 'ProjectID'
    end
    object datTimeTaskID: TIntegerField
      FieldName = 'TaskID'
      Origin = 'TaskID'
    end
    object datTimeTask: TWideStringField
      FieldName = 'Task'
      Origin = 'Task'
      Size = 200
    end
    object datTimeDepartmentID: TIntegerField
      FieldName = 'DepartmentID'
      Origin = 'DepartmentID'
    end
    object datTimeDepartment: TWideStringField
      FieldName = 'Department'
      Origin = 'Department'
      Size = 200
    end
    object datTimeTimeOnTask: TFloatField
      FieldName = 'TimeOnTask'
      Origin = 'TimeOnTask'
    end
    object datTimeDateOfTask: TSQLTimeStampField
      FieldName = 'DateOfTask'
      Origin = 'DateOfTask'
    end
    object datTimeLoggedDate: TSQLTimeStampField
      FieldName = 'LoggedDate'
      Origin = 'LoggedDate'
    end
    object datTimeLoggedBy: TWideStringField
      FieldName = 'LoggedBy'
      Origin = 'LoggedBy'
      Size = 50
    end
    object datTimeTrackingType: TStringField
      FieldName = 'TrackingType'
      Origin = 'TrackingType'
      Size = 7
    end
    object datTimeJobNum: TFloatField
      FieldName = 'JobNum'
      Origin = 'JobNum'
    end
    object datTimePart: TWideStringField
      FieldName = 'Part'
      Origin = 'Part'
      Size = 10
    end
    object datTimeJob_Name: TWideStringField
      FieldName = 'Job_Name'
      Origin = 'Job_Name'
      Size = 125
    end
    object datTimeContractor: TWideStringField
      FieldName = 'Contractor'
      Origin = 'Contractor'
      Size = 50
    end
    object datTimeOwner: TWideStringField
      FieldName = 'Owner'
      Origin = 'Owner'
      Size = 125
    end
    object datTimeComments: TStringField
      FieldName = 'Comments'
      Origin = 'Comments'
      Size = 500
    end
  end
  object dsTime: TDataSource
    DataSet = datTime
    Left = 168
    Top = 285
  end
  object qryDepartments: TFDQuery
    Connection = dmTimeTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID AS DepartmentID, Department'
      'FROM TimeDepartments'
      'ORDER BY Department')
    Left = 760
    Top = 264
  end
  object dsDepartments: TDataSource
    DataSet = qryDepartments
    Left = 760
    Top = 320
  end
  object qryTasks: TFDQuery
    MasterSource = dsDepartments
    MasterFields = 'DepartmentID'
    Connection = dmTimeTracking.conMPCS
    FetchOptions.AssignedValues = [evCache]
    FetchOptions.Cache = [fiBlobs, fiMeta]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM TimeTasks '
      'WHERE DepartmentID = :DepartmentID'
      ' AND Status= '#39'Active'#39
      ' AND TimeTrackingClosedDate IS NULL ')
    Left = 792
    Top = 265
    ParamData = <
      item
        Name = 'DEPARTMENTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object dsTasks: TDataSource
    DataSet = qryTasks
    Left = 800
    Top = 321
  end
  object qryUsers: TFDQuery
    Connection = dmTimeTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'EL.PCTUserID As UserID'
      #9',EmployeeID'
      #9',EL.FullName'
      'FROM DesEngDeptEmployees E'
      #9'INNER JOIN HR.dbo.vEmployeeList EL ON EL.ID = E.EmployeeID'
      'WHERE E.DepartmentID = 11'
      'ORDER BY EL.PCTUserID')
    Left = 64
    Top = 233
  end
  object dsUsers: TDataSource
    DataSet = qryUsers
    Left = 64
    Top = 289
  end
  object ActionList1: TActionList
    Images = dmTimeTracking.ImageList1
    OnUpdate = ActionList1Update
    Left = 468
    Top = 3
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
    object acDateRange: TAction
      Caption = 'Enter Date Range'
      Hint = 'Enter Date Range'
      ImageIndex = 3
    end
    object acSaveInput: TAction
      Caption = 'Add'
      Hint = 'Add'
      OnExecute = acSaveInputExecute
    end
  end
  object qryGetJobID: TFDQuery
    Connection = dmTimeTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID '
      'FROM PCJobData '
      'WHERE JobNum = :JobNum')
    Left = 528
    Top = 273
    ParamData = <
      item
        Name = 'JOBNUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryGetParts: TFDQuery
    Connection = dmTimeTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT Part '
      'FROM PCJobData '
      'WHERE JobNum = :JobNum'
      'ORDER BY Part')
    Left = 560
    Top = 273
    ParamData = <
      item
        Name = 'JOBNUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = 48766
      end>
  end
  object qryJobsFound: TFDQuery
    Connection = dmTimeTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(ID) AS Matches '
      'FROM PCJobData '
      'WHERE JobNum = :JobNum'
      '')
    Left = 592
    Top = 273
    ParamData = <
      item
        Name = 'JOBNUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = 48766
      end>
  end
  object qryGetJobPartID: TFDQuery
    Connection = dmTimeTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID '
      'FROM PCJobData '
      'WHERE JobNum = :JobNum AND Part = :Part')
    Left = 624
    Top = 273
    ParamData = <
      item
        Name = 'JOBNUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = 48766
      end
      item
        Name = 'PART'
        DataType = ftString
        ParamType = ptInput
        Value = 'A'
      end>
  end
  object memInput: TdxMemData
    Indexes = <>
    SortOptions = []
    BeforePost = memInputBeforePost
    OnNewRecord = memInputNewRecord
    Left = 344
    Top = 357
    object memInputTrackingType: TStringField
      FieldName = 'TrackingType'
      Size = 50
    end
    object memInputJobID: TIntegerField
      FieldName = 'JobID'
    end
    object memInputDepartmentID: TIntegerField
      FieldName = 'DepartmentID'
    end
    object memInputTaskID: TIntegerField
      FieldName = 'TaskID'
    end
    object memInputTimeOnTask: TFloatField
      FieldName = 'TimeOnTask'
    end
    object memInputDateOfTask: TDateTimeField
      FieldName = 'DateOfTask'
    end
    object memInputComments: TStringField
      FieldName = 'Comments'
      Size = 500
    end
  end
  object dsInput: TDataSource
    DataSet = memInput
    Left = 344
    Top = 389
  end
  object cmdTrackTime: TFDCommand
    Connection = dmTimeTracking.conMPCS
    CommandText.Strings = (
      'DECLARE @ID INT = :ID'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @PROJECTID INT = :ProjectID'
      'DECLARE @TASKID INT = :TaskID'
      'DECLARE @TIMEONTASK FLOAT = :TimeOnTask'
      'DECLARE @DATEOFTASK DATETIME = :DateOfTask'
      'DECLARE @LOGGEDDATE DATETIME = :LoggedDate'
      'DECLARE @LOGGEDBY VARCHAR(50) = :LoggedBy'
      'DECLARE @COMMENTS VARCHAR(500) = :Comments'
      ''
      ';WITH enteredData AS ('
      #9'SELECT @ID AS ID'
      #9#9',@USERID AS UserID'
      #9#9',@JOBID AS JobID'
      #9#9',@PROJECTID AS ProjectID'
      #9#9',@TASKID AS TaskID'
      #9#9',@TIMEONTASK AS TimeOnTask'
      #9#9',@DATEOFTASK AS DateOfTask'
      #9#9',@COMMENTS AS Comments'
      #9#9',@LOGGEDDATE AS LoggedDate'
      #9#9',@LOGGEDBY AS LoggedBy'
      #9')'
      ''
      ' MERGE TimeTracking su'
      ' USING enteredData sa'
      #9'ON su.ID = sa.ID'
      ' WHEN MATCHED '
      #9'THEN'
      #9#9'UPDATE'
      #9#9'SET su.UserID = sa.UserID'
      #9#9#9',su.JobID = sa.JobID'
      #9#9#9',su.ProjectID  = sa.ProjectID'
      #9#9#9',su.TaskID = sa.TaskID'
      #9#9#9',su.TimeOnTask = sa.TimeOnTask'
      #9#9#9',su.DateOfTask = sa.DateOfTask'
      #9#9#9',su.Comments = sa.Comments'
      #9#9#9',su.LoggedDate = sa.LoggedDate'
      #9#9#9',su.LoggedBy = sa.LoggedBy'
      ''
      ' WHEN NOT MATCHED BY TARGET THEN'
      
        #9'INSERT (   UserID,    JobID,    ProjectID,    TaskID,    TimeOn' +
        'Task,   DateOfTask,     LoggedDate,    LoggedBy,    Comments)'
      
        #9'VALUES (sa.UserID, sa.JobID, sa.ProjectID, sa.TaskID, sa.TimeOn' +
        'Task, sa.DateOfTask, sa.LoggedDate, sa.LoggedBy, sa.Comments);'
      '')
    ParamData = <
      item
        Name = 'ID'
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
      end
      item
        Name = 'TASKID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TIMEONTASK'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATEOFTASK'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'LOGGEDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'LOGGEDBY'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'COMMENTS'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 120
    Top = 333
  end
  object pmDelete: TPopupMenu
    Left = 416
    Top = 239
    object DeleteRecord1: TMenuItem
      Caption = 'Cancel Record'
      OnClick = DeleteRecord1Click
    end
  end
  object delTrackTime: TFDCommand
    Connection = dmTimeTracking.conMPCS
    CommandText.Strings = (
      
        'UPDATE TimeTracking SET TimeOntask = 0, Comments = '#39'Cancelled Re' +
        'cord.'#39' '
      'WHERE ID = :ID')
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 120
    Top = 383
  end
  object qryGridDepartments: TFDQuery
    Connection = dmTimeTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID AS DepartmentID, Department'
      'FROM TimeDepartments'
      'ORDER BY Department')
    Left = 888
    Top = 240
  end
  object dsGridDepartments: TDataSource
    DataSet = qryGridDepartments
    Left = 888
    Top = 296
  end
  object qryGridTasks: TFDQuery
    Connection = dmTimeTracking.conMPCS
    FetchOptions.AssignedValues = [evCache]
    FetchOptions.Cache = [fiBlobs, fiMeta]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM TimeTasks '
      '')
    Left = 984
    Top = 241
  end
  object dsGridTasks: TDataSource
    DataSet = qryGridTasks
    Left = 984
    Top = 297
  end
  object qryFilteredTasks: TFDQuery
    MasterSource = dsGridDepartments
    MasterFields = 'DepartmentID'
    Connection = dmTimeTracking.conMPCS
    FetchOptions.AssignedValues = [evCache]
    FetchOptions.Cache = [fiBlobs, fiMeta]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM TimeTasks '
      'WHERE DepartmentID = :DepartmentID')
    Left = 792
    Top = 473
    ParamData = <
      item
        Name = 'DEPARTMENTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object dsFilteredTasks: TDataSource
    DataSet = qryFilteredTasks
    Left = 792
    Top = 529
  end
  object qryIsAdmin: TFDQuery
    Connection = dmTaskSchedule.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT UserID, ISNULL(AllowTimeTracking ,0) AS AllowTimeTracking'
      'FROM gasBinder.dbo.Users '
      'WHERE AllowTimeTracking  = 1 '
      #9'AND Status = '#39'enabled'#39
      #9'AND UserID = :UserID')
    Left = 240
    Top = 376
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = 'DavidT'
      end>
  end
  object MainMenu1: TMainMenu
    Left = 544
    Top = 503
    object Tools1: TMenuItem
      Caption = 'Tools'
      object Tasks1: TMenuItem
        Caption = 'Tasks'
        OnClick = Tasks1Click
      end
    end
  end
end
