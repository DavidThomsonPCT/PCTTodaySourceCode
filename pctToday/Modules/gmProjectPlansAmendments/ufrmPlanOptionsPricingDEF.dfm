object frmPlanOptionsPricingDEF: TfrmPlanOptionsPricingDEF
  Left = 0
  Top = 0
  Caption = 'Option Pricing PCO Status Data Entry'
  ClientHeight = 811
  ClientWidth = 637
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
    Width = 637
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
    object btnEditPricing: TcxButton
      Left = 528
      Top = 9
      Width = 100
      Height = 25
      Caption = 'Edit Pricing'
      TabOrder = 1
      OnClick = btnEditPricingClick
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
  object pnlArchitectural: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 637
    Height = 199
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Options Price Change DEF'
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
      DataBinding.DataSource = dsOptionsPricing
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
      DataBinding.DataSource = dsOptionsPricing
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
      DataBinding.DataSource = dsOptionsPricing
      TabOrder = 5
      Height = 105
      Width = 441
    end
    object edtVersion: TcxDBCurrencyEdit
      Left = 90
      Top = 23
      DataBinding.DataField = 'Version'
      DataBinding.DataSource = dsOptionsPricing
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
    Top = 513
    Width = 637
    Height = 298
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
      Width = 629
      Height = 267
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
        object tvPlansOptionsPricingID: TcxGridDBColumn
          Caption = 'Option Pricing ID'
          DataBinding.FieldName = 'OptionsPricingID'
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
        object tvPlansPCOStatus: TcxGridDBColumn
          Caption = 'Status'
          DataBinding.FieldName = 'PCOStatus'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 88
        end
        object tvPlansStatusNotes: TcxGridDBColumn
          Caption = 'Status Notes'
          DataBinding.FieldName = 'StatusNotes'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 280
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
    Width = 637
    Height = 273
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Options Price PCO Status'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object grdChangeLog: TcxGrid
      Left = 1
      Top = 24
      Width = 629
      Height = 242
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
        object tvChangeLogFieldMeasureBooksID: TcxGridDBColumn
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
  object alDB: TActionList
    Images = dmProjectTimeline.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 336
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
  object datOptionsPricing: TFDQuery
    BeforePost = datOptionsPricingBeforePost
    AfterPost = datOptionsPricingAfterPost
    OnNewRecord = datOptionsPricingNewRecord
    Connection = dmProjectTimeline.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ProjectOptionsPricingProgram'
      'WHERE ID = :OptionsPricingID'
      '')
    Left = 304
    Top = 111
    ParamData = <
      item
        Name = 'OptionsPricingID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object dsOptionsPricing: TDataSource
    DataSet = datOptionsPricing
    Left = 304
    Top = 167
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
      #9',PPA.OptionsPricingID'
      #9',PPA.Comments'
      #9',PPA.LoggedBy'
      #9',PPA.LoggedDate'
      #9',PP.[Plan]'
      #9',PA.Version'
      #9',PP.SortOrder'
      #9',S.Description AS PCOStatus'
      #9',L.Notes AS StatusNotes '
      #9',L.LoggedBy AS StatusLoggedBy'
      #9',L.LoggedDate AS StatusLoggedDate'
      'FROM ProjectPlansOptionsPricingProgram PPA'
      #9'INNER JOIN ProjectPlans PP ON PP.ID = PPA.PlanID'
      
        #9'INNER JOIN ProjectOptionsPricingProgram PA ON PA.ID = PPA.Optio' +
        'nsPricingID'
      ' '#9'LEFT OUTER JOIN ('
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
      'WHERE PPA.OptionsPricingID = :OptionsPricingID')
    Left = 256
    Top = 600
    ParamData = <
      item
        Name = 'OptionsPricingID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsPlans: TDataSource
    DataSet = qryPlans
    Left = 288
    Top = 600
  end
  object datChangeLog: TFDQuery
    AfterPost = datChangeLogAfterPost
    OnNewRecord = datChangeLogNewRecord
    Connection = dmProjectPlansAmendments.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ChangeLog_ProjectOptionsPricing'
      'WHERE OptionsPricingID = :OptionsPricingID')
    Left = 80
    Top = 358
    ParamData = <
      item
        Name = 'OptionsPricingID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsChangeLog: TDataSource
    DataSet = datChangeLog
    Left = 184
    Top = 358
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
    Left = 72
    Top = 416
  end
  object dsPCOStatus: TDataSource
    DataSet = qryPCOStatus
    Left = 184
    Top = 416
  end
  object updProjectOptionsPricing: TFDCommand
    Connection = dmProjectPlansAmendments.conMPCS
    CommandText.Strings = (
      'UPDATE ProjectOptionsPricingProgram '
      #9'SET PCOStatusID = :PCOStatusID '
      'WHERE ID = :OptionsPricingID')
    ParamData = <
      item
        Name = 'PCOSTATUSID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OptionsPricingID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 360
    Top = 400
  end
  object qryNextVersion: TFDQuery
    Connection = dmProjectTimeline.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ISNULL(MAX(Version),-1) AS MaxVersion'
      'FROM ProjectOptionsPricingProgram'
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
  object cmdAdd: TFDCommand
    Connection = dmProjectTimeline.conMPCS
    CommandText.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      'DECLARE @OPTIONSPRICINGID INT = :OptionsPricingID'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      ''
      ';WITH periodsales AS ('
      #9'SELECT '
      #9#9'PP.ProjectID'
      #9#9',PP.ID AS PlanID'
      #9#9',PA.ID AS OptionsPricingID'
      #9#9',PA.[Version]'
      #9'FROM ProjectPlans PP'
      
        #9#9'LEFT OUTER JOIN ProjectPlansOptionsPricingProgram PPA ON PPA.P' +
        'rojectID = PP.ProjectID AND PPA.ID = @OPTIONSPRICINGID'
      
        #9#9'LEFT OUTER JOIN ProjectOptionsPricingProgram PA ON PA.ProjectI' +
        'D = @PROJECTID AND PA.ID = @OPTIONSPRICINGID'
      #9'WHERE PP.ProjectID = @PROJECTID'
      #9')'
      ''
      ' MERGE ProjectPlansOptionsPricingProgram su'
      ' USING periodsales sa'
      
        #9'ON su.ProjectID = sa.ProjectID AND su.PlanID = sa.PlanID AND su' +
        '.OptionsPricingID = sa.OptionsPricingID'
      ''
      ' WHEN NOT MATCHED BY TARGET THEN'
      
        #9'INSERT (ProjectID, PlanID, OptionsPricingID, LoggedBy, LoggedDa' +
        'te)'
      
        #9'VALUES (sa.ProjectID, sa.PlanID, sa.OptionsPricingID, @USERID, ' +
        'GETDATE());')
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OPTIONSPRICINGID'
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
    Left = 409
    Top = 112
  end
end
