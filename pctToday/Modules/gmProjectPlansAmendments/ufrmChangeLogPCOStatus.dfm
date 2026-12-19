object frmChangeLogPCOStatus: TfrmChangeLogPCOStatus
  Left = 2019
  Top = 263
  Caption = 'PCO Status'
  ClientHeight = 829
  ClientWidth = 649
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
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 649
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 120
      Height = 39
      Align = alLeft
      ButtonHeight = 41
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmProdSchedule.imgList
      ParentColor = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 9
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnPost: TToolButton
        Left = 9
        Top = 0
        Action = acSave
        ParentShowHint = False
        ShowHint = True
      end
      object btnCancel: TToolButton
        Left = 50
        Top = 0
        Action = acCancel
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton2: TToolButton
        Left = 91
        Top = 0
        Width = 7
        Caption = 'ToolButton2'
        ImageIndex = 2
        Style = tbsSeparator
      end
    end
    object cxLabel1: TcxLabel
      Left = 120
      Top = 12
      Caption = 'Plan'
      TabOrder = 1
    end
    object edtPlan: TcxTextEdit
      Left = 150
      Top = 11
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 80
    end
    object cxLabel2: TcxLabel
      Left = 277
      Top = 12
      Caption = 'Version'
      TabOrder = 3
    end
    object cxLabel3: TcxLabel
      Left = 452
      Top = 12
      Caption = 'PCO #'
      TabOrder = 4
    end
    object edtVersion: TcxDBTextEdit
      Left = 322
      Top = 11
      DataBinding.DataSource = dsStakeHolder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 80
    end
    object edtPCONumber: TcxDBTextEdit
      Left = 494
      Top = 11
      DataBinding.DataField = 'PCONumber'
      DataBinding.DataSource = dsStakeHolder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 80
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 649
    Height = 185
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'PCO Category Instructions'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object lbCategoryComments: TcxLabel
      Left = 8
      Top = 21
      Caption = 'PCO Category Instructions'
      Properties.Alignment.Horz = taLeftJustify
      TabOrder = 0
    end
    object mComments: TcxDBMemo
      Left = 35
      Top = 44
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dsStakeHolder
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 1
      Height = 121
      Width = 569
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 226
    Width = 649
    Height = 303
    Align = alTop
    Buttons = []
    Caption = 'PCO Status'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdChangeLog: TcxGrid
      Left = 1
      Top = 24
      Width = 641
      Height = 272
      Align = alClient
      TabOrder = 0
      object tvChangeLog: TcxGridDBTableView
        OnKeyDown = tvChangeLogKeyDown
        OnCanFocusRecord = tvChangeLogCanFocusRecord
        OnEditing = tvChangeLogEditing
        OnEditKeyDown = tvChangeLogEditKeyDown
        DataController.DataSource = dsChangeLog
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvChangeLogPCOStatusID
          end>
        NewItemRow.InfoText = 'Click here to add to change Status'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProjectPlansAmendments.styOddRow
        OnColumnHeaderClick = tvChangeLogColumnHeaderClick
        OnCustomDrawColumnHeader = tvChangeLogCustomDrawColumnHeader
        object tvChangeLogID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvChangeLogPCOStatusID: TcxGridDBColumn
          Caption = 'PCO Status'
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
          Width = 119
        end
        object tvChangeLogNotes: TcxGridDBColumn
          DataBinding.FieldName = 'Notes'
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 348
        end
        object tvChangeLogLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvChangeLogLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Width = 70
        end
      end
      object lvChangeLog: TcxGridLevel
        GridView = tvChangeLog
      end
    end
  end
  object pnlEdits: TJvCaptionPanel
    Left = 0
    Top = 529
    Width = 649
    Height = 303
    Align = alTop
    Buttons = []
    Caption = 'Edits'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object grdEdits: TcxGrid
      Left = 1
      Top = 24
      Width = 641
      Height = 272
      Align = alClient
      TabOrder = 0
      object tvEdits: TcxGridDBTableView
        OnKeyDown = tvChangeLogKeyDown
        OnCanFocusRecord = tvChangeLogCanFocusRecord
        OnEditing = tvEditsEditing
        OnEditKeyDown = tvChangeLogEditKeyDown
        DataController.DataSource = dsEdits
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
          end>
        NewItemRow.InfoText = 'Click here to add to Edit Details'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProjectPlansAmendments.styOddRow
        OnColumnHeaderClick = tvChangeLogColumnHeaderClick
        OnCustomDrawColumnHeader = tvChangeLogCustomDrawColumnHeader
        object tvEditsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvEditsNotes: TcxGridDBColumn
          Caption = 'Edit Notes'
          DataBinding.FieldName = 'Notes'
          HeaderAlignmentHorz = taCenter
          Width = 395
        end
        object tvEditsApprovedLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'ApprovedLoggedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvEditsApprovedLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'ApprovedLoggedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object tvEditsCompletedLoggedBy: TcxGridDBColumn
          DataBinding.FieldName = 'CompletedLoggedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvEditsCompletedLoggedDate: TcxGridDBColumn
          DataBinding.FieldName = 'CompletedLoggedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
      end
      object lvEdits: TcxGridLevel
        GridView = tvEdits
      end
    end
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 494
    Top = 120
    PixelsPerInch = 96
    object styOddRow: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
    object cxReadOnly: TcxStyle
      AssignedValues = [svColor]
      Color = clBtnFace
    end
  end
  object alDB: TActionList
    Images = dmProdSchedule.imgList
    OnUpdate = alDBUpdate
    Left = 456
    Top = 120
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 11
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object datChangeLogApprovedDrawings: TFDQuery
    AfterPost = datChangeLogApprovedDrawingsAfterPost
    OnNewRecord = datChangeLogApprovedDrawingsNewRecord
    Connection = dmProjectPlansAmendments.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ChangeLog_ProjectPlansApprovedDrawings'
      'WHERE PlansApprovedDrawingsID = :ID')
    Left = 96
    Top = 350
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsChangeLog: TDataSource
    DataSet = datChangeLogFieldMeasureBooks
    Left = 400
    Top = 414
  end
  object qryPCOStatus: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM PCOProjectStatus'
      '')
    Left = 440
    Top = 346
  end
  object dsPCOStatus: TDataSource
    DataSet = qryPCOStatus
    Left = 472
    Top = 346
  end
  object updStatusApprovedDrawings: TFDCommand
    Connection = dmProjectPlansAmendments.conMPCS
    CommandText.Strings = (
      'UPDATE ProjectPlansApprovedDrawings '
      #9'SET PCOStatusID = :PCOStatusID '
      'WHERE ID = :ID AND PlanID = :PlanID')
    ParamData = <
      item
        Name = 'PCOSTATUSID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PLANID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 96
    Top = 402
  end
  object updStatusAPCSpecifications: TFDCommand
    Connection = dmProjectPlansAmendments.conMPCS
    CommandText.Strings = (
      'UPDATE ProjectPlansAPCSpecifications '
      #9'SET PCOStatusID = :PCOStatusID '
      'WHERE ID = :ID AND PlanID = :PlanID')
    ParamData = <
      item
        Name = 'PCOSTATUSID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PLANID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 128
    Top = 402
  end
  object datChangeLogAPCSpecifications: TFDQuery
    AfterPost = datChangeLogAPCSpecificationsAfterPost
    OnNewRecord = datChangeLogAPCSpecificationsNewRecord
    Connection = dmProjectPlansAmendments.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ChangeLog_ProjectPlansAPCSpecifications'
      'WHERE PlansAPCSpecificationsID = :ID')
    Left = 128
    Top = 350
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datChangeLogBuyerOptions: TFDQuery
    AfterPost = datChangeLogBuyerOptionsAfterPost
    OnNewRecord = datChangeLogBuyerOptionsNewRecord
    Connection = dmProjectPlansAmendments.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ChangeLog_ProjectPlansBuyerOptionsProgram'
      'WHERE PlansBuyerOptionsProgramID = :ID')
    Left = 160
    Top = 350
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object updStatusBuyerOptions: TFDCommand
    Connection = dmProjectPlansAmendments.conMPCS
    CommandText.Strings = (
      'UPDATE ProjectPlansBuyerOptionsProgram '
      #9'SET PCOStatusID = :PCOStatusID '
      'WHERE ID = :ID AND PlanID = :PlanID'
      '')
    ParamData = <
      item
        Name = 'PCOSTATUSID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PLANID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 160
    Top = 402
  end
  object datChangeLogFieldMeasureBooks: TFDQuery
    AfterPost = datChangeLogFieldMeasureBooksAfterPost
    OnNewRecord = datChangeLogFieldMeasureBooksNewRecord
    Connection = dmProjectPlansAmendments.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ChangeLog_ProjectPlansFieldMeasureBooks'
      'WHERE PlansFieldMeasureBooksID = :ID')
    Left = 192
    Top = 350
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object updStatusFieldMeasureBooks: TFDCommand
    Connection = dmProjectPlansAmendments.conMPCS
    CommandText.Strings = (
      'UPDATE ProjectPlansFieldMeasureBooks '
      #9'SET PCOStatusID = :PCOStatusID '
      'WHERE ID = :ID AND PlanID = :PlanID')
    ParamData = <
      item
        Name = 'PCOSTATUSID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PLANID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 192
    Top = 402
  end
  object datChangeLogMasterCabinetFile: TFDQuery
    AfterPost = datChangeLogMasterCabinetFileAfterPost
    OnNewRecord = datChangeLogMasterCabinetFileNewRecord
    Connection = dmProjectPlansAmendments.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ChangeLog_ProjectPlansMasterCabinetFile'
      'WHERE PlansMasterCabinetFileID = :ID')
    Left = 224
    Top = 350
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datChangeLogMasterContract: TFDQuery
    AfterPost = datChangeLogMasterContractAfterPost
    OnNewRecord = datChangeLogMasterContractNewRecord
    Connection = dmProjectPlansAmendments.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ChangeLog_ProjectPlansMasterContract'
      'WHERE PlansMasterContractID = :ID')
    Left = 256
    Top = 350
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object updStatusMasterCabinetFile: TFDCommand
    Connection = dmProjectPlansAmendments.conMPCS
    CommandText.Strings = (
      'UPDATE ProjectPlansMasterCabinetFile '
      #9'SET PCOStatusID = :PCOStatusID '
      'WHERE ID = :ID AND PlanID = :PlanID')
    ParamData = <
      item
        Name = 'PCOSTATUSID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PLANID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 224
    Top = 402
  end
  object updStatusMasterContract: TFDCommand
    Connection = dmProjectPlansAmendments.conMPCS
    CommandText.Strings = (
      'UPDATE ProjectPlansMasterContract '
      #9'SET PCOStatusID = :PCOStatusID '
      'WHERE ID = :ID AND PlanID = :PlanID')
    ParamData = <
      item
        Name = 'PCOSTATUSID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PLANID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 256
    Top = 402
  end
  object datChangeLogOptionsPricing: TFDQuery
    AfterPost = datChangeLogOptionsPricingAfterPost
    OnNewRecord = datChangeLogOptionsPricingNewRecord
    Connection = dmProjectPlansAmendments.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ChangeLog_ProjectPlansOptionsPricing'
      'WHERE PlansOptionsPricingID = :ID')
    Left = 288
    Top = 350
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object updProjectOptionsPricing: TFDCommand
    Connection = dmProjectPlansAmendments.conMPCS
    CommandText.Strings = (
      'UPDATE ProjectPlansOptionsPricingProgram'
      #9'SET PCOStatusID = :PCOStatusID '
      'WHERE ID = :ID AND PlanID = :PlanID')
    ParamData = <
      item
        Name = 'PCOSTATUSID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PLANID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 288
    Top = 402
  end
  object dsStakeHolder: TDataSource
    DataSet = qryStakeHolder
    Left = 216
    Top = 124
  end
  object qryStakeHolder: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT SH.*'
      #9',P.PCONumber'
      'FROM PCOProjectStakeHolders SH'
      #9'INNER JOIN PCOs P ON P.ID = SH.PCOID'
      'WHERE SH.ProjectID = :ProjectID'
      #9'AND PCOID = :PCOID')
    Left = 152
    Top = 121
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 339
      end
      item
        Name = 'PCOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 28
      end>
  end
  object datAPCSpecificationsEdits: TFDQuery
    OnNewRecord = datAPCSpecificationsEditsNewRecord
    Connection = dmProjectPlansAmendments.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM ChangeLog_APCSpecificationsPlanEdits'
      'WHERE PlansAPCSpecificationsID = :ID')
    Left = 88
    Top = 609
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsEdits: TDataSource
    DataSet = datAPCSpecificationsEdits
    Left = 312
    Top = 737
  end
  object datApprovedDrawingsEdits: TFDQuery
    OnNewRecord = datApprovedDrawingsEditsNewRecord
    Connection = dmProjectPlansAmendments.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM ChangeLog_ApprovedDrawingsPlanEdits'
      'WHERE PlansApprovedDrawingsID = :ID')
    Left = 96
    Top = 665
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datBuyerOptionsProgramEdits: TFDQuery
    OnNewRecord = datBuyerOptionsProgramEditsNewRecord
    Connection = dmProjectPlansAmendments.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM ChangeLog_BuyerOptionsProgramPlanEdits'
      'WHERE PlansBuyerOptionsProgramID = :ID')
    Left = 192
    Top = 697
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datFieldMeasureBooksEdits: TFDQuery
    OnNewRecord = datFieldMeasureBooksEditsNewRecord
    Connection = dmProjectPlansAmendments.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM ChangeLog_FieldMeasureBooksPlanEdits'
      'WHERE PlansFieldMeasureBooksID = :ID')
    Left = 232
    Top = 601
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datMasterCabinetFileEdits: TFDQuery
    OnNewRecord = datMasterCabinetFileEditsNewRecord
    Connection = dmProjectPlansAmendments.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM ChangeLog_MasterCabinetFilePlanEdits'
      'WHERE PlansMasterCabinetFileID = :ID')
    Left = 328
    Top = 665
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datMasterContractEdits: TFDQuery
    OnNewRecord = datMasterContractEditsNewRecord
    Connection = dmProjectPlansAmendments.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM ChangeLog_MasterContractPlanEdits'
      'WHERE PlansMasterContractID = :ID')
    Left = 376
    Top = 609
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datOptionsPricingEdits: TFDQuery
    OnNewRecord = datOptionsPricingEditsNewRecord
    Connection = dmProjectPlansAmendments.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM ChangeLog_OptionsPricingPlanEdits'
      'WHERE PlansOptionsPricingID = :ID')
    Left = 504
    Top = 633
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datChangeLogMerchandisingDrawings: TFDQuery
    AfterPost = datChangeLogMerchandisingDrawingsAfterPost
    OnNewRecord = datChangeLogMerchandisingDrawingsNewRecord
    Connection = dmProjectPlansAmendments.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ChangeLog_ProjectPlansMerchandisingDrawings'
      'WHERE PlansMerchandisingDrawingsID = :ID')
    Left = 320
    Top = 350
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object updStatusMerchandisingDrawings: TFDCommand
    Connection = dmProjectPlansAmendments.conMPCS
    CommandText.Strings = (
      'UPDATE ProjectPlansMerchandisingDrawings '
      #9'SET PCOStatusID = :PCOStatusID '
      'WHERE ID = :ID AND PlanID = :PlanID')
    ParamData = <
      item
        Name = 'PCOSTATUSID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PLANID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 320
    Top = 402
  end
  object datMerchandisingDrawingsEdits: TFDQuery
    OnNewRecord = datMerchandisingDrawingsEditsNewRecord
    Connection = dmProjectPlansAmendments.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM ChangeLog_MerchandisingDrawingsPlanEdits'
      'WHERE PlansMerchandisingDrawingsID = :ID')
    Left = 440
    Top = 705
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
