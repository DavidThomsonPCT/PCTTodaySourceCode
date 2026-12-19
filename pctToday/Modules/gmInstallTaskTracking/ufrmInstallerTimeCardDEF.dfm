object frmInstallerTimeCardDEF: TfrmInstallerTimeCardDEF
  Left = 0
  Top = 0
  Caption = 'Installer Time Card DEF'
  ClientHeight = 344
  ClientWidth = 650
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
    Width = 650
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
      object btnAssign: TToolButton
        Left = 94
        Top = 0
        Action = acNew
      end
    end
  end
  object pnlMain: TPanel
    Left = 0
    Top = 41
    Width = 650
    Height = 303
    Align = alClient
    TabOrder = 1
    object GroupBox1: TGroupBox
      Left = 7
      Top = 8
      Width = 633
      Height = 105
      TabOrder = 0
      object cbsubmittingUser: TcxDBLookupComboBox
        Left = 128
        Top = 14
        DataBinding.DataField = 'SubmittedBy'
        DataBinding.DataSource = dsTimeCards
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'FullName'
        Properties.ListColumns = <
          item
            FieldName = 'FullName'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsSupervisors
        Properties.OnInitPopup = cbsubmittingUserPropertiesInitPopup
        TabOrder = 0
        OnExit = cbsubmittingUserExit
        Width = 145
      end
      object cbBadgeNumber: TcxDBLookupComboBox
        Left = 128
        Top = 57
        DataBinding.DataField = 'EmployeeBadgeNumber'
        DataBinding.DataSource = dsTimeCards
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsEditList
        Properties.KeyFieldNames = 'BadgeNumber'
        Properties.ListColumns = <
          item
            FieldName = 'FullName'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsInstallers
        TabOrder = 1
        Width = 145
      end
      object edtDateStartTime: TcxDBDateEdit
        Left = 458
        Top = 14
        DataBinding.DataField = 'DateWorked'
        DataBinding.DataSource = dsTimeCards
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        TabOrder = 2
        Width = 81
      end
      object cxLabel1: TcxLabel
        Left = 28
        Top = 15
        Caption = 'Supervisor Name'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 3
        AnchorX = 122
      end
      object cxLabel2: TcxLabel
        Left = 42
        Top = 58
        Caption = 'Installer Name'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 4
        AnchorX = 122
      end
      object cxLabel3: TcxLabel
        Left = 380
        Top = 15
        Caption = 'Date Worked'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 5
        AnchorX = 452
      end
      object lblJobNum: TcxLabel
        Left = 420
        Top = 44
        Caption = 'Job #'
        TabOrder = 6
      end
      object edtJobNum: TcxDBTextEdit
        Left = 458
        Top = 43
        DataBinding.DataField = 'JobNum'
        DataBinding.DataSource = dsTimeCards
        TabOrder = 7
        Width = 81
      end
    end
    object GroupBox2: TGroupBox
      Left = 7
      Top = 119
      Width = 633
      Height = 138
      TabOrder = 1
      object edtInstallHours: TcxDBCurrencyEdit
        Left = 128
        Top = 14
        DataBinding.DataField = 'InstallHours'
        DataBinding.DataSource = dsTimeCards
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        TabOrder = 0
        Width = 121
      end
      object edtInstallFixHours: TcxDBCurrencyEdit
        Left = 128
        Top = 43
        DataBinding.DataField = 'InstallFixHours'
        DataBinding.DataSource = dsTimeCards
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        TabOrder = 1
        Width = 121
      end
      object edtWorkorderHours: TcxDBCurrencyEdit
        Left = 128
        Top = 72
        DataBinding.DataField = 'WorkOrderhours'
        DataBinding.DataSource = dsTimeCards
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        TabOrder = 2
        Width = 121
      end
      object edtDeliveryHours: TcxDBCurrencyEdit
        Left = 128
        Top = 101
        DataBinding.DataField = 'DeliveryHours'
        DataBinding.DataSource = dsTimeCards
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        TabOrder = 3
        Width = 121
      end
      object edtTouchUpDetailHours: TcxDBCurrencyEdit
        Left = 421
        Top = 14
        DataBinding.DataField = 'TouchUpDetailHours'
        DataBinding.DataSource = dsTimeCards
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        TabOrder = 4
        Width = 121
      end
      object edtFieldMeasureHours: TcxDBCurrencyEdit
        Left = 421
        Top = 43
        DataBinding.DataField = 'FieldMeasureHours'
        DataBinding.DataSource = dsTimeCards
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        TabOrder = 5
        Width = 121
      end
      object edtTileFloorHours: TcxDBCurrencyEdit
        Left = 421
        Top = 72
        DataBinding.DataField = 'TileFloorHours'
        DataBinding.DataSource = dsTimeCards
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        TabOrder = 6
        Width = 121
      end
      object edtSolidSurfaceHours: TcxDBCurrencyEdit
        Left = 421
        Top = 101
        DataBinding.DataField = 'SolidSurfaceHours'
        DataBinding.DataSource = dsTimeCards
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        TabOrder = 7
        Width = 121
      end
      object cxLabel4: TcxLabel
        Left = 8
        Top = 15
        Caption = 'Cabinet Install Hours'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 8
        AnchorX = 122
      end
      object cxLabel5: TcxLabel
        Left = 34
        Top = 44
        Caption = 'Fix Install Hours'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 9
        AnchorX = 122
      end
      object cxLabel6: TcxLabel
        Left = 22
        Top = 73
        Caption = 'Work Order Hours'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 10
        AnchorX = 122
      end
      object cxLabel7: TcxLabel
        Left = 43
        Top = 102
        Caption = 'Delivery hours'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 11
        AnchorX = 122
      end
      object cxLabel8: TcxLabel
        Left = 289
        Top = 15
        Caption = 'Touch-Up/Detail Hours'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 12
        AnchorX = 415
      end
      object cxLabel9: TcxLabel
        Left = 305
        Top = 44
        Caption = 'Field Measure hours'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 13
        AnchorX = 415
      end
      object cxLabel10: TcxLabel
        Left = 324
        Top = 73
        Caption = 'Tile Install Hours'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 14
        AnchorX = 415
      end
      object cxLabel11: TcxLabel
        Left = 274
        Top = 102
        Caption = 'Solid Surface Install Hours'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 15
        AnchorX = 415
      end
    end
    object cxLabel12: TcxLabel
      Left = 312
      Top = 270
      Caption = 'Prevailing Job Wage'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 422
    end
    object cbPrevailingWageJob: TcxDBImageComboBox
      Left = 428
      Top = 269
      DataBinding.DataField = 'PrevailingWageJob'
      DataBinding.DataSource = dsTimeCards
      Properties.Alignment.Horz = taCenter
      Properties.Items = <
        item
          Description = 'Yes'
          ImageIndex = 0
          Value = 'Yes'
        end
        item
          Description = 'No'
          Value = 'No'
        end
        item
        end>
      TabOrder = 3
      Width = 121
    end
    object cxLabel13: TcxLabel
      Left = 50
      Top = 270
      Caption = 'Delivery hours'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 129
    end
    object edtTotalHours: TcxDBCurrencyEdit
      Left = 135
      Top = 269
      DataBinding.DataField = 'TotalHours'
      DataBinding.DataSource = dsTimeCards
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = ',0.00;(,0.00)'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 121
    end
  end
  object alDB: TActionList
    Images = dmInstallTaskTracking.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 224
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
      Caption = 'Assign Installer'
      Hint = 'Assign Employee as an Installer'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
  end
  object datTimeCards: TFDQuery
    BeforePost = datTimeCardsBeforePost
    OnCalcFields = datTimeCardsCalcFields
    Connection = dmInstallTaskTracking.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM TimeCards'
      'WHERE ID = :HeaderID')
    Left = 304
    Top = 72
    ParamData = <
      item
        Name = 'HEADERID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object datTimeCardsID: TFDAutoIncField
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object datTimeCardsSubmittedBy: TStringField
      FieldName = 'SubmittedBy'
      Origin = 'SubmittedBy'
      Size = 50
    end
    object datTimeCardsSubmittedByID: TIntegerField
      FieldName = 'SubmittedByID'
      Origin = 'SubmittedByID'
    end
    object datTimeCardsEmployee: TStringField
      FieldName = 'Employee'
      Origin = 'Employee'
      Size = 50
    end
    object datTimeCardsEmployeeID: TIntegerField
      FieldName = 'EmployeeID'
      Origin = 'EmployeeID'
    end
    object datTimeCardsDateWorked: TSQLTimeStampField
      FieldName = 'DateWorked'
      Origin = 'DateWorked'
    end
    object datTimeCardsJobNum: TStringField
      FieldName = 'JobNum'
      Origin = 'JobNum'
      Size = 50
    end
    object datTimeCardsJobHours: TStringField
      FieldName = 'JobHours'
      Origin = 'JobHours'
      Size = 100
    end
    object datTimeCardsInstallHours: TBCDField
      FieldName = 'InstallHours'
      Origin = 'InstallHours'
      Precision = 7
      Size = 2
    end
    object datTimeCardsInstallFixHours: TBCDField
      FieldName = 'InstallFixHours'
      Origin = 'InstallFixHours'
      Precision = 7
      Size = 2
    end
    object datTimeCardsWorkOrderhours: TBCDField
      FieldName = 'WorkOrderhours'
      Origin = 'WorkOrderhours'
      Precision = 7
      Size = 2
    end
    object datTimeCardsDeliveryHours: TBCDField
      FieldName = 'DeliveryHours'
      Origin = 'DeliveryHours'
      Precision = 7
      Size = 2
    end
    object datTimeCardsTouchUpDetailHours: TBCDField
      FieldName = 'TouchUpDetailHours'
      Origin = 'TouchUpDetailHours'
      Precision = 7
      Size = 2
    end
    object datTimeCardsFieldMeasureHours: TBCDField
      FieldName = 'FieldMeasureHours'
      Origin = 'FieldMeasureHours'
      Precision = 7
      Size = 2
    end
    object datTimeCardsTileFloorHours: TBCDField
      FieldName = 'TileFloorHours'
      Origin = 'TileFloorHours'
      Precision = 7
      Size = 2
    end
    object datTimeCardsSolidSurfaceHours: TBCDField
      FieldName = 'SolidSurfaceHours'
      Origin = 'SolidSurfaceHours'
      Precision = 7
      Size = 2
    end
    object datTimeCardsComments: TStringField
      FieldName = 'Comments'
      Origin = 'Comments'
      Size = 250
    end
    object datTimeCardsPrevailingWageJob: TStringField
      FieldName = 'PrevailingWageJob'
      Origin = 'PrevailingWageJob'
      Size = 10
    end
    object datTimeCardsSubmittedBadgeNumber: TIntegerField
      FieldName = 'SubmittedBadgeNumber'
      Origin = 'SubmittedBadgeNumber'
    end
    object datTimeCardsEmployeeBadgeNumber: TIntegerField
      FieldName = 'EmployeeBadgeNumber'
      Origin = 'EmployeeBadgeNumber'
    end
    object datTimeCardsTotalHours: TFloatField
      FieldKind = fkCalculated
      FieldName = 'TotalHours'
      Calculated = True
    end
  end
  object dsTimeCards: TDataSource
    DataSet = datTimeCards
    Left = 304
    Top = 120
  end
  object qrySupervisors: TFDQuery
    Filter = 'InstallSupervisor = true'
    Connection = dmInstallTaskTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'I.BadgeNumber'
      #9',E.FullName'
      ' '#9',ISNULL(InstallSupervisor,0) AS InstallSupervisor'
      'FROM _dmJobHoursInstallers I'
      
        #9'INNER JOIN HR.dbo.vEmployeeList E ON E.BadgeNumber = I.BadgeNum' +
        'ber'
      ' ORDER BY E.FullName'
      '')
    Left = 56
    Top = 201
  end
  object dsSupervisors: TDataSource
    DataSet = qrySupervisors
    Left = 56
    Top = 233
  end
  object qryInstallers: TFDQuery
    Connection = dmInstallTaskTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'I.BadgeNumber'
      #9',E.FullName'
      ' '#9',ISNULL(InstallSupervisor,0) AS InstallSupervisor'
      'FROM _dmJobHoursInstallers I'
      
        #9'INNER JOIN HR.dbo.vEmployeeList E ON E.BadgeNumber = I.BadgeNum' +
        'ber'
      '  ORDER BY E.FullName'
      '')
    Left = 88
    Top = 201
  end
  object dsInstallers: TDataSource
    DataSet = qryInstallers
    Left = 88
    Top = 233
  end
  object qryJobsFound: TFDQuery
    Connection = dmInstallTaskTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(ID) AS Matches '
      'FROM PCJobData '
      'WHERE JobNum = :JobNum'
      '')
    Left = 160
    Top = 217
    ParamData = <
      item
        Name = 'JOBNUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = 48766
      end>
  end
  object qryGetJobID: TFDQuery
    Connection = dmInstallTaskTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID '
      'FROM PCJobData '
      'WHERE JobNum = :JobNum')
    Left = 192
    Top = 217
    ParamData = <
      item
        Name = 'JOBNUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryGetParts: TFDQuery
    Connection = dmInstallTaskTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT Part '
      'FROM PCJobData '
      'WHERE JobNum = :JobNum AND Part IN ('#39#39','#39'A'#39')'
      'ORDER BY Part')
    Left = 224
    Top = 217
    ParamData = <
      item
        Name = 'JOBNUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = 48766
      end>
  end
  object qryGetJobPartID: TFDQuery
    Connection = dmInstallTaskTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID '
      'FROM PCJobData '
      'WHERE JobNum = :JobNum AND Part = :Part')
    Left = 256
    Top = 217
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
end
