object frmProjectPlansAmendments: TfrmProjectPlansAmendments
  Left = 2104
  Top = 53
  Caption = 'Project Plans and Amendments'
  ClientHeight = 810
  ClientWidth = 1717
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Menu = MainMenu1
  Position = poOwnerFormCenter
  WindowState = wsMaximized
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1717
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 180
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
      object btnNew: TToolButton
        Left = 94
        Top = 0
        Action = acNew
      end
      object ToolButton3: TToolButton
        Left = 133
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object btnAdmin: TToolButton
        Left = 141
        Top = 0
        Hint = 'Admin'
        Caption = 'Admin'
        ImageIndex = 13
        Style = tbsCheck
        OnClick = btnAdminClick
      end
    end
    object btnAdd: TButton
      Left = 437
      Top = 9
      Width = 160
      Height = 25
      Caption = 'Add Plans'
      TabOrder = 1
      OnClick = btnAddClick
    end
    object btnProjectPCO: TButton
      Left = 215
      Top = 10
      Width = 160
      Height = 25
      Caption = 'Project PCO'
      TabOrder = 2
      OnClick = btnProjectPCOClick
    end
    object btnBuilderFinishes: TButton
      Left = 659
      Top = 10
      Width = 160
      Height = 25
      Caption = 'Builder Finishes'
      TabOrder = 3
      OnClick = btnBuilderFinishesClick
    end
    object btnSelectBuilderProgram: TButton
      Left = 881
      Top = 10
      Width = 160
      Height = 25
      Caption = 'Select Builder Program'
      TabOrder = 4
      OnClick = btnSelectBuilderProgramClick
    end
    object btnProjectOptionsProgram: TButton
      Left = 1104
      Top = 10
      Width = 160
      Height = 25
      Caption = 'Project Options Program'
      TabOrder = 5
      OnClick = btnProjectOptionsProgramClick
    end
  end
  object pnlProject: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1717
    Height = 166
    Align = alTop
    AutoDrag = False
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
    TabOrder = 1
    object Label1: TLabel
      Left = 59
      Top = 29
      Width = 37
      Height = 15
      Alignment = taRightJustify
      Caption = 'Builder'
    end
    object Label2: TLabel
      Left = 24
      Top = 82
      Width = 72
      Height = 15
      Alignment = taRightJustify
      Caption = 'Project Name'
    end
    object Label3: TLabel
      Left = 427
      Top = 28
      Width = 64
      Height = 15
      Alignment = taRightJustify
      Caption = 'Project Type'
    end
    object Label4: TLabel
      Left = 459
      Top = 55
      Width = 32
      Height = 15
      Alignment = taRightJustify
      Caption = 'Status'
    end
    object Label5: TLabel
      Left = 1112
      Top = 28
      Width = 67
      Height = 15
      Alignment = taRightJustify
      Caption = 'Logged Date'
    end
    object Label6: TLabel
      Left = 1123
      Top = 55
      Width = 56
      Height = 15
      Alignment = taRightJustify
      Caption = 'Logged By'
    end
    object Label7: TLabel
      Left = 655
      Top = 28
      Width = 46
      Height = 15
      Alignment = taRightJustify
      Caption = 'Location'
    end
    object Label8: TLabel
      Left = 7
      Top = 109
      Width = 89
      Height = 15
      Alignment = taRightJustify
      Caption = 'Marketing Name'
    end
    object Label32: TLabel
      Left = 640
      Top = 82
      Width = 61
      Height = 15
      Alignment = taRightJustify
      Caption = 'OCIP Notes'
    end
    object Label9: TLabel
      Left = 5
      Top = 56
      Width = 91
      Height = 15
      Alignment = taRightJustify
      Caption = 'Options Program'
    end
    object Label11: TLabel
      Left = 905
      Top = 28
      Width = 54
      Height = 15
      Alignment = taRightJustify
      Caption = 'Markup %'
      Visible = False
    end
    object Label12: TLabel
      Left = 826
      Top = 56
      Width = 133
      Height = 15
      Alignment = taRightJustify
      Caption = 'Managed / Self Managed'
    end
    object Label10: TLabel
      Left = 373
      Top = 82
      Width = 118
      Height = 15
      Alignment = taRightJustify
      Caption = 'OCIP Deduct Required'
    end
    object Label13: TLabel
      Left = 1093
      Top = 82
      Width = 86
      Height = 15
      Alignment = taRightJustify
      Caption = 'Completed Date'
    end
    object Label14: TLabel
      Left = 1104
      Top = 109
      Width = 75
      Height = 15
      Alignment = taRightJustify
      Caption = 'Completed By'
    end
    object Label15: TLabel
      Left = 23
      Top = 136
      Width = 73
      Height = 15
      Alignment = taRightJustify
      Caption = 'Project Folder'
    end
    object Label16: TLabel
      Left = 654
      Top = 136
      Width = 95
      Height = 15
      Alignment = taRightJustify
      Caption = 'Project Job#: Start'
    end
    object Label17: TLabel
      Left = 833
      Top = 136
      Width = 20
      Height = 15
      Alignment = taRightJustify
      Caption = 'End'
    end
    object Label18: TLabel
      Left = 355
      Top = 109
      Width = 136
      Height = 15
      Alignment = taRightJustify
      Caption = 'Include Struct Opts. in PO'
    end
    object Label19: TLabel
      Left = 1343
      Top = 28
      Width = 94
      Height = 15
      Alignment = taRightJustify
      Caption = 'Job Billing  Profile'
    end
    object Label20: TLabel
      Left = 1300
      Top = 56
      Width = 137
      Height = 15
      Alignment = taRightJustify
      Caption = 'Work Order Billing  Profile'
    end
    object Label21: TLabel
      Left = 1346
      Top = 82
      Width = 91
      Height = 15
      Alignment = taRightJustify
      Caption = 'Builder Project ID'
    end
    object edtProjectName: TcxDBTextEdit
      Left = 102
      Top = 79
      DataBinding.DataField = 'ProjectName'
      DataBinding.DataSource = dsProductProjects
      Properties.Alignment.Horz = taCenter
      TabOrder = 2
      Width = 249
    end
    object cbBuilderID: TcxDBLookupComboBox
      Left = 102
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
      Properties.OnChange = cbBuilderIDPropertiesChange
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 249
    end
    object edtProjectType: TcxDBComboBox
      Left = 497
      Top = 25
      DataBinding.DataField = 'ProjectType'
      DataBinding.DataSource = dsProductProjects
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        'Cust.'
        'Prod.')
      TabOrder = 5
      Width = 121
    end
    object cbStatus: TcxDBComboBox
      Left = 497
      Top = 52
      DataBinding.DataField = 'Status'
      DataBinding.DataSource = dsProductProjects
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        'Active'
        'Inactive')
      TabOrder = 6
      Width = 121
    end
    object edtStatusLoggedDate: TcxDBDateEdit
      Left = 1185
      Top = 25
      DataBinding.DataField = 'StatusLoggedDate'
      DataBinding.DataSource = dsProductProjects
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      Width = 90
    end
    object edtStatusLoggedBy: TcxDBTextEdit
      Left = 1185
      Top = 52
      DataBinding.DataField = 'StatusLoggedBy'
      DataBinding.DataSource = dsProductProjects
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 14
      Width = 90
    end
    object cbProjectLocation: TcxDBLookupComboBox
      Left = 707
      Top = 25
      DataBinding.DataField = 'ProjectLocation'
      DataBinding.DataSource = dsProductProjects
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'City'
      Properties.ListColumns = <
        item
          FieldName = 'City'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsLocations
      TabOrder = 10
      Width = 119
    end
    object edtMarketingName: TcxDBTextEdit
      Left = 102
      Top = 106
      DataBinding.DataField = 'MarketingName'
      DataBinding.DataSource = dsProductProjects
      Properties.Alignment.Horz = taCenter
      TabOrder = 3
      Width = 249
    end
    object cbOptionsProgramID: TcxDBLookupComboBox
      Left = 102
      Top = 53
      DataBinding.DataField = 'OptionsProgramID'
      DataBinding.DataSource = dsProductProjects
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsOptionsProgram
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 249
    end
    object edtMarkUp: TcxDBCurrencyEdit
      Left = 965
      Top = 25
      DataBinding.DataField = 'MarkUp'
      DataBinding.DataSource = dsProductProjects
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 4
      Properties.DisplayFormat = ',0.0000 %'
      TabOrder = 11
      Visible = False
      OnExit = edtMarkUpExit
      Width = 72
    end
    object cbManagedSelfManaged: TcxDBComboBox
      Left = 965
      Top = 52
      DataBinding.DataField = 'ManagedSelfManaged'
      DataBinding.DataSource = dsProductProjects
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Managed'
        'Self Managed'
        '')
      TabOrder = 12
      Width = 121
    end
    object mOCIPNotes: TcxDBMemo
      Left = 707
      Top = 79
      DataBinding.DataField = 'OCIPNotes'
      DataBinding.DataSource = dsProductProjects
      TabOrder = 8
      Height = 48
      Width = 379
    end
    object cbOCIPRequired: TcxDBImageComboBox
      Left = 497
      Top = 79
      DataBinding.DataField = 'OCIPRequired'
      DataBinding.DataSource = dsProductProjects
      Properties.Alignment.Horz = taCenter
      Properties.Items = <
        item
          Description = 'Yes'
          ImageIndex = 0
          Value = True
        end
        item
          Description = 'No'
          Value = False
        end
        item
        end>
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 121
    end
    object edtCompleteDate: TcxDBDateEdit
      Left = 1185
      Top = 79
      DataBinding.DataField = 'CompleteDate'
      DataBinding.DataSource = dsProductProjects
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnCloseUp = edtCompleteDatePropertiesCloseUp
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      OnExit = edtCompleteDatePropertiesCloseUp
      Width = 90
    end
    object edtCompleteBy: TcxDBTextEdit
      Left = 1185
      Top = 106
      DataBinding.DataField = 'CompleteBy'
      DataBinding.DataSource = dsProductProjects
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 16
      Width = 90
    end
    object edtProjectFolderLink: TcxDBHyperLinkEdit
      Left = 102
      Top = 133
      DataBinding.DataField = 'ProjectFolderLink'
      DataBinding.DataSource = dsProductProjects
      Properties.UsePrefix = upNever
      TabOrder = 4
      Width = 516
    end
    object edtJobNumStart: TcxDBCurrencyEdit
      Left = 755
      Top = 133
      DataBinding.DataField = 'JobNumStart'
      DataBinding.DataSource = dsProductProjects
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      Properties.OnEditValueChanged = edtJobNumStartPropertiesEditValueChanged
      TabOrder = 17
      Width = 61
    end
    object edtJobNumEnd: TcxDBCurrencyEdit
      Left = 859
      Top = 133
      DataBinding.DataField = 'JobNumEnd'
      DataBinding.DataSource = dsProductProjects
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      Properties.OnEditValueChanged = edtJobNumEndPropertiesEditValueChanged
      TabOrder = 18
      Width = 61
    end
    object cbIncludeStructuralPriceinPO: TcxDBImageComboBox
      Left = 497
      Top = 106
      DataBinding.DataField = 'IncludeStructuralPriceinPO'
      DataBinding.DataSource = dsProductProjects
      Properties.Alignment.Horz = taCenter
      Properties.Items = <
        item
          Description = 'Yes'
          ImageIndex = 0
          Value = True
        end
        item
          Description = 'No'
          Value = False
        end
        item
        end>
      TabOrder = 9
      Width = 121
    end
    object cbJobBillingProfileID: TcxDBLookupComboBox
      Left = 1443
      Top = 25
      DataBinding.DataField = 'JobBillingProfileID'
      DataBinding.DataSource = dsProductProjects
      Properties.Alignment.Horz = taCenter
      Properties.ClearKey = 46
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'ProfileName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsBillingProfiles
      TabOrder = 19
      Width = 200
    end
    object cbWorkOrderBillingProfileID: TcxDBLookupComboBox
      Left = 1443
      Top = 53
      DataBinding.DataField = 'WorkOrderBillingProfileID'
      DataBinding.DataSource = dsProductProjects
      Properties.Alignment.Horz = taCenter
      Properties.ClearKey = 46
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'ProfileName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsBillingProfiles
      TabOrder = 20
      Width = 200
    end
    object edtBuilderBillingProfileID: TcxDBTextEdit
      Left = 1443
      Top = 79
      DataBinding.DataField = 'BuilderProjectID'
      DataBinding.DataSource = dsProductProjects
      Properties.Alignment.Horz = taCenter
      TabOrder = 21
      Width = 200
    end
  end
  object grdAmendments: TcxGrid
    Left = 0
    Top = 248
    Width = 1717
    Height = 562
    Align = alClient
    TabOrder = 3
    RootLevelOptions.DetailTabsPosition = dtpTop
    OnActiveTabChanged = grdAmendmentsActiveTabChanged
    object tvApprovedDrawings: TcxGridDBTableView
      OnDblClick = tvApprovedDrawingsDblClick
      OnEditing = tvContractAddendumEditing
      DataController.DataSource = dsApprovedDrawings
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvApprovedDrawingsPlan
        end>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProjectPlansAmendments.styOddRow
      OnCustomDrawColumnHeader = tvPlansCustomDrawColumnHeader
      object tvApprovedDrawingsSortOrder: TcxGridDBColumn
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
      object tvApprovedDrawingsID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvApprovedDrawingsProjectID: TcxGridDBColumn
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
      object tvApprovedDrawingsApprovedDrawingsID: TcxGridDBColumn
        Caption = 'Approved Drawings ID'
        DataBinding.FieldName = 'ApprovedDrawingsID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvApprovedDrawingsPlan: TcxGridDBColumn
        DataBinding.FieldName = 'Plan'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvApprovedDrawingsPlanName: TcxGridDBColumn
        Caption = 'Plan Name'
        DataBinding.FieldName = 'PlanName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvApprovedDrawingsVersion: TcxGridDBColumn
        DataBinding.FieldName = 'Version'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvApprovedDrawingsComments: TcxGridDBColumn
        DataBinding.FieldName = 'Notes'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 515
      end
      object tvApprovedDrawingsPCOStatus: TcxGridDBColumn
        Caption = 'Status'
        DataBinding.FieldName = 'PCOStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvApprovedDrawingsStatusNotes: TcxGridDBColumn
        Caption = 'Status Notes'
        DataBinding.FieldName = 'StatusNotes'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
      object tvApprovedDrawingsLoggedDate: TcxGridDBColumn
        Caption = 'Logged Date'
        DataBinding.FieldName = 'StatusLoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvApprovedDrawingsLoggedBy: TcxGridDBColumn
        Caption = 'Logged By'
        DataBinding.FieldName = 'StatusLoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvApprovedDrawingsVersionComments: TcxGridDBColumn
        Caption = 'Version Comments'
        DataBinding.FieldName = 'VersionComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
    end
    object tvAPCSpecifications: TcxGridDBTableView
      OnDblClick = tvAPCSpecificationsDblClick
      OnEditing = tvContractAddendumEditing
      DataController.DataSource = dsAPCSpecifications
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvAPCSpecificationsPlan
        end>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProjectPlansAmendments.styOddRow
      OnCustomDrawColumnHeader = tvPlansCustomDrawColumnHeader
      object tvAPCSpecificationsID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAPCSpecificationsProjectID: TcxGridDBColumn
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
      object tvAPCSpecificationsAPCSpecificationsID: TcxGridDBColumn
        Caption = 'APC Specifications ID'
        DataBinding.FieldName = 'APCSpecificationsID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAPCSpecificationsPlan: TcxGridDBColumn
        DataBinding.FieldName = 'Plan'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAPCSpecificationsPlanName: TcxGridDBColumn
        Caption = 'Plan Name'
        DataBinding.FieldName = 'PlanName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvAPCSpecificationsRevision: TcxGridDBColumn
        DataBinding.FieldName = 'Revision'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAPCSpecificationsPCOStatus: TcxGridDBColumn
        Caption = 'Status'
        DataBinding.FieldName = 'PCOStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvAPCSpecificationsStatusNotes: TcxGridDBColumn
        Caption = 'Status Notes'
        DataBinding.FieldName = 'StatusNotes'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
      object tvAPCSpecificationsComments: TcxGridDBColumn
        DataBinding.FieldName = 'Notes'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 516
      end
      object tvAPCSpecificationsLoggedDate: TcxGridDBColumn
        Caption = 'Logged Date'
        DataBinding.FieldName = 'StatusLoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvAPCSpecificationsLoggedBy: TcxGridDBColumn
        Caption = 'Logged By'
        DataBinding.FieldName = 'StatusLoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvAPCSpecificationsRevisionComments: TcxGridDBColumn
        Caption = 'Revision Comments'
        DataBinding.FieldName = 'RevisionComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvAPCSpecificationsSortOrder: TcxGridDBColumn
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
    end
    object tvBuyerOptionsProgram: TcxGridDBTableView
      OnDblClick = tvBuyerOptionsProgramDblClick
      OnEditing = tvContractAddendumEditing
      DataController.DataSource = dsBuyerOptionsProgram
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvBuyerOptionsProgramPlan
        end>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProjectPlansAmendments.styOddRow
      OnCustomDrawColumnHeader = tvPlansCustomDrawColumnHeader
      object tvBuyerOptionsProgramSortOrder: TcxGridDBColumn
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
      object tvBuyerOptionsProgramID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvBuyerOptionsProgramProjectID: TcxGridDBColumn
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
      object tvBuyerOptionsProgramBuyerOptionsProgramID: TcxGridDBColumn
        Caption = 'Buyer Options Catalog ID'
        DataBinding.FieldName = 'BuyerOptionsProgramID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvBuyerOptionsProgramPlan: TcxGridDBColumn
        DataBinding.FieldName = 'Plan'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvBuyerOptionsProgramPCOStatus: TcxGridDBColumn
        Caption = 'Status'
        DataBinding.FieldName = 'PCOStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvBuyerOptionsProgramStatusNotes: TcxGridDBColumn
        Caption = 'Status Notes'
        DataBinding.FieldName = 'StatusNotes'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
      object tvBuyerOptionsProgramPlanName: TcxGridDBColumn
        Caption = 'Plan Name'
        DataBinding.FieldName = 'PlanName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvBuyerOptionsProgramRevision: TcxGridDBColumn
        DataBinding.FieldName = 'Revision'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvBuyerOptionsProgramComments: TcxGridDBColumn
        DataBinding.FieldName = 'Notes'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 516
      end
      object tvBuyerOptionsProgramLoggedDate: TcxGridDBColumn
        Caption = 'Logged Date'
        DataBinding.FieldName = 'LoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvBuyerOptionsProgramLoggedBy: TcxGridDBColumn
        Caption = 'Logged By'
        DataBinding.FieldName = 'LoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvBuyerOptionsProgramRevisionComments: TcxGridDBColumn
        Caption = 'Revision Comments'
        DataBinding.FieldName = 'RevisionComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
    end
    object tvMasterCabinetFile: TcxGridDBTableView
      OnDblClick = tvMasterCabinetFileDblClick
      OnEditing = tvContractAddendumEditing
      DataController.DataSource = dsMasterCabinetFile
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvMasterCabinetFilePlan
        end>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProjectPlansAmendments.styOddRow
      OnCustomDrawColumnHeader = tvPlansCustomDrawColumnHeader
      object tvMasterCabinetFileSortOrder: TcxGridDBColumn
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
      object tvMasterCabinetFileID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMasterCabinetFileProjectID: TcxGridDBColumn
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
      object tvMasterCabinetFileMasterCabinetFileID: TcxGridDBColumn
        Caption = 'Master Cabinet File ID'
        DataBinding.FieldName = 'MasterCabinetFileID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMasterCabinetFilePlan: TcxGridDBColumn
        DataBinding.FieldName = 'Plan'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvMasterCabinetFilePlanName: TcxGridDBColumn
        Caption = 'Plan Name'
        DataBinding.FieldName = 'PlanName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvMasterCabinetFileVersion: TcxGridDBColumn
        DataBinding.FieldName = 'Version'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvMasterCabinetFileComments: TcxGridDBColumn
        DataBinding.FieldName = 'Notes'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 516
      end
      object tvMasterCabinetFilePCOStatus: TcxGridDBColumn
        Caption = 'Status'
        DataBinding.FieldName = 'PCOStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvMasterCabinetFileStatusNotes: TcxGridDBColumn
        Caption = 'Status Notes'
        DataBinding.FieldName = 'StatusNotes'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
      object tvMasterCabinetFileLoggedDate: TcxGridDBColumn
        Caption = 'Logged Date'
        DataBinding.FieldName = 'StatusLoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvMasterCabinetFileLoggedBy: TcxGridDBColumn
        Caption = 'Logged By'
        DataBinding.FieldName = 'StatusLoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMasterCabinetFileVersionComments: TcxGridDBColumn
        Caption = 'Version Comments'
        DataBinding.FieldName = 'VersionComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
    end
    object tvMasterContract: TcxGridDBTableView
      OnDblClick = tvMasterContractDblClick
      OnEditing = tvContractAddendumEditing
      DataController.DataSource = dsMasterContract
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvMasterContractPlan
        end>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProjectPlansAmendments.styOddRow
      OnCustomDrawColumnHeader = tvPlansCustomDrawColumnHeader
      object tvMasterContractSortOrder: TcxGridDBColumn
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
      object tvMasterContractID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMasterContractProjectID: TcxGridDBColumn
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
      object tvMasterContractMasterContractID: TcxGridDBColumn
        Caption = 'Master Contract ID'
        DataBinding.FieldName = 'MasterContractID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMasterContractPlan: TcxGridDBColumn
        DataBinding.FieldName = 'Plan'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvMasterContractPlanName: TcxGridDBColumn
        Caption = 'Plan Name'
        DataBinding.FieldName = 'PlanName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvMasterContractRevision: TcxGridDBColumn
        DataBinding.FieldName = 'Revision'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvMasterContractComments: TcxGridDBColumn
        DataBinding.FieldName = 'Notes'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 516
      end
      object tvMasterContractPCOStatus: TcxGridDBColumn
        Caption = 'Status'
        DataBinding.FieldName = 'PCOStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvMasterContractStatusNotes: TcxGridDBColumn
        Caption = 'Status Notes'
        DataBinding.FieldName = 'StatusNotes'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
      object tvMasterContractLoggedDate: TcxGridDBColumn
        Caption = 'Logged Date'
        DataBinding.FieldName = 'StatusLoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvMasterContractLoggedBy: TcxGridDBColumn
        Caption = 'Logged By'
        DataBinding.FieldName = 'StatusLoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMasterContractRevisionComments: TcxGridDBColumn
        Caption = 'Revision Comments'
        DataBinding.FieldName = 'RevisionComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
    end
    object tvFieldMeasureBooks: TcxGridDBTableView
      OnDblClick = tvFieldMeasureBooksDblClick
      OnEditing = tvContractAddendumEditing
      DataController.DataSource = dsFieldMeasureBooks
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvFieldMeasureBooksPlan
        end>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProjectPlansAmendments.styOddRow
      OnCustomDrawColumnHeader = tvPlansCustomDrawColumnHeader
      object tvFieldMeasureBooksSortOrder: TcxGridDBColumn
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
      object tvFieldMeasureBooksID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvFieldMeasureBooksProjectID: TcxGridDBColumn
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
      object tvFieldMeasureBooksFieldMeasureBooksID: TcxGridDBColumn
        Caption = 'Field Measure Books ID'
        DataBinding.FieldName = 'FieldMeasureBooksID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvFieldMeasureBooksPlan: TcxGridDBColumn
        DataBinding.FieldName = 'Plan'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFieldMeasureBooksPCOStatus: TcxGridDBColumn
        Caption = 'Status'
        DataBinding.FieldName = 'PCOStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvFieldMeasureBooksStatusNotes: TcxGridDBColumn
        Caption = 'Status Notes'
        DataBinding.FieldName = 'StatusNotes'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
      object tvFieldMeasureBooksPlanName: TcxGridDBColumn
        Caption = 'Plan Name'
        DataBinding.FieldName = 'PlanName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvFieldMeasureBooksRevision: TcxGridDBColumn
        DataBinding.FieldName = 'Revision'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFieldMeasureBooksComments: TcxGridDBColumn
        DataBinding.FieldName = 'Notes'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 516
      end
      object tvFieldMeasureBooksLoggedDate: TcxGridDBColumn
        Caption = 'Logged Date'
        DataBinding.FieldName = 'StatusLoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvFieldMeasureBooksLoggedBy: TcxGridDBColumn
        Caption = 'Logged By'
        DataBinding.FieldName = 'StatusLoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFieldMeasureBooksRevisionComments: TcxGridDBColumn
        Caption = 'Revision Comments'
        DataBinding.FieldName = 'RevisionComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
    end
    object tvContractAddendum: TcxGridDBTableView
      PopupMenu = pmRooms
      OnDblClick = tvContractAddendumDblClick
      OnEditing = tvContractAddendumEditing
      DataController.DataSource = dsContractAddendum
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvContractAddendumPlan
        end>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProjectPlansAmendments.styOddRow
      OnCustomDrawColumnHeader = tvPlansCustomDrawColumnHeader
      object tvContractAddendumSortOrder: TcxGridDBColumn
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
      object tvContractAddendumID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvContractAddendumProjectID: TcxGridDBColumn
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
      object tvContractAddendumPlanID: TcxGridDBColumn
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
      object tvContractAddendumContractAddendumID: TcxGridDBColumn
        Caption = 'Base House Contract ID'
        DataBinding.FieldName = 'ContractAddendumID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvContractAddendumPlan: TcxGridDBColumn
        DataBinding.FieldName = 'Plan'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvContractAddendumPlanName: TcxGridDBColumn
        Caption = 'Plan Name'
        DataBinding.FieldName = 'PlanName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvContractAddendumAddendum: TcxGridDBColumn
        Caption = 'Version'
        DataBinding.FieldName = 'Addendum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvContractAddendumOldAmount: TcxGridDBColumn
        Caption = 'Old Base House Amount'
        DataBinding.FieldName = 'OldAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvContractAddendumNetChange: TcxGridDBColumn
        Caption = 'Net Change Amount'
        DataBinding.FieldName = 'BaseHouseAmountNetChange'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvContractAddendumBaseHouseAmount: TcxGridDBColumn
        Caption = 'New Base House Amount'
        DataBinding.FieldName = 'BaseHouseAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvContractAddendumOldLF: TcxGridDBColumn
        Caption = 'Old LF'
        DataBinding.FieldName = 'OldLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvContractAddendumBaseHouseAmountNetChange: TcxGridDBColumn
        Caption = 'Net Change LF'
        DataBinding.FieldName = 'BaseHouseLFNetChange'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvContractAddendumBaseHouseLF: TcxGridDBColumn
        Caption = 'New LF'
        DataBinding.FieldName = 'BaseHouseLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvContractAddendumPCOStatus: TcxGridDBColumn
        Caption = 'Status'
        DataBinding.FieldName = 'PCOStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvContractAddendumOCIPAmount: TcxGridDBColumn
        Caption = 'OCIP Deduct Amount'
        DataBinding.FieldName = 'OCIPAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvContractAddendumVersionComments: TcxGridDBColumn
        Caption = 'Base House Contract Comments'
        DataBinding.FieldName = 'VersionComments'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvContractAddendumNotes: TcxGridDBColumn
        Caption = 'Status Notes'
        DataBinding.FieldName = 'StatusNotes'
        HeaderAlignmentHorz = taCenter
        Width = 515
      end
      object tvContractAddendumLoggedDate: TcxGridDBColumn
        Caption = 'Logged Date'
        DataBinding.FieldName = 'LoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvContractAddendumLoggedBy: TcxGridDBColumn
        Caption = 'Logged By'
        DataBinding.FieldName = 'LoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvContractAddendumCancelledDate: TcxGridDBColumn
        Caption = 'Cancelled Date'
        DataBinding.FieldName = 'CancelledDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvContractAddendumCOID: TcxGridDBColumn
        Caption = 'CO. ID'
        DataBinding.FieldName = 'COID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvContractAddendumCOVersion: TcxGridDBColumn
        Caption = 'CO. Version'
        DataBinding.FieldName = 'COVersion'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvContractAddendumCOCancelledDate: TcxGridDBColumn
        Caption = 'CO. Cancelled Date'
        DataBinding.FieldName = 'COCancelledDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
    end
    object tvOptionsPricing: TcxGridDBTableView
      OnDblClick = tvOptionsPricingDblClick
      OnEditing = tvContractAddendumEditing
      DataController.DataSource = dsOptionsPricing
      DataController.KeyFieldNames = 'ID'
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvOptionsPricingVersion
        end>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProjectPlansAmendments.styOddRow
      OnCustomDrawColumnHeader = tvPlansCustomDrawColumnHeader
      object tvOptionsPricingProjectID: TcxGridDBColumn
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
      object tvOptionsPricingProjectOptionsPricingID: TcxGridDBColumn
        Caption = 'Project Options Pricing Program ID'
        DataBinding.FieldName = 'OptionsPricingID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOptionsPricingPlanID: TcxGridDBColumn
        DataBinding.FieldName = 'PlanID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOptionsPricingVersion: TcxGridDBColumn
        Caption = 'Version Comments'
        DataBinding.FieldName = 'VersionComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupIndex = 0
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOptionsPricingPlan: TcxGridDBColumn
        DataBinding.FieldName = 'Plan'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvOptionsPricingVersionComments: TcxGridDBColumn
        Caption = 'Version Comments'
        DataBinding.FieldName = 'VersionComments'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
      object tvOptionsPricingPCOStatus: TcxGridDBColumn
        Caption = 'Status'
        DataBinding.FieldName = 'PCOStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvOptionsPricingStatusNotes: TcxGridDBColumn
        Caption = 'Status Notes'
        DataBinding.FieldName = 'StatusNotes'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
      object tvOptionsPricingLoggedDate: TcxGridDBColumn
        Caption = 'Logged Date'
        DataBinding.FieldName = 'StatusLoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvOptionsPricingLoggedBy: TcxGridDBColumn
        Caption = 'Logged By'
        DataBinding.FieldName = 'StatusLoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
    end
    object tvPlans: TcxGridDBTableView
      OnDblClick = tvPlansDblClick
      OnEditing = tvPlansEditing
      DataController.DataSource = dsPlans
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvPlansPlan
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Position = spFooter
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvPlansPlan
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
        end>
      NewItemRow.InfoText = 'Click here to add a new Project Plan'
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProjectTimeline.styOddRow
      OnCustomDrawColumnHeader = tvPlansCustomDrawColumnHeader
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
      object tvPlansPlan: TcxGridDBColumn
        DataBinding.FieldName = 'Plan'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPlansDescription: TcxGridDBColumn
        Caption = 'Plan Name'
        DataBinding.FieldName = 'PlanName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 280
      end
      object tvPlansComments: TcxGridDBColumn
        Caption = 'Plan Notes/Variations'
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 380
      end
      object tvPlansStandardGarageLocation: TcxGridDBColumn
        Caption = 'Standard Garage Location'
        DataBinding.FieldName = 'StandardGarageLocation'
        PropertiesClassName = 'TcxComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.Items.Strings = (
          'Left'
          'Right'
          'N/A')
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPlansReverseGarageLocation: TcxGridDBColumn
        Caption = 'Reverse Garage Location'
        DataBinding.FieldName = 'ReverseGarageLocation'
        PropertiesClassName = 'TcxComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.Items.Strings = (
          'Left'
          'Right'
          'N/A')
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPlansLoggedDate: TcxGridDBColumn
        Caption = 'Logged Date'
        DataBinding.FieldName = 'LoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvPlansLoggedBy: TcxGridDBColumn
        Caption = 'Logged By'
        DataBinding.FieldName = 'LoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPlansDiscontinuedDate: TcxGridDBColumn
        Caption = 'Discontinued Date'
        DataBinding.FieldName = 'DiscontinuedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 89
      end
      object tvPlansDiscontinuedBy: TcxGridDBColumn
        Caption = 'Discontinued By'
        DataBinding.FieldName = 'DiscontinuedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 93
      end
    end
    object tvMerchandisingDrawings: TcxGridDBTableView
      OnDblClick = tvMerchandisingDrawingsDblClick
      OnEditing = tvContractAddendumEditing
      DataController.DataSource = dsMerchandisingDrawings
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvMerchandisingDrawingsPlan
        end>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProjectPlansAmendments.styOddRow
      OnCustomDrawColumnHeader = tvPlansCustomDrawColumnHeader
      object tvMerchandisingDrawingsSortOrder: TcxGridDBColumn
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
      object tvMerchandisingDrawingsID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMerchandisingDrawingsProjectID: TcxGridDBColumn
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
      object tvMerchandisingDrawingsMerchandisingDrawingsID: TcxGridDBColumn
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
      object tvMerchandisingDrawingsPlan: TcxGridDBColumn
        DataBinding.FieldName = 'Plan'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvMerchandisingDrawingsPlanName: TcxGridDBColumn
        Caption = 'Plan Name'
        DataBinding.FieldName = 'PlanName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvMerchandisingDrawingsVersion: TcxGridDBColumn
        DataBinding.FieldName = 'Version'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvMerchandisingDrawingsComments: TcxGridDBColumn
        DataBinding.FieldName = 'Notes'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 515
      end
      object tvMerchandisingDrawingsPCOStatus: TcxGridDBColumn
        Caption = 'Status'
        DataBinding.FieldName = 'PCOStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvMerchandisingDrawingsStatusNotes: TcxGridDBColumn
        Caption = 'Status Notes'
        DataBinding.FieldName = 'StatusNotes'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
      object tvMerchandisingDrawingsLoggedDate: TcxGridDBColumn
        Caption = 'Logged Date'
        DataBinding.FieldName = 'StatusLoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvMerchandisingDrawingsLoggedBy: TcxGridDBColumn
        Caption = 'Logged By'
        DataBinding.FieldName = 'StatusLoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMerchandisingDrawingsVersionComments: TcxGridDBColumn
        Caption = 'Version Comments'
        DataBinding.FieldName = 'VersionComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
    end
    object lvPlans: TcxGridLevel
      Caption = 'Plans'
      GridView = tvPlans
    end
    object lvApprovedDrawings: TcxGridLevel
      Caption = 'Base House Drawings'
      GridView = tvApprovedDrawings
    end
    object lvContractAddendum: TcxGridLevel
      Caption = 'Base House Contract'
      GridView = tvContractAddendum
    end
    object lvOptionsPricing: TcxGridLevel
      Caption = 'Options Pricing'
      GridView = tvOptionsPricing
    end
    object lvMerchandisingDrawings: TcxGridLevel
      Caption = 'Merchandising Drawings'
      GridView = tvMerchandisingDrawings
    end
    object lvBuyerOptionsProgram: TcxGridLevel
      Caption = 'Buyer Options Catalog'
      GridView = tvBuyerOptionsProgram
    end
    object lvAPCSpecifications: TcxGridLevel
      Caption = 'APC Specs'
      GridView = tvAPCSpecifications
    end
    object lvMasterContract: TcxGridLevel
      Caption = 'Master Contract'
      GridView = tvMasterContract
    end
    object lvMasterCabinetFile: TcxGridLevel
      Caption = 'Master Cabinet File'
      GridView = tvMasterCabinetFile
    end
    object lvFieldMeasureBooks: TcxGridLevel
      Caption = 'Field Measure Books'
      GridView = tvFieldMeasureBooks
    end
  end
  object pnlToolBar2: TPanel
    Left = 0
    Top = 207
    Width = 1717
    Height = 41
    Align = alTop
    TabOrder = 2
    object ToolBar2: TToolBar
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
      Images = dmProjectPlansAmendments.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object ToolButton2: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 8
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAmendments
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 47
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAmendments
      end
      object ToolButton5: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
    end
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 608
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 1072
    Top = 4
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Perint P F Ls')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45503.431883402780000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel File|*.xls|All Files|*.*'
    Left = 384
    Top = 424
  end
  object MainMenu1: TMainMenu
    Left = 344
    Top = 424
    object Modules1: TMenuItem
      Caption = 'Modules'
      object ProjectRooms1: TMenuItem
        Caption = 'Project Rooms'
        OnClick = ProjectRooms1Click
      end
      object PCOProjectStatus1: TMenuItem
        Caption = 'PCO Project Status'
        OnClick = PCOProjectStatus1Click
      end
    end
  end
  object datProductProjects: TFDQuery
    AfterOpen = datProductProjectsAfterOpen
    BeforePost = datProductProjectsBeforePost
    AfterPost = datProductProjectsAfterPost
    Connection = dmProjectPlansAmendments.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM ProductProjects'
      'WHERE ID = :ProjectID')
    Left = 624
    Top = 328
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
    Left = 656
    Top = 328
  end
  object qryBuilders: TFDQuery
    Filter = 'Customer_Type = '#39'Builder'#39' AND Status <> '#39'Closed'#39
    Connection = dmProjectPlansAmendments.conMPCS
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
    Left = 112
    Top = 64
  end
  object dsBuilders: TDataSource
    DataSet = qryBuilders
    Left = 144
    Top = 64
  end
  object qryFieldMeasure: TFDQuery
    AfterOpen = qryFieldMeasureAfterOpen
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM ProductFieldMeasureRequired')
    Left = 488
    Top = 392
  end
  object dsFieldRequired: TDataSource
    DataSet = qryFieldMeasure
    Left = 520
    Top = 392
  end
  object qryLocations: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM Cities'
      'ORDER BY City')
    Left = 784
    Top = 304
  end
  object dsLocations: TDataSource
    DataSet = qryLocations
    Left = 816
    Top = 304
  end
  object alDB: TActionList
    Images = dmProjectPlansAmendments.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 640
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
  object qryApprovedDrawings: TFDQuery
    Tag = 1
    AfterOpen = qryApprovedDrawingsAfterOpen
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
      #9',PPA.ApprovedDrawingsID'
      #9',PPA.Notes'
      #9',PPA.LoggedBy'
      #9',PPA.LoggedDate'
      #9',PP.[Plan]'
      #9',PP.PlanName'
      #9',PA.Version'
      
        #9',FORMAT(PA.[Version],'#39'00'#39')+'#39'- '#39'+ISNULL(PA.Comments,'#39#39') AS Versi' +
        'onComments'
      #9',PP.SortOrder'
      #9',S.Description AS PCOStatus'
      #9',L.Notes AS StatusNotes '
      #9',L.LoggedBy AS StatusLoggedBy'
      #9',L.LoggedDate AS StatusLoggedDate'
      'FROM ProjectPlansApprovedDrawings PPA'
      #9'INNER JOIN ProjectPlans PP ON PP.ID = PPA.PlanID'
      
        #9'INNER JOIN ProjectApprovedDrawings PA ON PA.ProjectID = PPA.Pro' +
        'jectID AND PA.ID = PPA.ApprovedDrawingsID'
      ' '#9'LEFT OUTER JOIN ('
      #9#9'SELECT *'
      #9#9'FROM ChangeLog_ProjectPlansApprovedDrawings AS LF1'
      #9#9'WHERE ('
      #9#9#9#9'ID = ('
      #9#9#9#9#9'SELECT MAX(ID) AS MaxID'
      #9#9#9#9#9'FROM ChangeLog_ProjectPlansApprovedDrawings AS LF2'
      
        #9#9#9#9#9'WHERE (LF2.PlansApprovedDrawingsID = LF1.PlansApprovedDrawi' +
        'ngsID)'
      #9#9#9#9#9'GROUP BY PlansApprovedDrawingsID'
      #9#9#9#9#9')'
      #9#9#9#9')'
      #9#9') AS L ON L.PlansApprovedDrawingsID = PPA.ID'
      #9'LEFT OUTER JOIN PCOProjectStatus S ON S.ID = L.PCOStatusID'
      'WHERE PPA.ProjectID = :ProjectID ')
    Left = 72
    Top = 473
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 371
      end>
  end
  object dsApprovedDrawings: TDataSource
    DataSet = qryApprovedDrawings
    Left = 104
    Top = 473
  end
  object qryAPCSpecifications: TFDQuery
    Tag = 1
    AfterOpen = qryAPCSpecificationsAfterOpen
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
      #9',PPA.APCSpecificationsID'
      #9',PPA.Notes'
      #9',PPA.LoggedBy'
      #9',PPA.LoggedDate'
      #9',PP.[Plan]'
      #9',PP.PlanName'
      #9',PA.Revision'
      
        ' '#9',FORMAT(PA.Revision, '#39'00'#39') +'#39'- '#39'+ISNULL(PA.Comments,'#39#39') AS Rev' +
        'isionComments'
      #9',PP.SortOrder'
      #9',S.Description AS PCOStatus'
      #9',L.Notes AS StatusNotes '
      #9',L.LoggedBy AS StatusLoggedBy'
      #9',L.LoggedDate AS StatusLoggedDate'
      'FROM ProjectPlansAPCSpecifications PPA'
      #9'INNER JOIN ProjectPlans PP ON PP.ID = PPA.PlanID'
      
        #9'INNER JOIN ProjectAPCSpecifications PA ON PA.ProjectID = PPA.Pr' +
        'ojectID AND PA.ID = PPA.APCSpecificationsID'
      ' '#9'LEFT OUTER JOIN ('
      #9#9'SELECT *'
      #9#9'FROM ChangeLog_ProjectPlansAPCSpecifications AS LF1'
      #9#9'WHERE ('
      #9#9#9#9'ID = ('
      #9#9#9#9#9'SELECT MAX(ID) AS MaxID'
      #9#9#9#9#9'FROM ChangeLog_ProjectPlansAPCSpecifications AS LF2'
      
        #9#9#9#9#9'WHERE (LF2.PlansAPCSpecificationsID = LF1.PlansAPCSpecifica' +
        'tionsID)'
      #9#9#9#9#9'GROUP BY PlansAPCSpecificationsID'
      #9#9#9#9#9')'
      #9#9#9#9')'
      #9#9') AS L ON L.PlansAPCSpecificationsID = PPA.ID'
      #9'LEFT OUTER JOIN PCOProjectStatus S ON S.ID = L.PCOStatusID'
      'WHERE PPA.ProjectID = :ProjectID ')
    Left = 72
    Top = 516
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 371
      end>
  end
  object dsAPCSpecifications: TDataSource
    DataSet = qryAPCSpecifications
    Left = 104
    Top = 516
  end
  object qryBuyerOptionsProgram: TFDQuery
    Tag = 1
    AfterOpen = qryBuyerOptionsProgramAfterOpen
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
      #9',PPA.BuyerOptionsProgramID'
      #9',PPA.Notes'
      #9',PPA.LoggedBy'
      #9',PPA.LoggedDate'
      #9',PP.[Plan]'
      #9',PP.PlanName'
      #9',PA.Revision'
      
        ' '#9',FORMAT(PA.Revision, '#39'00'#39') +'#39'- '#39'+ISNULL(PA.Comments,'#39#39') AS Rev' +
        'isionComments'
      '  '#9',PP.SortOrder'
      #9',S.Description AS PCOStatus'
      #9',L.Notes AS StatusNotes '
      #9',L.LoggedBy AS StatusLoggedBy'
      #9',L.LoggedDate AS StatusLoggedDate   '
      'FROM ProjectPlansBuyerOptionsProgram PPA'
      #9'INNER JOIN ProjectPlans PP ON PP.ID = PPA.PlanID'
      
        #9'INNER JOIN ProjectBuyerOptionsProgram PA ON PA.ProjectID = PPA.' +
        'ProjectID AND PA.ID = PPA.BuyerOptionsProgramID'
      '  '#9'LEFT OUTER JOIN ('
      #9#9'SELECT *'
      #9#9'FROM ChangeLog_ProjectPlansBuyerOptionsProgram AS LF1'
      #9#9'WHERE ('
      #9#9#9#9'ID = ('
      #9#9#9#9#9'SELECT MAX(ID) AS MaxID'
      #9#9#9#9#9'FROM ChangeLog_ProjectPlansBuyerOptionsProgram AS LF2'
      
        #9#9#9#9#9'WHERE (LF2.PlansBuyerOptionsProgramID = LF1.PlansBuyerOptio' +
        'nsProgramID)'
      #9#9#9#9#9'GROUP BY PlansBuyerOptionsProgramID'
      #9#9#9#9#9')'
      #9#9#9#9')'
      #9#9') AS L ON L.PlansBuyerOptionsProgramID = PPA.ID'
      #9'LEFT OUTER JOIN PCOProjectStatus S ON S.ID = L.PCOStatusID'
      'WHERE PPA.ProjectID = :ProjectID ')
    Left = 72
    Top = 565
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 371
      end>
  end
  object dsBuyerOptionsProgram: TDataSource
    DataSet = qryBuyerOptionsProgram
    Left = 104
    Top = 565
  end
  object qryMasterCabinetFile: TFDQuery
    Tag = 1
    AfterOpen = qryMasterCabinetFileAfterOpen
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
      #9',PPA.MasterCabinetFileID'
      #9',PPA.Notes'
      #9',PPA.LoggedBy'
      #9',PPA.LoggedDate'
      #9',PP.[Plan]'
      #9',PP.PlanName'
      #9',PA.[Version]'
      
        ' '#9',FORMAT(PA.[Version], '#39'00'#39') +'#39'- '#39'+PA.Comments AS VersionCommen' +
        'ts'
      '  '#9',PP.SortOrder'
      #9',S.Description AS PCOStatus'
      #9',L.Notes AS StatusNotes '
      #9',L.LoggedBy AS StatusLoggedBy'
      #9',L.LoggedDate AS StatusLoggedDate   '
      'FROM ProjectPlansMasterCabinetFile PPA'
      #9'INNER JOIN ProjectPlans PP ON PP.ID = PPA.PlanID'
      
        #9'INNER JOIN ProjectMasterCabinetFile PA ON PA.ProjectID = PPA.Pr' +
        'ojectID AND PA.ID = PPA.MasterCabinetFileID'
      ' '#9'LEFT OUTER JOIN ('
      #9#9'SELECT *'
      #9#9'FROM ChangeLog_ProjectPlansMasterCabinetFile AS LF1'
      #9#9'WHERE ('
      #9#9#9#9'ID = ('
      #9#9#9#9#9'SELECT MAX(ID) AS MaxID'
      #9#9#9#9#9'FROM ChangeLog_ProjectPlansMasterCabinetFile AS LF2'
      
        #9#9#9#9#9'WHERE (LF2.PlansMasterCabinetFileID = LF1.PlansMasterCabine' +
        'tFileID) AND LF2.Category = '#39'Overall'#39
      #9#9#9#9#9'GROUP BY PlansMasterCabinetFileID'
      #9#9#9#9#9')'
      #9#9#9#9')'
      #9#9') AS L ON L.PlansMasterCabinetFileID = PPA.ID'
      #9'LEFT OUTER JOIN PCOProjectStatus S ON S.ID = L.PCOStatusID '
      'WHERE PPA.ProjectID = :ProjectID ')
    Left = 72
    Top = 619
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 371
      end>
  end
  object dsMasterCabinetFile: TDataSource
    DataSet = qryMasterCabinetFile
    Left = 104
    Top = 619
  end
  object qryMasterContract: TFDQuery
    Tag = 1
    AfterOpen = qryMasterContractAfterOpen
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
      #9',PPA.MasterContractID'
      #9',PPA.Notes'
      #9',PPA.LoggedBy'
      #9',PPA.LoggedDate'
      #9',PP.[Plan]'
      #9',PP.PlanName'
      #9',PA.Revision'
      
        ' '#9',FORMAT(PA.Revision, '#39'00'#39') +'#39'- '#39'+PA.Comments AS RevisionCommen' +
        'ts'
      '  '#9',PP.SortOrder'
      ' '#9',S.Description AS PCOStatus'
      #9',L.Notes AS StatusNotes '
      #9',L.LoggedBy AS StatusLoggedBy'
      #9',L.LoggedDate AS StatusLoggedDate   '
      'FROM ProjectPlansMasterContract PPA'
      #9'INNER JOIN ProjectPlans PP ON PP.ID = PPA.PlanID'
      
        #9'INNER JOIN ProjectMasterContract PA ON PA.ProjectID = PPA.Proje' +
        'ctID AND PA.ID = PPA.MasterContractID'
      ' '#9'LEFT OUTER JOIN ('
      #9#9'SELECT *'
      #9#9'FROM ChangeLog_ProjectPlansMasterContract AS LF1'
      #9#9'WHERE ('
      #9#9#9#9'ID = ('
      #9#9#9#9#9'SELECT MAX(ID) AS MaxID'
      #9#9#9#9#9'FROM ChangeLog_ProjectPlansMasterContract AS LF2'
      
        #9#9#9#9#9'WHERE (LF2.PlansMasterContractID = LF1.PlansMasterContractI' +
        'D)'
      #9#9#9#9#9'GROUP BY PlansMasterContractID'
      #9#9#9#9#9')'
      #9#9#9#9')'
      #9#9') AS L ON L.PlansMasterContractID = PPA.ID'
      #9'LEFT OUTER JOIN PCOProjectStatus S ON S.ID = L.PCOStatusID  '
      'WHERE PPA.ProjectID = :ProjectID ')
    Left = 72
    Top = 662
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 371
      end>
  end
  object dsMasterContract: TDataSource
    DataSet = qryMasterContract
    Left = 104
    Top = 662
  end
  object qryFieldMeasureBooks: TFDQuery
    Tag = 1
    AfterOpen = qryFieldMeasureBooksAfterOpen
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
      #9',PPA.FieldMeasureBooksID'
      #9',PPA.Notes'
      #9',PPA.LoggedBy'
      #9',PPA.LoggedDate'
      #9',PP.[Plan]'
      #9',PP.PlanName'
      #9',PA.Revision'
      
        ' '#9',FORMAT(PA.Revision, '#39'00'#39') +'#39'- '#39'+PA.Comments AS RevisionCommen' +
        'ts'
      '  '#9',PP.SortOrder'
      #9',S.Description AS PCOStatus'
      #9',L.Notes AS StatusNotes '
      #9',L.LoggedBy AS StatusLoggedBy'
      #9',L.LoggedDate AS StatusLoggedDate   '
      'FROM ProjectPlansFieldMeasureBooks PPA'
      #9'INNER JOIN ProjectPlans PP ON PP.ID = PPA.PlanID'
      
        #9'INNER JOIN ProjectFieldMeasureBooks PA ON PA.ProjectID = PPA.Pr' +
        'ojectID AND PA.ID = PPA.FieldMeasureBooksID'
      '  '#9'LEFT OUTER JOIN ('
      #9#9'SELECT *'
      #9#9'FROM ChangeLog_ProjectPlansFieldMeasureBooks AS LF1'
      #9#9'WHERE ('
      #9#9#9#9'ID = ('
      #9#9#9#9#9'SELECT MAX(ID) AS MaxID'
      #9#9#9#9#9'FROM ChangeLog_ProjectPlansFieldMeasureBooks AS LF2'
      
        #9#9#9#9#9'WHERE (LF2.PlansFieldMeasureBooksID = LF1.PlansFieldMeasure' +
        'BooksID)'
      #9#9#9#9#9'GROUP BY PlansFieldMeasureBooksID'
      #9#9#9#9#9')'
      #9#9#9#9')'
      #9#9') AS L ON L.PlansFieldMeasureBooksID = PPA.ID'
      #9'LEFT OUTER JOIN PCOProjectStatus S ON S.ID = L.PCOStatusID'
      'WHERE PPA.ProjectID = :ProjectID ')
    Left = 72
    Top = 705
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 371
      end>
  end
  object dsFieldMeasureBooks: TDataSource
    DataSet = qryFieldMeasureBooks
    Left = 104
    Top = 705
  end
  object qryProjectNameExists: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS Count'
      'FROM ProductProjects '
      'WHERE ProjectName = :ProjectName')
    Left = 568
    Top = 272
    ParamData = <
      item
        Name = 'PROJECTNAME'
        DataType = ftString
        ParamType = ptInput
        Value = 'Happy Valley'
      end>
  end
  object qryContractAddendum: TFDQuery
    Tag = 1
    AfterOpen = qryContractAddendumAfterOpen
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      'SELECT'
      #9'PPA.ID'
      #9',PPA.ProjectID'
      #9',PPA.PlanID'
      #9',PPA.ContractAddendumID'
      #9',PPA.Notes'
      #9',PPA.LoggedBy'
      #9',PPA.LoggedDate'
      #9',PP.[Plan]'
      #9',PP.PlanName'
      #9',PA.Addendum'
      #9',(SELECT PPA1.BaseHouseAmount '
      #9'  FROM ProjectPlansContractAddendum PPA1'
      
        #9#9'INNER JOIN ProjectContractAddendum PA1 ON PA1.ProjectID = PPA1' +
        '.ProjectID AND PA1.ID = PPA1.ContractAddendumID'
      
        #9'  WHERE PPA1.ProjectID = PPA.ProjectID AND PPA1.PlanID = PPA.Pl' +
        'anID AND PA1.Addendum = (PA.Addendum - 1)) AS OldAmount'
      #9',PPA.OCIPAmount'
      ''
      #9',PPA.BaseHouseAmount'
      ' '#9',PPA.BaseHouseAmount - '
      #9#9'(SELECT PPA1.BaseHouseAmount '
      #9#9'  FROM ProjectPlansContractAddendum PPA1'
      
        #9#9#9'INNER JOIN ProjectContractAddendum PA1 ON PA1.ProjectID = PPA' +
        '1.ProjectID AND PA1.ID = PPA1.ContractAddendumID'
      
        #9#9'  WHERE PPA1.ProjectID = PPA.ProjectID AND PPA1.PlanID = PPA.P' +
        'lanID AND PA1.Addendum = (PA.Addendum - 1))'
      #9' AS BaseHouseAmountNetChange'
      #9',(SELECT PPA1.BaseHouseLF '
      #9'  FROM ProjectPlansContractAddendum PPA1'
      
        #9#9'INNER JOIN ProjectContractAddendum PA1 ON PA1.ProjectID = PPA1' +
        '.ProjectID AND PA1.ID = PPA1.ContractAddendumID'
      
        #9'  WHERE PPA1.ProjectID = PPA.ProjectID AND PPA1.PlanID = PPA.Pl' +
        'anID AND PA1.Addendum = (PA.Addendum - 1)) AS OldLF'
      ''
      #9',PPA.BaseHouseLF'
      ' '#9',PPA.BaseHouseLF - '
      #9#9'(SELECT PPA1.BaseHouseLF '
      #9#9'  FROM ProjectPlansContractAddendum PPA1'
      
        #9#9#9'INNER JOIN ProjectContractAddendum PA1 ON PA1.ProjectID = PPA' +
        '1.ProjectID AND PA1.ID = PPA1.ContractAddendumID'
      
        #9#9'  WHERE PPA1.ProjectID = PPA.ProjectID AND PPA1.PlanID = PPA.P' +
        'lanID AND PA1.Addendum = (PA.Addendum - 1))'
      #9' AS BaseHouseLFNetChange'
      ''
      #9',PPA.CancelledDate'
      
        #9',FORMAT(PA.[Addendum],'#39'00'#39')+'#39'- '#39'+ISNULL(PA.Comments,'#39#39') AS Vers' +
        'ionComments'
      #9',PP.SortOrder'
      #9',S.Description AS PCOStatus'
      #9',L.Notes AS StatusNotes'
      #9',CO.ID AS COID'
      #9',CO.Version AS COVersion'
      #9',CO.CancelledDate AS COCancelledDate'
      'FROM ProjectPlansContractAddendum PPA'
      #9'INNER JOIN ProjectPlans PP ON PP.ID = PPA.PlanID'
      
        #9'INNER JOIN ProjectContractAddendum PA ON PA.ProjectID = PPA.Pro' +
        'jectID AND PA.ID = PPA.ContractAddendumID'
      #9'LEFT OUTER JOIN ('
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
      #9'LEFT OUTER JOIN ChangeOrders CO ON CO.ID = PA.ChangeOrderID'
      'WHERE PPA.ProjectID = @PROJECTID '
      #9)
    Left = 72
    Top = 387
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 339
      end>
  end
  object dsContractAddendum: TDataSource
    DataSet = qryContractAddendum
    Left = 104
    Top = 387
  end
  object qryOptionsProgram: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM CompanyOptions.dbo.BuilderProgram'
      'WHERE BuilderID = :BuilderID'
      '')
    Left = 688
    Top = 408
    ParamData = <
      item
        Name = 'BUILDERID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsOptionsProgram: TDataSource
    DataSet = qryOptionsProgram
    Left = 720
    Top = 408
  end
  object qryOptionsPricing: TFDQuery
    Tag = 1
    AfterOpen = qryOptionsPricingAfterOpen
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT'
      #9'PA.ID'
      #9',PA.ProjectID'
      #9',PA.Version'
      #9',PPA.PlanID'
      #9',PA.ID AS OptionsPricingID'
      #9',PPA.Comments'
      #9',PPA.LoggedBy'
      #9',PPA.LoggedDate'
      #9',PP.[Plan]'
      #9',PP.PlanName'
      
        #9',FORMAT(PA.Version, '#39'00'#39') +'#39'- '#39'+ISNULL(PA.Comments,'#39#39') AS Versi' +
        'onComments'
      ' '#9',PP.SortOrder'
      #9',S.Description AS PCOStatus'
      #9',L.Notes AS StatusNotes '
      #9',L.LoggedBy AS StatusLoggedBy'
      #9',L.LoggedDate AS StatusLoggedDate   '
      'FROM ProjectOptionsPricingProgram PA '
      
        #9'LEFT OUTER JOIN ProjectPlansOptionsPricingProgram PPA ON PPA.Pr' +
        'ojectID = PA.ProjectID  AND PA.ID = PPA.OptionsPricingID'
      #9'LEFT OUTER JOIN ProjectPlans PP ON PP.ID = PPA.PlanID'
      '  '#9'LEFT OUTER JOIN ('
      #9#9'SELECT *'
      #9#9'FROM ChangeLog_ProjectPlansOptionsPricing AS LF1'
      #9#9'WHERE ('
      #9#9#9#9'ID = ('
      #9#9#9#9#9'SELECT MAX(ID) AS MaxID'
      #9#9#9#9#9'FROM ChangeLog_ProjectPlansOptionsPricing AS LF2'
      
        #9#9#9#9#9'WHERE (LF2.PlansOptionsPricingID = LF1.PlansOptionsPricingI' +
        'D)'
      #9#9#9#9#9'GROUP BY PlansOptionsPricingID'
      #9#9#9#9#9')'
      #9#9#9#9')'
      #9#9') AS L ON L.PlansOptionsPricingID = PPA.ID'
      #9'LEFT OUTER JOIN PCOProjectStatus S ON S.ID = L.PCOStatusID'
      'WHERE PA.ProjectID = :ProjectID ')
    Left = 72
    Top = 430
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 339
      end>
  end
  object dsOptionsPricing: TDataSource
    DataSet = qryOptionsPricing
    Left = 104
    Top = 430
  end
  object qryHasPricing: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS OptionsCount'
      'FROM CompanyOptions.dbo.ProjectOptions O'
      
        #9#9'INNER JOIN mpcs.dbo.ProjectOptionsPricingProgram PPA ON PPA.Pr' +
        'ojectID = O.ProjectID '
      'WHERE O.ProjectID = :ProjectID')
    Left = 328
    Top = 612
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datPlans: TFDQuery
    Tag = 1
    Connection = dmProjectTimeline.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT * '
      'FROM ProjectPlans'
      'WHERE ProjectID = :ProjectID')
    Left = 72
    Top = 345
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 10
      end>
  end
  object dsPlans: TDataSource
    DataSet = datPlans
    Left = 104
    Top = 345
  end
  object qryAllowProjectSetup: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT UserID'
      #9',ISNULL(AllowProjectSetup,0) As AllowProjectSetup'
      'FROM gasBinder.dbo.Users'
      'WHERE UserID = :UserID')
    Left = 328
    Top = 552
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = 'DavidT'
      end>
  end
  object cmdMeetingRequired: TFDCommand
    Connection = dmProjectPlansAmendments.conMPCS
    CommandText.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      'DECLARE @MANAGEDSELFMANAGED VARCHAR(15) = :ManagedSelfManaged'
      ''
      'UPDATE PCJobData '
      
        #9'SET pd_MeetingRequiredBox = CASE WHEN @MANAGEDSELFMANAGED = '#39'Ma' +
        'naged'#39' THEN 1 ELSE 0 END'
      'WHERE ProjectID = @PROJECTID')
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MANAGEDSELFMANAGED'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 488
    Top = 488
  end
  object pmRooms: TPopupMenu
    Left = 536
    Top = 640
    object Rooms1: TMenuItem
      Caption = 'Rooms'
      OnClick = Rooms1Click
    end
  end
  object qryMerchandisingDrawings: TFDQuery
    Tag = 1
    AfterOpen = qryMerchandisingDrawingsAfterOpen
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
      #9',PPA.MerchandisingDrawingsID'
      #9',PPA.Notes'
      #9',PPA.LoggedBy'
      #9',PPA.LoggedDate'
      #9',PP.[Plan]'
      #9',PP.PlanName'
      #9',PA.Version'
      
        #9',FORMAT(PA.[Version],'#39'00'#39')+'#39'- '#39'+ISNULL(PA.Comments,'#39#39') AS Versi' +
        'onComments'
      #9',PP.SortOrder'
      #9',S.Description AS PCOStatus'
      #9',L.Notes AS StatusNotes '
      #9',L.LoggedBy AS StatusLoggedBy'
      #9',L.LoggedDate AS StatusLoggedDate'
      'FROM ProjectPlansMerchandisingDrawings PPA'
      #9'INNER JOIN ProjectPlans PP ON PP.ID = PPA.PlanID'
      
        #9'INNER JOIN ProjectMerchandisingDrawings PA ON PA.ProjectID = PP' +
        'A.ProjectID AND PA.ID = PPA.MerchandisingDrawingsID'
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
      'WHERE PPA.ProjectID = :ProjectID ')
    Left = 224
    Top = 465
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 371
      end>
  end
  object dsMerchandisingDrawings: TDataSource
    DataSet = qryMerchandisingDrawings
    Left = 256
    Top = 465
  end
  object qryCheckJobNumRange: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    SQL.Strings = (
      'DECLARE @START INT = :StartJobNum'
      'DECLARE @END INT = :EndJobNum'
      'DECLARE @PROJECTID INT = :ProjectID'
      ''
      'SELECT COUNT(ID) AS JobCount '
      'FROM PCJobData '
      'WHERE JobNum BETWEEN @START AND @END '
      #9'AND ProjectID <> @PROJECTID')
    Left = 952
    Top = 168
    ParamData = <
      item
        Name = 'STARTJOBNUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ENDJOBNUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryBillingProfiles: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID, ProfileName'
      'FROM BuilderBillingProfiles'
      'WHERE BuilderID = :BuilderID'
      'ORDER BY  ProfileName')
    Left = 1224
    Top = 185
    ParamData = <
      item
        Name = 'BUILDERID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsBillingProfiles: TDataSource
    DataSet = qryBillingProfiles
    Left = 1248
    Top = 184
  end
end
