object frmContractAddendumDEF: TfrmContractAddendumDEF
  Left = 0
  Top = 0
  Caption = 'Base House Contract Data Entry'
  ClientHeight = 824
  ClientWidth = 733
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
    Top = 41
    Width = 733
    Height = 297
    Align = alTop
    Buttons = []
    Caption = 'Base House Contract Entry'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitWidth = 674
    object Label1: TLabel
      Left = 120
      Top = 84
      Width = 65
      Height = 15
      Alignment = taRightJustify
      Caption = 'New Version'
    end
    object Label2: TLabel
      Left = 126
      Top = 171
      Width = 59
      Height = 15
      Alignment = taRightJustify
      Caption = 'Comments'
    end
    object Label3: TLabel
      Left = 118
      Top = 266
      Width = 67
      Height = 15
      Alignment = taRightJustify
      Caption = 'Logged Date'
    end
    object Label4: TLabel
      Left = 409
      Top = 266
      Width = 56
      Height = 15
      Alignment = taRightJustify
      Caption = 'Logged By'
    end
    object Label5: TLabel
      Left = 393
      Top = 55
      Width = 64
      Height = 15
      Alignment = taRightJustify
      Caption = 'Bid Revision'
    end
    object Label6: TLabel
      Left = 112
      Top = 113
      Width = 73
      Height = 15
      Alignment = taRightJustify
      Caption = 'Release Phase'
    end
    object Label7: TLabel
      Left = 92
      Top = 142
      Width = 93
      Height = 15
      Alignment = taRightJustify
      Caption = 'Proposal Revision'
    end
    object Label8: TLabel
      Left = 132
      Top = 26
      Width = 53
      Height = 15
      Alignment = taRightJustify
      Caption = 'File Name'
    end
    object Label9: TLabel
      Left = 158
      Top = 55
      Width = 27
      Height = 15
      Alignment = taRightJustify
      Caption = 'CO #'
    end
    object edtAddendum: TcxDBCurrencyEdit
      Left = 191
      Top = 81
      DataBinding.DataField = 'Addendum'
      DataBinding.DataSource = dsContractAddendum
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 97
    end
    object mComments: TcxDBMemo
      Left = 191
      Top = 168
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dsContractAddendum
      TabOrder = 3
      Height = 89
      Width = 369
    end
    object edtLoggedDate: TcxDBDateEdit
      Left = 191
      Top = 263
      DataBinding.DataField = 'LoggedDate'
      DataBinding.DataSource = dsContractAddendum
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 97
    end
    object edtLoggedBy: TcxDBTextEdit
      Left = 471
      Top = 263
      DataBinding.DataField = 'LoggedBy'
      DataBinding.DataSource = dsContractAddendum
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 89
    end
    object edtBidRevision: TcxDBTextEdit
      Left = 463
      Top = 52
      DataBinding.DataField = 'BidRevision'
      DataBinding.DataSource = dsContractAddendum
      TabOrder = 1
      Width = 97
    end
    object edtReleasePhase: TcxDBTextEdit
      Left = 191
      Top = 110
      DataBinding.DataField = 'ReleasePhase'
      DataBinding.DataSource = dsContractAddendum
      Properties.Alignment.Horz = taCenter
      TabOrder = 2
      Width = 97
    end
    object edtFileName: TcxDBTextEdit
      Left = 191
      Top = 23
      DataBinding.DataField = 'FileName'
      DataBinding.DataSource = dsChangeOrder
      Enabled = False
      Properties.Alignment.Horz = taLeftJustify
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 390
    end
    object edtVersion: TcxDBCurrencyEdit
      Left = 307
      Top = 52
      DataBinding.DataField = 'Version'
      DataBinding.DataSource = dsChangeOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Visible = False
      Width = 80
    end
    object cbChangeOrderID: TcxDBLookupComboBox
      Left = 191
      Top = 52
      DataBinding.DataField = 'ChangeOrderID'
      DataBinding.DataSource = dsContractAddendum
      Properties.Alignment.Horz = taCenter
      Properties.ClearKey = 46
      Properties.GridMode = True
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Version'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsChangeOrder
      TabOrder = 8
      Width = 97
    end
    object edtProposalFilename: TcxDBTextEdit
      Left = 191
      Top = 139
      DataBinding.DataField = 'ProposalFilename'
      DataBinding.DataSource = dsChangeOrder
      Enabled = False
      Properties.Alignment.Horz = taLeftJustify
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 369
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 733
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 674
    DesignSize = (
      733
      41)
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
        Action = acSaveAmendment
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancelAmendment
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
    object btnAddPlan: TcxButton
      Left = 619
      Top = 9
      Width = 100
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Add Plan'
      TabOrder = 1
      OnClick = btnAddPlanClick
      ExplicitLeft = 560
    end
    object btnNew: TcxButton
      Left = 115
      Top = 9
      Width = 100
      Height = 25
      Action = acNew
      TabOrder = 2
    end
  end
  object pnlAmendmentPlanInfo: TJvCaptionPanel
    Left = 0
    Top = 545
    Width = 733
    Height = 279
    Align = alClient
    Buttons = []
    Caption = 'Addendum Plan Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 674
    object grdPlansAmendments: TcxGrid
      Left = 1
      Top = 24
      Width = 725
      Height = 248
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 666
      object tvPlansAmendments: TcxGridDBTableView
        PopupMenu = pmRooms
        OnDblClick = tvPlansAmendmentsDblClick
        OnEditing = tvPlansAmendmentsEditing
        DataController.DataSource = dsPlansContractAddendum
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvPlansAmendmentsPlanName
          end>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProjectTimeline.styOddRow
        object tvPlansAmendmentsSortOrder: TcxGridDBColumn
          Caption = 'Plan Sort Order'
          DataBinding.FieldName = 'SortOrder'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPlansAmendmentsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPlansAmendmentsProjectID: TcxGridDBColumn
          DataBinding.FieldName = 'ProjectID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPlansAmendmentsPlanID: TcxGridDBColumn
          DataBinding.FieldName = 'PlanID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPlansAmendmentsPlanName: TcxGridDBColumn
          DataBinding.FieldName = 'Plan'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvPlansAmendmentsAddendum: TcxGridDBColumn
          DataBinding.FieldName = 'Addendum'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvPlansAmendmentsBaseHouseAmount: TcxGridDBColumn
          Caption = 'New Base House Amount'
          DataBinding.FieldName = 'BaseHouseAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvPlansAmendmentsBaseHouseLF: TcxGridDBColumn
          Caption = 'Base House LF'
          DataBinding.FieldName = 'BaseHouseLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvPlansAmendmentsOCIPAmount: TcxGridDBColumn
          Caption = 'OCIP Deduct Amount'
          DataBinding.FieldName = 'OCIPAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPlansAmendmentsPCOStatus: TcxGridDBColumn
          Caption = 'Status'
          DataBinding.FieldName = 'PCOStatus'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvPlansAmendmentsNotes: TcxGridDBColumn
          Caption = 'Status Notes'
          DataBinding.FieldName = 'StatusNotes'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          HeaderAlignmentHorz = taCenter
          Width = 360
        end
        object tvPlansAmendmentsContractAddendumID: TcxGridDBColumn
          Caption = 'Base House Contract ID'
          DataBinding.FieldName = 'ContractAddendumID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPlansAmendmentsCancelledDate: TcxGridDBColumn
          Caption = 'Cancelled Date'
          DataBinding.FieldName = 'CancelledDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 72
        end
      end
      object lvPlansAmendments: TcxGridLevel
        GridView = tvPlansAmendments
      end
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 338
    Width = 733
    Height = 207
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
    ExplicitWidth = 674
    object grdChangelog: TcxGrid
      Left = 1
      Top = 24
      Width = 725
      Height = 176
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 666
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
        object tvChangelogContractAddendumID: TcxGridDBColumn
          Caption = 'Contract Addendum ID'
          DataBinding.FieldName = 'ContractAddendumID'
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
          Width = 397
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
  object alContractAddendum: TActionList
    Images = dmProjectPlansAmendments.ButtonImageList
    OnUpdate = alContractAddendumUpdate
    Left = 304
    Top = 16
    object acSaveAmendment: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acSaveAmendmentExecute
    end
    object acCancelAmendment: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelAmendmentExecute
    end
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New Version'
      OnExecute = acNewExecute
    end
  end
  object datContractAddendum: TFDQuery
    BeforePost = datContractAddendumBeforePost
    AfterPost = datContractAddendumAfterPost
    OnNewRecord = datContractAddendumNewRecord
    Connection = dmProjectPlansAmendments.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ProjectContractAddendum'
      'WHERE ProjectID = :ProjectID'
      #9'AND ID = :ContractAddendumID')
    Left = 184
    Top = 577
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 22
      end
      item
        Name = 'CONTRACTADDENDUMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsContractAddendum: TDataSource
    DataSet = datContractAddendum
    Left = 182
    Top = 633
  end
  object cmdAdd: TFDCommand
    Connection = dmProjectPlansAmendments.conMPCS
    CommandText.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      'DECLARE @CONTRACTADDENDUMID INT = :ContractAddendumID'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      ''
      ';WITH periodsales AS ('
      #9'SELECT '
      #9#9'PP.ProjectID'
      #9#9',PP.ID AS PlanID'
      #9#9',PA.ID AS ContractAddendumID'
      #9#9',PA.Addendum'
      #9#9',PPA.OCIPAmount'
      #9'FROM ProjectPlans PP'
      
        #9#9'LEFT OUTER JOIN ProjectPlansContractAddendum PPA ON PPA.Projec' +
        'tID = PP.ProjectID AND PPA.ID = @CONTRACTADDENDUMID'
      
        #9#9'LEFT OUTER JOIN ProjectContractAddendum PA ON PA.ProjectID = @' +
        'PROJECTID AND PA.ID = @CONTRACTADDENDUMID'
      #9'WHERE PP.ProjectID = @PROJECTID'
      #9')'
      ''
      ' MERGE ProjectPlansContractAddendum su'
      ' USING periodsales sa'
      
        #9'ON su.ProjectID = sa.ProjectID AND su.PlanID = sa.PlanID AND su' +
        '.ContractAddendumID = sa.ContractAddendumID'
      ''
      ' WHEN NOT MATCHED BY TARGET THEN'
      
        #9'INSERT (ProjectID, PlanID, Addendum, ContractAddendumID, OCIPAm' +
        'ount, LoggedBy, LoggedDate)'
      
        #9'VALUES (sa.ProjectID, sa.PlanID, sa.Addendum, sa.ContractAddend' +
        'umID, OCIPAmount, @USERID, GETDATE());')
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CONTRACTADDENDUMID'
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
    Left = 177
    Top = 688
  end
  object qryAddendumExists: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS AddendumCount'
      'FROM ProjectContractAddendum'
      'WHERE ProjectID = :ProjectID'
      #9'AND Addendum = :Addendum')
    Left = 368
    Top = 131
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ADDENDUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryNextAddendum: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ISNULL(MAX(Addendum),-1) AS MaxAddendum'
      'FROM ProjectContractAddendum'
      'WHERE ProjectID = :ProjectID')
    Left = 184
    Top = 521
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 341
      end>
  end
  object qryPlansContractAddendum: TFDQuery
    AfterOpen = qryPlansContractAddendumAfterOpen
    Connection = dmProjectTimeline.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT'
      #9'PPA.ID'
      #9',PPA.ProjectID'
      #9',PPA.PlanID'
      #9',PPA.ContractAddendumID'
      #9',PPA.Addendum'
      #9',PPA.BaseHouseAmount'
      #9',PPA.BaseHouseLF'
      #9',PPA.OCIPAmount'
      #9',PPA.Notes'
      #9',PPA.CancelledDate'
      #9',PP.[Plan]'
      #9',PP.SortOrder'
      #9',S.Description AS PCOStatus'
      #9',L.Notes AS StatusNotes '
      'FROM ProjectPlansContractAddendum PPA'
      #9'INNER JOIN ProjectPlans PP ON PP.ID = PPA.PlanID'
      ' '#9'LEFT OUTER JOIN ('
      #9#9'SELECT ID'
      #9#9#9',PlansContractAddendumID'
      #9#9#9',PCOStatusID'
      #9#9#9',Notes'
      #9#9'FROM ChangeLog_ProjectPlansContractAddendum AS LF1'
      #9#9'WHERE ('
      #9#9#9#9'ID = ('
      #9#9#9#9#9'SELECT MAX(ID) AS MaxID'
      #9#9#9#9#9'FROM ChangeLog_ProjectPlansContractAddendum AS LF2'
      
        #9#9#9#9#9'WHERE (LF2.PlansContractAddendumID = LF1.PlansContractAdden' +
        'dumID)'
      #9#9#9#9#9'GROUP BY PlansContractAddendumID'
      #9#9#9#9#9')'
      #9#9#9#9')'
      #9#9') AS L ON L.PlansContractAddendumID = PPA.ID'
      #9'LEFT OUTER JOIN PCOProjectStatus S ON S.ID = L.PCOStatusID'
      'WHERE PPA.ProjectID = :ProjectID'
      #9'AND PPA.ContractAddendumID = :ContractAddendumID')
    Left = 465
    Top = 656
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 22
      end
      item
        Name = 'CONTRACTADDENDUMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsPlansContractAddendum: TDataSource
    DataSet = qryPlansContractAddendum
    Left = 553
    Top = 656
  end
  object qryPlans: TFDQuery
    Connection = dmProjectTimeline.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM ProjectPlans')
    Left = 24
    Top = 99
  end
  object dsPlans: TDataSource
    DataSet = qryPlans
    Left = 24
    Top = 155
  end
  object cmdCopyPlanRoom: TFDCommand
    Connection = dmProjectPlansAmendments.conMPCS
    CommandText.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      'DECLARE @CONTRACTADDENDUMID INT = :ContractAddendumID'
      'DECLARE @CURRENT INT'
      'DECLARE @PREVIOUS INT'
      ''
      'SELECT TOP 1 @CURRENT = PPCA.ContractAddendumID'
      
        #9',@PREVIOUS =LAG(PPCA.ContractAddendumID, 1, 0) OVER (ORDER BY P' +
        'PCA.ContractAddendumID)'
      'FROM ProjectPlansContractAddendum  PPCA'
      
        #9'INNER JOIN PlanRooms PR ON PR.ContractAddendumID = PPCA.Contrac' +
        'tAddendumID'
      'WHERE PPCA.ProjectID = @PROJECTID '
      'ORDER BY PPCA.ContractAddendumID DESC, PPCA.PlanID DESC'
      ''
      'BEGIN'
      #9'INSERT INTO mpcs.dbo.PlanRooms'
      #9'SELECT @CONTRACTADDENDUMID AS ContractAddendumID'
      #9#9'  ,PR.RoomNumber'
      #9#9'  ,PR.RoomName'
      #9#9'  ,PR.RoomTypeID'
      #9#9'  ,PR.RoomLocationID'
      #9#9'  ,PR.Notes'
      #9#9'  ,PR.Base'
      #9#9'  ,PR.Upper'
      #9#9'  ,PR.FullHeight'
      #9#9'  ,PR.Island'
      #9#9'  ,PR.Peninsula'
      #9#9'  ,PR.Misc'
      #9#9'  ,PR.Image'
      #9#9'  ,PR.PlanID'
      #9#9'  ,PR.RoomCategoryID'
      #9#9'  ,PR.MainOptional'
      #9#9'  ,PR.Description'
      #9#9'  ,PR.ProjectRoomID'
      #9#9'  ,PR.InstallRoomTypeID'
      #9'FROM ProjectPlansContractAddendum  PPCA'
      
        #9#9'INNER JOIN PlanRooms PR ON PR.PlanID = PPCA.PlanID AND PR.Cont' +
        'ractAddendumID = @PREVIOUS'
      #9'WHERE PPCA.ProjectID = @PROJECTID'
      #9#9'AND PPCA.ContractAddendumID = @PREVIOUS'
      'END')
    ParamData = <
      item
        Name = 'PROJECTID'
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
    Left = 64
    Top = 657
  end
  object qryShowOCIP: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ISNULL(OCIPRequired,0) AS OCIPRequired'
      'FROM mpcs.dbo.ProductProjects'
      'WHERE ID = :ProjectID')
    Left = 480
    Top = 129
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 339
      end>
  end
  object pmRooms: TPopupMenu
    Left = 40
    Top = 249
    object Rooms1: TMenuItem
      Caption = 'Rooms'
      OnClick = Rooms1Click
    end
  end
  object qryChangeOrder: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    SQL.Strings = (
      'SELECT CO.*'
      #9',PBR.FileName AS ProposalFilename'
      #9',ADP.FileName AS ArchiectDesignPlansFilename'
      #9',PBR.Comments AS ProposalComments'
      'FROM ChangeOrders CO'
      
        #9'LEFT OUTER JOIN ProjectBidRevisions PBR ON PBR.ID = CO.BidRevis' +
        'ionID'
      
        #9'LEFT OUTER JOIN ArchitectDesignerPlans ADP ON ADP.ID = PBR.Arch' +
        'itectDesignerPlansID'
      
        'WHERE CO.JobID IN (SELECT ID FROM PCJobData WHERE ProjectID = :P' +
        'rojectID)'
      #9'AND CO.CancelledDate IS NULL')
    Left = 464
    Top = 553
    ParamData = <
      item
        Name = 'PROJECTID'
        ParamType = ptInput
      end>
  end
  object dsChangeOrder: TDataSource
    DataSet = qryChangeOrder
    Left = 552
    Top = 553
  end
  object datChangelog: TFDQuery
    AfterPost = datChangelogAfterPost
    OnNewRecord = datChangelogNewRecord
    Connection = dmProjectPlansAmendments.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ChangeLog_ContractAddendumStatus'
      'WHERE ContractAddendumID = :ContractAddendumID')
    Left = 168
    Top = 417
    ParamData = <
      item
        Name = 'CONTRACTADDENDUMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsChangelog: TDataSource
    DataSet = datChangelog
    Left = 200
    Top = 417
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
    Left = 232
    Top = 417
  end
  object dsPCOStatus: TDataSource
    DataSet = qryPCOStatus
    Left = 264
    Top = 417
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 296
    Top = 417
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
