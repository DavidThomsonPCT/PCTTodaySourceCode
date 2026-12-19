object frmTagURITDEF: TfrmTagURITDEF
  Left = 2104
  Top = 53
  BorderIcons = [biSystemMenu]
  Caption = 'tagURIT DEF'
  ClientHeight = 482
  ClientWidth = 780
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
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 780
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
      object btnNew: TToolButton
        Left = 94
        Top = 0
        Action = acNew
      end
    end
  end
  object pnlTagURIT: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 780
    Height = 441
    Align = alClient
    Buttons = []
    Caption = 'tagURIT'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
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
      Left = 311
      Top = 35
      Width = 50
      Height = 13
      Caption = 'Comments'
    end
    object Label6: TLabel
      Left = 50
      Top = 143
      Width = 34
      Height = 13
      Caption = 'Priority'
    end
    object Label7: TLabel
      Left = 12
      Top = 197
      Width = 69
      Height = 13
      Caption = 'Document Link'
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
      Top = 224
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
      TabOrder = 2
      Width = 200
    end
    object reNotes: TcxDBRichEdit
      Left = 367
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
      Height = 156
      Width = 397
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
    object edtDocumentLink: TcxDBHyperLinkEdit
      Left = 87
      Top = 194
      DataBinding.DataField = 'DocumentLink'
      DataBinding.DataSource = dsTagURIT
      Properties.Alignment.Horz = taCenter
      Properties.UsePrefix = upNever
      TabOrder = 7
      Width = 677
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
      Top = 221
      Properties.ScrollBars = ssHorizontal
      Properties.OnChange = mAppLinesPropertiesChange
      TabOrder = 8
      Height = 204
      Width = 677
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
    BeforePost = datTagURITBeforePost
    AfterPost = datTagURITAfterPost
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
    Left = 488
    Top = 160
  end
  object qryStatus: TFDQuery
    Connection = dmTagURIT.conITAssetsV2
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM tagStatus')
    Left = 515
    Top = 160
  end
  object dsChange: TDataSource
    DataSet = qryChange
    Left = 488
    Top = 192
  end
  object dsStatus: TDataSource
    DataSet = qryStatus
    Left = 515
    Top = 192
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
    Left = 552
    Top = 161
  end
  object dsUsers: TDataSource
    DataSet = qryUsers
    Left = 552
    Top = 193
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
    Left = 616
    Top = 169
    ParamData = <
      item
        Name = 'STATUS'
        DataType = ftString
        ParamType = ptInput
        Value = 'Testing'
      end>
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
    Left = 675
    Top = 168
  end
  object dsPriority: TDataSource
    DataSet = qryPriority
    Left = 675
    Top = 200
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
    Left = 496
    Top = 105
  end
  object dsAppName: TDataSource
    DataSet = qryAppName
    Left = 536
    Top = 105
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
    Left = 664
    Top = 113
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
    Top = 137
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
    Left = 312
    Top = 105
  end
  object dsDepartment: TDataSource
    DataSet = qryDepartment
    Left = 320
    Top = 152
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
    Left = 352
    Top = 377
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
    Left = 352
    Top = 332
  end
end
