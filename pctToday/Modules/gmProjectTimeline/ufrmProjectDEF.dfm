object frmProjectDEF: TfrmProjectDEF
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Project Data Entry'
  ClientHeight = 722
  ClientWidth = 940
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
  object pnlProject: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 940
    Height = 166
    Align = alTop
    Buttons = []
    Caption = 'Project'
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
      Left = 63
      Top = 29
      Width = 32
      Height = 13
      Alignment = taRightJustify
      Caption = 'Builder'
    end
    object Label2: TLabel
      Left = 31
      Top = 82
      Width = 64
      Height = 13
      Alignment = taRightJustify
      Caption = 'Project Name'
    end
    object Label3: TLabel
      Left = 362
      Top = 28
      Width = 61
      Height = 13
      Alignment = taRightJustify
      Caption = 'Project Type'
    end
    object Label4: TLabel
      Left = 392
      Top = 55
      Width = 31
      Height = 13
      Alignment = taRightJustify
      Caption = 'Status'
    end
    object Label5: TLabel
      Left = 762
      Top = 29
      Width = 61
      Height = 13
      Alignment = taRightJustify
      Caption = 'Logged Date'
    end
    object Label6: TLabel
      Left = 773
      Top = 56
      Width = 50
      Height = 13
      Alignment = taRightJustify
      Caption = 'Logged By'
    end
    object Label7: TLabel
      Left = 575
      Top = 28
      Width = 40
      Height = 13
      Alignment = taRightJustify
      Caption = 'Location'
    end
    object Label30: TLabel
      Left = 7
      Top = 136
      Width = 88
      Height = 13
      Alignment = taRightJustify
      Caption = 'Project Folder Link'
    end
    object Label31: TLabel
      Left = 18
      Top = 109
      Width = 77
      Height = 13
      Alignment = taRightJustify
      Caption = 'Marketing Name'
    end
    object Label32: TLabel
      Left = 398
      Top = 82
      Width = 25
      Height = 13
      Alignment = taRightJustify
      Caption = 'OCIP'
    end
    object Label33: TLabel
      Left = 55
      Top = 55
      Width = 40
      Height = 13
      Alignment = taRightJustify
      Caption = 'Program'
    end
    object edtProjectName: TcxDBTextEdit
      Left = 101
      Top = 79
      DataBinding.DataField = 'ProjectName'
      DataBinding.DataSource = dsProductProjects
      Properties.Alignment.Horz = taCenter
      TabOrder = 2
      Width = 249
    end
    object cbBuilderID: TcxDBLookupComboBox
      Left = 101
      Top = 25
      DataBinding.DataField = 'BuilderID'
      DataBinding.DataSource = dsProductProjects
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsBuilders
      Properties.OnCloseUp = cbBuilderIDPropertiesCloseUp
      Properties.OnInitPopup = cbBuilderIDPropertiesInitPopup
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 249
    end
    object edtProjectType: TcxDBComboBox
      Left = 429
      Top = 25
      DataBinding.DataField = 'ProjectType'
      DataBinding.DataSource = dsProductProjects
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Cust.'
        'Prod.')
      TabOrder = 4
      Width = 121
    end
    object cbStatus: TcxDBComboBox
      Left = 429
      Top = 52
      DataBinding.DataField = 'Status'
      DataBinding.DataSource = dsProductProjects
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Active'
        'Inactive')
      Properties.OnChange = cbStatusPropertiesChange
      TabOrder = 5
      Width = 121
    end
    object edtStatusLoggedDate: TcxDBDateEdit
      Left = 829
      Top = 26
      DataBinding.DataField = 'StatusLoggedDate'
      DataBinding.DataSource = dsProductProjects
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 90
    end
    object edtStatusLoggedBy: TcxDBTextEdit
      Left = 829
      Top = 53
      DataBinding.DataField = 'StatusLoggedBy'
      DataBinding.DataSource = dsProductProjects
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 90
    end
    object cbProjectLocation: TcxDBLookupComboBox
      Left = 621
      Top = 25
      DataBinding.DataField = 'ProjectLocation'
      DataBinding.DataSource = dsProductProjects
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'City'
      Properties.ListColumns = <
        item
          FieldName = 'City'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsLocations
      TabOrder = 7
      Width = 119
    end
    object edtProjectFolderLink: TcxDBHyperLinkEdit
      Left = 101
      Top = 133
      DataBinding.DataField = 'ProjectFolderLink'
      DataBinding.DataSource = dsProductProjects
      Properties.Alignment.Horz = taCenter
      Properties.UsePrefix = upNever
      TabOrder = 10
      Width = 639
    end
    object edtMarketingName: TcxDBTextEdit
      Left = 101
      Top = 106
      DataBinding.DataField = 'MarketingName'
      DataBinding.DataSource = dsProductProjects
      Properties.Alignment.Horz = taCenter
      TabOrder = 3
      Width = 249
    end
    object edtOCIP: TcxDBCurrencyEdit
      Left = 429
      Top = 79
      DataBinding.DataField = 'OCIP'
      DataBinding.DataSource = dsProductProjects
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = ',0.00 %'
      TabOrder = 6
      Width = 121
    end
    object cbOptionsProgramID: TcxDBLookupComboBox
      Left = 101
      Top = 52
      DataBinding.DataField = 'OptionsProgramID'
      DataBinding.DataSource = dsProductProjects
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsBuilderPrograms
      TabOrder = 1
      Width = 249
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 940
    Height = 41
    Align = alTop
    TabOrder = 1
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
      object btnNew: TToolButton
        Left = 94
        Top = 0
        Action = acNew
      end
    end
    object btnPlans: TButton
      Left = 168
      Top = 9
      Width = 100
      Height = 25
      Caption = 'Add Plans'
      TabOrder = 1
      OnClick = btnPlansClick
    end
    object btnAmendments: TButton
      Left = 326
      Top = 10
      Width = 100
      Height = 25
      Caption = 'Add Amendments'
      TabOrder = 2
      OnClick = btnAmendmentsClick
    end
  end
  object pnlPlans: TJvCaptionPanel
    Left = 0
    Top = 489
    Width = 940
    Height = 233
    Align = alClient
    Buttons = []
    Caption = 'Plans'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdPlansAmendments: TcxGrid
      Left = 1
      Top = 24
      Width = 932
      Height = 202
      Align = alClient
      TabOrder = 0
      object tvPlansAmendments: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsPlansAmendments
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProjectTimeline.styOddRow
        object tvPlansAmendmentsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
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
          DataBinding.IsNullValueType = True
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
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPlansAmendmentsPlan: TcxGridDBColumn
          DataBinding.FieldName = 'Plan'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvPlansAmendmentsPlanName: TcxGridDBColumn
          Caption = 'Plan Name'
          DataBinding.FieldName = 'PlanName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvPlansAmendmentsStructuralOptions: TcxGridDBColumn
          Caption = '# of Structural Options'
          DataBinding.FieldName = 'StructuralOptions'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvPlansAmendmentsVersion: TcxGridDBColumn
          Caption = 'Current Amendment'
          DataBinding.FieldName = 'Version'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Width = 110
        end
        object tvPlansAmendmentsBaseHouseAmount: TcxGridDBColumn
          Caption = 'Current Base House Amount'
          DataBinding.FieldName = 'BaseHouseAmount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvPlansAmendmentsNotes: TcxGridDBColumn
          DataBinding.FieldName = 'Notes'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 330
        end
      end
      object lvPlansAmendments: TcxGridLevel
        GridView = tvPlansAmendments
      end
    end
  end
  object pnlSchedule: TJvCaptionPanel
    Left = 0
    Top = 207
    Width = 940
    Height = 161
    Align = alTop
    Buttons = []
    Caption = 'Schedule'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object Label14: TLabel
      Left = 47
      Top = 127
      Width = 112
      Height = 13
      Caption = 'Field Measure Required'
    end
    object Label22: TLabel
      Left = 87
      Top = 24
      Width = 185
      Height = 13
      Caption = 'Scheduled Cabinet Field Measure'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label23: TLabel
      Left = 101
      Top = 46
      Width = 58
      Height = 13
      Caption = 'Start Range'
    end
    object Label24: TLabel
      Left = 237
      Top = 46
      Width = 32
      Height = 13
      Caption = 'Weeks'
    end
    object Label25: TLabel
      Left = 107
      Top = 73
      Width = 52
      Height = 13
      Caption = 'End Range'
    end
    object Label26: TLabel
      Left = 237
      Top = 73
      Width = 32
      Height = 13
      Caption = 'Weeks'
    end
    object Label27: TLabel
      Left = 28
      Top = 100
      Width = 131
      Height = 13
      Caption = 'Field Measure Day of Week'
    end
    object Label15: TLabel
      Left = 419
      Top = 24
      Width = 74
      Height = 13
      Caption = 'Seletion Hold'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label16: TLabel
      Left = 495
      Top = 46
      Width = 32
      Height = 13
      Caption = 'Weeks'
    end
    object Label9: TLabel
      Left = 336
      Top = 73
      Width = 81
      Height = 13
      Caption = 'Selection Cut-off'
    end
    object Label11: TLabel
      Left = 495
      Top = 73
      Width = 32
      Height = 13
      Caption = 'Weeks'
    end
    object Label12: TLabel
      Left = 326
      Top = 100
      Width = 91
      Height = 13
      Caption = 'Delivery Confirmed'
    end
    object Label13: TLabel
      Left = 495
      Top = 100
      Width = 32
      Height = 13
      Caption = 'Weeks'
    end
    object Label17: TLabel
      Left = 634
      Top = 24
      Width = 100
      Height = 13
      Caption = 'Construction Hold'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label20: TLabel
      Left = 593
      Top = 46
      Width = 48
      Height = 13
      Caption = 'Sheetrock'
    end
    object Label18: TLabel
      Left = 719
      Top = 46
      Width = 32
      Height = 13
      Caption = 'Weeks'
    end
    object Label21: TLabel
      Left = 603
      Top = 73
      Width = 38
      Height = 13
      Caption = 'Framing'
    end
    object Label19: TLabel
      Left = 719
      Top = 74
      Width = 32
      Height = 13
      Caption = 'Weeks'
    end
    object cbFieldMeasureRequiredID: TcxDBLookupComboBox
      Left = 165
      Top = 124
      DataBinding.DataField = 'FieldMeasureRequiredID'
      DataBinding.DataSource = dsProductProjects
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsFieldRequired
      TabOrder = 3
      Width = 75
    end
    object edtFieldMeasureStartRange: TcxDBCurrencyEdit
      Left = 165
      Top = 43
      DataBinding.DataField = 'FieldMeasureStartRange'
      DataBinding.DataSource = dsProductProjects
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      TabOrder = 0
      Width = 66
    end
    object edtFieldMeasureEndRange: TcxDBCurrencyEdit
      Left = 165
      Top = 70
      DataBinding.DataField = 'FieldMeasureEndRange'
      DataBinding.DataSource = dsProductProjects
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      TabOrder = 1
      Width = 66
    end
    object cbFieldMeasureDay: TcxDBComboBox
      Left = 165
      Top = 97
      DataBinding.DataField = 'FieldMeasureDay'
      DataBinding.DataSource = dsProductProjects
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Monday'
        'Tuesday'
        'Wednesday'
        'Thursday'
        'Friday')
      TabOrder = 2
      Width = 121
    end
    object edtSelectionHoldWeeks: TcxDBCurrencyEdit
      Left = 423
      Top = 43
      DataBinding.DataField = 'SelectionHoldWeeks'
      DataBinding.DataSource = dsProductProjects
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      TabOrder = 4
      Width = 66
    end
    object edtSelectionCutOffWeeks: TcxDBCurrencyEdit
      Left = 423
      Top = 70
      DataBinding.DataField = 'SelectionCutOffWeeks'
      DataBinding.DataSource = dsProductProjects
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      TabOrder = 5
      Width = 66
    end
    object edtDeliveryConfirmedWeeks: TcxDBCurrencyEdit
      Left = 423
      Top = 97
      DataBinding.DataField = 'DeliveryConfirmedWeeks'
      DataBinding.DataSource = dsProductProjects
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      TabOrder = 6
      Width = 66
    end
    object edtSheetRockHoldWeeks: TcxDBCurrencyEdit
      Left = 647
      Top = 43
      DataBinding.DataField = 'SheetRockHoldWeeks'
      DataBinding.DataSource = dsProductProjects
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      TabOrder = 7
      Width = 66
    end
    object edtFramingHoldWeeks: TcxDBCurrencyEdit
      Left = 647
      Top = 70
      DataBinding.DataField = 'FramingHoldWeeks'
      DataBinding.DataSource = dsProductProjects
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      TabOrder = 8
      Width = 66
    end
  end
  object pnlCurrentAmendment: TJvCaptionPanel
    Left = 0
    Top = 368
    Width = 940
    Height = 121
    Align = alTop
    Buttons = []
    Caption = 'Amendment'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 4
    object Label8: TLabel
      Left = 45
      Top = 29
      Width = 80
      Height = 13
      Caption = 'Amendment Ver.'
    end
    object Label10: TLabel
      Left = 254
      Top = 30
      Width = 28
      Height = 13
      Caption = 'Notes'
    end
    object Label28: TLabel
      Left = 762
      Top = 30
      Width = 61
      Height = 13
      Caption = 'Logged Date'
    end
    object Label29: TLabel
      Left = 773
      Top = 56
      Width = 50
      Height = 13
      Caption = 'Logged By'
    end
    object edtAmendLoggedDate: TcxDBDateEdit
      Left = 829
      Top = 26
      DataBinding.DataField = 'LoggedDate'
      DataBinding.DataSource = dsCurrentAmendment
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 90
    end
    object edtAmendLoggedBy: TcxDBTextEdit
      Left = 829
      Top = 53
      DataBinding.DataField = 'LoggedBy'
      DataBinding.DataSource = dsCurrentAmendment
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 90
    end
    object edtVersion: TcxDBCurrencyEdit
      Left = 131
      Top = 26
      DataBinding.DataField = 'Version'
      DataBinding.DataSource = dsCurrentAmendment
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 87
    end
    object mNotes: TcxDBMemo
      Left = 288
      Top = 26
      DataBinding.DataField = 'Notes'
      DataBinding.DataSource = dsCurrentAmendment
      Properties.ReadOnly = True
      Properties.ScrollBars = ssBoth
      TabOrder = 3
      Height = 82
      Width = 425
    end
  end
  object alDB: TActionList
    Images = dmProjectTimeline.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 368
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
  object datProductProjects: TFDQuery
    AfterOpen = datProductProjectsAfterOpen
    BeforeInsert = datProductProjectsBeforeInsert
    BeforePost = datProductProjectsBeforePost
    Connection = dmProjectTimeline.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM ProductProjects'
      'WHERE ID = :ProjectID')
    Left = 768
    Top = 264
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsProductProjects: TDataSource
    DataSet = datProductProjects
    Left = 840
    Top = 272
  end
  object qryBuilders: TFDQuery
    Filter = 'Customer_Type = '#39'Builder'#39' AND Status <> '#39'Closed'#39
    Connection = dmProjectTimeline.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9' C.ID'
      #9',C.Name'
      #9',C.OpenClosedID'
      #9',R.Status'
      ' '#9',C.Customer_Type'
      'FROM Contractor C'
      
        #9'INNER JOIN ContractorOpenClosedReason R ON R.ID = C.OpenClosedI' +
        'D'
      'ORDER BY C.Name')
    Left = 144
    Top = 376
  end
  object dsBuilders: TDataSource
    DataSet = qryBuilders
    Left = 192
    Top = 376
  end
  object qryProjectNameExists: TFDQuery
    Connection = dmProjectTimeline.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS Count'
      'FROM ProductProjects '
      'WHERE ProjectName = :ProjectName')
    Left = 456
    Top = 8
    ParamData = <
      item
        Name = 'PROJECTNAME'
        DataType = ftString
        ParamType = ptInput
        Value = 'Happy Valley'
      end>
  end
  object qryFieldMeasure: TFDQuery
    Connection = dmProjectTimeline.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM ProductFieldMeasureRequired')
    Left = 520
    Top = 368
  end
  object dsFieldRequired: TDataSource
    DataSet = qryFieldMeasure
    Left = 552
    Top = 368
  end
  object qryLocations: TFDQuery
    Connection = dmProjectTimeline.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM Cities'
      'ORDER BY City')
    Left = 840
    Top = 128
  end
  object dsLocations: TDataSource
    DataSet = qryLocations
    Left = 872
    Top = 128
  end
  object dsPlansAmendments: TDataSource
    DataSet = qryPlansAmendments
    Left = 417
    Top = 464
  end
  object qryPlansAmendments: TFDQuery
    Connection = dmProjectTimeline.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'P.ID'
      #9',P.ProjectID'
      #9',P.[Plan]'
      #9',P.PlanName'
      #9',P.StructuralOptions'
      #9',CUR.*'
      'FROM ProjectPlans P'
      #9'LEFT OUTER JOIN ('
      #9#9'SELECT PlanID'
      #9#9#9',[Version]'
      #9#9#9',BaseHouseAmount'
      #9#9#9',Notes'
      #9#9'FROM ProjectPlansAmendments AS CLG'
      #9#9'WHERE ('
      #9#9#9#9'[Version] IN ('
      #9#9#9#9#9'SELECT MAX([Version]) AS MaxID'
      #9#9#9#9#9'FROM ProjectPlansAmendments AS CL2'
      #9#9#9#9#9'WHERE (CLG.ProjectID = ProjectID)'
      #9#9#9#9#9#9'AND (CLG.PlanID = PlanID)'
      #9#9#9#9#9'GROUP BY ProjectID'
      #9#9#9#9#9')'
      #9#9#9#9')'
      #9#9') AS CUR ON CUR.PlanID = P.ID '
      'WHERE P.ProjectID = :ProjectID'
      '')
    Left = 417
    Top = 416
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 22
      end>
  end
  object qryCurrentAmendment: TFDQuery
    Connection = dmProjectTimeline.conMPCS
    SQL.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      'SELECT ID'
      #9',ProjectID'
      #9',Version'
      #9',Notes'
      #9',LoggedBy'
      #9',LoggedDate'
      'FROM ProjectContractAddendum'
      
        'WHERE ProjectID = @PROJECTID AND ID = (SELECT MAX(ID) FROM Proje' +
        'ctAmendments WHERE ProjectID = @PROJECTID)')
    Left = 664
    Top = 337
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsCurrentAmendment: TDataSource
    DataSet = qryCurrentAmendment
    Left = 696
    Top = 337
  end
  object qryBuilderPrograms: TFDQuery
    Connection = dmProjectTimeline.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM CompanyOptions.dbo.BuilderProgram BP'
      'WHERE BuilderID = :BuilderID'
      'ORDER BY Description')
    Left = 232
    Top = 540
    ParamData = <
      item
        Name = 'BUILDERID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsBuilderPrograms: TDataSource
    DataSet = qryBuilderPrograms
    Left = 232
    Top = 588
  end
end
