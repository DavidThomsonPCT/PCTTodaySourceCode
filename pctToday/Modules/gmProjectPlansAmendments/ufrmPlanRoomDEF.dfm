object frmPlanRoomDEF: TfrmPlanRoomDEF
  Left = 0
  Top = 0
  Caption = 'Plan Rooms DEF'
  ClientHeight = 496
  ClientWidth = 1007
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
    Top = 97
    Width = 1007
    Height = 399
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Room'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object Label1: TLabel
      Left = 35
      Top = 26
      Width = 42
      Height = 15
      Alignment = taRightJustify
      Caption = 'Room #'
    end
    object Label2: TLabel
      Left = 336
      Top = 26
      Width = 59
      Height = 15
      Alignment = taRightJustify
      Caption = 'Room Type'
    end
    object Label3: TLabel
      Left = 5
      Top = 84
      Width = 73
      Height = 15
      Alignment = taRightJustify
      Caption = 'Location Type'
    end
    object Label4: TLabel
      Left = 10
      Top = 55
      Width = 67
      Height = 15
      Alignment = taRightJustify
      Caption = 'Room Name'
    end
    object Label5: TLabel
      Left = 46
      Top = 113
      Width = 31
      Height = 15
      Alignment = taRightJustify
      Caption = 'Notes'
    end
    object Label6: TLabel
      Left = 655
      Top = 26
      Width = 33
      Height = 15
      Alignment = taRightJustify
      Caption = 'Image'
    end
    object Label7: TLabel
      Left = 302
      Top = 55
      Width = 93
      Height = 15
      Alignment = taRightJustify
      Caption = 'Install Room Type'
    end
    object cbRoomTypeID: TcxDBLookupComboBox
      Left = 401
      Top = 23
      DataBinding.DataField = 'RoomTypeID'
      DataBinding.DataSource = dsRoom
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsRoomTypes
      Properties.OnChange = cbRoomTypeIDPropertiesChange
      TabOrder = 3
      Width = 175
    end
    object mNotes: TcxDBMemo
      Left = 83
      Top = 110
      DataBinding.DataField = 'Notes'
      DataBinding.DataSource = dsRoom
      TabOrder = 4
      Height = 155
      Width = 478
    end
    object iImage: TcxDBImage
      Left = 655
      Top = 47
      Hint = 'Double click to Add / Edit'
      DataBinding.DataField = 'Image'
      DataBinding.DataSource = dsRoom
      ShowHint = True
      TabOrder = 11
      OnDblClick = iImageDblClick
      Height = 330
      Width = 338
    end
    object cbRoomCategoryID: TcxDBLookupComboBox
      Left = 84
      Top = 81
      DataBinding.DataField = 'RoomLocationID'
      DataBinding.DataSource = dsRoom
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsRoomLocations
      TabOrder = 2
      Width = 175
    end
    object cxLabel4: TcxLabel
      Left = 49
      Top = 279
      Caption = 'Base'
      Properties.Alignment.Horz = taCenter
      TabOrder = 12
      AnchorX = 63
    end
    object edtBase: TcxDBCurrencyEdit
      Left = 26
      Top = 300
      DataBinding.DataField = 'Base'
      DataBinding.DataSource = dsRoom
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 1
      Properties.DisplayFormat = ',0.0'
      TabOrder = 5
      Width = 75
    end
    object cxLabel5: TcxLabel
      Left = 141
      Top = 279
      Caption = 'Upper'
      Properties.Alignment.Horz = taCenter
      TabOrder = 13
      AnchorX = 159
    end
    object edtUpper: TcxDBCurrencyEdit
      Left = 122
      Top = 300
      DataBinding.DataField = 'Upper'
      DataBinding.DataSource = dsRoom
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 1
      Properties.DisplayFormat = ',0.0'
      TabOrder = 6
      Width = 75
    end
    object cxLabel6: TcxLabel
      Left = 237
      Top = 279
      Caption = 'Full Ht'
      Properties.Alignment.Horz = taCenter
      TabOrder = 14
      AnchorX = 257
    end
    object edtFullHeight: TcxDBCurrencyEdit
      Left = 219
      Top = 300
      DataBinding.DataField = 'FullHeight'
      DataBinding.DataSource = dsRoom
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 1
      Properties.DisplayFormat = ',0.0'
      TabOrder = 7
      Width = 75
    end
    object cxLabel7: TcxLabel
      Left = 335
      Top = 279
      Caption = 'Island'
      Properties.Alignment.Horz = taCenter
      TabOrder = 15
      AnchorX = 353
    end
    object edtIsland: TcxDBCurrencyEdit
      Left = 315
      Top = 300
      DataBinding.DataField = 'Island'
      DataBinding.DataSource = dsRoom
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 1
      Properties.DisplayFormat = ',0.0'
      TabOrder = 8
      Width = 75
    end
    object cxLabel8: TcxLabel
      Left = 432
      Top = 279
      Caption = 'Penin'
      Properties.Alignment.Horz = taCenter
      TabOrder = 16
      AnchorX = 449
    end
    object edtPeninsula: TcxDBCurrencyEdit
      Left = 412
      Top = 300
      DataBinding.DataField = 'Peninsula'
      DataBinding.DataSource = dsRoom
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 1
      Properties.DisplayFormat = ',0.0'
      TabOrder = 9
      Width = 75
    end
    object cxLabel9: TcxLabel
      Left = 532
      Top = 279
      Caption = 'Misc'
      Properties.Alignment.Horz = taCenter
      TabOrder = 17
      AnchorX = 547
    end
    object edtMisc: TcxDBCurrencyEdit
      Left = 509
      Top = 300
      DataBinding.DataField = 'Misc'
      DataBinding.DataSource = dsRoom
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 1
      Properties.DisplayFormat = ',0.0'
      TabOrder = 10
      Width = 75
    end
    object cbProjectRoomID: TcxDBLookupComboBox
      Left = 83
      Top = 52
      DataBinding.DataField = 'ProjectRoomID'
      DataBinding.DataSource = dsRoom
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsProjectRooms
      TabOrder = 1
      Width = 176
    end
    object edtRoomNumber: TcxDBCurrencyEdit
      Left = 83
      Top = 23
      DataBinding.DataField = 'RoomNumber'
      DataBinding.DataSource = dsRoom
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      TabOrder = 0
      Width = 71
    end
    object edtInstallType: TcxTextEdit
      Left = 401
      Top = 52
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 18
      Text = 'edtInstallType'
      Width = 175
    end
    object edtRoomName: TcxDBTextEdit
      Left = 160
      Top = 23
      DataBinding.DataField = 'RoomName'
      DataBinding.DataSource = dsRoom
      Properties.Alignment.Horz = taCenter
      TabOrder = 19
      Visible = False
      Width = 99
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1007
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 179
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmProjectPlansAmendments.ButtonImageList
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
      object btnAdd: TToolButton
        Left = 94
        Top = 0
        Action = acAddRoom
      end
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1007
    Height = 56
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Plan / Addendum Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object edtPlan: TcxDBTextEdit
      Left = 51
      Top = 23
      DataBinding.DataField = 'Plan'
      DataBinding.DataSource = dsPlanInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 94
    end
    object cxLabel1: TcxLabel
      Left = 18
      Top = 24
      Caption = 'Plan'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 45
    end
    object cxLabel2: TcxLabel
      Left = 175
      Top = 24
      Caption = 'Plan Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 237
    end
    object edtPlanName: TcxDBTextEdit
      Left = 243
      Top = 23
      DataBinding.DataField = 'PlanName'
      DataBinding.DataSource = dsPlanInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 158
    end
    object cxLabel3: TcxLabel
      Left = 429
      Top = 24
      Caption = 'Addendum'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 493
    end
    object edtAddendum: TcxDBTextEdit
      Left = 499
      Top = 23
      DataBinding.DataField = 'Addendum'
      DataBinding.DataSource = dsPlanInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 118
    end
  end
  object datRoom: TFDQuery
    BeforePost = datRoomBeforePost
    AfterPost = datRoomAfterPost
    OnNewRecord = datRoomNewRecord
    Connection = dmProjectPlansAmendments.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM PlanRooms'
      'WHERE ID = :RoomID')
    Left = 152
    Top = 216
    ParamData = <
      item
        Name = 'ROOMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsRoom: TDataSource
    DataSet = datRoom
    Left = 200
    Top = 216
  end
  object qryRoomTypes: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM CompanyOptions.dbo.RoomTypes'
      'ORDER BY Description')
    Left = 320
    Top = 216
  end
  object dsRoomTypes: TDataSource
    DataSet = qryRoomTypes
    Left = 372
    Top = 216
  end
  object alDB: TActionList
    Images = dmProjectPlansAmendments.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 200
    Top = 20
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
    object acAddRoom: TAction
      Category = 'DBAction'
      Caption = 'Add Room'
      Hint = 'Add a Room to the Plan'
      ImageIndex = 2
      OnExecute = acAddRoomExecute
    end
  end
  object qryRoomLocations: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM PlanRoomLocations'
      'ORDER BY Description')
    Left = 440
    Top = 250
  end
  object dsRoomLocations: TDataSource
    DataSet = qryRoomLocations
    Left = 472
    Top = 250
  end
  object qryPlanInfo: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT'
      #9'PPA.ID'
      #9',PPA.ProjectID'
      #9',PPA.PlanID'
      #9',PPA.Addendum'
      #9',PPA.BaseHouseAmount'
      #9',PPA.Notes'
      #9',PP.[Plan]'
      #9',PP.PlanName'
      #9',PP.SortOrder'
      'FROM ProjectPlansContractAddendum PPA'
      #9'INNER JOIN ProjectPlans PP ON PP.ID = PPA.PlanID'
      'WHERE PPA.ProjectID = :ProjectID'
      #9'AND PPA.PlanID = :PlanID'
      #9'AND PPA.ContractAddendumID = :ContractAddendumID')
    Left = 576
    Top = 81
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PLANID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CONTRACTADDENDUMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsPlanInfo: TDataSource
    DataSet = qryPlanInfo
    Left = 616
    Top = 81
  end
  object qryProjectRooms: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM CompanyOptions.dbo.ProjectRooms'
      'WHERE ProjectID = :ProjectID'
      'ORDER BY Description')
    Left = 320
    Top = 272
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsProjectRooms: TDataSource
    DataSet = qryProjectRooms
    Left = 372
    Top = 272
  end
  object qryInstallRoomTypes: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT IRT.Description'
      'FROM CompanyOptions.dbo.RoomTypes RT'
      
        #9'INNER JOIN mpcs.dbo.InstallRoomTypes IRT ON IRT.ID = RT.Install' +
        'RoomTypeID '
      'WHERE RT.ID = :RoomTypeID')
    Left = 584
    Top = 225
    ParamData = <
      item
        Name = 'ROOMTYPEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsInstallRoomTypes: TDataSource
    DataSet = qryInstallRoomTypes
    Left = 584
    Top = 281
  end
end
