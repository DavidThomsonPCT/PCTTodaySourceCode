object frmCabinetContractRoomsDEF: TfrmCabinetContractRoomsDEF
  Left = 0
  Top = 0
  Caption = 'Cabinet Contract Rooms DEF'
  ClientHeight = 492
  ClientWidth = 955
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
  object ActionToolBar1: TActionToolBar
    Left = 0
    Top = 0
    Width = 955
    Height = 42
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
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 98
    Width = 955
    Height = 394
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
    TabOrder = 1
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
      Left = 599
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
      Left = 599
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
      Width = 175
    end
  end
  object pnlPlanInfo: TJvCaptionPanel
    Left = 0
    Top = 42
    Width = 955
    Height = 56
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Plan Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object cxLabel1: TcxLabel
      Left = 18
      Top = 24
      Caption = 'Plan'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 45
    end
    object edtPlan: TcxDBTextEdit
      Left = 51
      Top = 24
      DataBinding.DataField = 'Plan'
      DataBinding.DataSource = dsPlanInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 94
    end
    object cxLabel2: TcxLabel
      Left = 255
      Top = 25
      Caption = 'Plan Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 317
    end
    object edtPlanName: TcxDBTextEdit
      Left = 323
      Top = 24
      DataBinding.DataField = 'PlanName'
      DataBinding.DataSource = dsPlanInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 158
    end
    object cxLabel3: TcxLabel
      Left = 562
      Top = 25
      Caption = 'Base House Contract Version'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 717
    end
    object edtContractAddendum: TcxDBTextEdit
      Left = 723
      Top = 24
      DataBinding.DataField = 'Addendum'
      DataBinding.DataSource = dsPlanInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 86
    end
  end
  object ActionManager1: TActionManager
    ActionBars = <
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 0
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 1
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 0
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 1
          end
          item
            Caption = '-'
          end
          item
            Action = acNew
            Caption = '&New'
            ImageIndex = 2
          end>
        ActionBar = ActionToolBar1
      end>
    Images = dmCabinetContract.ButtonImageList
    OnUpdate = ActionManager1Update
    Left = 368
    Top = 7
    StyleName = 'Platform Default'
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
      Hint = 'New Room'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
  end
  object datRoom: TFDQuery
    OnNewRecord = datRoomNewRecord
    Connection = dmCabinetContract.conContracts
    SQL.Strings = (
      'SELECT ID'
      #9',PlanID'
      #9',ContractID'
      #9',ContractAddendumID'
      #9',RoomNumber'
      #9',RoomTypeID'
      #9',RoomLocationID'
      #9',ProjectRoomID'
      #9',InstallRoomTypeID'
      #9',Notes'
      #9',Base'
      #9',[Upper]'
      #9',FullHeight'
      #9',Island'
      #9',Peninsula'
      #9',Misc'
      #9',Image'
      'FROM CabinetContracts.dbo.ContractRooms'
      'WHERE ID = :RoomID')
    Left = 120
    Top = 250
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
    Left = 152
    Top = 250
  end
  object qryRoomLocations: TFDQuery
    Connection = dmCabinetContract.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM PlanRoomLocations'
      'ORDER BY Description')
    Left = 784
    Top = 122
  end
  object dsRoomLocations: TDataSource
    DataSet = qryRoomLocations
    Left = 812
    Top = 122
  end
  object qryInstallRoomTypes: TFDQuery
    Connection = dmCabinetContract.conMPCS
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
    Left = 784
    Top = 177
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
    Left = 812
    Top = 177
  end
  object qryRoomTypes: TFDQuery
    Connection = dmCabinetContract.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM CompanyOptions.dbo.RoomTypes'
      'ORDER BY Description')
    Left = 784
    Top = 232
  end
  object dsRoomTypes: TDataSource
    DataSet = qryRoomTypes
    Left = 812
    Top = 232
  end
  object qryProjectRooms: TFDQuery
    Connection = dmCabinetContract.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM CompanyOptions.dbo.ProjectRooms'
      'WHERE ProjectID = :ProjectID'
      'ORDER BY Description')
    Left = 784
    Top = 288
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
    Left = 812
    Top = 288
  end
  object qryPlanInfo: TFDQuery
    Connection = dmCabinetContract.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT'
      #9'PPA.ID'
      #9',PPA.ProjectID'
      #9',PPA.PlanID'
      #9',PA.Addendum'
      #9',PPA.BaseHouseAmount'
      #9',PPA.OCIPAmount'
      #9',PPA.Notes'
      #9',PP.[Plan]'
      #9',PP.PlanName'
      #9',PP.SortOrder'
      #9',SH.ContractAddendum'
      'FROM ProjectPlansContractAddendum PPA'
      
        #9'INNER JOIN ProjectContractAddendum PA ON PA.ProjectID = PPA.Pro' +
        'jectID AND PA.ID = PPA.ContractAddendumID'
      #9'INNER JOIN ProjectPlans PP ON PP.ID = PPA.PlanID'
      
        #9'LEFT OUTER JOIN PCOProjectStakeHolders SH ON SH.ProjectID = PPA' +
        '.ProjectID AND SH.ContractAddendumID = PPA.ContractAddendumID'
      'WHERE PPA.ProjectID = :ProjectID'
      #9'AND PPA.PlanID = :PlanID'
      #9'AND PPA.ContractAddendumID = :ContractAddendumID'
      ' ')
    Left = 344
    Top = 265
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
    Left = 376
    Top = 265
  end
end
