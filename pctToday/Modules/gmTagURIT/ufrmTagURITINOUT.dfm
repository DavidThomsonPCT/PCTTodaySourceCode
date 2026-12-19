object frmTagURITINOUT: TfrmTagURITINOUT
  Left = 2104
  Top = 53
  Caption = 'tagURIT IN/OUT'
  ClientHeight = 495
  ClientWidth = 725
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
  object Splitter1: TSplitter
    Left = 0
    Top = 41
    Width = 725
    Height = 3
    Cursor = crVSplit
    Align = alTop
    ExplicitTop = 225
    ExplicitWidth = 214
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 725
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
      Images = dmTagURIT.ButtonImageList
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
    object btnKill: TButton
      Left = 398
      Top = 7
      Width = 75
      Height = 25
      Caption = 'Kill Project'
      TabOrder = 1
      OnClick = btnKillClick
    end
  end
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 44
    Width = 725
    Height = 451
    Align = alClient
    TabOrder = 1
    Properties.ActivePage = cxTabSheet1
    Properties.CustomButtons.Buttons = <>
    ClientRectBottom = 451
    ClientRectRight = 725
    ClientRectTop = 24
    object cxTabSheet1: TcxTabSheet
      Caption = 'Info'
      ImageIndex = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object pnlTagURIT: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 725
        Height = 427
        Align = alClient
        Buttons = []
        Caption = 'tagURIT Info'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 0
        object Label1: TLabel
          Left = 17
          Top = 35
          Width = 64
          Height = 13
          Caption = 'Project Name'
        end
        object Label2: TLabel
          Left = 44
          Top = 89
          Width = 37
          Height = 13
          Caption = 'Change'
        end
        object Label3: TLabel
          Left = 71
          Top = 170
          Width = 10
          Height = 13
          Caption = 'IT'
        end
        object Label4: TLabel
          Left = 50
          Top = 116
          Width = 31
          Height = 13
          Caption = 'Status'
        end
        object Label5: TLabel
          Left = 303
          Top = 35
          Width = 50
          Height = 13
          Caption = 'Comments'
        end
        object Label6: TLabel
          Left = 47
          Top = 143
          Width = 34
          Height = 13
          Caption = 'Priority'
        end
        object Label8: TLabel
          Left = 24
          Top = 62
          Width = 57
          Height = 13
          Caption = 'Department'
        end
        object Label9: TLabel
          Left = 17
          Top = 197
          Width = 64
          Height = 13
          Caption = 'App Changes'
        end
        object cbIT: TcxDBLookupComboBox
          Left = 87
          Top = 167
          DataBinding.DataField = 'IT'
          DataBinding.DataSource = dsTagURIT
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'UserID'
          Properties.ListColumns = <
            item
              FieldName = 'UserID'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsUsers
          TabOrder = 5
          Width = 200
        end
        object cbStatusID: TcxDBLookupComboBox
          Left = 87
          Top = 113
          DataBinding.DataField = 'StatusID'
          DataBinding.DataSource = dsTagURIT
          Properties.Alignment.Horz = taCenter
          Properties.DropDownHeight = 160
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsStatus
          Properties.OnCloseUp = cbStatusIDPropertiesCloseUp
          Properties.OnInitPopup = cbStatusIDPropertiesInitPopup
          TabOrder = 3
          OnExit = cbStatusIDPropertiesCloseUp
          Width = 200
        end
        object cbChangeID: TcxDBLookupComboBox
          Left = 87
          Top = 86
          DataBinding.DataField = 'ChangeID'
          DataBinding.DataSource = dsTagURIT
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsChange
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          Width = 200
        end
        object reNotes: TcxDBRichEdit
          Left = 359
          Top = 32
          Hint = 'Double Click to Launch fancy Editor'
          DataBinding.DataField = 'Notes'
          DataBinding.DataSource = dsTagURIT
          ParentShowHint = False
          Properties.AllowObjects = True
          Properties.ScrollBars = ssBoth
          ShowHint = True
          TabOrder = 6
          OnDblClick = reNotesDblClick
          Height = 129
          Width = 346
        end
        object cbPriorityID: TcxDBLookupComboBox
          Left = 87
          Top = 140
          DataBinding.DataField = 'PriorityID'
          DataBinding.DataSource = dsTagURIT
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsPriority
          Properties.OnCloseUp = cbStatusIDPropertiesCloseUp
          TabOrder = 4
          OnExit = cbStatusIDPropertiesCloseUp
          Width = 200
        end
        object cbAppID: TcxDBLookupComboBox
          Left = 87
          Top = 32
          DataBinding.DataField = 'AppID'
          DataBinding.DataSource = dsTagURIT
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsEditList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'AppName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsAppName
          Properties.OnNewLookupDisplayText = cbAppIDPropertiesNewLookupDisplayText
          TabOrder = 0
          Width = 200
        end
        object cbDepartment: TcxDBLookupComboBox
          Left = 87
          Top = 59
          DataBinding.DataField = 'DepartmentID'
          DataBinding.DataSource = dsTagURIT
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsEditList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Department'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsDepartment
          Properties.OnNewLookupDisplayText = cbDepartmentPropertiesNewLookupDisplayText
          TabOrder = 1
          Width = 200
        end
        object mAppLines: TcxMemo
          Left = 87
          Top = 194
          Lines.Strings = (
            '')
          Properties.ScrollBars = ssHorizontal
          Properties.OnChange = mAppLinesPropertiesChange
          TabOrder = 7
          Height = 204
          Width = 618
        end
      end
    end
    object cxTabSheet2: TcxTabSheet
      Caption = 'Time'
      ImageIndex = 1
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object pnltagTime: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 725
        Height = 427
        Align = alClient
        Buttons = []
        Caption = 'tagTime'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 0
        object grdTime: TcxGrid
          Left = 1
          Top = 24
          Width = 717
          Height = 396
          Align = alClient
          TabOrder = 0
          object tvTime: TcxGridDBTableView
            OnEditing = tvTimeEditing
            DataController.DataSource = dsTime
            DataController.Filter.Options = [fcoCaseInsensitive]
            DataController.KeyFieldNames = 'ID'
            DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
            DataController.Summary.FooterSummaryItems = <
              item
                Format = ',0'
                Kind = skCount
                Column = tvTimeTaskDate
              end
              item
                Format = ',0.00'
                Kind = skSum
                Column = tvTimeMinutesWorked
              end
              item
                Format = ',0.00 Hrs'
                Kind = skSum
                Column = tvTimeHoursWorked
              end>
            NewItemRow.InfoText = 'Click here to add a new tagTime'
            NewItemRow.Visible = True
            OptionsBehavior.CellHints = True
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsView.CellAutoHeight = True
            OptionsView.Footer = True
            OptionsView.GroupByBox = False
            OptionsView.HeaderAutoHeight = True
            Styles.ContentOdd = dmTagURIT.styOddRow
            object tvTimeID: TcxGridDBColumn
              DataBinding.FieldName = 'ID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvTimetagMainID: TcxGridDBColumn
              Caption = 'tagMain ID'
              DataBinding.FieldName = 'tagMainID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvTimeTaskDate: TcxGridDBColumn
              Caption = 'Task Date'
              DataBinding.FieldName = 'TaskDate'
              PropertiesClassName = 'TcxDateEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              FooterAlignmentHorz = taCenter
              GroupSummaryAlignment = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object tvTimeStartTime: TcxGridDBColumn
              Caption = 'Start Time'
              DataBinding.FieldName = 'StartTime'
              PropertiesClassName = 'TcxDateEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnNow, btnToday]
              Properties.Kind = ckDateTime
              HeaderAlignmentHorz = taCenter
              Width = 140
            end
            object tvTimeEndTime: TcxGridDBColumn
              Caption = 'End Time'
              DataBinding.FieldName = 'EndTime'
              PropertiesClassName = 'TcxDateEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnNow, btnToday]
              Properties.Kind = ckDateTime
              HeaderAlignmentHorz = taCenter
              Width = 140
            end
            object tvTimeMinutesWorked: TcxGridDBColumn
              Caption = 'Minutes Worked'
              DataBinding.FieldName = 'MinutesWorked'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',0'
              FooterAlignmentHorz = taCenter
              GroupSummaryAlignment = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object tvTimeUserID: TcxGridDBColumn
              DataBinding.FieldName = 'UserID'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object tvTimeHoursWorked: TcxGridDBColumn
              Caption = 'Hours Worked'
              DataBinding.FieldName = 'HoursWorked'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 2
              Properties.DisplayFormat = ',0.00 Hrs;(,0.00 Hrs)'
              FooterAlignmentHorz = taCenter
              GroupSummaryAlignment = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object tvTimeStatusID: TcxGridDBColumn
              Caption = 'Status'
              DataBinding.FieldName = 'StatusID'
              PropertiesClassName = 'TcxLookupComboBoxProperties'
              Properties.Alignment.Horz = taCenter
              Properties.KeyFieldNames = 'ID'
              Properties.ListColumns = <
                item
                  FieldName = 'Description'
                end>
              Properties.ListOptions.GridLines = glNone
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = dsStatus
              HeaderAlignmentHorz = taCenter
              Width = 95
            end
          end
          object lvTime: TcxGridLevel
            GridView = tvTime
          end
        end
      end
    end
  end
  object alDB: TActionList
    Images = dmTagURIT.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 136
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
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
  end
  object dsTagURIT: TDataSource
    DataSet = datTagURIT
    Left = 232
    Top = 8
  end
  object datTagURIT: TFDQuery
    AfterOpen = datTagURITAfterOpen
    BeforePost = datTagURITBeforePost
    Connection = dmTagURIT.conITAssetsV2
    SQL.Strings = (
      'SELECT *'
      'FROM tagMain'
      'WHERE ID = :ID')
    Left = 200
    Top = 9
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryChange: TFDQuery
    Connection = dmTagURIT.conITAssetsV2
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM tagChange')
    Left = 216
    Top = 232
  end
  object qryStatus: TFDQuery
    Filter = 'Description <> '#39'Killed'#39
    Connection = dmTagURIT.conITAssetsV2
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM tagStatus'
      'ORDER BY Description')
    Left = 243
    Top = 232
  end
  object dsChange: TDataSource
    DataSet = qryChange
    Left = 216
    Top = 264
  end
  object dsStatus: TDataSource
    DataSet = qryStatus
    Left = 243
    Top = 264
  end
  object qryUsers: TFDQuery
    Connection = dmTagURIT.conITAssetsV2
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT UserID'
      'FROM gasBinder.dbo.Users'
      'WHERE Status = '#39'ENABLED'#39
      'ORDER BY UserID')
    Left = 280
    Top = 233
  end
  object dsUsers: TDataSource
    DataSet = qryUsers
    Left = 280
    Top = 265
  end
  object datKill: TFDQuery
    Connection = dmTagURIT.conITAssetsV2
    SQL.Strings = (
      'SELECT * '
      'FROM tagKilled'
      'WHERE tagID = :ID')
    Left = 376
    Top = 9
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsKill: TDataSource
    DataSet = datKill
    Left = 376
    Top = 57
  end
  object updStatus: TFDCommand
    Connection = dmTagURIT.conITAssetsV2
    CommandText.Strings = (
      'UPDATE tagMain SET StatusID = 7 WHERE ID = :ID')
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 424
    Top = 65
  end
  object qryOwner: TFDQuery
    Connection = dmTagURIT.conITAssetsV2
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT [Owner]'
      'FROM tagStatus'
      'WHERE Description = :Status')
    Left = 456
    Top = 121
    ParamData = <
      item
        Name = 'STATUS'
        DataType = ftString
        ParamType = ptInput
        Value = 'Testing'
      end>
  end
  object dsPriority: TDataSource
    DataSet = qryPriority
    Left = 139
    Top = 200
  end
  object qryPriority: TFDQuery
    Connection = dmTagURIT.conITAssetsV2
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM tagPriority')
    Left = 139
    Top = 168
  end
  object datTime: TFDQuery
    BeforePost = datTimeBeforePost
    OnNewRecord = datTimeNewRecord
    Connection = dmTagURIT.conITAssetsV2
    SQL.Strings = (
      'SELECT *'
      'FROM tagTime'
      'WHERE tagMainID = :tagMainID')
    Left = 560
    Top = 224
    ParamData = <
      item
        Name = 'TAGMAINID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 48
      end>
  end
  object dsTime: TDataSource
    DataSet = datTime
    Left = 608
    Top = 216
  end
  object qryAppName: TFDQuery
    Connection = dmTagURIT.conITAssetsV2
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM tagApp'
      'ORDER BY AppName')
    Left = 488
    Top = 209
  end
  object dsAppName: TDataSource
    DataSet = qryAppName
    Left = 488
    Top = 257
  end
  object insAppName: TFDCommand
    Connection = dmTagURIT.conITAssetsV2
    CommandText.Strings = (
      'DECLARE @APPNAME VARCHAR(150) = :AppName'
      ''
      'DECLARE @FOUND INT'
      
        'SET @FOUND = (SELECT COUNT(*) FROM tagApp WHERE AppName = @APPNA' +
        'ME)'
      ''
      'IF @FOUND = 0'
      'BEGIN'
      #9'INSERT INTO tagApp VALUES (@APPNAME)'
      'END')
    ParamData = <
      item
        Name = 'APPNAME'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 688
    Top = 153
  end
  object qryDepartment: TFDQuery
    Connection = dmTagURIT.conITAssetsV2
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM tagDepartment'
      'ORDER BY Department')
    Left = 104
    Top = 169
  end
  object dsDepartment: TDataSource
    DataSet = qryDepartment
    Left = 112
    Top = 216
  end
  object cmdAddDepartment: TFDCommand
    Connection = dmTagURIT.conITAssetsV2
    CommandText.Strings = (
      'DECLARE @DEPARTMENT VARCHAR(250) = :Department'
      ''
      
        'IF (SELECT COUNT(*) FROM tagDepartment WHERE Department = @DEPAR' +
        'TMENT) = 0'
      'BEGIN'
      #9'INSERT INTO tagDepartment (Department) VALUES (@DEPARTMENT)'
      'END')
    ParamData = <
      item
        Name = 'DEPARTMENT'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 392
    Top = 273
  end
  object qryAppChanges: TFDQuery
    Connection = dmTagURIT.conITAssetsV2
    SQL.Strings = (
      'SELECT tagMainID'
      #9',LineID'
      #9',Changes'
      'FROM tagAppChanges'
      'WHERE tagMainID = :tagMainID')
    Left = 424
    Top = 377
    ParamData = <
      item
        Name = 'TAGMAINID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1196
      end>
  end
  object dsAppChanges: TDataSource
    DataSet = qryAppChanges
    Left = 456
    Top = 377
  end
  object updAppChanges: TFDCommand
    Connection = dmTagURIT.conITAssetsV2
    CommandText.Strings = (
      'DECLARE @TAGMAINID INT = :tagMainID'
      'DECLARE @LINEID INT  = :LineID'
      'DECLARE @CHANGES VARCHAR(2000) = :Line'
      ''
      
        ';WITH inputrecord AS (SELECT @TAGMAINID AS tagMainID, @LINEID AS' +
        ' LineID, @CHANGES AS [Changes])'
      ''
      ' MERGE tagAppChanges su'
      ' USING inputrecord sa'
      #9'ON su.tagMainID = sa.tagMainID AND su.LineID = sa.LineID'
      ' WHEN MATCHED THEN UPDATE SET su.[Changes] = sa.[Changes]'
      ''
      ' WHEN NOT MATCHED BY TARGET THEN'
      #9'INSERT (tagMainID, LineID, [Changes])'
      #9'VALUES (sa.tagMainID, sa.LineID, sa.[Changes]);')
    ParamData = <
      item
        Name = 'TAGMAINID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'LINEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'LINE'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 248
    Top = 385
  end
  object delAppChanges: TFDCommand
    Connection = dmTagURIT.conITAssetsV2
    CommandText.Strings = (
      'DELETE FROM tagAppChanges WHERE tagMainID = :tagMainID ')
    ParamData = <
      item
        Name = 'TAGMAINID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 248
    Top = 340
  end
end
