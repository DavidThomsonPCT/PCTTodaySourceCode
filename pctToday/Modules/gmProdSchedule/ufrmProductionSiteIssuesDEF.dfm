object frmProductionSiteIssuesDEF: TfrmProductionSiteIssuesDEF
  Left = 0
  Top = 0
  Caption = 'Production Site Concerns DEF'
  ClientHeight = 663
  ClientWidth = 1263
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
    Width = 1263
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 133
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmProductionSiteIssues.imgList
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
        ImageIndex = 16
      end
    end
  end
  object pnlSiteIssues: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1263
    Height = 622
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Site Concerns'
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
      1257
      616)
    object Label3: TLabel
      Left = 68
      Top = 26
      Width = 42
      Height = 15
      Alignment = taRightJustify
      Caption = 'Room #'
    end
    object Label4: TLabel
      Left = 377
      Top = 84
      Width = 72
      Height = 15
      Alignment = taRightJustify
      Caption = 'Concern Type'
    end
    object Label5: TLabel
      Left = 19
      Top = 135
      Width = 60
      Height = 15
      Alignment = taRightJustify
      Caption = 'Description'
      FocusControl = edtRoomName
    end
    object Label6: TLabel
      Left = 640
      Top = 135
      Width = 44
      Height = 15
      Alignment = taRightJustify
      Caption = 'Solution'
    end
    object Label7: TLabel
      Left = 1064
      Top = 26
      Width = 56
      Height = 15
      Alignment = taRightJustify
      Caption = 'Logged By'
      FocusControl = edtLoggedBy
    end
    object Label8: TLabel
      Left = 1053
      Top = 55
      Width = 67
      Height = 15
      Alignment = taRightJustify
      Caption = 'Logged Date'
      FocusControl = edtLoggedDate
    end
    object Label9: TLabel
      Left = 43
      Top = 55
      Width = 67
      Height = 15
      Alignment = taRightJustify
      Caption = 'Room Name'
    end
    object Bevel1: TBevel
      Left = 1
      Top = 120
      Width = 1243
      Height = 6
      Anchors = [akTop, akRight]
    end
    object Label1: TLabel
      Left = 14
      Top = 84
      Width = 96
      Height = 15
      Alignment = taRightJustify
      Caption = 'Concern Category'
    end
    object edtRoomName: TcxDBTextEdit
      Left = 116
      Top = 52
      DataBinding.DataField = 'RoomName'
      DataBinding.DataSource = dsSiteConcerns
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 245
    end
    object edtLoggedBy: TcxDBTextEdit
      Left = 1126
      Top = 23
      DataBinding.DataField = 'LoggedBy'
      DataBinding.DataSource = dsSiteConcerns
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 99
    end
    object edtLoggedDate: TcxDBDateEdit
      Left = 1126
      Top = 52
      DataBinding.DataField = 'LoggedDate'
      DataBinding.DataSource = dsSiteConcerns
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 99
    end
    object cbPlanRoomID: TcxDBLookupComboBox
      Left = 116
      Top = 23
      DataBinding.DataField = 'PlanRoomID'
      DataBinding.DataSource = dsSiteConcerns
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'RoomNumber'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsRoomNumbers
      TabOrder = 3
      Width = 117
    end
    object cbIssueTypeID: TcxDBLookupComboBox
      Left = 455
      Top = 81
      DataBinding.DataField = 'IssueTypeID'
      DataBinding.DataSource = dsSiteConcerns
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.GridMode = True
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsTypes
      TabOrder = 5
      Width = 245
    end
    object mDescription: TcxDBMemo
      Left = 19
      Top = 156
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsSiteConcerns
      Properties.ScrollBars = ssVertical
      TabOrder = 6
      Height = 445
      Width = 600
    end
    object mSolution: TcxDBMemo
      Left = 640
      Top = 156
      DataBinding.DataField = 'Solution'
      DataBinding.DataSource = dsSiteConcerns
      Properties.ScrollBars = ssVertical
      TabOrder = 7
      Height = 445
      Width = 600
    end
    object cbCategoryID: TcxDBLookupComboBox
      Left = 116
      Top = 81
      DataBinding.DataField = 'CategoryID'
      DataBinding.DataSource = dsSiteConcerns
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.GridMode = True
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsCategories
      TabOrder = 4
      Width = 245
    end
  end
  object alDB: TActionList
    Images = dmProductionSiteIssues.imgList
    OnUpdate = alDBUpdate
    Left = 328
    Top = 2
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 11
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'acNew'
      Hint = 'New Site Issue'
      ImageIndex = 35
      OnExecute = acNewExecute
    end
  end
  object dsRoomsList: TDataSource
    DataSet = qryRoomsList
    Left = 528
    Top = 88
  end
  object dsSiteConcerns: TDataSource
    DataSet = datSiteConcerns
    Left = 688
    Top = 105
  end
  object dsTypes: TDataSource
    DataSet = qryTypes
    Left = 336
    Top = 345
  end
  object dsRoomNumbers: TDataSource
    DataSet = qryRoomNumbers
    Left = 424
    Top = 64
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 472
    Top = 302
  end
  object qryRoomNumbers: TFDQuery
    Connection = dmProductionSiteIssues.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID'
      #9',ContractAddendumID'
      #9',PlanID'
      #9',RoomNumber'
      #9',RoomName'
      'FROM PlanRooms'
      'WHERE ContractAddendumID = :AddendumID'
      #9'AND PlanID = :PlanID'
      #9)
    Left = 392
    Top = 64
    ParamData = <
      item
        Name = 'ADDENDUMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PLANID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryTypes: TFDQuery
    MasterSource = dsCategories
    MasterFields = 'ID'
    Connection = dmProductionSiteIssues.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM SiteIssueTypes'
      'WHERE CategoryID = :ID'
      'ORDER BY Description')
    Left = 288
    Top = 345
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryRoomsList: TFDQuery
    Connection = dmProductionSiteIssues.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT P.ID'
      #9',P.ContractAddendumID'
      #9',P.PlanID'
      #9',P.RoomNumber'
      #9',R.Description AS RoomName'
      'FROM PlanRooms P'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.ProjectRooms R ON R.ID = P.P' +
        'rojectRoomID'
      'WHERE P.ContractAddendumID = :AddendumID'
      #9'AND P.PlanID = :PlanID'
      #9)
    Left = 496
    Top = 89
    ParamData = <
      item
        Name = 'ADDENDUMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PLANID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datSiteConcerns: TFDQuery
    BeforePost = datSiteConcernsBeforePost
    OnNewRecord = datSiteConcernsNewRecord
    Connection = dmProductionSiteIssues.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ProductionSiteIssues'
      'WHERE ID = :ID')
    Left = 656
    Top = 105
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object datSiteConcernsID: TFDAutoIncField
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object datSiteConcernsJobID: TIntegerField
      FieldName = 'JobID'
      Origin = 'JobID'
    end
    object datSiteConcernsPlanRoomID: TIntegerField
      FieldName = 'PlanRoomID'
      Origin = 'PlanRoomID'
    end
    object datSiteConcernsIssueTypeID: TIntegerField
      FieldName = 'IssueTypeID'
      Origin = 'IssueTypeID'
    end
    object datSiteConcernsDescription: TStringField
      FieldName = 'Description'
      Origin = 'Description'
      Size = 1000
    end
    object datSiteConcernsSolution: TStringField
      FieldName = 'Solution'
      Origin = 'Solution'
      Size = 1000
    end
    object datSiteConcernsLoggedBy: TStringField
      FieldName = 'LoggedBy'
      Origin = 'LoggedBy'
      Size = 50
    end
    object datSiteConcernsLoggedDate: TSQLTimeStampField
      FieldName = 'LoggedDate'
      Origin = 'LoggedDate'
    end
    object datSiteConcernsRoomName: TStringField
      FieldKind = fkLookup
      FieldName = 'RoomName'
      LookupDataSet = qryRoomsList
      LookupKeyFields = 'ID'
      LookupResultField = 'RoomName'
      KeyFields = 'PlanRoomID'
      Lookup = True
    end
    object datSiteConcernsCategoryID: TIntegerField
      FieldName = 'CategoryID'
      Origin = 'CategoryID'
    end
  end
  object qryJobInfo: TFDQuery
    Connection = dmProductionSiteIssues.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',C.Name AS Contractor'
      #9',PP.ProjectName'
      #9',JD.Job_Name'
      #9',JD.Elevation'
      #9',JD.Final_Field_Measure'
      #9',JD.FinalMeasureReviewed'
      #9',JD.Site_Issues_Sent'
      #9',JD.Committed_Delivery_Date'
      #9',SH.ContractAddendumID'
      #9',PD.PlanID'
      #9',PD.ArchitecturalLayout'
      'FROM dbo.PCJobData JD'
      #9'INNER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      
        #9'LEFT OUTER JOIN PCOProjectStakeHolders SH ON SH.ProjectID = JD.' +
        'ProjectID AND SH.PCOID = PD.PCOID'
      'WHERE JD.ID = :JobID')
    Left = 472
    Top = 249
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryCategories: TFDQuery
    Connection = dmProductionSiteIssues.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM SiteIssueCategories'
      'ORDER BY Description')
    Left = 288
    Top = 289
  end
  object dsCategories: TDataSource
    DataSet = qryCategories
    Left = 336
    Top = 289
  end
end
