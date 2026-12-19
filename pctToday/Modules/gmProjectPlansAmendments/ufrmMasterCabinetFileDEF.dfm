object frmMasterCabinetFileDEF: TfrmMasterCabinetFileDEF
  Left = 0
  Top = 0
  Caption = 'Master Cabinet File Data Entry'
  ClientHeight = 834
  ClientWidth = 553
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
    Width = 553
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
      Images = dmProjectTimeline.ButtonImageList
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
    object btnNew: TcxButton
      Left = 115
      Top = 9
      Width = 100
      Height = 25
      Action = acNew
      TabOrder = 1
    end
  end
  object pnlArchitectural: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 553
    Height = 199
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Master Cabinet File Change DEF'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object cxLabel1: TcxLabel
      Left = 31
      Top = 24
      Caption = 'Version'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 73
    end
    object cxLabel2: TcxLabel
      Left = 10
      Top = 53
      Caption = 'Comments'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 73
    end
    object cxLabel3: TcxLabel
      Left = 2
      Top = 164
      Caption = 'Logged Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 73
    end
    object cxLabel4: TcxLabel
      Left = 344
      Top = 164
      Caption = 'Logged By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 3
      AnchorX = 404
    end
    object edtLoggedBy: TcxDBTextEdit
      Left = 410
      Top = 163
      DataBinding.DataField = 'LoggedBy'
      DataBinding.DataSource = dsMasterCabinetFile
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 121
    end
    object edtLoggedDate: TcxDBDateEdit
      Left = 79
      Top = 163
      DataBinding.DataField = 'LoggedDate'
      DataBinding.DataSource = dsMasterCabinetFile
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 121
    end
    object mComments: TcxDBMemo
      Left = 79
      Top = 52
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dsMasterCabinetFile
      TabOrder = 5
      Height = 105
      Width = 452
    end
    object edtVersion: TcxDBCurrencyEdit
      Left = 79
      Top = 23
      DataBinding.DataField = 'Version'
      DataBinding.DataSource = dsMasterCabinetFile
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 74
    end
    object cxLabel5: TcxLabel
      Left = 166
      Top = 17
      AutoSize = False
      Caption = 'Link to Master File'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 9
      Height = 35
      Width = 64
      AnchorX = 230
    end
    object edtMasterFileLink: TcxDBHyperLinkEdit
      Left = 236
      Top = 23
      DataBinding.DataField = 'MasterFileLink'
      DataBinding.DataSource = dsMasterCabinetFile
      Properties.UsePrefix = upNever
      TabOrder = 6
      Width = 295
    end
  end
  object pnlPlanNotes: TJvCaptionPanel
    Left = 0
    Top = 337
    Width = 553
    Height = 497
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Plan Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdPlans: TcxGrid
      Left = 1
      Top = 24
      Width = 545
      Height = 466
      Align = alClient
      TabOrder = 0
      object tvPlans: TcxGridDBTableView
        OnCellDblClick = tvPlansCellDblClick
        OnEditing = tvPlansEditing
        DataController.DataSource = dsPlans
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvPlansPlan
          end>
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProjectTimeline.styOddRow
        object tvPlansSortOrder: TcxGridDBColumn
          Caption = 'Plan Sort Order'
          DataBinding.FieldName = 'SortOrder'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 65
        end
        object tvPlansMasterCabinetFileID: TcxGridDBColumn
          Caption = 'Master Cabinet File ID'
          DataBinding.FieldName = 'MasterCabinetFileID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvPlansID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvPlansProjectID: TcxGridDBColumn
          Caption = 'Project ID'
          DataBinding.FieldName = 'ProjectID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvPlansPlanID: TcxGridDBColumn
          Caption = 'Plan ID'
          DataBinding.FieldName = 'PlanID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvPlansPlan: TcxGridDBColumn
          DataBinding.FieldName = 'Plan'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvPlansOverallStatus: TcxGridDBColumn
          Caption = 'Overall Status'
          DataBinding.FieldName = 'OverallStatus'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvMasterPCOStatusIDStylesGetContentStyle
          Width = 110
        end
        object tvPlansBaseDrawingsStatus: TcxGridDBColumn
          Caption = 'Base Drawings Status'
          DataBinding.FieldName = 'BaseDrawingsStatus'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvMasterPCOStatusIDStylesGetContentStyle
          Width = 110
        end
        object tvPlansMerchandisingDrawingsStatus: TcxGridDBColumn
          Caption = 'Merchandising Drawings Status'
          DataBinding.FieldName = 'MerchandisingDrawingsStatus'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvMasterPCOStatusIDStylesGetContentStyle
          Width = 110
        end
        object tvPlansReverseDrawingsStatus: TcxGridDBColumn
          Caption = 'Reverse Drawings Status'
          DataBinding.FieldName = 'ReverseDrawingsStatus'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvMasterPCOStatusIDStylesGetContentStyle
          Width = 110
        end
      end
      object lvPlans: TcxGridLevel
        GridView = tvPlans
      end
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 240
    Width = 553
    Height = 97
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Category Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object grdMaster: TcxGrid
      Left = 1
      Top = 24
      Width = 545
      Height = 66
      Align = alClient
      TabOrder = 0
      object tvMaster: TcxGridDBTableView
        OnCellDblClick = tvMasterCellDblClick
        OnEditing = tvMasterEditing
        DataController.DataSource = dsMasterCabinetFile
        DataController.KeyFieldNames = 'ID'
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsSelection.InvertSelect = False
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        object tvMasterID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvMasterProjectID: TcxGridDBColumn
          DataBinding.FieldName = 'ProjectID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvMasterVersion: TcxGridDBColumn
          DataBinding.FieldName = 'Version'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvMasterPCOStatusID: TcxGridDBColumn
          Caption = 'Overall Status'
          DataBinding.FieldName = 'OverallStatus'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvMasterPCOStatusIDStylesGetContentStyle
          Width = 110
        end
        object tvMasterBaseDrawings: TcxGridDBColumn
          Caption = 'Base Drawings Status'
          DataBinding.FieldName = 'BaseDrawings'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvMasterPCOStatusIDStylesGetContentStyle
          Width = 110
        end
        object tvMasterMerchandisingDrawings: TcxGridDBColumn
          Caption = 'Merch. Drawings Status'
          DataBinding.FieldName = 'MerchandisingDrawings'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvMasterPCOStatusIDStylesGetContentStyle
          Width = 110
        end
        object tvMasterReverseDrawings: TcxGridDBColumn
          Caption = 'Reverse Drawings Status'
          DataBinding.FieldName = 'ReverseDrawings'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvMasterPCOStatusIDStylesGetContentStyle
          Width = 110
        end
      end
      object lvMaster: TcxGridLevel
        GridView = tvMaster
      end
    end
  end
  object alDB: TActionList
    Images = dmProjectTimeline.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 240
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
      Caption = 'New Version'
      OnExecute = acNewExecute
    end
  end
  object datMasterCabinetFile: TFDQuery
    BeforePost = datMasterCabinetFileBeforePost
    AfterPost = datMasterCabinetFileAfterPost
    OnNewRecord = datMasterCabinetFileNewRecord
    Connection = dmProjectTimeline.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ProjectMasterCabinetFile'
      'WHERE ID = :MasterCabinetFileID'
      '')
    Left = 224
    Top = 103
    ParamData = <
      item
        Name = 'MASTERCABINETFILEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 35
      end>
    object datMasterCabinetFileID: TFDAutoIncField
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object datMasterCabinetFileProjectID: TIntegerField
      FieldName = 'ProjectID'
      Origin = 'ProjectID'
    end
    object datMasterCabinetFileVersion: TIntegerField
      FieldName = 'Version'
      Origin = 'Version'
    end
    object datMasterCabinetFileComments: TStringField
      FieldName = 'Comments'
      Origin = 'Comments'
      Size = 500
    end
    object datMasterCabinetFileLoggedDate: TSQLTimeStampField
      FieldName = 'LoggedDate'
      Origin = 'LoggedDate'
    end
    object datMasterCabinetFileLoggedBy: TStringField
      FieldName = 'LoggedBy'
      Origin = 'LoggedBy'
      Size = 50
    end
    object datMasterCabinetFilePCOStatusID: TIntegerField
      FieldName = 'PCOStatusID'
      Origin = 'PCOStatusID'
    end
    object datMasterCabinetFileBaseDrawingsStatusID: TIntegerField
      FieldName = 'BaseDrawingsStatusID'
      Origin = 'BaseDrawingsStatusID'
    end
    object datMasterCabinetFileMerchDrawingsStatusID: TIntegerField
      FieldName = 'MerchDrawingsStatusID'
      Origin = 'MerchDrawingsStatusID'
    end
    object datMasterCabinetFileReverseDrawingsStatusID: TIntegerField
      FieldName = 'ReverseDrawingsStatusID'
      Origin = 'ReverseDrawingsStatusID'
    end
    object datMasterCabinetFileBaseDrawings: TStringField
      FieldKind = fkLookup
      FieldName = 'BaseDrawings'
      LookupDataSet = qryPCOStatus
      LookupKeyFields = 'ID'
      LookupResultField = 'Description'
      KeyFields = 'BaseDrawingsStatusID'
      ProviderFlags = []
      Lookup = True
    end
    object datMasterCabinetFileMerchandisingDrawings: TStringField
      FieldKind = fkLookup
      FieldName = 'MerchandisingDrawings'
      LookupDataSet = qryPCOStatus
      LookupKeyFields = 'ID'
      LookupResultField = 'Description'
      KeyFields = 'MerchDrawingsStatusID'
      ProviderFlags = []
      Lookup = True
    end
    object datMasterCabinetFileReverseDrawings: TStringField
      FieldKind = fkLookup
      FieldName = 'ReverseDrawings'
      LookupDataSet = qryPCOStatus
      LookupKeyFields = 'ID'
      LookupResultField = 'Description'
      KeyFields = 'ReverseDrawingsStatusID'
      ProviderFlags = []
      Lookup = True
    end
    object datMasterCabinetFileOverallStatus: TStringField
      FieldKind = fkLookup
      FieldName = 'OverallStatus'
      LookupDataSet = qryPCOStatus
      LookupKeyFields = 'ID'
      LookupResultField = 'Description'
      KeyFields = 'PCOStatusID'
      ProviderFlags = []
      Lookup = True
    end
  end
  object dsMasterCabinetFile: TDataSource
    DataSet = datMasterCabinetFile
    Left = 336
    Top = 95
  end
  object qryAlreadyExists: TFDQuery
    Connection = dmProjectTimeline.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(Version) As VersionCount'
      'FROM ProjectMasterCabinetFile'
      'WHERE Version = :Version'
      #9'AND ProjectID = :ProjectID')
    Left = 464
    Top = 113
    ParamData = <
      item
        Name = 'VERSION'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 31
      end>
  end
  object cmdAdd: TFDCommand
    Connection = dmProjectTimeline.conMPCS
    CommandText.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      'DECLARE @MASTERCABINETFILEID INT = :MasterCabinetFileID'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      ''
      ';WITH periodsales AS ('
      #9'SELECT '
      #9#9'PP.ProjectID'
      #9#9',PP.ID AS PlanID'
      #9#9',PA.ID AS MasterCabinetFileID'
      #9#9',PA.Version'
      #9'FROM ProjectPlans PP'
      
        #9#9'LEFT OUTER JOIN ProjectPlansMasterCabinetFile PPA ON PPA.Proje' +
        'ctID = PP.ProjectID AND PPA.ID = @MASTERCABINETFILEID'
      
        #9#9'LEFT OUTER JOIN ProjectMasterCabinetFile PA ON PA.ProjectID = ' +
        '@PROJECTID AND PA.ID = @MASTERCABINETFILEID'
      #9'WHERE PP.ProjectID = @PROJECTID'
      #9')'
      ''
      ' MERGE ProjectPlansMasterCabinetFile su'
      ' USING periodsales sa'
      
        #9'ON su.ProjectID = sa.ProjectID AND su.PlanID = sa.PlanID AND su' +
        '.MasterCabinetFileID = sa.MasterCabinetFileID'
      ''
      ' WHEN NOT MATCHED BY TARGET THEN'
      
        #9'INSERT (ProjectID, PlanID, MasterCabinetFileID, LoggedBy, Logge' +
        'dDate)'
      
        #9'VALUES (sa.ProjectID, sa.PlanID, sa.MasterCabinetFileID, @USERI' +
        'D, GETDATE());')
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MASTERCABINETFILEID'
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
    Left = 401
    Top = 64
  end
  object qryPlans: TFDQuery
    Connection = dmProjectTimeline.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT PPA.ID'
      #9',PPA.ProjectID'
      #9',PPA.PlanID'
      #9',PPA.MasterCabinetFileID'
      #9',PP.[Plan]'
      #9',PP.SortOrder'
      #9',S.Description AS OverallStatus'
      #9',B.Description AS BaseDrawingsStatus'
      #9',M.Description AS MerchandisingDrawingsStatus'
      #9',R.Description AS ReverseDrawingsStatus'
      'FROM ProjectPlansMasterCabinetFile PPA'
      #9'INNER JOIN ProjectPlans PP ON PP.ID = PPA.PlanID'
      #9'LEFT OUTER JOIN PCOProjectStatus S ON S.ID = PPA.PCOStatusID'
      
        #9'LEFT OUTER JOIN PCOProjectStatus B ON B.ID = PPA.BaseDrawingsSt' +
        'atusID'
      
        #9'LEFT OUTER JOIN PCOProjectStatus M ON M.ID = PPA.MerchDrawingsS' +
        'tatusID'
      
        #9'LEFT OUTER JOIN PCOProjectStatus R ON R.ID = PPA.ReverseDrawing' +
        'sStatusID'
      'WHERE PPA.MasterCabinetFileID = :MasterCabinetFileID')
    Left = 296
    Top = 488
    ParamData = <
      item
        Name = 'MasterCabinetFileID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsPlans: TDataSource
    DataSet = qryPlans
    Left = 352
    Top = 520
  end
  object qryNextVersion: TFDQuery
    Connection = dmProjectTimeline.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ISNULL(MAX(Version),-1) AS MaxVersion'
      'FROM ProjectMasterCabinetFile'
      'WHERE ProjectID = :ProjectID')
    Left = 128
    Top = 145
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 341
      end>
  end
  object qryPCOStatus: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM PCOProjectStatus ')
    Left = 216
    Top = 161
  end
  object dsPCOStatus: TDataSource
    DataSet = qryPCOStatus
    Left = 320
    Top = 161
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 280
    Top = 9
    PixelsPerInch = 96
    object styApproved: TcxStyle
      AssignedValues = [svColor]
      Color = 5296274
    end
    object styRequested: TcxStyle
      AssignedValues = [svColor]
      Color = 49407
    end
    object styComplete: TcxStyle
      AssignedValues = [svColor]
      Color = clYellow
    end
  end
end
