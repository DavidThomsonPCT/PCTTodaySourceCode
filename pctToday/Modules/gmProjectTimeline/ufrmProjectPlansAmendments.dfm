object frmProjectPlansAmendments: TfrmProjectPlansAmendments
  Left = 0
  Top = 0
  BorderStyle = bsSingle
  Caption = 'Project Plans and Amendments'
  ClientHeight = 515
  ClientWidth = 940
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object pnlProject: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 940
    Height = 139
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
      Top = 55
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
      Top = 109
      Width = 88
      Height = 13
      Alignment = taRightJustify
      Caption = 'Project Folder Link'
    end
    object Label8: TLabel
      Left = 18
      Top = 82
      Width = 77
      Height = 13
      Alignment = taRightJustify
      Caption = 'Marketing Name'
    end
    object edtProjectName: TcxDBTextEdit
      Left = 101
      Top = 52
      DataBinding.DataField = 'ProjectName'
      DataBinding.DataSource = dsProductProjects
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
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
      TabOrder = 3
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
      TabOrder = 4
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
      TabOrder = 5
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
      TabOrder = 6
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
      Top = 106
      DataBinding.DataField = 'ProjectFolderLink'
      DataBinding.DataSource = dsProductProjects
      Properties.Alignment.Horz = taCenter
      Properties.UsePrefix = upNever
      TabOrder = 8
      Width = 639
    end
    object edtMarketingName: TcxDBTextEdit
      Left = 101
      Top = 79
      DataBinding.DataField = 'MarketingName'
      DataBinding.DataSource = dsProductProjects
      Properties.Alignment.Horz = taCenter
      TabOrder = 2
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
      Left = 145
      Top = 9
      Width = 160
      Height = 25
      Caption = 'Add Plans'
      TabOrder = 1
      OnClick = btnPlansClick
    end
    object btnAmendments: TButton
      Left = 351
      Top = 13
      Width = 160
      Height = 25
      Caption = 'Add Amendments'
      TabOrder = 2
      OnClick = btnAmendmentsClick
    end
    object btnAmendmenntstoPlans: TButton
      Left = 556
      Top = 13
      Width = 160
      Height = 25
      Caption = 'Apply Amendments to Plans'
      TabOrder = 3
      OnClick = btnAmendmenntstoPlansClick
    end
    object btnArchitecturalChange: TButton
      Left = 351
      Top = 3
      Width = 160
      Height = 25
      Caption = 'Add Arch. Change'
      TabOrder = 4
      Visible = False
      OnClick = btnArchitecturalChangeClick
    end
    object btnArchitecturalPlanNotes: TButton
      Left = 556
      Top = 3
      Width = 160
      Height = 25
      Caption = 'Arch. Plan Notes'
      TabOrder = 5
      Visible = False
      OnClick = btnArchitecturalPlanNotesClick
    end
    object btnAddOptions: TButton
      Left = 761
      Top = 9
      Width = 160
      Height = 25
      Caption = 'Add Options'
      TabOrder = 6
      OnClick = btnAddOptionsClick
    end
  end
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 180
    Width = 940
    Height = 335
    Align = alClient
    TabOrder = 2
    Properties.ActivePage = tsContract
    Properties.CustomButtons.Buttons = <>
    OnChange = cxPageControl1Change
    ClientRectBottom = 335
    ClientRectRight = 940
    ClientRectTop = 24
    object tsContract: TcxTabSheet
      Caption = 'Contract Amendments'
      ImageIndex = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object grdAmendments: TcxGrid
        Left = 0
        Top = 0
        Width = 940
        Height = 311
        Align = alClient
        TabOrder = 0
        object tvAmendments: TcxGridDBTableView
          PopupMenu = pmAmendments
          OnDblClick = tvAmendmentsDblClick
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnEditing = tvAmendmentsEditing
          DataController.DataSource = dsAmendments
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.CellHints = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.CellAutoHeight = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmProjectTimeline.styOddRow
          object tvAmendmentsID: TcxGridDBColumn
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
          object tvAmendmentsProjectID: TcxGridDBColumn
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
          object tvAmendmentsVersion: TcxGridDBColumn
            Caption = 'Amendment Ver.'
            DataBinding.FieldName = 'Version'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvAmendmentsBidRevision: TcxGridDBColumn
            Caption = 'Bid Rev.'
            DataBinding.FieldName = 'BidRevision'
            DataBinding.IsNullValueType = True
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvAmendmentsReleasePhase: TcxGridDBColumn
            Caption = 'Release Phase'
            DataBinding.FieldName = 'ReleasePhase'
            DataBinding.IsNullValueType = True
            HeaderAlignmentHorz = taCenter
            Width = 95
          end
          object tvAmendmentsNotes: TcxGridDBColumn
            Caption = 'Comments'
            DataBinding.FieldName = 'Notes'
            DataBinding.IsNullValueType = True
            HeaderAlignmentHorz = taCenter
            Width = 465
          end
          object tvAmendmentsLoggedDate: TcxGridDBColumn
            Caption = 'Logged Date'
            DataBinding.FieldName = 'LoggedDate'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 100
          end
          object tvAmendmentsLoggedBy: TcxGridDBColumn
            Caption = 'Logged By'
            DataBinding.FieldName = 'LoggedBy'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 100
          end
        end
        object lvAmendments: TcxGridLevel
          GridView = tvAmendments
        end
      end
    end
    object tsArchitectural: TcxTabSheet
      Caption = 'Architectural Changes'
      ImageIndex = 1
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object grdArchitecturals: TcxGrid
        Left = 0
        Top = 0
        Width = 940
        Height = 311
        Align = alClient
        TabOrder = 0
        object tvArchitecturals: TcxGridDBTableView
          OnDblClick = tvArchitecturalsDblClick
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnEditing = tvAmendmentsEditing
          DataController.DataSource = dsArchitecturals
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvArchitecturalsDeltaNumber
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.CellHints = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.CellAutoHeight = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmProjectTimeline.styOddRow
          object tvArchitecturalsID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvArchitecturalsProjectID: TcxGridDBColumn
            Caption = 'Project ID'
            DataBinding.FieldName = 'ProjectID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvArchitecturalsDeltaNumber: TcxGridDBColumn
            Caption = 'Delta #'
            DataBinding.FieldName = 'DeltaNumber'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvArchitecturalsComments: TcxGridDBColumn
            DataBinding.FieldName = 'Comments'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            HeaderAlignmentHorz = taCenter
            Width = 395
          end
          object tvArchitecturalsLoggedDate: TcxGridDBColumn
            Caption = 'Logged Date'
            DataBinding.FieldName = 'LoggedDate'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 80
          end
          object tvArchitecturalsLoggedBy: TcxGridDBColumn
            Caption = 'Logged By'
            DataBinding.FieldName = 'LoggedBy'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
        end
        object lvArchitecturals: TcxGridLevel
          GridView = tvArchitecturals
        end
      end
    end
  end
  object alDB: TActionList
    Images = dmProjectTimeline.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 296
    Top = 72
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
    BeforeInsert = datProductProjectsBeforeInsert
    BeforePost = datProductProjectsBeforePost
    Connection = dmProjectTimeline.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM ProductProjects'
      'WHERE ID = :ProjectID')
    Left = 112
    Top = 296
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
    Left = 112
    Top = 328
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
    Left = 208
    Top = 408
  end
  object dsBuilders: TDataSource
    DataSet = qryBuilders
    Left = 240
    Top = 408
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
    Left = 368
    Top = 104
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
    Left = 544
    Top = 360
  end
  object dsFieldRequired: TDataSource
    DataSet = qryFieldMeasure
    Left = 576
    Top = 360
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
    Left = 648
    Top = 104
  end
  object dsLocations: TDataSource
    DataSet = qryLocations
    Left = 680
    Top = 104
  end
  object qryAmendments: TFDQuery
    Connection = dmProjectTimeline.conMPCS
    SQL.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      'SELECT *'
      'FROM ProjectContractAddendum'
      'WHERE ProjectID = @PROJECTID ')
    Left = 440
    Top = 257
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 27
      end>
  end
  object dsAmendments: TDataSource
    DataSet = qryAmendments
    Left = 472
    Top = 257
  end
  object qryArchitecturals: TFDQuery
    Connection = dmProjectTimeline.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ProjectArchitecturalPlan'
      'WHERE ProjectID = :ProjectID ')
    Left = 440
    Top = 313
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsArchitecturals: TDataSource
    DataSet = qryArchitecturals
    Left = 472
    Top = 313
  end
  object pmAmendments: TPopupMenu
    Left = 584
    Top = 300
    object AmendmentDataEntry1: TMenuItem
      Caption = 'Amendment Data Entry'
      OnClick = AmendmentDataEntry1Click
    end
  end
  object qryHasOptions: TFDQuery
    Connection = dmProjectTimeline.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS OptionsCount'
      'FROM OptionsCabinets'
      'WHERE ProjectID = :ProjectID'
      '')
    Left = 256
    Top = 292
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
