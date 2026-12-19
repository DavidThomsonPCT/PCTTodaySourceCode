object frmBillingSheetDEF: TfrmBillingSheetDEF
  Left = 0
  Top = 0
  Caption = 'Billing Sheet Data Entry'
  ClientHeight = 554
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
  end
  object pnlArchitectural: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 637
    Height = 199
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Billing Sheet Change DEF'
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
      Left = 36
      Top = 24
      Caption = 'Revision'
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
      DataBinding.DataSource = dsBillingSheet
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
      DataBinding.DataSource = dsBillingSheet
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
      DataBinding.DataSource = dsBillingSheet
      TabOrder = 5
      Height = 105
      Width = 441
    end
    object edtRevision: TcxDBCurrencyEdit
      Left = 90
      Top = 23
      DataBinding.DataField = 'Revision'
      DataBinding.DataSource = dsBillingSheet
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
    Top = 240
    Width = 637
    Height = 314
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
      Height = 283
      Align = alClient
      TabOrder = 0
      object tvPlans: TcxGridDBTableView
        OnDblClick = tvPlansDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvPlansEditing
        DataController.DataSource = dsPlans
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProjectTimeline.styOddRow
        object tvPlansArchitecturalID: TcxGridDBColumn
          Caption = 'Architectural ID'
          DataBinding.FieldName = 'ArchitecturalID'
          DataBinding.IsNullValueType = True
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
          DataBinding.IsNullValueType = True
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
          DataBinding.IsNullValueType = True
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
          DataBinding.IsNullValueType = True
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
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvPlansRevision: TcxGridDBColumn
          DataBinding.FieldName = 'Revision'
          DataBinding.IsNullValueType = True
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
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 366
        end
        object tvPlansLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPlansLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
          DataBinding.IsNullValueType = True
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
  object alDB: TActionList
    Images = dmProjectTimeline.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 208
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
  object datBillingSheet: TFDQuery
    BeforePost = datBillingSheetBeforePost
    AfterPost = datBillingSheetAfterPost
    OnNewRecord = datBillingSheetNewRecord
    Connection = dmProjectTimeline.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ProjectBillingSheet'
      'WHERE ID = :BillingSheetID'
      '')
    Left = 304
    Top = 111
    ParamData = <
      item
        Name = 'BILLINGSHEETID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsBillingSheet: TDataSource
    DataSet = datBillingSheet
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
      'SELECT COUNT(Revision) AS RevisionCount'
      'FROM ProjectBillingSheet'
      'WHERE Revision = :Revision'
      #9'AND ProjectID = :ProjectID')
    Left = 536
    Top = 121
    ParamData = <
      item
        Name = 'REVISION'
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
      'DECLARE @BILLINGSHEETID INT = :BillingSheetID'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      ''
      ';WITH periodsales AS ('
      #9'SELECT '
      #9#9'PP.ProjectID'
      #9#9',PP.ID AS PlanID'
      #9#9',PA.ID AS BillingSheetID'
      #9#9',PA.Revision'
      #9'FROM ProjectPlans PP'
      
        #9#9'LEFT OUTER JOIN ProjectPlansBillingSheet PPA ON PPA.ProjectID ' +
        '= PP.ProjectID AND PPA.ID = @BILLINGSHEETID'
      
        #9#9'LEFT OUTER JOIN ProjectBillingSheet PA ON PA.ProjectID = @PROJ' +
        'ECTID AND PA.ID = @BILLINGSHEETID'
      #9'WHERE PP.ProjectID = @PROJECTID'
      #9')'
      ''
      ' MERGE ProjectPlansBillingSheet su'
      ' USING periodsales sa'
      
        #9'ON su.ProjectID = sa.ProjectID AND su.PlanID = sa.PlanID AND su' +
        '.BillingSheetID = sa.BillingSheetID'
      ''
      ' WHEN NOT MATCHED BY TARGET THEN'
      
        #9'INSERT (ProjectID, PlanID, BillingSheetID, LoggedBy, LoggedDate' +
        ')'
      
        #9'VALUES (sa.ProjectID, sa.PlanID, sa.BillingSheetID, @USERID, GE' +
        'TDATE());')
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BILLINGSHEETID'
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
  object datPlans: TFDQuery
    Connection = dmProjectTimeline.conMPCS
    SQL.Strings = (
      'SELECT PPA.ID'
      #9',PPA.ProjectID'
      #9',PPA.PlanID'
      #9',PPA.BillingSheetID'
      #9',PPA.Notes'
      #9',PPA.LoggedBy'
      #9',PPA.LoggedDate'
      #9',PP.[Plan]'
      #9',PA.Revision'
      'FROM ProjectPlansBillingSheet PPA'
      #9'INNER JOIN ProjectPlans PP ON PP.ID = PPA.PlanID'
      #9'INNER JOIN ProjectBillingSheet PA ON PA.ID = PPA.BillingSheetID'
      'WHERE BillingSheetID = :BillingSheetID')
    Left = 400
    Top = 328
    ParamData = <
      item
        Name = 'BillingSheetID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsPlans: TDataSource
    DataSet = datPlans
    Left = 464
    Top = 328
  end
  object qryNextRevision: TFDQuery
    Connection = dmProjectTimeline.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ISNULL(MAX(Revision),-1) AS MaxRevision'
      'FROM ProjectBillingSheet'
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
end
