object frmEnterRoomTaskQuantities: TfrmEnterRoomTaskQuantities
  Left = 0
  Top = 0
  Caption = 'Enter Room Task Quantities'
  ClientHeight = 768
  ClientWidth = 1804
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1804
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
    object btnAllTasks: TButton
      Left = 1392
      Top = 10
      Width = 91
      Height = 25
      Caption = 'See All Tasks'
      TabOrder = 1
      OnClick = btnAllTasksClick
    end
    object btnTaskDescriptions: TButton
      Left = 142
      Top = 10
      Width = 115
      Height = 25
      Caption = 'Task Description'
      TabOrder = 2
      OnClick = btnTaskDescriptionsClick
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 186
    Width = 1414
    Height = 582
    Align = alClient
    Buttons = []
    Caption = 'Main Tasks'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdMain: TcxGrid
      Left = 1
      Top = 24
      Width = 1406
      Height = 551
      Align = alClient
      TabOrder = 0
      object tvMain: TcxGridDBTableView
        DataController.DataSource = dsEntry
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'RecId'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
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
        Styles.ContentOdd = dmInstallTaskTracking.styOddRow
      end
      object tvBlank: TcxGridTableView
        OptionsView.GroupByBox = False
      end
      object lvMain: TcxGridLevel
        GridView = tvMain
      end
    end
  end
  object JvCaptionPanel3: TJvCaptionPanel
    Left = 1414
    Top = 186
    Width = 390
    Height = 582
    Align = alRight
    Buttons = []
    Caption = 'Specialty'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdSpecialty: TcxGrid
      Left = 1
      Top = 61
      Width = 382
      Height = 514
      Align = alClient
      TabOrder = 0
      object tvSpecialty: TcxGridDBTableView
        DataController.DataSource = dsSpecialtyTasks
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvSpecialtyTask
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvSpecialtyTaskQty
          end>
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsSelection.InvertSelect = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmInstallTaskTracking.styOddRow
        object tvSpecialtyTaskID: TcxGridDBColumn
          DataBinding.FieldName = 'TaskID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSpecialtyUOMID: TcxGridDBColumn
          DataBinding.FieldName = 'UOMID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSpecialtyRoomNumber: TcxGridDBColumn
          Caption = 'Room #'
          DataBinding.FieldName = 'RoomNumber'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = '0.0'
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
        end
        object tvSpecialtyRoomName: TcxGridDBColumn
          Caption = 'Room Name'
          DataBinding.FieldName = 'RoomName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 1
          SortOrder = soAscending
          Width = 95
        end
        object tvSpecialtySpecialty: TcxGridDBColumn
          DataBinding.FieldName = 'Specialty'
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
        end
        object tvSpecialtyRoomTypeID: TcxGridDBColumn
          Caption = 'Room Type ID'
          DataBinding.FieldName = 'RoomTypeID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSpecialtyRoomType: TcxGridDBColumn
          Caption = 'Room Type'
          DataBinding.FieldName = 'RoomType'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 78
        end
        object tvSpecialtyTask: TcxGridDBColumn
          DataBinding.FieldName = 'Task'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Options.Focusing = False
          SortIndex = 2
          SortOrder = soAscending
          Width = 125
        end
        object tvSpecialtyUOM: TcxGridDBColumn
          DataBinding.FieldName = 'UOM'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSpecialtyTaskQty: TcxGridDBColumn
          DataBinding.FieldName = 'TaskQty'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
      end
      object lvSpecialty: TcxGridLevel
        GridView = tvSpecialty
      end
    end
    object Panel1: TPanel
      Left = 1
      Top = 24
      Width = 382
      Height = 37
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 1
      object btnAddSpecialtyTasks: TButton
        Left = 16
        Top = 4
        Width = 145
        Height = 25
        Caption = 'Add Specialty Tasks'
        TabOrder = 0
        OnClick = btnAddSpecialtyTasksClick
      end
    end
  end
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1804
    Height = 145
    Align = alTop
    Buttons = []
    Caption = 'Job Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object lblcity: TLabel
      Left = 353
      Top = 84
      Width = 21
      Height = 15
      Alignment = taRightJustify
      Caption = 'City'
    end
    object lblstate: TLabel
      Left = 348
      Top = 113
      Width = 26
      Height = 15
      Alignment = taRightJustify
      Caption = 'State'
    end
    object lblzip: TLabel
      Left = 507
      Top = 113
      Width = 17
      Height = 15
      Alignment = taRightJustify
      Caption = 'Zip'
    end
    object lblcontractor: TLabel
      Left = 21
      Top = 55
      Width = 57
      Height = 15
      Alignment = taRightJustify
      Caption = 'Contractor'
    end
    object Label1: TLabel
      Left = 334
      Top = 26
      Width = 40
      Height = 15
      Alignment = taRightJustify
      Caption = 'Street #'
    end
    object Label3: TLabel
      Left = 309
      Top = 55
      Width = 65
      Height = 15
      Alignment = taRightJustify
      Caption = 'Street Name'
    end
    object Label4: TLabel
      Left = 917
      Top = 26
      Width = 93
      Height = 15
      Alignment = taRightJustify
      Caption = 'Install Comments'
    end
    object Label5: TLabel
      Left = 25
      Top = 84
      Width = 53
      Height = 15
      Alignment = taRightJustify
      Caption = 'Job Name'
    end
    object Label6: TLabel
      Left = 2
      Top = 113
      Width = 76
      Height = 15
      Alignment = taRightJustify
      Caption = 'Cab. Sales Rep'
    end
    object Label7: TLabel
      Left = 618
      Top = 26
      Width = 96
      Height = 15
      Alignment = taCenter
      Caption = 'Cab. Delivery Date'
      WordWrap = True
    end
    object Label2: TLabel
      Left = 650
      Top = 114
      Width = 100
      Height = 15
      Alignment = taCenter
      Caption = 'Estimate Complete'
      WordWrap = True
    end
    object Label8: TLabel
      Left = 857
      Top = 113
      Width = 13
      Height = 15
      Alignment = taRightJustify
      Caption = 'By'
    end
    object edtJobLocation: TcxDBTextEdit
      Left = 380
      Top = 81
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 200
    end
    object edState: TcxDBTextEdit
      Left = 380
      Top = 110
      DataBinding.DataField = 'State'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 35
    end
    object edZip: TcxDBTextEdit
      Left = 530
      Top = 110
      DataBinding.DataField = 'Zip'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 50
    end
    object edContractor: TcxDBTextEdit
      Left = 84
      Top = 52
      DataBinding.DataField = 'ContractorName'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 200
    end
    object edtStreetNum: TcxDBTextEdit
      Left = 380
      Top = 23
      DataBinding.DataField = 'Street_Num'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 61
    end
    object edtStreetName: TcxDBTextEdit
      Left = 380
      Top = 52
      DataBinding.DataField = 'Street_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 200
    end
    object mComments: TcxDBMemo
      Left = 1016
      Top = 23
      DataBinding.DataField = 'comments'
      DataBinding.DataSource = dsJobInfo
      Properties.ScrollBars = ssVertical
      TabOrder = 6
      Height = 110
      Width = 340
    end
    object edtJobName: TcxDBTextEdit
      Left = 84
      Top = 81
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 200
    end
    object edtSalesInitial: TcxDBTextEdit
      Left = 84
      Top = 110
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 69
    end
    object cxLabel1: TcxLabel
      Left = 46
      Top = 24
      Caption = 'Job #'
      TabOrder = 9
    end
    object cxLabel2: TcxLabel
      Left = 189
      Top = 24
      Caption = 'Part'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 10
      AnchorX = 214
    end
    object edtJobNum: TcxDBTextEdit
      Left = 84
      Top = 23
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 77
    end
    object edtPart: TcxDBTextEdit
      Left = 220
      Top = 23
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 64
    end
    object edtCommitted_Delivery_Date: TcxDBDateEdit
      Left = 720
      Top = 23
      DataBinding.DataField = 'Committed_Delivery_Date'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      Width = 85
    end
    object edtEstimateCompleteBy: TcxDBTextEdit
      Left = 876
      Top = 110
      DataBinding.DataField = 'EstimateCompleteBy'
      DataBinding.DataSource = dsEstimateComplete
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 14
      Width = 85
    end
    object edtEstimateCompleteDate: TcxDBDateEdit
      Left = 756
      Top = 110
      DataBinding.DataField = 'EstimateCompleteDate'
      DataBinding.DataSource = dsEstimateComplete
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnCloseUp = edtEstimateCompleteDatePropertiesCloseUp
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      OnExit = edtEstimateCompleteDatePropertiesCloseUp
      Width = 85
    end
  end
  object alDB: TActionList
    Images = dmInstallTaskTracking.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 384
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
  end
  object datJobInfo: TFDQuery
    AfterOpen = datJobInfoAfterOpen
    Connection = dmInstallTaskTracking.conMPCS
    UpdateOptions.UpdateTableName = 'mpcs.dbo.PCJobData'
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @JOBNUM INT'
      'DECLARE @ADDONPART VARCHAR(20)'
      ''
      
        'SELECT @JOBNUM = JobNum, @ADDONPART = AddOnPart FROM PCJobData W' +
        'HERE ID = @JOBID'
      ''
      'IF LEN(ISNULL(@ADDONPART,'#39#39')) <> 0'
      'BEGIN'
      #9'SELECT '
      #9#9'JD.ID'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',JD.Sales_Initial'
      #9#9',JD.Job_Name'
      #9#9',JD.Buyer'
      #9#9',JD.Owner'
      #9#9',JD.ProjectID'
      #9#9',CTL.Street_Num'
      #9#9',CTL.Street_Name'
      #9#9',CTL.SuitePOBox'
      #9#9',JD.Job_Location'
      #9#9',CTL.State'
      #9#9',CTL.Zip'
      #9#9',JD.ContractorID'
      #9#9',JD.pd_Plan'
      #9#9',C.Name AS ContractorName'
      #9#9',JD.JobStatus'
      #9#9',JD.Committed_Delivery_Date'
      #9#9',JD.Customer_Expected_Delivery'
      #9#9',JD.comments'
      
        #9#9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10)' +
        ') ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumP' +
        'art'
      #9'FROM PCJobData JD'
      #9#9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      #9#9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      
        #9'WHERE JD.ID IN (SELECT MIN(CASE WHEN ID = 419438 THEN 419439 EL' +
        'SE ID END) FROM PCJobData WHERE JobNum = @JOBNUM)'
      'END'
      'ELSE'
      'BEGIN'
      #9'SELECT '
      #9#9'JD.ID'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',JD.Sales_Initial'
      #9#9',JD.Job_Name'
      #9#9',JD.Buyer'
      #9#9',JD.Owner'
      #9#9',JD.ProjectID'
      #9#9',CTL.Street_Num'
      #9#9',CTL.Street_Name'
      #9#9',CTL.SuitePOBox'
      #9#9',JD.Job_Location'
      #9#9',CTL.State'
      #9#9',CTL.Zip'
      #9#9',JD.ContractorID'
      #9#9',JD.pd_Plan'
      #9#9',C.Name AS ContractorName'
      #9#9',JD.JobStatus'
      #9#9',JD.Committed_Delivery_Date'
      #9#9',JD.Customer_Expected_Delivery'
      #9#9',JD.comments'
      
        #9#9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10)' +
        ') ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumP' +
        'art'
      #9'FROM PCJobData JD'
      #9#9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      #9#9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'WHERE JD.ID = @JOBID'
      'END')
    Left = 238
    Top = 105
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 391264
      end>
  end
  object dsJobInfo: TDataSource
    DataSet = datJobInfo
    Left = 274
    Top = 105
  end
  object qryRoomTypes: TFDQuery
    Connection = dmInstallTaskTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM InstallRoomTypes')
    Left = 494
    Top = 319
  end
  object dsRoomTypes: TDataSource
    DataSet = qryRoomTypes
    Left = 494
    Top = 375
  end
  object mEntry: TdxMemData
    Indexes = <>
    SortOptions = []
    AfterPost = mEntryAfterPost
    Left = 56
    Top = 248
  end
  object dsEntry: TDataSource
    DataSet = mEntry
    Left = 112
    Top = 248
  end
  object qryTasks: TFDQuery
    Connection = dmInstallTaskTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9' T.ID'
      #9',T.UOMID'
      
        #9',ISNULL(T.Description,'#39#39')+'#39' '#39'+ISNULL(U.Description,'#39#39') AS Descr' +
        'iption'
      #9',T.Specialty'
      #9',T.Active'
      #9',T.LoggedBy'
      #9',T.LoggedDate'
      'FROM InstallTasks T'
      #9'LEFT OUTER JOIN InstallUOM U ON U.ID = T.UOMID'
      'WHERE (ISNULL(T.Specialty, 0) = 0) AND (ISNULL(T.Active, 0) = 1)'
      'ORDER BY ISNULL(T.SortOrder,9999)')
    Left = 272
    Top = 368
  end
  object qryQtys: TFDQuery
    Connection = dmInstallTaskTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @JOBNUM INT'
      'SET @JOBNUM = (SELECT JobNum FROM PCJobData WHERE ID = @JOBID)'
      ''
      'SELECT'
      #9'R.ID AS RoomID'
      #9',R.JobID'
      #9',R.RoomTypeID'
      #9',R.RoomNumber'
      #9',R.RoomName'
      #9',J.TaskID'
      #9',J.TaskQty'
      'FROM InstallJobRooms R'
      #9'INNER JOIN PCJobData JD ON JD.ID = R.JobID'
      #9'LEFT OUTER JOIN InstallJobTasks J ON J.JobRoomID = R.ID'
      'WHERE JD.JobNum = @JOBNUM'
      '--WHERE R.JobID = @JOBID')
    Left = 272
    Top = 424
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 391264
      end>
  end
  object qryRooms: TFDQuery
    Connection = dmInstallTaskTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      ''
      'SELECT'
      #9'R.ID AS RoomID'
      #9',R.NewJobID'
      #9',R.CosmeticPart'
      #9',R.RoomNumber'
      #9',R.RoomName'
      'FROM InstallJobRooms R'
      'WHERE R.NewJobID = @JOBID')
    Left = 272
    Top = 312
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 412995
      end>
  end
  object datSpecialtyTasks: TFDQuery
    CachedUpdates = True
    Connection = dmInstallTaskTracking.conMPCS
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'SELECT '
      #9'JR.ID'
      #9',JR.NewJobID'
      #9',JR.RoomTypeID'
      #9',JR.RoomNumber'
      #9',JR.RoomName'
      #9',JR.LoggedDate'
      #9',JR.CosmeticPart'
      #9',JT.TaskID'
      #9',ISNULL(T.Description,'#39#39')+'#39' '#39'+ISNULL(U.Description,'#39#39') AS Task'
      #9',JT.TaskQty'
      'FROM InstallJobRooms JR'
      #9'INNER JOIN InstallJobTasks JT ON JT.JobRoomID = JR.ID'
      
        #9'INNER JOIN InstallTasks T ON T.ID = JT.TaskID AND ISNULL(T.Spec' +
        'ialty,0) = 1'
      #9'LEFT OUTER JOIN InstallUOM U ON U.ID = T.UOMID'
      'WHERE NewJobID = @JOBID')
    Left = 1480
    Top = 345
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 391264
      end>
  end
  object updJobTasks: TFDCommand
    Connection = dmInstallTaskTracking.conMPCS
    CommandText.Strings = (
      'DECLARE @ROOMID INT = :RoomID '
      'DECLARE @TASKID INT = :TaskID'
      'DECLARE @QTY INT = :Qty'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      ''
      
        ';WITH QtyEntry AS (SELECT @ROOMID AS RoomID, @TASKID AS TaskID, ' +
        '@QTY AS Qty, @USERID  AS UserID)'
      ''
      ' MERGE InstallJobTasks IJT'
      ' USING QtyEntry QE'
      #9'ON IJT.JobRoomID = QE.RoomID AND IJT.TaskID = QE.TaskID'
      ' WHEN MATCHED '
      #9'THEN UPDATE SET IJT.TaskQty = QE.Qty'
      ''
      ' WHEN NOT MATCHED BY TARGET THEN'
      #9'INSERT (JobRoomID, TaskID, TaskQty, LoggedBy, LoggedDate)'
      #9'VALUES (QE.RoomID, QE.TaskID, QE.Qty, QE.UserID, GETDATE())'
      ';'
      ''
      'WITH TaskTimes AS ('
      
        #9'SELECT JT.TaskID AS JobTaskID, TT.ID AS TaskTimeID, TT.TimePerT' +
        'ask, @USERID AS UserID'
      #9'FROM InstallJobTasks JT'
      #9#9'INNER JOIN InstallTaskTimes TT ON TT.TaskID = JT.TaskID'
      #9'WHERE JT.JobRoomID = @ROOMID AND JT.TaskID = @TASKID'
      #9')'
      ''
      ' MERGE InstallJobTaskTimes IJTT'
      ' USING TaskTimes TT'
      
        #9'ON IJTT.JobTaskID = TT.JobTaskID AND IJTT.TaskTimeID = TT.TaskT' +
        'imeID'
      ' WHEN MATCHED '
      #9'THEN UPDATE SET IJTT.TimePerTask = TT.TimePerTask'
      ''
      ' WHEN NOT MATCHED BY TARGET THEN'
      
        #9'INSERT (JobTaskID, TaskTimeID, TimePerTask, LoggedBy, LoggedDat' +
        'e)'
      
        #9'VALUES (TT.JobTaskID, TT.TaskTimeID, TT.TimePerTask, TT.UserID,' +
        ' GETDATE())'
      ';'
      '')
    ParamData = <
      item
        Name = 'ROOMID'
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
        Name = 'QTY'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 160
    Top = 337
  end
  object dsSpecialtyTasks: TDataSource
    DataSet = datSpecialtyTasks
    Left = 1480
    Top = 409
  end
  object datEstimateComplete: TFDQuery
    AfterOpen = datEstimateCompleteAfterOpen
    AfterPost = datEstimateCompleteAfterPost
    OnNewRecord = datEstimateCompleteNewRecord
    CachedUpdates = True
    Connection = dmInstallTaskTracking.conMPCS
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      ''
      'SELECT '
      #9'JI.JobID'
      #9',JI.EstimateCompleteDate'
      #9',JI.EstimateCompleteBy'
      'FROM InstallJobsInfo JI'
      'WHERE JI.JobID = @JOBID')
    Left = 680
    Top = 314
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 412995
      end>
  end
  object dsEstimateComplete: TDataSource
    DataSet = datEstimateComplete
    Left = 680
    Top = 370
  end
  object insChangeLog: TFDCommand
    Connection = dmInstallTaskTracking.conMPCS
    CommandText.Strings = (
      'DECLARE @ROOMID INT = :RoomID'
      'DECLARE @TASKID INT = :TaskID'
      ''
      'INSERT INTO ChangeLog_InstallJobQtys'
      'SELECT'
      #9'NULL AS ID '
      #9',JR.ID AS RoomID'
      #9',JT.TaskID'
      #9',CL.LoggedDate'
      #9',CL.LoggedBy'
      #9',CL.PercentageComplete'
      #9',JT.TaskQty * (CL.PercentageComplete/ 100.0) AS QtyCompleted'
      #9',JT.TaskQty AS TotalQty'
      #9',(((TT.TimePerTask * JT.TaskQty))) AS TotalTime'
      
        #9',((TT.TimePerTask * JT.TaskQty)) * (CL.PercentageComplete/ 100.' +
        '0) AS CompletedTime'
      'FROM InstallJobRooms JR '
      #9'LEFT OUTER JOIN InstallJobTasks JT ON JT.JobRoomID = JR.ID'
      #9'LEFT OUTER JOIN InstallTasks T ON T.ID = JT.TaskID'
      
        #9'LEFT OUTER JOIN InstallJobTaskTimes JTT ON JTT.JobTaskID = JT.T' +
        'askID'
      #9'LEFT OUTER JOIN InstallTaskTimes TT ON TT.ID = JTT.TaskTimeID'
      #9'LEFT OUTER JOIN ('
      #9#9'SELECT ID'
      #9#9#9#9',RoomID'
      #9#9#9#9',PercentageComplete'
      #9#9#9#9',LoggedBy'
      #9#9#9#9',LoggedDate'
      #9#9'FROM dbo.ChangeLog_InstallRooms AS CLG'
      #9#9'WHERE ('
      #9#9#9#9'ID IN ('
      #9#9#9#9#9'SELECT MAX(ID) AS MaxID'
      #9#9#9#9#9'FROM dbo.ChangeLog_InstallRooms AS CL2'
      #9#9#9#9#9'WHERE (CLG.RoomID = RoomID)'
      #9#9#9#9#9'GROUP BY RoomID'
      #9#9#9#9#9')'
      #9#9#9#9')'
      #9#9') AS CL ON CL.RoomID = JR.ID'
      'WHERE JR.ID = @ROOMID'
      #9'AND JT.TaskID = @TASKID'
      '')
    ParamData = <
      item
        Name = 'ROOMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TASKID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 160
    Top = 394
  end
  object frxReport1: TfrxReport
    Version = '2024.1.2'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 45421.414309120400000000
    ReportOptions.LastChange = 45870.540116354170000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 856
    Top = 274
    Datasets = <
      item
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
      end
      item
        DataSet = frxDBDataset2
        DataSetName = 'frxDBDataset2'
      end>
    Variables = <>
    Style = <>
    Watermarks = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 279.400000000000000000
      PaperHeight = 215.900000000000000000
      PaperSize = 1
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 264.448967800000000000
        Top = 18.897650000000000000
        Width = 980.410082000000000000
        object Shape3: TfrxShapeView
          AllowVectorExport = True
          Left = 298.582870000000000000
          Top = 175.740260000000000000
          Width = 680.315400730000000000
          Height = 18.897644040000000000
          Fill.BackColor = clBtnFace
          Frame.Typ = []
        end
        object Shape1: TfrxShapeView
          AllowVectorExport = True
          Left = 298.582873830000000000
          Top = 221.653692310000000000
          Width = 680.315400730000000000
          Height = 22.677174040000000000
          Fill.BackColor = clBtnFace
          Frame.Typ = []
        end
        object Shape6: TfrxShapeView
          AllowVectorExport = True
          Top = 175.740247750000000000
          Width = 298.582870730000000000
          Height = 86.929214560000000000
          Fill.BackColor = clBtnFace
          Frame.Typ = []
        end
        object Shape5: TfrxShapeView
          AllowVectorExport = True
          Left = 298.582870000000000000
          Top = 243.771800000000000000
          Width = 680.315400730000000000
          Height = 18.897644040000000000
          Fill.BackColor = clBtnFace
          Frame.Typ = []
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 298.582870000000000000
          Top = 31.338593300000000000
          Width = 41.574830730000000000
          Height = 18.897644040000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Job #')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 438.425480000000000000
          Top = 31.338593300000000000
          Width = 34.015770730000000000
          Height = 18.897644040000000000
          Visible = False
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Part')
          ParentFont = False
        end
        object frxDBDataset1JobNum: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 342.157700000000000000
          Top = 31.338593300000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'JobNum'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDataset1."JobNum"]')
          ParentFont = False
        end
        object frxDBDataset1Part: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 478.220780000000000000
          Top = 31.338593300000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          Visible = False
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Part'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDataset1."Part"]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 268.346630000000000000
          Top = 54.795300000000000000
          Width = 71.811070730000000000
          Height = 18.897644040000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Contractor')
          ParentFont = False
        end
        object frxDBDataset1Contractor: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 342.157700000000000000
          Top = 54.795300000000000000
          Width = 298.582870000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Contractor'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDataset1."Contractor"]')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 268.346630000000000000
          Top = 79.252010000000000000
          Width = 71.811070730000000000
          Height = 18.897644040000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Job Name')
          ParentFont = False
        end
        object frxDBDataset1Job_Name: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 342.157700000000000000
          Top = 79.252010000000000000
          Width = 298.582870000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Job_Name'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDataset1."Job_Name"]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 7.559060000000000000
          Top = 132.724490000000000000
          Width = 105.826840730000000000
          Height = 18.897644040000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Supervisor Name')
          ParentFont = False
        end
        object Line1: TfrxLineView
          AllowVectorExport = True
          Left = 120.944961550000000000
          Top = 151.622142280000000000
          Width = 332.598653300000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 302.362400000000000000
          Top = 224.874150000000000000
          Width = 676.535870730000000000
          Height = 18.897674560000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Room % Complete')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 209.756030000000000000
          Width = 60.472480730000000000
          Height = 18.897674560000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Room #')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 79.370130000000000000
          Top = 209.756030000000000000
          Width = 147.401670730000000000
          Height = 18.897674560000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Room Name')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 299.102362200000000000
          Top = 244.551330000000000000
          Width = 94.488188980000000000
          Height = 18.897674560000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Day 1')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 397.015748030000000000
          Top = 244.551330000000000000
          Width = 94.488188980000000000
          Height = 18.897674560000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Day 2')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 493.307086610000000000
          Top = 244.551330000000000000
          Width = 94.488188980000000000
          Height = 18.897674560000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Day 3')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 590.220472440000000000
          Top = 244.551330000000000000
          Width = 94.488188980000000000
          Height = 18.897674560000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Day 4')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 686.133858270000000000
          Top = 244.551330000000000000
          Width = 94.488188980000000000
          Height = 18.897674560000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Day 5')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 784.425196850000000000
          Top = 244.551330000000000000
          Width = 94.488188980000000000
          Height = 18.897674560000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Day 6')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 880.582677170000000000
          Top = 244.551330000000000000
          Width = 94.488188980000000000
          Height = 18.897674560000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Day 7')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 14.456710190000000000
          Top = 81.252009340000000000
          Width = 196.535558830000000000
          Height = 18.897649770000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsUnderline]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Room Installation Progress')
          ParentFont = False
        end
        object Picture1: TfrxPictureView
          AllowVectorExport = True
          Left = 7.559061590000000000
          Top = 23.779529960000000000
          Width = 207.874143100000000000
          Height = 45.354361670000000000
          Frame.Typ = []
          Picture.Data = {
            0A544A504547496D616765A15D0000FFD8FFE000104A46494600010201004800
            480000FFE1106345786966000049492A00080000000C00000103000100000065
            01000001010300010000005900000002010300030000009E0000000601030001
            000000020000001201030001000000010000001501030001000000030000001A
            01050001000000A40000001B01050001000000AC000000280103000100000002
            000000310102001C000000B40000003201020014000000D00000006987040001
            000000E40000001C01000008000800080080FC0A001027000080FC0A00102700
            0041646F62652050686F746F73686F70204353332057696E646F777300323031
            353A31323A30372030393A30383A303300040000900700040000003032323101
            A0030001000000FFFF000002A0040001000000B500000003A00400010000002D
            00000000000000000006000301030001000000060000001A010500010000006A
            0100001B01050001000000720100002801030001000000020000000102040001
            0000007A0100000202040001000000E10E000000000000480000000100000048
            00000001000000FFD8FFE000104A46494600010200004800480000FFED000C41
            646F62655F434D0002FFEE000E41646F626500648000000001FFDB0084000C08
            080809080C09090C110B0A0B11150F0C0C0F1518131315131318110C0C0C0C0C
            0C110C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C010D
            0B0B0D0E0D100E0E10140E0E0E14140E0E0E0E14110C0C0C0C0C11110C0C0C0C
            0C0C110C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0CFF
            C0001108002800A003012200021101031101FFDD0004000AFFC4013F00000105
            01010101010100000000000000030001020405060708090A0B01000105010101
            01010100000000000000010002030405060708090A0B10000104010302040205
            07060805030C33010002110304211231054151611322718132061491A1B14223
            241552C16233347282D14307259253F0E1F163733516A2B283264493546445C2
            A3743617D255E265F2B384C3D375E3F3462794A485B495C4D4E4F4A5B5C5D5E5
            F55666768696A6B6C6D6E6F637475767778797A7B7C7D7E7F711000202010204
            040304050607070605350100021103213112044151617122130532819114A1B1
            4223C152D1F0332462E1728292435315637334F1250616A2B283072635C2D244
            9354A317644555367465E2F2B384C3D375E3F34694A485B495C4D4E4F4A5B5C5
            D5E5F55666768696A6B6C6D6E6F62737475767778797A7B7C7FFDA000C030100
            02110311003F00A3F543A0750FAD367512FEB59B85F61B5AC01963DFB83CD8ED
            77DADDBB362B9967AF7D40FAC3D3DAFEA97752E99D41C03EBBDCE712DDCCAAF6
            BAAB1F67A7757EB576D17D4FAF7FF356ACEFA9989F5C725FD4FF00E6BE6D3841
            96B7ED62E0D25EE26CF4766FA7236ED66EFDC5D3F4DFA85F58B3BADD1D63EB7F
            50AF30E2B9AEAA9AB50E2C3BEB63BF47453553EA0F51ECAEBFD3FF0085494D7F
            F1AB765B7AA742C6A326DC66E4BACA9EEA9EE67D27E3D41F15B99BF67A89752F
            F171D670706FCDC1FAC79B6646331D6B2BB1EF603B06E737D565DFA37EDFA0FD
            A87FE36C5CEEAFF57DB43832F2EB452E3C0B0D98DE8B8FF25B6EC72CAFAD197F
            5FBA7DB4F49FAC7D5DACC1EA7ED764D0C60AB64ECBDB6BEAA71F236D6D7EEBE9
            67F39424A7B6FF0016DF58B2FAFF004075B9CEF532B16D343EE800D8D0D65B55
            8F0DF6FA9B2DD8F5C27D47FABFD47EB55196F7F5ACDC3386F6300658F7EEDE1C
            F93BAD6FD1DABD3BEAAFD5DC4FABBD22BE9F8CF3712E36DD90401EA58FFA566C
            6CB58CDAD632B67FA35E59F503EABE6FD60C7CD389D5F23A4FD99EC6BDB8FBA2
            CDC1CE6BACD96D3F41253DE740FA8795D1BAB53D46CEB9979CCA43C1C7BB76C7
            6F69AF59B5FF004376FF00A2A8FD7AFAD1D5FF006B51F553EAE92CEA1921A6FB
            DB01CDDF2E6535B8FF0033FA267DA2FC8FF054FF0036AFFD5DFA8FD4FA3755AF
            3F23AF65751A98C7B4E35C1FB4970DAD77BEFB5BECFEA2E76EB6BE95FE390DF9
            F0CA72DAD145AEE07AB4B71EA77FDBF4BF1BFB6929B7FF008D466BA9FB459D7F
            29DD53E97ADEE2CDFE1B8D9F69DBFF000BEAAE83EA455F5BB1F0ADC6FACDB5E6
            97ECC5BCBC596BDA25AE75CE68F7B3F3A9B1FF00A7FF004CBA4F242C6CBC4CA0
            E7635D5DEDADEEA9E6B70706BDBA3EB7ECFA3633F71253C0FF008AFCBCAC8EB5
            F58997DF65CDAEE68ADB63DCF0D1EAE50F607976DFA2B3B3B23A87D72FAED9BD
            0B23AA3FA5F4FC27D9555456FDBEA9A9CDA9DB19B98DBF22C77E97F49BFD2A3F
            9BAD5BFF00155FF2DFD659FF004CDFFCFB96B63EB2FF008BCE85F59332FCBC7C
            9389D41A43728D5B6D617ED6B9872719DF42FF0049D5FE7D5EC494E7E3FD40FA
            CDD13A862DDD07AE5A714D8064D79124359F9EFF00B3973B1F27DBEDD9B29B77
            FF0085563FC7064E4E37D5AC6B31AD7D0F398D69756E730C1AB20ED9616F82E7
            33C7D72FF177763E43B3FEDFD32C76C14B9CE756E0D1BDD43A9BFD4B316C756D
            73EBB71ECFCC5B9FE38EC6DBF54B0EC6FD17E656E13CC1A721C929E97A9F5CAB
            A17D551D56F06D3563D5E9D64EB65AF6B594D65DFCBB1DFA47FEE2E2BA37D57F
            AC7F5DB1C75AEBDD5AFC6C5BC938B8F4C805A096FA95D5B853453F9B56EAECBE
            FF00E7AC5ADFE31B1AEBFF00C5F63BEA9DB8E716DB63F723D29FECBED6396FFD
            4ACEC6CDFAABD32CC6222AC7AE8B1A396D94B453756E1F9BEF624A787EA787F5
            9FFC5DDD4750C3CFB3A9F46B1E2BB71AF2601327D27B1C6C6D3EAB47E83331F6
            7E97F457D5B3F9CEB7EB6F52665FD42CDEA7816B9ACBF15975163496BC07963D
            BAB0EE63FF007D55FF001AD9D8B8FF0054AEC6B483766595B31D879963DB7DB6
            81FBB5555FB9EA964635D8BFE274D37822C182D7907902C78B58DFF31ED494E3
            FF008BAFAE393879CCE8FD5EDB1F8BD43DF837DEE738B6C27D3D9EA5A4B9D8D9
            2F6EC63B77E8F2BF47FE1569FF008D9CACAC77F43FB3DD6D1EA5D6B5FE93DCC9
            1FA1FA5E9B9BB951C3FAA43EB1FF008B4E9AEC768FDA586321D8A498DED375BE
            A61BDC7FD37F8277F82BB67D05CEF5AFACB7F5CE99D1B173B7FED1E9790FAEF7
            BC19B18EF4D95DAF9FA390CD9E8E4D6EFF0009FA5494FF00FFD0EABEA3FD51CD
            FAB4EEA272B22AC8FB758C7B3D20E1B767A9BB76FF00F8C5D4AF38FF009C3D73
            FF002C2CFBABFF00C8225DD7FADB7D18CFB06EA5AE3A33524BE5DF43C949ED1E
            E16F18F1767EB8FD4FCDFAC3D47A56663E455433A73CBDEDB038974BE9B7D9B3
            FE25697D6CFAB947D63E8F6F4FB08AEE916635C44FA76B7E8BBFA8F6EEAADFF8
            3B1721FF00387AE7FE5859F757FF00904BFE70F5CFFCB0B3EEAFFF002097B27B
            85718F17AFFAA7D33AB748E8F574DEA9915E5BF1BD98F7561C0FA200F4ABB7D4
            FCEABF9B6FFC0FA6B8CE9BFE2DBEB974963D9D37AED586DB48368A9AF1B88FA2
            5D2ACFEDEEB7F636BC67D9BCDCE697433E88635C1BF411FA3F5AEB37757C3A6E
            CDB2CAACB76BD843208DAE31ED624711ABB0AE30DDFABFF56FEBAE0F56A72BAA
            F5EFB7E1303C598D0E1B8B9A5B5F23F31FEF5A1F5B3EA774EFACF8ADAF209A32
            A99F432D8039CD07E957631DFCF52EFF0046B57AA750A3A674EC9EA3913E8E25
            4EB9E1BF48860DDB193F9EFF00A2D58D8DD23EB1F50A066F51EAF91D3B2ED1EA
            578588DA7D1C70402CA2DF5E9BECCCB19FE1DEEB367FA3FD1A8D73CE0FA95FE3
            2194FECFAFEB1B3EC11B4126CF5033F777EC75EDFF00D8A5D37D50FA9FD3FEAB
            61BEAA1C6FCABF69C9CA700D2F2DFA0C65627D2A99BBE82D6E9ACEA2CC2AD9D4
            ECAAECC6C8B2DA5A5AC700E3E9D9E9BF77A6F7D5B3D567D0F57F9B5CE53F58BA
            8BBEB03729F601F57AFCB7F48A185A01FB4D6DDCDCDF561CF7D77E65791D399F
            E0BF9A7A4A65F53BEA7E6FD5EEA1D572F2322ABDBD45E1F5B6B0E05B0FBADF7E
            FF00F8E597D4FF00C5DF5AA3AB5FD5BEAC7597E15F96F365D5DC5C65CE25CE06
            E66FF5EBDCEF657914D9E9FF00A45D2FD70CECCC0FABB9595856FD9F218696B2
            E0D6B8B43EEAA9B1DB6CFD1FF3763FE9ACCEA76754E8BF67CAC7EB76F52B1D93
            553FB36F6E3937B6C7B6AB6AA5D8D563DD5DF4D6F764FABFF03FA5ABD3494E4D
            3FE2EBEB0755CFA327EB7F5719F8F8E65B8D5030E121CEAF56D35D2CB76B7D77
            D757AD657FA3F516F7D7BFAAD95F59FA453D3F16EAF1DF55EDB8BAC04B61ACB6
            AD8DD9FF001AAFF59CDCAC6EA3D169A2CD95E5E5BAAC86C03B9831F26E0DF70F
            6FE92A63BD8B3BEB275AEAFD37ADE1FD89BF68C3A716FCBEA186037D4B29ADF4
            52FB315CE1FD2715B7FAEDA37D7F6867A95FF39B1253BACC1ADDD35B8194D6DF
            59A4517308F6BDBB7D3B1B07F35EB857FF008B8FAC3D232ECBBEA8F5A38745C6
            5D8F7CE83F341706DD5DFB3FC1BECA7D5D9FE1174FD67ABD8D6743BFA6DE3ECF
            D473E9ADCF680E16516557DDB7DE3DBBF656EDCDF7A1FD61BF3DDD6BA4F4EC7C
            FB3A75196CCB7DF654DA8B89A5B43A91BB2996B59FCE3FE8B525383D3BFC5B67
            E5F516752FADFD48F55B2B8DB8CD9F4CC1DCD658E7EDFD06EF77D9E9A6A658FF
            00E71757F59BA4DBD67A0E6F4BA2C6D566533636C7825A3DCD77BB6FF552E938
            77E3DD63ADEAF775305A00AED1400CD7E98FB2D54BBFCE58FD7A8EB58397D3FD
            0EB794DAFA9F5018CFAFD3C722BAEC65F7EDA7763EEDCCF458C6BECF51253A9F
            54FA2DFD0BA062F4AC8B1975B8FEA6EB2B0434EFB1F688DDEEFCF5CE7D6BFF00
            16CEEADD60755E997D588EB887665563496B9ED2DDB7D7B3E8D9635BFA6FDFFE
            73F9C5D1E59EA7D17EAFE6DF55B6F57CDC7AECBA9F59AC0E710DF657B315946F
            633E96D67E95EB3FA4E366E6534751E95F59DFD49D2C76487B287E33DA75B6B1
            8D4575E460BFFD1B7D7F52AFE6ED494FFFD13FAFD47F70FF00EC337FF4924EC8
            EA446AC260409C71A01F9A3F44BC8D256B4F062FB5F5FBEDCE6DA032B81B2B30
            31DBC9682EFF0004A1EBF50FDC3FFB0CDFFD24BC8D2415F6BEBD6FDAADC261B2
            B7122F7C6DA8B34D8DFCDAD8D45E8755C3ADE0935BC0176A4B1C07D17F72D5E3
            8924763F550AB0FD35D73A637AB747CCE98E7FA7F6BA5F50B2276B9C3D8FDBF9
            DB1EB331BEB6B31E86D1D6F1B2713AA30065B4D78D75CCB5E00FD2615D8D5DD5
            5D55CEFE6FF49BD9FE157CF092ACCAFD1DD43AC7526FD5AB7A85181755D46D61
            6E261101F68B2C77A388EB9B59756CFA55E45ECDFF00A0AFF9C59167D4EFAC03
            EAF0E875754C61453534521B88E63FD6AC8BEBBFED1F6A76DB5D94DF51F77A5F
            CB5E10924A7DFBAF64E4F58FA82FC87625CDC8BDB41C8C3353CD8D732FA46655
            F672DF55EC67A76FE67E92A59FD4EAE87915D2CFAA9D2DD8DD71B7D4EC4CAA70
            6DC36D50E1EBDB9593663E3D6EC4763FAD55D43FD4FB47A9E97A4BC452494FD1
            FD769B6CEA7D05D5D6E7B2ACD7BAC735A486B7ECD94CDEF2DFA0DDEF6B536453
            71FAE58578ADC696F4FC963AD0D3B039D6E239AC2FFA3BDDB1DED5F38A4929F7
            3CFE8B9DD37AD74BC3C2A0D9D0ECEA4DCEABD3048C3B432EFB4E39A835CD660E
            53AFF5E8D9E9D78D77AD5FF84A95CFAD95613BAE745BBA9E23B33A754CCC1737
            ECCFCA607B9B8FE87A94D55DFF004B6BFD3FD1AF0049253F46F407FD5937DA3A
            2E0370EDD80DAE6E0D989B9B3A37D4B71F1DB67BBF3147EB4517DB93D04D55BE
            C15754ADF61634BB6B05392D3659B7E833739BEF5F3A24929FA873F22EC6C4B7
            228C77E5D958DCDC7AC80F7EBEE6D7EA16B37EDFF3D71BD5ECE8BD49CDBBA0E1
            5F47D673631F45ECC5BB16CAAC2E6FA8FEA77BE9AE97E2ECFD1E5577FADEBD7E
            CA978824929FFFD9FFED153250686F746F73686F7020332E30003842494D0404
            00000000000F1C015A00031B25471C020000020000003842494D042500000000
            0010CDCFFA7DA8C7BE09057076AEAF05C34E3842494D042F00000000004A283F
            010048000000480000000000000000000000D002000040020000000000000000
            000018030000640200000001C0030000B004000001000F2701006F006C006F00
            72002E006A0070003842494D03ED000000000010004800000001000100480000
            000100013842494D042600000000000E000000000000000000003F8000003842
            494D040D0000000000040000001E3842494D04190000000000040000001E3842
            494D03F3000000000009000000000000000001003842494D040A000000000001
            00003842494D271000000000000A000100000000000000013842494D03F50000
            00000048002F66660001006C66660006000000000001002F6666000100A1999A
            0006000000000001003200000001005A00000006000000000001003500000001
            002D000000060000000000013842494D03F80000000000700000FFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF03E800000000FFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFF03E800000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFF03E800000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFF03E800003842494D0408000000000010000000010000024000000240
            000000003842494D041E000000000004000000003842494D041A000000000345
            0000000600000000000000000000002D000000B500000008005000430054005F
            004C006F0067006F000000010000000000000000000000000000000000000001
            0000000000000000000000B50000002D00000000000000000000000000000000
            010000000000000000000000000000000000000010000000010000000000006E
            756C6C0000000200000006626F756E64734F626A630000000100000000000052
            6374310000000400000000546F70206C6F6E6700000000000000004C6566746C
            6F6E67000000000000000042746F6D6C6F6E670000002D00000000526768746C
            6F6E67000000B500000006736C69636573566C4C73000000014F626A63000000
            01000000000005736C6963650000001200000007736C69636549446C6F6E6700
            0000000000000767726F757049446C6F6E6700000000000000066F726967696E
            656E756D0000000C45536C6963654F726967696E0000000D6175746F47656E65
            72617465640000000054797065656E756D0000000A45536C6963655479706500
            000000496D672000000006626F756E64734F626A630000000100000000000052
            6374310000000400000000546F70206C6F6E6700000000000000004C6566746C
            6F6E67000000000000000042746F6D6C6F6E670000002D00000000526768746C
            6F6E67000000B50000000375726C54455854000000010000000000006E756C6C
            54455854000000010000000000004D7367655445585400000001000000000006
            616C74546167544558540000000100000000000E63656C6C5465787449734854
            4D4C626F6F6C010000000863656C6C5465787454455854000000010000000000
            09686F727A416C69676E656E756D0000000F45536C696365486F727A416C6967
            6E0000000764656661756C740000000976657274416C69676E656E756D000000
            0F45536C69636556657274416C69676E0000000764656661756C740000000B62
            67436F6C6F7254797065656E756D0000001145536C6963654247436F6C6F7254
            797065000000004E6F6E6500000009746F704F75747365746C6F6E6700000000
            0000000A6C6566744F75747365746C6F6E67000000000000000C626F74746F6D
            4F75747365746C6F6E67000000000000000B72696768744F75747365746C6F6E
            6700000000003842494D042800000000000C000000013FF00000000000003842
            494D041100000000000101003842494D0414000000000004000000013842494D
            040C000000000EFD00000001000000A000000028000001E000004B0000000EE1
            00180001FFD8FFE000104A46494600010200004800480000FFED000C41646F62
            655F434D0002FFEE000E41646F626500648000000001FFDB0084000C08080809
            080C09090C110B0A0B11150F0C0C0F1518131315131318110C0C0C0C0C0C110C
            0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C010D0B0B0D
            0E0D100E0E10140E0E0E14140E0E0E0E14110C0C0C0C0C11110C0C0C0C0C0C11
            0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0CFFC00011
            08002800A003012200021101031101FFDD0004000AFFC4013F00000105010101
            01010100000000000000030001020405060708090A0B01000105010101010101
            00000000000000010002030405060708090A0B10000104010302040205070608
            05030C33010002110304211231054151611322718132061491A1B14223241552
            C16233347282D14307259253F0E1F163733516A2B283264493546445C2A37436
            17D255E265F2B384C3D375E3F3462794A485B495C4D4E4F4A5B5C5D5E5F55666
            768696A6B6C6D6E6F637475767778797A7B7C7D7E7F711000202010204040304
            050607070605350100021103213112044151617122130532819114A1B14223C1
            52D1F0332462E1728292435315637334F1250616A2B283072635C2D2449354A3
            17644555367465E2F2B384C3D375E3F34694A485B495C4D4E4F4A5B5C5D5E5F5
            5666768696A6B6C6D6E6F62737475767778797A7B7C7FFDA000C030100021103
            11003F00A3F543A0750FAD367512FEB59B85F61B5AC01963DFB83CD8ED77DADD
            BB362B9967AF7D40FAC3D3DAFEA97752E99D41C03EBBDCE712DDCCAAF6BAAB1F
            67A7757EB576D17D4FAF7FF356ACEFA9989F5C725FD4FF00E6BE6D384196B7ED
            62E0D25EE26CF4766FA7236ED66EFDC5D3F4DFA85F58B3BADD1D63EB7F50AF30
            E2B9AEAA9AB50E2C3BEB63BF47453553EA0F51ECAEBFD3FF0085494D7FF1AB76
            5B7AA742C6A326DC66E4BACA9EEA9EE67D27E3D41F15B99BF67A89752FF171D6
            70706FCDC1FAC79B6646331D6B2BB1EF603B06E737D565DFA37EDFA0FDA87FE3
            6C5CEEAFF57DB43832F2EB452E3C0B0D98DE8B8FF25B6EC72CAFAD197F5FBA7D
            B4F49FAC7D5DACC1EA7ED764D0C60AB64ECBDB6BEAA71F236D6D7EEBE967F394
            24A7B6FF0016DF58B2FAFF004075B9CEF532B16D343EE800D8D0D65B558F0DF6
            FA9B2DD8F5C27D47FABFD47EB55196F7F5ACDC3386F6300658F7EEDE1CF93BAD
            6FD1DABD3BEAAFD5DC4FABBD22BE9F8CF3712E36DD90401EA58FFA566C6CB58C
            DAD632B67FA35E59F503EABE6FD60C7CD389D5F23A4FD99EC6BDB8FBA2CDC1CE
            6BACD96D3F41253DE740FA8795D1BAB53D46CEB9979CCA43C1C7BB76C76F69AF
            59B5FF004376FF00A2A8FD7AFAD1D5FF006B51F553EAE92CEA1921A6FBDB01CD
            DF2E6535B8FF0033FA267DA2FC8FF054FF0036AFFD5DFA8FD4FA3755AF3F23AF
            65751A98C7B4E35C1FB4970DAD77BEFB5BECFEA2E76EB6BE95FE390DF9F0CA72
            DAD145AEE07AB4B71EA77FDBF4BF1BFB6929B7FF008D466BA9FB459D7F29DD53
            E97ADEE2CDFE1B8D9F69DBFF000BEAAE83EA455F5BB1F0ADC6FACDB5E697ECC5
            BCBC596BDA25AE75CE68F7B3F3A9B1FF00A7FF004CBA4F242C6CBC4CA0E7635D
            5DEDADEEA9E6B70706BDBA3EB7ECFA3633F71253C0FF008AFCBCAC8EB5F58997
            DF65CDAEE68ADB63DCF0D1EAE50F607976DFA2B3B3B23A87D72FAED9BD0B23AA
            3FA5F4FC27D9555456FDBEA9A9CDA9DB19B98DBF22C77E97F49BFD2A3F9BAD5B
            FF00155FF2DFD659FF004CDFFCFB96B63EB2FF008BCE85F59332FCBC7C9389D4
            1A43728D5B6D617ED6B9872719DF42FF0049D5FE7D5EC494E7E3FD40FACDD13A
            862DDD07AE5A714D8064D79124359F9EFF00B3973B1F27DBEDD9B29B77FF0085
            563FC7064E4E37D5AC6B31AD7D0F398D69756E730C1AB20ED9616F82E733C7D7
            2FF177763E43B3FEDFD32C76C14B9CE756E0D1BDD43A9BFD4B316C756D73EBB7
            1ECFCC5B9FE38EC6DBF54B0EC6FD17E656E13CC1A721C929E97A9F5CABA17D55
            1D56F06D3563D5E9D64EB65AF6B594D65DFCBB1DFA47FEE2E2BA37D57FAC7F5D
            B1C75AEBDD5AFC6C5BC938B8F4C805A096FA95D5B853453F9B56EAECBEFF00E7
            AC5ADFE31B1AEBFF00C5F63BEA9DB8E716DB63F723D29FECBED6396FFD4ACEC6
            CDFAABD32CC6222AC7AE8B1A396D94B453756E1F9BEF624A787EA787F59FFC5D
            DD4750C3CFB3A9F46B1E2BB71AF2601327D27B1C6C6D3EAB47E83331F67E97F4
            57D5B3F9CEB7EB6F52665FD42CDEA7816B9ACBF15975163496BC07963DBAB0EE
            63FF007D55FF001AD9D8B8FF0054AEC6B483766595B31D879963DB7DB681FBB5
            555FB9EA964635D8BFE274D37822C182D7907902C78B58DFF31ED494E3FF008B
            AFAE393879CCE8FD5EDB1F8BD43DF837DEE738B6C27D3D9EA5A4B9D8D92F6EC6
            3B77E8F2BF47FE1569FF008D9CACAC77F43FB3DD6D1EA5D6B5FE93DCC91FA1FA
            5E9B9BB951C3FAA43EB1FF008B4E9AEC768FDA586321D8A498DED375BEA61BDC
            7FD37F8277F82BB67D05CEF5AFACB7F5CE99D1B173B7FED1E9790FAEF7BC19B1
            8EF4D95DAF9FA390CD9E8E4D6EFF0009FA5494FF00FFD0EABEA3FD51CDFAB4EE
            A272B22AC8FB758C7B3D20E1B767A9BB76FF00F8C5D4AF38FF009C3D73FF002C
            2CFBABFF00C8225DD7FADB7D18CFB06EA5AE3A33524BE5DF43C949ED1EE16F18
            F1767EB8FD4FCDFAC3D47A56663E455433A73CBDEDB038974BE9B7D9B3FE2569
            7D6CFAB947D63E8F6F4FB08AEE916635C44FA76B7E8BBFA8F6EEAADFF83B1721
            FF00387AE7FE5859F757FF00904BFE70F5CFFCB0B3EEAFFF002097B27B85718F
            17AFFAA7D33AB748E8F574DEA9915E5BF1BD98F7561C0FA200F4ABB7D4FCEABF
            9B6FFC0FA6B8CE9BFE2DBEB974963D9D37AED586DB48368A9AF1B88FA25D2ACF
            EDEEB7F636BC67D9BCDCE697433E88635C1BF411FA3F5AEB37757C3A6ECDB2CA
            ACB76BD843208DAE31ED624711ABB0AE30DDFABFF56FEBAE0F56A72BAAF5EFB7
            E1303C598D0E1B8B9A5B5F23F31FEF5A1F5B3EA774EFACF8ADAF209A32A99F43
            2D8039CD07E957631DFCF52EFF0046B57AA750A3A674EC9EA3913E8E254EB9E1
            BF48860DDB193F9EFF00A2D58D8DD23EB1F50A066F51EAF91D3B2ED1EA578588
            DA7D1C70402CA2DF5E9BECCCB19FE1DEEB367FA3FD1A8D73CE0FA95FE32194FE
            CFAFEB1B3EC11B4126CF5033F777EC75EDFF00D8A5D37D50FA9FD3FEAB61BEAA
            1C6FCABF69C9CA700D2F2DFA0C65627D2A99BBE82D6E9ACEA2CC2AD9D4ECAAEC
            C6C8B2DA5A5AC700E3E9D9E9BF77A6F7D5B3D567D0F57F9B5CE53F58BA8BBEB0
            3729F601F57AFCB7F48A185A01FB4D6DDCDCDF561CF7D77E65791D399FE0BF9A
            7A4A65F53BEA7E6FD5EEA1D572F2322ABDBD45E1F5B6B0E05B0FBADF7EFF00F8
            E597D4FF00C5DF5AA3AB5FD5BEAC7597E15F96F365D5DC5C65CE25CE06E66FF5
            EBDCEF657914D9E9FF00A45D2FD70CECCC0FABB9595856FD9F218696B2E0D6B8
            B43EEAA9B1DB6CFD1FF3763FE9ACCEA76754E8BF67CAC7EB76F52B1D93553FB3
            6F6E3937B6C7B6AB6AA5D8D563DD5DF4D6F764FABFF03FA5ABD3494E4D3FE2EB
            EB0755CFA327EB7F5719F8F8E65B8D5030E121CEAF56D35D2CB76B7D77D757AD
            657FA3F516F7D7BFAAD95F59FA453D3F16EAF1DF55EDB8BAC04B61ACB6AD8DD9
            FF001AAFF59CDCAC6EA3D169A2CD95E5E5BAAC86C03B9831F26E0DF70F6FE92A
            63BD8B3BEB275AEAFD37ADE1FD89BF68C3A716FCBEA186037D4B29ADF452FB31
            5CE1FD2715B7FAEDA37D7F6867A95FF39B1253BACC1ADDD35B8194D6DF59A451
            7308F6BDBB7D3B1B07F35EB857FF008B8FAC3D232ECBBEA8F5A38745C65D8F7C
            E83F341706DD5DFB3FC1BECA7D5D9FE1174FD67ABD8D6743BFA6DE3ECFD473E9
            ADCF680E16516557DDB7DE3DBBF656EDCDF7A1FD61BF3DDD6BA4F4EC7CFB3A75
            196CCB7DF654DA8B89A5B43A91BB2996B59FCE3FE8B525383D3BFC5B67E5F516
            752FADFD48F55B2B8DB8CD9F4CC1DCD658E7EDFD06EF77D9E9A6A658FF00E717
            57F59BA4DBD67A0E6F4BA2C6D566533636C7825A3DCD77BB6FF552E93877E3DD
            63ADEAF775305A00AED1400CD7E98FB2D54BBFCE58FD7A8EB58397D3FD0EB794
            DAFA9F5018CFAFD3C722BAEC65F7EDA7763EEDCCF458C6BECF51253A9F54FA2D
            FD0BA062F4AC8B1975B8FEA6EB2B0434EFB1F688DDEEFCF5CE7D6BFF0016CEEA
            DD60755E997D588EB887665563496B9ED2DDB7D7B3E8D9635BFA6FDFFE73F9C5
            D1E59EA7D17EAFE6DF55B6F57CDC7AECBA9F59AC0E710DF657B315946F633E96
            D67E95EB3FA4E366E6534751E95F59DFD49D2C76487B287E33DA75B6B18D4575
            E460BFFD1B7D7F52AFE6ED494FFFD13FAFD47F70FF00EC337FF4924EC8EA446A
            C260409C71A01F9A3F44BC8D256B4F062FB5F5FBEDCE6DA032B81B2B3031DBC9
            682EFF0004A1EBF50FDC3FFB0CDFFD24BC8D2415F6BEBD6FDAADC261B2B7122F
            7C6DA8B34D8DFCDAD8D45E8755C3ADE0935BC0176A4B1C07D17F72D5E3892476
            3F550AB0FD35D73A637AB747CCE98E7FA7F6BA5F50B2276B9C3D8FDBF9DB1EB3
            31BEB6B31E86D1D6F1B2713AA30065B4D78D75CCB5E00FD2615D8D5DD55D55CE
            FE6FF49BD9FE157CF092ACCAFD1DD43AC7526FD5AB7A85181755D46D616E2611
            01F68B2C77A388EB9B59756CFA55E45ECDFF00A0AFF9C59167D4EFAC03EAF0E8
            75754C61453534521B88E63FD6AC8BEBBFED1F6A76DB5D94DF51F77A5FCB5E10
            924A7DFBAF64E4F58FA82FC87625CDC8BDB41C8C3353CD8D732FA46655F672DF
            55EC67A76FE67E92A59FD4EAE87915D2CFAA9D2DD8DD71B7D4EC4CAA706DC36D
            50E1EBDB9593663E3D6EC4763FAD55D43FD4FB47A9E97A4BC452494FD1FD769B
            6CEA7D05D5D6E7B2ACD7BAC735A486B7ECD94CDEF2DFA0DDEF6B53645371FAE5
            8578ADC696F4FC963AD0D3B039D6E239AC2FFA3BDDB1DED5F38A4929F73CFE8B
            9DD37AD74BC3C2A0D9D0ECEA4DCEABD3048C3B432EFB4E39A835CD660E53AFF5
            E8D9E9D78D77AD5FF84A95CFAD95613BAE745BBA9E23B33A754CCC1737ECCFCA
            607B9B8FE87A94D55DFF004B6BFD3FD1AF0049253F46F407FD5937DA3A2E0370
            EDD80DAE6E0D989B9B3A37D4B71F1DB67BBF3147EB4517DB93D04D55BEC15754
            ADF61634BB6B05392D3659B7E833739BEF5F3A24929FA873F22EC6C4B7228C77
            E5D958DCDC7AC80F7EBEE6D7EA16B37EDFF3D71BD5ECE8BD49CDBBA0E15F47D6
            73631F45ECC5BB16CAAC2E6FA8FEA77BE9AE97E2ECFD1E5577FADEBD7ECA9788
            24929FFFD9003842494D042100000000005500000001010000000F0041006400
            6F00620065002000500068006F0074006F00730068006F007000000013004100
            64006F00620065002000500068006F0074006F00730068006F00700020004300
            53003300000001003842494D04060000000000070008000000010100FFE11215
            687474703A2F2F6E732E61646F62652E636F6D2F7861702F312E302F003C3F78
            7061636B657420626567696E3D22EFBBBF222069643D2257354D304D70436568
            69487A7265537A4E54637A6B633964223F3E203C783A786D706D65746120786D
            6C6E733A783D2261646F62653A6E733A6D6574612F2220783A786D70746B3D22
            41646F626520584D5020436F726520342E312D633033362034362E3237363732
            302C204D6F6E2046656220313920323030372032323A34303A30382020202020
            202020223E203C7264663A52444620786D6C6E733A7264663D22687474703A2F
            2F7777772E77332E6F72672F313939392F30322F32322D7264662D73796E7461
            782D6E7323223E203C7264663A4465736372697074696F6E207264663A61626F
            75743D222220786D6C6E733A7861704D4D3D22687474703A2F2F6E732E61646F
            62652E636F6D2F7861702F312E302F6D6D2F2220786D6C6E733A73744576743D
            22687474703A2F2F6E732E61646F62652E636F6D2F7861702F312E302F735479
            70652F5265736F757263654576656E74232220786D6C6E733A73745265663D22
            687474703A2F2F6E732E61646F62652E636F6D2F7861702F312E302F73547970
            652F5265736F75726365526566232220786D6C6E733A64633D22687474703A2F
            2F7075726C2E6F72672F64632F656C656D656E74732F312E312F2220786D6C6E
            733A70686F746F73686F703D22687474703A2F2F6E732E61646F62652E636F6D
            2F70686F746F73686F702F312E302F2220786D6C6E733A7861703D2268747470
            3A2F2F6E732E61646F62652E636F6D2F7861702F312E302F2220786D6C6E733A
            746966663D22687474703A2F2F6E732E61646F62652E636F6D2F746966662F31
            2E302F2220786D6C6E733A657869663D22687474703A2F2F6E732E61646F6265
            2E636F6D2F657869662F312E302F22207861704D4D3A446F63756D656E744944
            3D22757569643A30463630464345333033394445353131414533304330464442
            3630413937414322207861704D4D3A496E7374616E636549443D22757569643A
            4546413944303133303539444535313141453330433046444236304139374143
            22207861704D4D3A4F726967696E616C446F63756D656E7449443D2234384139
            4138454435363445464532393639393231414441314531304339333022206463
            3A666F726D61743D22696D6167652F6A706567222070686F746F73686F703A43
            6F6C6F724D6F64653D2233222070686F746F73686F703A486973746F72793D22
            22207861703A437265617465446174653D22323031352D31322D30375430393A
            30323A32312D30383A303022207861703A4D6F64696679446174653D22323031
            352D31322D30375430393A30383A30332D30383A303022207861703A4D657461
            64617461446174653D22323031352D31322D30375430393A30383A30332D3038
            3A303022207861703A43726561746F72546F6F6C3D2241646F62652050686F74
            6F73686F70204353332057696E646F77732220746966663A496D616765576964
            74683D223335372220746966663A496D6167654C656E6774683D223839222074
            6966663A50686F746F6D6574726963496E746572707265746174696F6E3D2232
            2220746966663A4F7269656E746174696F6E3D22312220746966663A53616D70
            6C6573506572506978656C3D22332220746966663A585265736F6C7574696F6E
            3D223732303030302F31303030302220746966663A595265736F6C7574696F6E
            3D223732303030302F31303030302220746966663A5265736F6C7574696F6E55
            6E69743D22322220746966663A4E61746976654469676573743D223235362C32
            35372C3235382C3235392C3236322C3237342C3237372C3238342C3533302C35
            33312C3238322C3238332C3239362C3330312C3331382C3331392C3532392C35
            33322C3330362C3237302C3237312C3237322C3330352C3331352C3333343332
            3B41343144413944313534313530353939333336353144333231313935383338
            412220657869663A4578696656657273696F6E3D22303232312220657869663A
            436F6C6F7253706163653D222D312220657869663A506978656C5844696D656E
            73696F6E3D223138312220657869663A506978656C5944696D656E73696F6E3D
            2234352220657869663A4E61746976654469676573743D2233363836342C3430
            3936302C34303936312C33373132312C33373132322C34303936322C34303936
            332C33373531302C34303936342C33363836372C33363836382C33333433342C
            33333433372C33343835302C33343835322C33343835352C33343835362C3337
            3337372C33373337382C33373337392C33373338302C33373338312C33373338
            322C33373338332C33373338342C33373338352C33373338362C33373339362C
            34313438332C34313438342C34313438362C34313438372C34313438382C3431
            3439322C34313439332C34313439352C34313732382C34313732392C34313733
            302C34313938352C34313938362C34313938372C34313938382C34313938392C
            34313939302C34313939312C34313939322C34313939332C34313939342C3431
            3939352C34313939362C34323031362C302C322C342C352C362C372C382C392C
            31302C31312C31322C31332C31342C31352C31362C31372C31382C32302C3232
            2C32332C32342C32352C32362C32372C32382C33303B44353234304135383046
            39313835333842413141443137383944383733373937223E203C7861704D4D3A
            486973746F72793E203C7264663A5365713E203C7264663A6C69207374457674
            3A616374696F6E3D227361766564222073744576743A696E7374616E63654944
            3D22786D702E6969643A42383341463435373638383445333131423430463941
            35314642343643324331222073744576743A7768656E3D22323031342D30312D
            32335431343A30373A32342D30383A3030222073744576743A736F6674776172
            654167656E743D2241646F62652050686F746F73686F7020435336202857696E
            646F777329222073744576743A6368616E6765643D222F222F3E203C2F726466
            3A5365713E203C2F7861704D4D3A486973746F72793E203C7861704D4D3A4465
            726976656446726F6D2073745265663A696E7374616E636549443D22786D702E
            6969643A42383341463435373638383445333131423430463941353146423436
            43324331222073745265663A646F63756D656E7449443D223438413941384544
            353634454645323936393932314144413145313043393330222F3E203C746966
            663A4269747350657253616D706C653E203C7264663A5365713E203C7264663A
            6C693E383C2F7264663A6C693E203C7264663A6C693E383C2F7264663A6C693E
            203C7264663A6C693E383C2F7264663A6C693E203C2F7264663A5365713E203C
            2F746966663A4269747350657253616D706C653E203C2F7264663A4465736372
            697074696F6E3E203C2F7264663A5244463E203C2F783A786D706D6574613E20
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            3C3F787061636B657420656E643D2277223F3EFFEE000E41646F626500644000
            000001FFDB008400010101010101010101010101010101010101010101010101
            0101010101010101010101010101010101010102020202020202020202020303
            0303030303030303010101010101010101010102020102020303030303030303
            0303030303030303030303030303030303030303030303030303030303030303
            030303030303030303FFC0001108002D00B503011100021101031101FFDD0004
            0017FFC401A20000000602030100000000000000000000070806050409030A02
            01000B0100000603010101000000000000000000060504030702080109000A0B
            1000020103040103030203030302060975010203041105120621071322000831
            144132231509514216612433175271811862912543A1B1F02634720A19C1D135
            27E1533682F192A24454734546374763285556571AB2C2D2E2F2648374938465
            A3B3C3D3E3293866F3752A393A48494A58595A6768696A767778797A85868788
            898A9495969798999AA4A5A6A7A8A9AAB4B5B6B7B8B9BAC4C5C6C7C8C9CAD4D5
            D6D7D8D9DAE4E5E6E7E8E9EAF4F5F6F7F8F9FA11000201030204040305040404
            0606056D010203110421120531060022134151073261147108428123911552A1
            62163309B124C1D14372F017E18234259253186344F1A2B22635195436456427
            0A7383934674C2D2E2F255657556378485A3B3C3D3E3F3291A94A4B4C4D4E4F4
            95A5B5C5D5E5F52847576638768696A6B6C6D6E6F667778797A7B7C7D7E7F748
            5868788898A8B8C8D8E8F839495969798999A9B9C9D9E9F92A3A4A5A6A7A8A9A
            AABACADAEAFAFFDA000C03010002110311003F0020FF00CB13E1C7CB6FE6B1DC
            9F257636DAF9FBDDBD1EFD2E23DC92556477E76CEEEA7CDD36E3DE3B83114F41
            4B4B4BD83884C6478D5C75CB5D83065555001213815F3E9D38F2CF46B3E707C3
            3FE6C3FC8CF15D79F307ACBF9856F9EE6D972EF6C3ECEDC15193CFEFBACC663F
            3D5E25AAC1607B07AE77E6E1DD780DD7B1B757D9CB492494EF15652C8430D04A
            483D42320F5AC1E23AD8ABE6B7CB9C9FC9FF00F84EF76F7CC4D8D519BEB4DC7D
            A3F14B6F6F95FEEB6672784CBECFDDAFB97098BDD54182CEE32AA932949150E7
            68EAE18668E6591A0B73EA3ED4F90EBC388AF5AE17F2C8FE50DF333F9957C5BC
            6FC9DC1FF337EE4EA5A0C86FBDF1B1BFB9F92DCFDC1BA6AA19B64E4A3C74B913
            9687B2F191BAE4BC9E458C45FB638B937F69A838D7CFADE7C874A39BB5BF9927
            FC27CBE7EF47753775FC98DC9F26FE31772D7EDAAECBE273FB8F726E5DB9BCFA
            FF003DB9E9B67EE7CA61B1FBDABF39B83AE3B2764E52B054034F56D4D58AAA19
            648E5F4FB853CC75A19FB7ABDEFF008548EFADDFB17F9686D4DCBD77BDB77EC9
            CA4DF283A8E9A3CEEC8DCF9DDA3979F1559B4BB22A9E89F2980AEC6E45A82A4D
            3C4F2425FC6ED1A9653A45940F87E5D5E1F8A9D5347C32FE441F35BE637C57E8
            DF9438BFE6ABDB9B0A83BB76351EF6A6D9D5B97EE1CDD4EDD4ABAAABA5FE1B2E
            5A1ED1A28F20F11A4B990451824D80205CB047AB7576B860C453CFABD9FE53FF
            00C9EFE477F2F5EFCEC1EDEEE1F9E1BCFE51EDDDE1D563AFF1BB177136FE6A3C
            0E5FFBCB459DFEF343FDEBDF1B9A80541A5A66A6FDB823974BFEBB5C7B7C701D
            364963523E7D13BFE7C7FCE3BBF3A4BB8B677F2DDFE5F4958FF2A7B2536C47BE
            77E6DDC75267F766D093B02734FB27ADFAD3175704F8E8FB0B7541FE595590AA
            478F13405640A1D8BC7BA75EE35F4E8A2ED4FF0084BDFCD5EE1DAC3B3FE507F3
            23DD78AF90D9AA38F33362633BE7B42976F66A602B21C76777F6537A62AB6AEA
            68EA4859A4C553D3D3C5202D05ECA4EBADF8E40D2063A36FFC9FB11FCEEFE22F
            CC2DE5F09FE586D0DD9F21FE1EEDBC5B5447F23B746EA5CA61360AD550D4566D
            0CD755EFCDD139DDBBFB07B87C1F6B91DB552B515D8697D7E48D54ACBBEAB51F
            10E3D15AFE7CFDA7DA3B3FF9D87F2D8DAFB43B3BB23696D7CFE2FE3FB6736BED
            7DF9BAF6F6DBCC1AFF0091590A1AD397C161F2D4589CAB55D144219BEE217F24
            40235D78F6C30EF3D3D0663B8EAE6FFE1423FCC3BB57F978FC1E8775744CD161
            BB8FBA7B1E8BA8767EF9A8C743974EBBA6ABC366771EE5DE18FC755472D0D66E
            3A3C161658B18950AD12564C92B2308F4978601E988855A87875AFE7C6AFF84F
            2FCADF9CFF001F3AD3E62F6D7F32DDE149D9DDE3B568FB1F6E53D44FBCFB45B1
            9459D88D7E1A3CDEFC1BE71734598B1D55B162A0869E8652638EEC9ED965C93A
            B8F4F34CCAE547C23AB87FE4BDF153F9C7FC48EFBEE7E9EF99FDE543DADF0FB6
            56D7A18BABF33B8F7155F646537BEEDCBCBE4C7647AB77367268F7DED0DB7B77
            194F2266B1B9B35286AAA225A5F48790BABF08E9331D4C5BD7AAF2FF008502F6
            7F676CEFE731FCB236CECFECCEC6DA3B6B70623A49F3DB736AEFBDD7B736F66D
            A6F943FC3EA5B3383C365E8715957A9C7FEC486A22935C3FB6D74F4FBB7A74E2
            7C271D6CE3FCC7FE70EC6FE5E1F123B4BE4CEF7C68DC136D84A5C16C1D96952D
            453EFDECADCB54D47B3F69C552A8ED4B4B3D65EA2B6600986829E691416007BF
            75BAE00F3EB4E7F8C9F083F9B17F3FFA1C9FCACF937F30770F457C71CE67B2D4
            1D7581C60DC30EDCCE478BAC920AE8BAA7A830399DBF818F6660AAA36A319CCD
            54D556D7D444ED1EBD2CC1960751A9C75B1294C28EA5FCA1FE5C5FCD67F913ED
            F1F2F7E207CD3DDFDCDD27B27218FA8ED5DBF510E7850EDFC5D456C114592EC7
            E9ECDE67726D1DD1B06B2A674A7ADC86324A3C9D09944A59546B15A7983D559C
            C8C4B0EB6E4FE567FCC0B697F327F88DB17E4460B1549B4F778AFACD93DC1B0E
            9EB8D6C5B2BB436E252BE771F8E9E5FF0028AADBB98A7AA83238B964019E86A9
            1589911C0750D541A74D9143D7CFDFBDBF9877CB3F86FF00CDEFE4AF7475A76B
            7666E4A0EA7F96BDB02A7AAF71EFCDE198EB5DCDB0A6DD9518CCE6C3C96D9AEC
            A55EDEC462B2F8B91A9E8A68E088D05578A484AB2805B7346C7560319EBE903F
            0DFE5A7517CDEF8F3D63F24FA4B2EB92D91D8F888EB7EC259A37CD6D1DC54644
            1B9364EE6A743FE45B836C65564A5A88D802C5048B74742CE25298E1D6BCCD78
            D3AF99BD1FC85EFF003FCC6371610F7DF791C2C7FCC836660E3C31EE0EC53884
            C1CDDDFBF28E6C12630EE4FB14C34B4D0244D4A23F03468A8534A81EEB8F1787
            4B71A7F2EBFFD0AC4FE53FF2E3E7FF00C49EE9F9479CF809F15297E546E4DE6B
            0E33B2F1155B67786E55D9581C56FADC35182CB245B47298C9694E56BAA65809
            A82E8FA7D20117F6C0343815E94DC7C7D58C7CA0A7FF008506FF003B57EBBF8E
            3DA3F0E29BE3475061F76E3B73E5EB721B6331D79D794B9BA359E9A937B6FBDC
            3BCF3995DC99E8B6B50D64B251E1F174C7CF391AB5B58A7BB8E298E9AC0EB60B
            FE63BF1B36D7C3EFF84F0F7FFC64DA3909B2F84E97F8A3B7F63C79A9E3F04D9E
            C8E3F716DE9B39B8668433FDBCD9ECE5554553202447E5B0E07B7FD3AF66AB5E
            3D6ABDFCB8BF9A97F34CF829F076BF1DF1BFE156D9ED7F8A7B1B76F61EFADC7D
            F7BA3667646570B84C864F2B0546F1872F9BDA996A5C5D3E376E56E8491C425A
            156BC87827DB0091514A8AF5E233C7A1BFE2BF487CE7FF00851C7CC2EBDF97FF
            0025B2DD65B57E2F7406F0C26DCDCB4DB1ABA0A1A6C1E3F69E5A937D9EA9D8DB
            2EA72396DD55399DE75B343356E7728D1C06924D51EBD0910D71C9E1D7B863CF
            ABC8FF0085600893F95E6D5548D23863F95BD3C8B120012385367F68AAC68178
            0AB18B003DA8E2A3ABC1F1F54F9F05BA03FE14B3B9FE207C7ECF7C40F917D7BB
            53E33653AFE86ABA676E64773F58D164B11B39EAEB452D1D6C198EBDCA64E195
            2A5653A27A89E45BF2DF40193ABF2AF557D21DFED3D6C05FCA5BA8BF9DC75DF7
            2F6A64FF009A1773ED1ECBEA7C875DE2E8BADB15B7F3DB172D538DDFF1EE1336
            4ABA6836A6CFDB959042F82B47AA59658F570141E7DBC380EBDFE97AA02E8C93
            1147FF000AEBECFF00F4CA42D7CFDB3DA11F5CBE70A2C433F55D1586FF00473F
            6C2AC189DDB002AD71FA0EBD6478CDFDB23E33D6BF0F5BF32DF4A93F522FFEF8
            9FADBDBABC074DF59086B0B836E48BFD3F37B5F8F7BEBDD68ADFF0A0FF00FB7E
            97F2C6FF00B567C77FFE097CAFB68FC5F9F4AEDFFB29FF00D5E5D6D55FCCABF9
            7A7557F32EF8CF9FF8EDDA396CBED39933B8FDEDD75D87B7A9A0ACCE75E760E0
            63A9870FB8A9A82A4A53E5F1CF4F593535750C8C8957493BA6B46D2EAE8E9275
            A7B9FE519FF0A11FE5A47252FC25EF7CAF65F5BE2AADF214B86E90EC98E968F2
            685A59DA5AEE81ED65A8DB92D7CEA0F963A2F2B33B108EC5AFEDA60DA895EAEA
            410075675FC94BF9ECFC83F92FF242B7E03FCFCEBCC76D7F9091D0EE94D95BF3
            17B5AB3AF32B95DCDB1685F25BA7AEBB47AEEB64921C06EE186A69EB68EAE8DA
            3A6AA14D22185098D9DC5F8475434AE3A26FFF000A2520FF003B1FE55E47D0E1
            3A3C83FE07E55F1EFDE63A556FFD9CFF009746CFFE16031EE96F867F19E6C699
            BFBA907C96AB8F73050FE23989BAF7701DA466D00829E45AB0A58FEB22C09B0F
            6DBFF97A617ABEEFE57136C2A8FE5C5F0866EB3344766FFB2CDD4CB41F61A0D3
            2E462DA98F8B732131FA3EEA3DCE958B51F9F387BF3EEEBF08EAADC4F427FCE0
            A8D8949F0CFE5754F67351A6C08FE3B77036EA35ED1AD39C51D899B5740D2FED
            8A89252AB0DFEB315B736F76EB6BF10FB7AD5D7FE11BE9B88F44FCD39EA04C36
            94BDAFD491E1BCEB369FE3B16C7CC3673ED58814E0A5049442703D60E8BF16BF
            B874FDD708BFD5E9D11BF80DD09D63F28FF9F27F353F8F9DCD80837375A76A6D
            CF983B5F7363658E36A8A782AFB276D7DAE6B0F3BC723E3770E0EB025550D547
            FB905444AC2FC82C9F88D7853FC9D6A5391F60FF0007583E0C77B7737FC276FF
            00999EEFF84BF277275F94F87DDD7B970F326FAAB8AA0E05705B8AB0E27AD3E4
            B6DE58C490D29A28D461F7B53401CC42177752F4B093A0749F51D34722A38F54
            93455B89FF00871BDC99AFE3787FEEFF00FC390EC9CF7F797F88537F77BF807F
            A6AEC0CB7F787F8B793ED3F81FF093F75F73ABC7F6FEBBDBDD7A7A9FA34F9FF9
            7AFFD1329FF0969E8BEF5E9FF937F3D729DB3D2BDB5D5989DC5B576A47B7B2BD
            89B0772ECDC6EE09A9BB1777544B1616AF3941490E4E58696A524611162B1B83
            F4607DFBA5139D46A3875BAA9663C1248FE8493FEF7EFD43E9D27EAACFF9DAED
            2DD9BF3F952FCD9D9BB0F6AEE3DEFBC770F51FD86DFDA5B470D5DB8372E76B4E
            E7DBD2FD9E1F0B8D867AEC8D4886277D1123368526D61EF63CFAAC1C4744AFFE
            1389D2FBAF6CFF002A18FA97BEBAAB746D2977076FF7FD06E5EBBED2DA996DB9
            5D96DA5BA329152CD1E436F6769A8EB24C46731D5322A3347A254248BFBF53A5
            0454B1EA99BE34F4FF00CAAFE447FCE0B786C3D8BD33DE5DC1FCBEFE4164B0F8
            FCA6E3EBCD81BB37C60B09D63BB32952DB0F7264E7C1E2F214F4DBD3A2370554
            F8FAF0CA93D4E104A412B22109B813FC3D57FC3D5C3FFC29FBABFB2FB83F96DE
            D8DA9D49D77BE7B4F737FB33BD4F986DBDD79B5F2FBB738986A6DA9D9315565D
            F1585A5ABAC4C753495B0AC9294D08D2A824123DA81F08EAF0D3554F0EA98BE1
            E7F38CFE6A7F0E7E3174AFC5FDB1FCA0FB337B603A4F6552EC9C5EEECEED4EEF
            C56633F4D4B5555563215F8CA3D855749433CAF56418E391D45AF7E6C1824F0D
            3FE1EA8C06A6CF9F579DFCA87F9A8FCE2F9CFDF7D83D5DF273F97DEE2F89DB27
            6AF567F7DF07BFB2F8EECBA3A7DC1B97FBCB4586FEEAC72EF3DAB82C6B4BFC3E
            A1EA74C52BCD64BE9D373EDF1C07D9D6F229435E8AE7F3DFFE4B7DC9F25FB276
            77F304F81F5ED8CF975D674FB70EE7D998FCC43B5F31D850EC5A9390D95BCF61
            6E299E1A5C6F686CED060586A1929F2947688BABA05977D7BE13F2E88DED9FF8
            5197F354E91DB30F527C8DFE575BC37D779E0E9530D1EEEFEEB76AF5F1DC5938
            4FD94594DC3B4711B2B7263AA6B67A81AA66C3568A6A9909F12441800C31C9A8
            CF57F049008229D1C7FE4F7B33F9D67C90F983BCBE75FCD5EC4DFF00F1D3E3CE
            EBC67DAC5F18F338C871188EC95A5C74F47B4B15B5BAAB702E52BBAC766ECF8A
            B4D4499C94D3E7B2F5274B332BC8CAF0E03AAD29DBE63A2D7FCF67A1BBD3B0BF
            9D27F2E4DF7D7FD2DDAFBF762ED2C5F40C7B9F7AECDD81B97726D4DBCD8BF90F
            92CA6486773F8CA1A9C6624E3B18E2A6713CA862A721DBD26FEFD5E9C88858E6
            07CCFF0093ABABFE775B23F99A6F2F8E9B46B3F9656E7186DF7B23B3F1BBFF00
            B2B03B6B290613B6B7AEDBDAAAB90C060BAF6B32F6DB594A14CE45E6CC622A8A
            B66291569D0956746DF4C8A0001E0475453B67FE149DFCD03AA7063AF7E427F2
            B0DCDBB7B8B0D02503EE1C6ED7EDEEB58B3791849A55C8E5F6726C8DD30534D5
            150A4CAB8DAE9299DCDA20ABA406188D46A3ABF82CD95229D2A7F933FC1CF9C7
            F287F99AEF1FE6F5F36FABB23D0D8F926DDDB87666D1CE606AB67E5F7A6F4DD5
            B59B61E1E9F6FECDC9CBFDE3C46C2D89B3EA2656AEC985A9C9D618ECA4095838
            B520123CBADB90115071033D38FF003F2E89EF1EC6FE715FCB3F7B75D74BF6B6
            FF00D93B470FD2D0EEBDE5B2F616E3DC9B576BC943F27532B5E9B873B8AA1AAC
            7E21A87107EEE513C88529FF0070D979F77EA8BF09EB66FF00E615F0A7AF7F98
            37C51ED2F8C3D8B54D86A4DE74F4D92DA1BC29E9856576C2EC3DBF546B767EF3
            A2A569225AA6C6641745445A94D4514D3440A970C35D366BD69B1F1FBE447F39
            EFF84FFA677E35F647C40CD7CA5F8C541B932B93D8B96DBD45BB73BB431C72B5
            2D515795EAFEC9D9B8ADC153B7F0D9E92415351B7F3B8F5349552BF8FC459F53
            4C486351DBD580A8E39EA6FC8DF995FCE83F9EDE129FE29F46FC2ADC7F1B3E3F
            6E8CAE38767E632F06ECC2EDDCF515056C5511A766F6C6F4C2EDAA74D998AA98
            92A24C2612866ABC84D12AC8640153DD7270075EE1E79EB6EFFE58FF0001F637
            F2DFF89BB13E39ED1CB2EEACD52D5D6EEFECFDF9F63FC3E4DF7D99B8FC1FDE2C
            EC548EEF250E1A922A586871D4EC4B43414B18625CB92EA7C23AAB64E7AD6B3F
            94EF43F7AECCFF00850F7CECECCDE3D29DB1B4BAD772557C9FFEEF761EE5D81B
            930BB233C32BD8DB72AF12D86DD15D410E1F24B95A485E5A730CAE258D495B81
            EF7D3D8F057D6BFE5EAF2FF9D1FF002BADB7FCCCFE2EE436EE0E3C5617E48755
            4393DD7F1FB7A5646210736D4CAF97EB8CFD60059F68761C1491D2CEAC0AD2D5
            AC152A0346755BCBAA2D40AF975F37BA3F815F3B571FB876A37C2BF936372CBB
            D366EDC8F107A73798A5933101DF7869E08F2BFC2FF863E2A1AFA88D1EB44BF6
            CB148B297F1907DB7FE8BC3CBA57E20FA6F0FF00A55FE7D7FFD2D8FCFF003C4F
            8FEDF5EA1EEB3FEBD26D5FCF1FF3BEFCFB1B7F507781FF0012E2FF007AFF00A1
            7A22FEB0D87F11FE5D3DD57F3A6E85A5DBD85DC6FD4DDCAD4B9CCA66B134D02D
            2ED6FB88A7C143433554938FE3DA5629057A04B124906E07B4BFD4CDD3594179
            1D40078FAFFB5EB5FD62DBF1DC7A631FCF0FE3F0E4750F755FF07ED36ADC5FFA
            1FE3DC5FDAAFEA0EF07FE25C5FEF5FF42F5BFEB06DFF00C47F975E3FCF0FE3F1
            E4F50F7593F4B9A4DAA7FF0093DEFDFD41DE070BB8BFDEBFE85EBDFD61B0FE23
            FCBACD0FF3BFE819258208FA8BBA834F51053A0FB5DAA143D4CC90A337FB9FB0
            40CE351FC7B4E792774A906EE2AFDBFF0042F5A1CC5B7FF11FE5D3CEE7FE749D
            11B5772E7B6D56754771D456EDFCAD5E22AEA2929B6C3534B3D238492481A4CE
            472189DBF4EA55240BDBDE8F24EEB4CDDC7FB7FE85EB5FD62DBFF88FF2E8CA7C
            46FE615D6BF31378EEFD99B1B65F606D6AFD9DB6E8B7357556EE8F0F151D5D25
            7645F1B14147FC33275D2B4EB2A163A95574FE6FECAB76D8EEB6854372CA7570
            D24FA57CE9D2EB1DCA1BD24460E339A7F93A3D396CB63F098EAECBE6723478BC
            462A8AB32794CAE52B20A0C662F1B8EA596B32192C8D755C9152D150D0D242F2
            CD2C8CA91C6A598803D9329AAA9F97463D54D50FF36AC3F6353D7EEFF8C7F0A3
            E6BFCA9E92C756D7D1C3DF5D57D69B7715D7BBCA3C555CB4991C9F54C3D83BB7
            696E8ED1C1C4F4F2086BB13432D256B25A9E496EA4DBA70134191D1F0F8CFF00
            27BA8BE5DF56E37B87A632B92CB6D79B2B98DB596A1DCDB7B27B4F79EC9DEDB6
            AA8516E8D87BDF68EE0A4A4CEED5DE3B6EB488EAE8EA2356424329646563AEA8
            789E813F987FCC5FE397C1EDE1F1EF65F79576EA8733F2437F2EC5DA726D8C1A
            E768F6B52A56E271557BF3B06A855D3FF75FAFB1B99DC14147519170E9154564
            60ADAEC3DD6BA3E0A49000360C78B35D486FA35C70CAC39BFE47BF75EEAAD737
            FCD1F083B53BA7AAFAC7E1B7CD7EF7A9E83EC8ADEA6DFBBCBA8FAB36CE6764C1
            BEB1B87C3E76B3118ECBE577C61AA2A8C18CCF52C8CE6155512804FBF74E7866
            80D4007F2E8C67C4CF9ADD49F31B1FD88BB1F0DD83B0FB0BA5F78A6C1EE3E9AE
            E7D9755B07B73AB7745463A1CD62A9772ED8AF6A9BE337062275ABC6E42967A8
            A2AD82ED148DA580F754382457A5FF00587C90D87DB5DC3F237A4F6DD26E3837
            7FC60DCBB0B6AF6154E5F1D15261EBB21D8BB131DD8980936CD6254CD264E922
            C165235A877487C750190060351F75AE823EA7FE609F1DBB77E5FF00C85F833B
            7B379BC3FC84F8E38FDB79DDD3B677363131145BBB6DEE3C650E49B70F5D579A
            A9577463F00F92A7A7C98558E6A39A64D49A1D5CFBAF742B76BFC94D81D3BDB5
            F1C3A6774D1EE3A8DD9F28B766F6D9BD753E231B1D661A8F2BB0B65D66FACD49
            BA2B5EA227C5514986A17581D6398C93D96C01BFBF75EE831F96BF36F68FC4AC
            CF486CFCA753775774EF8F90BB93786D8EB8D87D1FB5317BB77157D66C5DB1FD
            EFDCB555F4D97CEE028A8E868B0C0BEB32B16752A07D3DFBAF7499E99F9C5BA3
            B73B1F6E75D643E0B7CDDE9FA0CF7F11F2F60F6C756ED5DBBD79B7BEC28A5AE4
            39DCAE3B7CE5AAA8FF00883C7E18345349AE760A6C0DFDFBAF752BE4DFCE1AEF
            8CFB972D88AAF885F2EFB8B6BE0765FF007E737DA1D35D77B737375E62F1B045
            92AACB5155E5F29BC70758B95C1D0E2DA7AA8853B058DD34B316B0F75754D54E
            E19E913F15FF0099150FCB8C8F5954EC7F885F32B6A758F6D6DC6DDDB4BBC7B1
            3ACF6E60BAA24DBD3621B3587CA5766A977AE4F234B06E0802A51FF9216795D4
            30506FEFDD5482A483C7A557C8DFE601B43A43B771BF1D3AF3A63BBBE547C89A
            AD9F4DD8D9BEA5E82DBD86CA55EC0EBCAEC8D462B1BBBFB2776EEACEEDBD9BB2
            E8F3B91A4962C653D5D68ADC8344E6284A0D5EFDD6BA05697F9B6ED3ACC66736
            EC1F0FFE7037C93DBBBBB6AED0CA7C517E9378FB4636DE783DE3B8F03BDE0DCA
            F9A1D5357D513E3361E484BB8A3CF35153D4C71C1269966895BDD7BAFFD3577F
            71F66FE7BBBAD80FEBF65BDBFF00B16F73EFD65C7F00EA36FA2B2F51FB7A5457
            60B60D66CADADB793BABAFD6BB0BB8F75E5AB247C7EF510494B9BA1C1C146219
            3FBB04C93A3E3E4F2290348B7D6FED17F8D8DC4B68ED603F97F97AB14B2A28A8
            AF4CEDD61B6930F0E79FB9FAD062EA32B361629FEDF7A176C8D3D147909A1F17
            F7635844A6901D7FA49E2F7F6B4DE5D034283A6FE972787ECE9BBFB8FB37FE7F
            6F5B7FE71EF6FF00EC5FDEBEB2E3F80756FA3B3F322BD48A3D8FB3056E3DBFD3
            6F5C7192C71B0A3DEF727EFE9CFF00CF2DF536B7FB1FE9EDA9AEEE45A4874776
            7CBADC09675A1238F513B9401DB7D96AAC1D177B6782BADF448A275559101B1D
            1228045EC6C79F6AED32919232547F83A4ECA9A9E8A295EAD83F91FB04EF4EF2
            FF00C457B7FF00D6E374CDF53F8FAFB03F3FE36DDBCF9F88DD08B96A819FECFF
            002F47D3F9DCE42B29BF9767656326AEAFC3EC7DE9D8FF001EF6077365A81A48
            A4C6F476F9EF2D83B73B5DEB2BA02B2E371555B4321514F593AB00B4D3386BA9
            20C6BD0BCF13D5A9EDDC16076A6DFC16D9DA78BC6E076B6DCC3E3305B6B0B84A
            6828B0F87DBF8AA282870F8CC552522A5352E368B1F0471C11C602246A00161E
            FDD6BA974F8FA1C77DCB5063A928CD7564B90ACFB2A48294D757D4F8D26AEAA3
            0469F735938450F2BEA760A2E78F7EEBDD6AF590ED1F837F3A7E437F33DDDDF2
            5FE507446C6DA597D839CFE5AFF1C70FBD3B5B686DFCDEDFDABB3986E1EDCEE1
            C3E2F2796A5ABA29B72F7BD4D0C98DAE555F353ED78594943EA68D096A9EAD4A
            529D5B07F28BF94B3FCB0F845D5BBA770EE5C2EECED0EAAABCEFC79EE8CDEDFC
            953E5F1396ECEE96AEFEE8E577363B25492CB4B5F8DDF588A7A2CF524F1B324D
            4F924209FC38BC07553E7D109F8ABBAFE76607E47FF346A5F8BFD3DF1B7B0B61
            C9FCC0F7C5465F33DC5DD7BEFADF7252EE73D55D58B578EA1C2ED7EB7DE74555
            884A0481E3A87A98DDE477063B203EF7EBD3F27C11FAE9E871FE58592DF794F9
            71FCC5333F2AF0F8DD85F3C371E73A2AABB43ABF67CD164BA8F03F1EF05B433B
            85F8EF9EEA2DDDE57C9760E333B07F18FE3592C9454390A7CC24948F49045143
            AB7E9D32FF0000A70A742EFC24FF00B7867F385FFC4C3F147FDE7E2DECDBFBD7
            5B7F817ECEABA5FE286EEF915F263F9A9765743E7A8360FCC9F8B9F34BAABB4F
            E2C76355A24547FDE73F183AFA9F72F50EF8A84433E4BA93B9B08AF88CD50C85
            A18DA68AB157CB00D5BF4EAC382FA67A102B3E5E6D6F9A7F217F930F68E23059
            2D87BEF6BFC96F959D5FDF9D3DB811E0DDBD1FDEBB3FE3A67A877EF58EE7A490
            0904D89C8C667A0A9E62C862E6A7AA8894945BDD68FE2E87FF00E67B91EDEC4F
            CC8FE52D5FD0BB63626F2ED68BB67E522EDDDB7D99BB333B1F65D7C127C7DAB5
            CBBE5372E036F6EACAD1CD4D424BC091D04E2590696D23D43C69D6E9835E8E07
            4B6F6FE64798EC9C163FBFFA23E276CBEA89E0C9B6E3DC9D65F203B1F7B6F4A1
            A88E8DDB1498ADB39EEA6DB38AAF8EA6B42A4C64AC8FC7192CBA88B7BD7543C7
            A301F27988F8D1F22B9200E87EDE3F5E011B033FCFFAFEF7D6D78FE7D15AFE51
            248FE57BF0245C81FECADF525C5EC3FE3D6A2FA8FA7BD75B97FB47FB7A0DBE40
            7C50F97BB0FE52EF8F9A1F037B23A6C6EEEE0D81B0363F7EFC7AF92785DC7FE8
            DFB3C752C59CA6EBCDD3B33B2B641977575CEECC4E2770D4D1BC6F495D8DAA0C
            B248A8C093BEB6BC0741053FF339F96F36E8CC7C5C7FE5CF9EA4FE60B8E4DB79
            BA6EABA9EF2DA71F406E0E8ECCD2EEA15BF24F09F21C615AA6B3AAB67EECC153
            E0B298D3875CF5366B398FA610379DA54F79F5BA675797F97AFFD497F61B37FE
            7AADC7FF00A00E37FF00B657BC86D47CA282BFE9DFFE80EA2EA5A7F1C9FB3FE8
            6EBDF61B37F3BAB725BFF0C1C75BEA7FEFE55BEB7F7BD4F5FECA1D5FE9DEBFF1
            CEB54B2FE37FD9FF004374BAA9A1DA3FE8AF0C0EE8DC7E3FF4939821FF00B874
            1ACBFF007569014311EC70A23039D5ACDCF1A7F3ED3163F56BFA30D29FC6FF00
            F40746A3E9A9C64E1E9FECF485FB0D9BFF003D56E3FF00D0031BFF00DB2BDA8D
            5FF0A83FDEDFFE80E8B08B4A9EF938FA7FD0DD48A2A0D9DFC431D6DD5B989FE2
            38EB0FEE050007FCBE978247651001FC9B1B0F69EE18E86A450E9A7F1B53FE39
            D3E3E928284FECFF0067A5E76FD0ED03DAFD9065DD1B82394EF2CD19238F6263
            E68D1FCCB75495BB1A03228FF55A12FF00D07BB2376A5218380FC6FF00F4075B
            FF0015F56FF57E7D5AA7F24FA6C043DDFDDAD8ACCE572531EAEDBE258F23B6A9
            3070C710DD131578E783766E069999B82A638C01CEA3F4F606E7BF1FF766DDF5
            0102F8AD4A12718F90E8FF0060F03549E196AD338F98F9F578BF2ABFD037FB2D
            BDE5FECD0FF773FD975FF45DBCFF00D340DD5ABF801EBBFE0955FDE415661FF2
            A131A1B8A534E0D50ABF118019B40F71CB713D0A4F54AFF1336FFF0034A93E3B
            6DA93E2D76D6E5A2F8DF59B6E13F1FA8FF00984FC79EBEC9FCB2DBDD5C622365
            474192D83F27B138CDE302E07C270CFBFA9305996A2FB719150751F7AEBDD1CD
            F8BF45DD43E03778D050EE5F98927C98F37C84A7AEDD3F2E7646D18BB8BFD33B
            622B963CBF5C6C1D95D8337531EB58AA0C2FB331B83DC9FDDF9104486B92F2C8
            3DD7BA087F97345FCACA1F831F1721DBF5BF1D32549175260A3C9643E43E2FA4
            709DE35FBB91EAD7B02B3B570F98CBE7EB713BEAA77D0C93E4A985756D3C1525
            9219E58423B6B1D7B3D2A7E07D2F4E2FF30BFE63D59F15F3B34FD1F2D07C7283
            B4B6E6D7DA7B2E97A3687E4CC7B22A1ABB29D3DBD76D6F4AB9F2B90ACEB26C52
            6EBA05C051D2536492071593CAED1A6FAF7456BA476F7CD6A9F921FCC92A3E13
            76FED3C36CC9BE716F17EC3C3F6C7C71D95B96B71BDA27AD3AD06569B6A6E38B
            E53ED3C8E6F682E0C509827ACC563E733B4C044157537BA77C96B5E1D180FE59
            F8F7C6FCBCF9E54FF20F76F6BEF3FE602687A2E4EE3CBF6175E75975975FAF44
            B61F727FA12A4F8E1B73AB3B3FB6B14DD61056FF0017FE215194CA8CF4B9A327
            DE431911DFDD36789F4E879F8754DB521F9E7FCD7E7C1E6773E4370D576C7C64
            6DE38CCBEDAC3E1F0383AC8FE356D58F1106D6CE506ECCE653755356E2C24D55
            2D6E3B0CF4D52C618E39E3513B7BAD7F83A85F0569B67C1F2FFF009B24BB7F35
            B9F279CAAF93DD5326F2A0CE6D7C2E0F0F83CAAFC79D891D151ED6CBE3377EE1
            AEDD58D9F18B1CB2D4D750E1E78AA19A258248D5667F75BCF55B3DD947F0E26F
            F850C7C55ABEAEDC5DA38DF911494BBC7FD98CC0EC0D97B7F37F1CF70760CBD2
            DB8D7AF0F68EEDACDFB80AADA1F20F1FD6E257231984CE5556608D22561A6508
            E7DD6B3D1CFF00E67F8CDF992F939FCB117A4F7A9D97DFB0F687C907EAA9B31D
            5FB7FB3762E44B7484CBBBA9F7953667B7BA92B30B1C5B6F5BD0CD452D7CD254
            D91E248F53FBF75ECF43A742607F99FD1F6D6D7A9F907DADD3BB8BA8A3193FEF
            5E1B6CFC7FDBDB333B581B1D50B8AFB2DCB43F25F7E55E3BC59328CFA71355E4
            4057D17D63DD7BA38DF23D2864F8EBF2023C9D456D1E364E91ED64C8D5E368A9
            B2591A5A16D8B9D5ABA9C7E3AB2BF154990AD8202CD1412D553472B80AD2C6A4
            B8F75EE8B27F2AE836D537F2D6F8434FB3B299FCD6D487E34F56C780CBEE9C16
            336C6E4C962576E520A5ACCDEDCC36E3DDD89C2E4E78BD52D353653210C4C4AA
            4F20018FBAD9AD73C7A2C9DB38AF9F35BF37BB82A7E1AEFDEE1DB5B620DB7D70
            9D8785F94BD49B2B7C7C1CCA6E46DB50FF000EA8F8F5B9E9FBB3AF7BDB05BA62
            C278FF00BC90E271191C0495FA7CB2A546A1EF7D59694F9F44728B01F3487CF9
            DCB0D6F6CEED6FE66EDD7BB1EB76DE4B25F1E7AAD7E0EC5F0296ABB0A3DEBB67
            65E121F93CFD8F3ED19FBD1F012EE7CED4E423DEB16E48F011536264C4C95734
            5EF3F3E9CCF87FD1AFE75FF8AEBFFFD9}
          HightQuality = False
          Transparent = False
          TransparentColor = clWhite
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 299.126160000000000000
          Top = 175.740260000000000000
          Width = 94.488218270000000000
          Height = 18.897674560000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Date')
          ParentFont = False
        end
        object Line2: TfrxLineView
          AllowVectorExport = True
          Left = 74.811068120000000000
          Top = 175.740261300000000000
          Height = 86.929196690000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line19: TfrxLineView
          AllowVectorExport = True
          Left = 394.834874440000000000
          Top = 175.740255340000000000
          Height = 45.354372650000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 396.173470000000000000
          Top = 175.740260000000000000
          Width = 94.488218270000000000
          Height = 18.897674560000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Date')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 492.220780000000000000
          Top = 175.740260000000000000
          Width = 94.488218270000000000
          Height = 18.897674560000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Date')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 589.268090000000000000
          Top = 175.740260000000000000
          Width = 94.488218270000000000
          Height = 18.897674560000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Date')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 686.315400000000000000
          Top = 175.740260000000000000
          Width = 94.488218270000000000
          Height = 18.897674560000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Date')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 784.465060000000000000
          Top = 175.740260000000000000
          Width = 94.488218270000000000
          Height = 18.897674560000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Date')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 881.732840000000000000
          Top = 175.740260000000000000
          Width = 94.488218270000000000
          Height = 18.897674560000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Date')
          ParentFont = False
        end
        object Line20: TfrxLineView
          AllowVectorExport = True
          Left = 490.661720000000000000
          Top = 175.740260000000000000
          Height = 45.354372650000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line21: TfrxLineView
          AllowVectorExport = True
          Left = 588.149970000000000000
          Top = 175.740260000000000000
          Height = 45.354372650000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line22: TfrxLineView
          AllowVectorExport = True
          Left = 684.976810000000000000
          Top = 175.740260000000000000
          Height = 45.354372650000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line23: TfrxLineView
          AllowVectorExport = True
          Left = 783.024120000000000000
          Top = 175.740260000000000000
          Height = 45.354372650000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line24: TfrxLineView
          AllowVectorExport = True
          Left = 881.071430000000000000
          Top = 175.740260000000000000
          Height = 45.354372650000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line25: TfrxLineView
          AllowVectorExport = True
          Left = 978.898270000000000000
          Top = 175.740260000000000000
          Height = 49.133902650000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line26: TfrxLineView
          AllowVectorExport = True
          Left = 394.834880000000000000
          Top = 243.771800000000000000
          Height = 18.897637800000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line27: TfrxLineView
          AllowVectorExport = True
          Left = 490.582677165354000000
          Top = 243.771800000000000000
          Height = 18.897637800000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line28: TfrxLineView
          AllowVectorExport = True
          Left = 588.094488188976000000
          Top = 243.771800000000000000
          Height = 18.897637800000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line29: TfrxLineView
          AllowVectorExport = True
          Left = 684.850393700787000000
          Top = 243.771800000000000000
          Height = 18.897637800000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line30: TfrxLineView
          AllowVectorExport = True
          Left = 783.118110236220000000
          Top = 245.551330000000000000
          Height = 18.897637800000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line31: TfrxLineView
          AllowVectorExport = True
          Left = 881.007874015748000000
          Top = 243.771800000000000000
          Height = 18.897637800000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line32: TfrxLineView
          AllowVectorExport = True
          Left = 234.330860000000000000
          Top = 177.637910000000000000
          Height = 86.929196690000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 237.330860000000000000
          Top = 209.756030000000000000
          Width = 56.692950730000000000
          Height = 18.897674560000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Hours')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 34.015764040000000000
        Top = 343.937230000000000000
        Width = 980.410082000000000000
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
        RowCount = 0
        object Shape2: TfrxShapeView
          AllowVectorExport = True
          Width = 978.897811100000000000
          Height = 34.015764040000000000
          Frame.Typ = []
        end
        object frxDBDataset1RoomNumber: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 1.779530000000000000
          Top = 2.000000500000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          StretchMode = smActualHeight
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'RoomNumber'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDataset1."RoomNumber"]')
          ParentFont = False
        end
        object frxDBDataset1RoomName: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 78.370130000000000000
          Top = 2.000000500000000000
          Width = 151.181200000000000000
          Height = 18.897650000000000000
          StretchMode = smActualHeight
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'RoomName'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDataset1."RoomName"]')
          ParentFont = False
        end
        object Line11: TfrxLineView
          AllowVectorExport = True
          Left = 394.960629921260000000
          Height = 34.015748030000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line12: TfrxLineView
          AllowVectorExport = True
          Left = 490.582677165354000000
          Height = 34.015748030000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line13: TfrxLineView
          AllowVectorExport = True
          Left = 588.094488188976000000
          Height = 34.015748030000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line14: TfrxLineView
          AllowVectorExport = True
          Left = 684.850393700787000000
          Height = 34.015748030000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line15: TfrxLineView
          AllowVectorExport = True
          Left = 783.118110236220000000
          Height = 34.015748030000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line17: TfrxLineView
          AllowVectorExport = True
          Left = 74.834645670000000000
          Height = 34.015757800000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line18: TfrxLineView
          AllowVectorExport = True
          Left = 881.007874015748000000
          Height = 34.015748030000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line3: TfrxLineView
          AllowVectorExport = True
          Left = 298.582699130000000000
          Height = 34.015764040000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line33: TfrxLineView
          AllowVectorExport = True
          Left = 234.330708661417000000
          Top = -0.220470000000000000
          Height = 34.015764040000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object frxDBDataset1Hours: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 234.330860000000000000
          Top = 2.000000500000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = '%2.1n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDataset1."Hours"]')
          ParentFont = False
        end
      end
    end
    object Page2: TfrxReportPage
      PaperWidth = 215.900000000000000000
      PaperHeight = 279.400000000000000000
      PaperSize = 1
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object PageHeader2: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        Height = 34.015770000000000000
        Top = 18.897650000000000000
        Width = 740.409927000000000000
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 6.559060190000000000
          Top = 13.779529340000000000
          Width = 60.472478830000000000
          Height = 18.897649770000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Room #')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 71.590600000000000000
          Top = 14.000000000000000000
          Width = 188.976498830000000000
          Height = 18.897649770000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Room Name')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 263.567100000000000000
          Top = 13.779530000000000000
          Width = 340.157698830000000000
          Height = 18.897649770000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Task')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 613.031850000000000000
          Top = -0.118120000000000000
          Width = 52.913383390000000000
          Height = 34.015769770000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Task Qty')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 675.976614720000000000
          Width = 56.692913390000000000
          Height = 34.015769770000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Est. Hours')
          ParentFont = False
        end
        object Line34: TfrxLineView
          AllowVectorExport = True
          Left = 70.811069020000000000
          Top = 0.000000389999999999
          Height = 34.015748030000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line35: TfrxLineView
          AllowVectorExport = True
          Left = 262.567100000000000000
          Height = 34.015748030000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line37: TfrxLineView
          AllowVectorExport = True
          Left = 606.724800000000000000
          Height = 34.015748030000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line38: TfrxLineView
          AllowVectorExport = True
          Left = 672.197280000000000000
          Height = 34.015748030000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
      end
      object MasterData2: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        Height = 18.897650000000000000
        Top = 158.740260000000000000
        Width = 740.409927000000000000
        DataSet = frxDBDataset2
        DataSetName = 'frxDBDataset2'
        RowCount = 0
        object frxDBDataset2Task: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 263.567190950000000000
          Width = 340.157516930000000000
          Height = 18.897650000000000000
          StretchMode = smActualHeight
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Task'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDataset2."Task"]')
          ParentFont = False
        end
        object frxDBDataset2TaskQty: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 609.252320000000000000
          Width = 56.692913390000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'TaskQty'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDataset2."TaskQty"]')
          ParentFont = False
        end
        object frxDBDataset2EstHours: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 675.976614720000000000
          Width = 56.692913390000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.FormatStr = '%2.1f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDataset2."EstHours"]')
          ParentFont = False
        end
        object Line40: TfrxLineView
          AllowVectorExport = True
          Left = 262.567100000000000000
          Height = 18.897628030000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line42: TfrxLineView
          AllowVectorExport = True
          Left = 606.724800000000000000
          Height = 18.897628030000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line43: TfrxLineView
          AllowVectorExport = True
          Left = 672.197280000000000000
          Height = 18.897628030000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo39: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 6.559079135000000000
          Width = 60.472440940000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'RoomNumber'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDataset2."RoomNumber"]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 71.590661660000000000
          Width = 188.976375510000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'RoomName'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDataset2."RoomName"]')
          ParentFont = False
        end
        object Line39: TfrxLineView
          AllowVectorExport = True
          Left = 70.811069020000000000
          Height = 18.897628030000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 113.385900000000000000
        Width = 740.409927000000000000
        Condition = 'frxDBDataset2."RoomNumber"'
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        Height = 22.677165350000000000
        Top = 200.315090000000000000
        Width = 740.409927000000000000
        object Memo41: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 609.252320000000000000
          Top = 2.000000000000000000
          Width = 56.692913390000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDataset2."TaskQty">,MasterData2)]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 675.976614720000000000
          Top = 2.000000000000000000
          Width = 56.692913390000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.FormatStr = '%2.1f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDataset2."EstHours">,MasterData2)]')
          ParentFont = False
        end
        object Line47: TfrxLineView
          AllowVectorExport = True
          Left = 606.724800000000000000
          Height = 22.677165350000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line48: TfrxLineView
          AllowVectorExport = True
          Left = 672.197280000000000000
          Height = 22.677165350000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
      end
    end
  end
  object frxDBDataset1: TfrxDBDataset
    UserName = 'frxDBDataset1'
    CloseDataSource = False
    DataSource = dsProgressReport
    BCDToCurrency = False
    DataSetOptions = []
    Left = 864
    Top = 338
    FieldDefs = <
      item
        FieldName = 'ID'
        FieldAlias = 'ID'
      end
      item
        FieldName = 'JobID'
        FieldAlias = 'JobID'
      end
      item
        FieldName = 'RoomTypeID'
        FieldAlias = 'RoomTypeID'
      end
      item
        FieldName = 'RoomNumber'
        FieldAlias = 'RoomNumber'
      end
      item
        FieldName = 'RoomName'
        FieldAlias = 'RoomName'
      end
      item
        FieldName = 'LoggedBy'
        FieldAlias = 'LoggedBy'
      end
      item
        FieldName = 'LoggedDate'
        FieldAlias = 'LoggedDate'
      end
      item
        FieldName = 'PercentageComplete'
        FieldAlias = 'PercentageComplete'
      end
      item
        FieldName = 'PreviousLoggedBy'
        FieldAlias = 'PreviousLoggedBy'
      end
      item
        FieldName = 'PreviousLoggedDate'
        FieldAlias = 'PreviousLoggedDate'
      end
      item
        FieldName = 'JobNum'
        FieldAlias = 'JobNum'
      end
      item
        FieldName = 'Part'
        FieldAlias = 'Part'
      end
      item
        FieldName = 'Sales_Initial'
        FieldAlias = 'Sales_Initial'
      end
      item
        FieldName = 'Job_Name'
        FieldAlias = 'Job_Name'
      end
      item
        FieldName = 'Contractor'
        FieldAlias = 'Contractor'
      end
      item
        FieldName = 'Buyer'
        FieldAlias = 'Buyer'
      end
      item
        FieldName = 'Owner'
        FieldAlias = 'Owner'
      end
      item
        FieldName = 'ProjectID'
        FieldAlias = 'ProjectID'
      end
      item
        FieldName = 'Street_Num'
        FieldAlias = 'Street_Num'
      end
      item
        FieldName = 'Street_Name'
        FieldAlias = 'Street_Name'
      end
      item
        FieldName = 'SuitePOBox'
        FieldAlias = 'SuitePOBox'
      end
      item
        FieldName = 'Job_Location'
        FieldAlias = 'Job_Location'
      end
      item
        FieldName = 'State'
        FieldAlias = 'State'
      end
      item
        FieldName = 'Zip'
        FieldAlias = 'Zip'
      end
      item
        FieldName = 'Hours'
        FieldAlias = 'Hours'
      end>
  end
  object qryProgressReport: TFDQuery
    Connection = dmInstallTaskTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      ''
      'SELECT JR.ID'
      #9',JR.NewJobID'
      #9',JR.RoomTypeID'
      #9',JR.RoomNumber'
      #9',JR.RoomName'
      #9',JR.LoggedBy'
      #9',JR.LoggedDate'
      #9',JR.CosmeticPart'
      #9',CL.PercentageComplete'
      #9',CL.LoggedBy AS PreviousLoggedBy'
      #9',CL.LoggedDate AS PreviousLoggedDate'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Sales_Initial'
      #9',JD.Job_Name'
      #9',C.Name AS Contractor'
      #9',JD.Buyer'
      #9',JD.Owner'
      #9',JD.ProjectID'
      #9',CTL.Street_Num'
      #9',CTL.Street_Name'
      #9',CTL.SuitePOBox'
      #9',JD.Job_Location'
      #9',CTL.State'
      #9',CTL.Zip'
      #9',H.Hours'
      'FROM InstallJobRooms JR'
      #9'INNER JOIN PCJobData JD ON JD.ID = JR.NewJobID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      #9'LEFT OUTER JOIN ('
      #9#9'SELECT ID'
      #9#9#9#9',RoomID'
      #9#9#9#9',PercentageComplete'
      #9#9#9#9',LoggedBy'
      #9#9#9#9',LoggedDate'
      #9#9'FROM dbo.ChangeLog_InstallRooms AS CLG'
      #9#9'WHERE ('
      #9#9#9#9'ID IN ('
      #9#9#9#9#9'SELECT MAX(ID) AS MaxID'
      #9#9#9#9#9'FROM dbo.ChangeLog_InstallRooms AS CL2'
      #9#9#9#9#9'WHERE (CLG.RoomID = RoomID)'
      #9#9#9#9#9'GROUP BY RoomID'
      #9#9#9#9#9')'
      #9#9#9#9')'
      #9#9') AS CL ON CL.RoomID = JR.ID'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT R.ID, (SUM(T.TaskQty * M.TimePerTask) / 60.0) AS Hours'
      #9#9' FROM InstallJobRooms R '
      #9#9#9'INNER JOIN InstallJobTasks T ON T.JobRoomID = R.ID '
      #9#9#9'LEFT OUTER JOIN InstallTaskTimes M ON M.TaskID = T.TaskID '
      #9' '#9'GROUP BY R.ID) H ON H.ID = JR.ID'
      'WHERE JR.NewJobID = @JOBID'
      'ORDER BY JR.RoomNumber')
    Left = 968
    Top = 266
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 411055
      end>
  end
  object dsProgressReport: TDataSource
    DataSet = qryProgressReport
    Left = 968
    Top = 314
  end
  object frxPDFExport1: TfrxPDFExport
    ShowDialog = False
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    InteractiveFormsFontSubset = 'A-Z,a-z,0-9,#43-#47 '
    OpenAfterExport = False
    PrintOptimized = False
    Outline = False
    Background = False
    Quality = 95
    Author = 'FastReport'
    Subject = 'FastReport PDF export'
    Creator = 'FastReport'
    ProtectionFlags = [ePrint, eModify, eCopy, eAnnot]
    HideToolbar = False
    HideMenubar = False
    HideWindowUI = False
    FitWindow = False
    CenterWindow = False
    PrintScaling = False
    PdfA = False
    PDFStandard = psNone
    PDFVersion = pv17
    PDFColorSpace = csDeviceRGB
    Left = 464
    Top = 482
  end
  object qryAllTasks: TFDQuery
    Connection = dmInstallTaskTracking.conMPCS
    SQL.Strings = (
      'DECLARE @JOBID INT =:JobID'
      'SELECT '
      #9'JR.ID'
      #9',JR.NewJobID'
      #9',JR.RoomNumber'
      #9',JR.RoomName'
      #9',JR.CosmeticPart'
      #9',JT.TaskID'
      #9',T.Description AS Task'
      #9',JT.TaskQty'
      #9',SUM(JT.TaskQty * M.TimePerTask) AS EstMinutes'
      #9',SUM(JT.TaskQty * M.TimePerTask) / 60.0 AS EstHours'
      'FROM InstallJobRooms JR '
      #9'INNER JOIN PCJobData JD ON JD.ID = JR.JobID'
      #9'INNER JOIN InstallJobTasks JT ON JT.JobRoomID = JR.ID '
      #9'INNER JOIN InstallTasks T ON T.ID = JT.TaskID'
      #9'LEFT OUTER JOIN InstallTaskTimes M ON M.TaskID = JT.TaskID '
      'WHERE JR.NewJobID = @JOBID AND JT.TaskQty > 0'
      'GROUP BY '
      #9'JR.ID'
      #9',JR.NewJobID'
      #9',JR.RoomNumber'
      #9',JR.RoomName'
      #9',JR.CosmeticPart'
      #9',JT.TaskID'
      #9',T.Description'
      #9',JT.TaskQty')
    Left = 864
    Top = 448
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 410899
      end>
  end
  object frxDBDataset2: TfrxDBDataset
    UserName = 'frxDBDataset2'
    CloseDataSource = False
    DataSet = qryAllTasks
    BCDToCurrency = False
    DataSetOptions = []
    Left = 864
    Top = 385
    FieldDefs = <
      item
        FieldName = 'ID'
        FieldAlias = 'ID'
      end
      item
        FieldName = 'JobID'
        FieldAlias = 'JobID'
      end
      item
        FieldName = 'RoomNumber'
        FieldAlias = 'RoomNumber'
      end
      item
        FieldName = 'RoomName'
        FieldAlias = 'RoomName'
      end
      item
        FieldName = 'TaskID'
        FieldAlias = 'TaskID'
      end
      item
        FieldName = 'Task'
        FieldAlias = 'Task'
      end
      item
        FieldName = 'TaskQty'
        FieldAlias = 'TaskQty'
      end
      item
        FieldName = 'EstMinutes'
        FieldAlias = 'EstMinutes'
      end
      item
        FieldName = 'EstHours'
        FieldAlias = 'EstHours'
      end>
  end
  object updEstimatedComplete: TFDCommand
    Connection = dmInstallTaskTracking.conMPCS
    CommandText.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @DATE DATETIME = :EstimateCompleteDate'
      'DECLARE @USERID VARCHAR(25) = :EstimateCompleteBy'
      ''
      ';WITH Estimate AS '
      
        #9'(SELECT @JOBID AS JobID, @DATE AS EstimateCompleteDate, @USERID' +
        ' AS EstimateCompleteBy)'
      ''
      ' MERGE InstallJobsInfo su'
      ' USING Estimate sa'
      #9'ON su.JobID = sa.JobID'
      ' WHEN MATCHED '
      #9'THEN UPDATE '
      #9#9'SET su.EstimateCompleteDate = sa.EstimateCompleteDate'
      #9#9#9',su.EstimateCompleteBy = sa.EstimateCompleteBy'
      ''
      ' WHEN NOT MATCHED BY TARGET THEN'
      #9'INSERT (JobID, EstimateCompleteDate, EstimateCompleteBy)'
      
        #9'VALUES (sa.JobID, sa.EstimateCompleteDate, sa.EstimateCompleteB' +
        'y);')
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ESTIMATECOMPLETEDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ESTIMATECOMPLETEBY'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 680
    Top = 434
  end
end
