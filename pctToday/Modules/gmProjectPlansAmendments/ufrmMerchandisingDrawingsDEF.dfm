object frmMerchandisingDrawingsDEF: TfrmMerchandisingDrawingsDEF
  Left = 0
  Top = 0
  Caption = 'Merchandinsing Drawings Data Entry'
  ClientHeight = 820
  ClientWidth = 669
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
    Width = 669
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
    Width = 669
    Height = 199
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Merchandising Drawings Change DEF'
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
      Left = 42
      Top = 24
      Caption = 'Version'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 84
    end
    object cxLabel2: TcxLabel
      Left = 21
      Top = 53
      Caption = 'Comments'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 84
    end
    object cxLabel3: TcxLabel
      Left = 13
      Top = 164
      Caption = 'Logged Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 84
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
      DataBinding.DataSource = dsMerchandisingDrawings
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 121
    end
    object edtLoggedDate: TcxDBDateEdit
      Left = 90
      Top = 163
      DataBinding.DataField = 'LoggedDate'
      DataBinding.DataSource = dsMerchandisingDrawings
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 121
    end
    object mComments: TcxDBMemo
      Left = 90
      Top = 52
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dsMerchandisingDrawings
      TabOrder = 5
      Height = 105
      Width = 441
    end
    object edtVersion: TcxDBCurrencyEdit
      Left = 90
      Top = 23
      DataBinding.DataField = 'Version'
      DataBinding.DataSource = dsMerchandisingDrawings
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 87
    end
  end
  object pnlPlanNotes: TJvCaptionPanel
    Left = 0
    Top = 465
    Width = 669
    Height = 355
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Plan Notes'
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
      Width = 661
      Height = 324
      Align = alClient
      TabOrder = 0
      object tvPlans: TcxGridDBTableView
        OnDblClick = tvPlansDblClick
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
          Width = 55
        end
        object tvPlansMerchandisingDrawingsID: TcxGridDBColumn
          Caption = 'Merchandising Drawings ID'
          DataBinding.FieldName = 'MerchandisingDrawingsID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPlansID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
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
          Width = 55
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
          Width = 55
        end
        object tvPlansPlan: TcxGridDBColumn
          DataBinding.FieldName = 'Plan'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvPlansVersion: TcxGridDBColumn
          DataBinding.FieldName = 'Version'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 108
        end
        object tvPlansPCOStatus: TcxGridDBColumn
          Caption = 'Status'
          DataBinding.FieldName = 'PCOStatus'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 107
        end
        object tvPlansStatusNotes: TcxGridDBColumn
          Caption = 'Status Notes'
          DataBinding.FieldName = 'StatusNotes'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 293
        end
        object tvPlansNotes: TcxGridDBColumn
          DataBinding.FieldName = 'Notes'
          PropertiesClassName = 'TcxTextEditProperties'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 366
        end
        object tvPlansLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'StatusLoggedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPlansLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'StatusLoggedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 70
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
    Width = 669
    Height = 225
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Category Status'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object grdChangelog: TcxGrid
      Left = 1
      Top = 24
      Width = 661
      Height = 194
      Align = alClient
      TabOrder = 0
      object tvChangelog: TcxGridDBTableView
        OnKeyDown = tvChangelogKeyDown
        OnCanFocusRecord = tvChangelogCanFocusRecord
        OnEditing = tvChangelogEditing
        OnEditKeyDown = tvChangelogEditKeyDown
        DataController.DataSource = dsChangelog
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvChangelogPCOStatusID
          end>
        NewItemRow.InfoText = 'Click here to add a new Status'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        Styles.ContentOdd = dmProjectPlansAmendments.styOddRow
        OnColumnHeaderClick = tvChangelogColumnHeaderClick
        OnCustomDrawColumnHeader = tvChangelogCustomDrawColumnHeader
        object tvChangelogID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvChangelogContractAmendmentID: TcxGridDBColumn
          Caption = 'Contract Amendment ID'
          DataBinding.FieldName = 'ContractAmendmentID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvChangelogPCOStatusID: TcxGridDBColumn
          Caption = 'Status'
          DataBinding.FieldName = 'PCOStatusID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsPCOStatus
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvChangelogPCOStatusIDStylesGetContentStyle
          Width = 130
        end
        object tvChangelogNotes: TcxGridDBColumn
          DataBinding.FieldName = 'Notes'
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 330
        end
        object tvChangelogLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvChangelogLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yyyy'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object lvChangelog: TcxGridLevel
        GridView = tvChangelog
      end
    end
  end
  object alDB: TActionList
    Images = dmProjectTimeline.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 160
    Top = 120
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
  object datMerchandisingDrawings: TFDQuery
    BeforePost = datMerchandisingDrawingsBeforePost
    AfterPost = datMerchandisingDrawingsAfterPost
    OnNewRecord = datMerchandisingDrawingsNewRecord
    Connection = dmProjectTimeline.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ProjectMerchandisingDrawings'
      'WHERE ID = :MerchandisingDrawingsID'
      '')
    Left = 304
    Top = 111
    ParamData = <
      item
        Name = 'MerchandisingDrawingsID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsMerchandisingDrawings: TDataSource
    DataSet = datMerchandisingDrawings
    Left = 304
    Top = 167
  end
  object qryAlreadyExists: TFDQuery
    Connection = dmProjectTimeline.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(Version) As VersionCount'
      'FROM ProjectMerchandisingDrawings'
      'WHERE Version = :Version'
      #9'AND ProjectID = :ProjectID')
    Left = 536
    Top = 121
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
      'DECLARE @MerchandisingDrawingsID INT = :MerchandisingDrawingsID'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      ''
      ';WITH periodsales AS ('
      #9'SELECT '
      #9#9'PP.ProjectID'
      #9#9',PP.ID AS PlanID'
      #9#9',PA.ID AS MerchandisingDrawingsID'
      #9#9',PA.Version'
      #9'FROM ProjectPlans PP'
      
        #9#9'LEFT OUTER JOIN ProjectPlansMerchandisingDrawings PPA ON PPA.P' +
        'rojectID = PP.ProjectID AND PPA.ID = @MerchandisingDrawingsID'
      
        #9#9'LEFT OUTER JOIN ProjectMerchandisingDrawings PA ON PA.ProjectI' +
        'D = @PROJECTID AND PA.ID = @MerchandisingDrawingsID'
      #9'WHERE PP.ProjectID = @PROJECTID'
      #9')'
      ''
      ' MERGE ProjectPlansMerchandisingDrawings su'
      ' USING periodsales sa'
      
        #9'ON su.ProjectID = sa.ProjectID AND su.PlanID = sa.PlanID AND su' +
        '.MerchandisingDrawingsID = sa.MerchandisingDrawingsID'
      ''
      ' WHEN NOT MATCHED BY TARGET THEN'
      
        #9'INSERT (ProjectID, PlanID, MerchandisingDrawingsID, LoggedBy, L' +
        'oggedDate)'
      
        #9'VALUES (sa.ProjectID, sa.PlanID, sa.MerchandisingDrawingsID, @U' +
        'SERID, GETDATE());')
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MerchandisingDrawingsID'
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
    Left = 497
    Top = 48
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
      #9',PPA.MerchandisingDrawingsID'
      #9',PPA.Notes'
      #9',PPA.LoggedBy'
      #9',PPA.LoggedDate'
      #9',PP.[Plan]'
      #9',PP.SortOrder'
      #9',S.Description AS PCOStatus'
      #9',L.Notes AS StatusNotes '
      #9',L.LoggedBy AS StatusLoggedBy'
      #9',L.LoggedDate AS StatusLoggedDate'
      'FROM ProjectPlansMerchandisingDrawings PPA'
      #9'INNER JOIN ProjectPlans PP ON PP.ID = PPA.PlanID'
      
        #9'INNER JOIN ProjectPlansMerchandisingDrawings PA ON PA.ID = PPA.' +
        'MerchandisingDrawingsID'
      ' '#9'LEFT OUTER JOIN ('
      #9#9'SELECT *'
      #9#9'FROM ChangeLog_ProjectPlansMerchandisingDrawings AS LF1'
      #9#9'WHERE ('
      #9#9#9#9'ID = ('
      #9#9#9#9#9'SELECT MAX(ID) AS MaxID'
      #9#9#9#9#9'FROM ChangeLog_ProjectPlansMerchandisingDrawings AS LF2'
      
        #9#9#9#9#9'WHERE (LF2.PlansMerchandisingDrawingsID = LF1.PlansMerchand' +
        'isingDrawingsID)'
      #9#9#9#9#9'GROUP BY PlansMerchandisingDrawingsID'
      #9#9#9#9#9')'
      #9#9#9#9')'
      #9#9') AS L ON L.PlansMerchandisingDrawingsID = PPA.ID'
      #9'LEFT OUTER JOIN PCOProjectStatus S ON S.ID = L.PCOStatusID'
      'WHERE PPA.MerchandisingDrawingsID = :MerchandisingDrawingsID')
    Left = 336
    Top = 360
    ParamData = <
      item
        Name = 'MerchandisingDrawingsID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsPlans: TDataSource
    DataSet = qryPlans
    Left = 368
    Top = 360
  end
  object qryNextVersion: TFDQuery
    Connection = dmProjectTimeline.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ISNULL(MAX(Version),-1) AS MaxVersion'
      'FROM ProjectMerchandisingDrawings'
      'WHERE ProjectID = :ProjectID')
    Left = 72
    Top = 145
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 341
      end>
  end
  object datChangelog: TFDQuery
    AfterPost = datChangelogAfterPost
    OnNewRecord = datChangelogNewRecord
    Connection = dmProjectPlansAmendments.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ChangeLog_MerchandisingDrawingsStatus'
      'WHERE MerchandisingDrawingsID = :MerchandisingDrawingsID')
    Left = 64
    Top = 329
    ParamData = <
      item
        Name = 'MERCHANDISINGDRAWINGSID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsChangelog: TDataSource
    DataSet = datChangelog
    Left = 96
    Top = 329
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
    Left = 128
    Top = 329
  end
  object dsPCOStatus: TDataSource
    DataSet = qryPCOStatus
    Left = 160
    Top = 329
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 192
    Top = 329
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
