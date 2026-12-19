object frmCategoryPCOStatusDEF: TfrmCategoryPCOStatusDEF
  Left = 0
  Top = 0
  Caption = 'Category PCO Status DEF'
  ClientHeight = 818
  ClientWidth = 762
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
    Width = 762
    Height = 41
    Align = alTop
    TabOrder = 0
    DesignSize = (
      762
      41)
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
      Images = dmPCOs.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      Visible = False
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
      end
    end
    object btnEditPricing: TcxButton
      Left = 626
      Top = 9
      Width = 115
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Edit Pricing'
      TabOrder = 1
      OnClick = btnEditPricingClick
    end
    object cxLabel1: TcxLabel
      Left = 129
      Top = 10
      Caption = 'PCO #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 167
    end
    object edtPCONumber: TcxDBTextEdit
      Left = 173
      Top = 9
      DataBinding.DataField = 'PCONumber'
      DataBinding.DataSource = dsPCOInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 68
    end
  end
  object pnlPCO: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 762
    Height = 158
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'PCO'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object cxLabel2: TcxLabel
      Left = 12
      Top = 21
      Caption = 'Description'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 76
    end
    object mDescription: TcxDBMemo
      Left = 14
      Top = 40
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsPCOInfo
      Properties.ReadOnly = True
      Properties.ScrollBars = ssBoth
      Style.Color = clBtnFace
      TabOrder = 1
      Height = 103
      Width = 724
    end
  end
  object pnlCategory: TJvCaptionPanel
    Left = 0
    Top = 199
    Width = 762
    Height = 226
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Category Entry'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object cxLabel3: TcxLabel
      Left = 17
      Top = 24
      Caption = 'Version'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 59
    end
    object cxLabel4: TcxLabel
      Left = 564
      Top = 27
      Caption = 'Logged Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 635
    end
    object cxLabel5: TcxLabel
      Left = 575
      Top = 52
      Caption = 'Logged By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 635
    end
    object lbCategoryComments: TcxLabel
      Left = 17
      Top = 52
      Caption = 'PCO Category Instructions'
      Properties.Alignment.Horz = taLeftJustify
      TabOrder = 3
    end
    object edtVersion: TcxDBTextEdit
      Left = 65
      Top = 23
      DataBinding.DataField = 'Version'
      DataBinding.DataSource = dsCategory
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 81
    end
    object edtLoggedDate: TcxDBDateEdit
      Left = 641
      Top = 23
      DataBinding.DataField = 'LoggedDate'
      DataBinding.DataSource = dsCategory
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 97
    end
    object edtLoggedBy: TcxDBTextEdit
      Left = 641
      Top = 47
      DataBinding.DataField = 'LoggedBy'
      DataBinding.DataSource = dsCategory
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 97
    end
    object mComments: TcxDBMemo
      Left = 17
      Top = 77
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dsCategory
      Properties.ReadOnly = True
      Properties.ScrollBars = ssBoth
      Style.Color = clBtnFace
      TabOrder = 7
      Height = 140
      Width = 721
    end
  end
  object pnlPlanInfo: TJvCaptionPanel
    Left = 0
    Top = 425
    Width = 762
    Height = 393
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Category Plan Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object grdPlans: TcxGrid
      Left = 1
      Top = 24
      Width = 754
      Height = 362
      Align = alClient
      TabOrder = 0
      RootLevelOptions.DetailTabsPosition = dtpTop
      object tvContractAddendumPlans: TcxGridDBTableView
        OnDblClick = tvContractAddendumPlansDblClick
        OnEditing = tvContractAddendumPlansEditing
        DataController.DataSource = dsContractAddendumPlans
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvContractAddendumPlansPlan
          end>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsSelection.HideSelection = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmPCOs.styOddRow
        OnCustomDrawColumnHeader = tvContractAddendumPlansCustomDrawColumnHeader
        object tvContractAddendumPlansID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvContractAddendumPlansProjectID: TcxGridDBColumn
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
        object tvContractAddendumPlansPlanID: TcxGridDBColumn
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
        object tvContractAddendumPlansContractAddendumID: TcxGridDBColumn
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
        object tvContractAddendumPlansPlan: TcxGridDBColumn
          DataBinding.FieldName = 'Plan'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 65
        end
        object tvContractAddendumPlansAddendum: TcxGridDBColumn
          DataBinding.FieldName = 'Addendum'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvContractAddendumPlansOldAmount: TcxGridDBColumn
          Caption = 'Old Base House Amount'
          DataBinding.FieldName = 'OldAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 85
        end
        object tvContractAddendumPlansNetChange: TcxGridDBColumn
          Caption = 'Net Change'
          DataBinding.FieldName = 'NetChange'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 85
        end
        object tvContractAddendumPlansBaseHouseAmount: TcxGridDBColumn
          Caption = 'New Base House Amount'
          DataBinding.FieldName = 'BaseHouseAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvContractAddendumPlansOCIPAmount: TcxGridDBColumn
          Caption = 'OCIP Deduct Amount'
          DataBinding.FieldName = 'OCIPAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvContractAddendumPlansNotes: TcxGridDBColumn
          DataBinding.FieldName = 'Notes'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 150
        end
        object tvContractAddendumPlansLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvContractAddendumPlansLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvContractAddendumPlansPCOStatusID: TcxGridDBColumn
          Caption = 'PCO Status ID'
          DataBinding.FieldName = 'PCOStatusID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvContractAddendumPlansPCOStatus: TcxGridDBColumn
          Caption = 'Status'
          DataBinding.FieldName = 'PCOStatus'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvPlansPCOStatusStylesGetContentStyle
          Width = 149
        end
        object tvContractAddendumPlansLastPCOStatusNotes: TcxGridDBColumn
          Caption = 'Status Notes'
          DataBinding.FieldName = 'LastPCOStatusNotes'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 323
        end
        object tvContractAddendumPlansEditsCount: TcxGridDBColumn
          Caption = '# of Edits'
          DataBinding.FieldName = 'EditsCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',#'
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 60
        end
        object tvContractAddendumPlansCancelledDate: TcxGridDBColumn
          Caption = 'Cancelled Date'
          DataBinding.FieldName = 'CancelledDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
        end
      end
      object tvPlans: TcxGridDBTableView
        OnDblClick = tvPlansDblClick
        OnEditing = tvContractAddendumPlansEditing
        DataController.DataSource = dsPlans
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvPlansPlan
          end>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsSelection.HideSelection = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmPCOs.styOddRow
        OnCustomDrawColumnHeader = tvContractAddendumPlansCustomDrawColumnHeader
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
        object tvPlansCategoryID: TcxGridDBColumn
          Caption = 'Category ID'
          DataBinding.FieldName = 'CategoryID'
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
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 110
        end
        object tvPlansPCOStatus: TcxGridDBColumn
          Caption = 'Status'
          DataBinding.FieldName = 'PCOStatus'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvPlansPCOStatusStylesGetContentStyle
          Width = 110
        end
        object tvPlansComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvPlansLastPCOStatusNotes: TcxGridDBColumn
          Caption = 'Status Notes'
          DataBinding.FieldName = 'LastPCOStatusNotes'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 260
        end
        object tvPlansEditsCount: TcxGridDBColumn
          Caption = '# of Edits'
          DataBinding.FieldName = 'EditsCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',#'
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvPlansLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LastPCOStatusLoggedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvPlansLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LastPCOStatusLoggedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvPlansPCOStatusID: TcxGridDBColumn
          DataBinding.FieldName = 'PCOStatusID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
      end
      object lvPlans: TcxGridLevel
        Caption = 'Plans'
        GridView = tvPlans
      end
      object lvContractAddendums: TcxGridLevel
        Caption = 'Base House Contract'
        GridView = tvContractAddendumPlans
      end
    end
  end
  object alDB: TActionList
    Images = dmPCOs.ButtonImageList
    Left = 240
    Top = 112
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 0
      ShortCut = 16467
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
    end
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      ImageIndex = 2
    end
  end
  object qryPCOInfo: TFDQuery
    Connection = dmPCOs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM PCOs'
      'WHERE ProjectID = :ProjectID'
      #9'AND ID = :PCOID')
    Left = 352
    Top = 105
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 27
      end
      item
        Name = 'PCOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 4
      end>
  end
  object dsPCOInfo: TDataSource
    DataSet = qryPCOInfo
    Left = 384
    Top = 105
  end
  object qryContractAddendum: TFDQuery
    Connection = dmPCOs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT P.ID'
      #9',P.ProjectID'
      #9',P.Addendum AS [Version]'
      #9',SH.ContractAddendumNotes AS Comments'
      #9',P.LoggedBy'
      #9',P.LoggedDate'
      'FROM mpcs.dbo.ProjectContractAddendum P'
      
        #9'LEFT OUTER JOIN PCOProjectStakeHolders SH ON SH.ProjectID = P.P' +
        'rojectID AND SH.PCOID = :PCOID'
      'WHERE P.ProjectID = :ProjectID'
      #9'AND P.ID = :CategoryID')
    Left = 160
    Top = 316
    ParamData = <
      item
        Name = 'PCOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 27
      end
      item
        Name = 'CATEGORYID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 4
      end>
  end
  object dsCategory: TDataSource
    DataSet = qryContractAddendum
    Left = 560
    Top = 268
  end
  object qryContractAddendumPlans: TFDQuery
    Connection = dmPCOs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT P.*'
      #9',S.Description AS PCOStatus'
      #9',PP.[Plan]'
      #9',FL.Notes AS LastPCOStatusNotes'
      ' '#9',FL.LoggedDate AS LastPCOStatusLoggedDate'
      #9',FL.LoggedBy AS LastPCOStatusLoggedBy'
      #9',(SELECT PPA1.BaseHouseAmount '
      #9'  FROM ProjectPlansContractAddendum PPA1'
      
        #9'  WHERE PPA1.ProjectID = P.ProjectID AND PPA1.PlanID = P.PlanID' +
        ' AND PPA1.Addendum = (P.Addendum - 1)) AS OldAmount'
      ' '#9',P.BaseHouseAmount - '
      #9#9'(SELECT PPA1.BaseHouseAmount '
      #9#9'  FROM ProjectPlansContractAddendum PPA1'
      
        #9#9'  WHERE PPA1.ProjectID = P.ProjectID AND PPA1.PlanID = P.PlanI' +
        'D AND PPA1.Addendum = (P.Addendum - 1)) AS NetChange'
      'FROM ProjectPlansContractAddendum P'
      
        #9'INNER JOIN ProjectPlans PP ON PP.ProjectID = P.ProjectID AND PP' +
        '.ID = P.PlanID'
      #9'LEFT OUTER JOIN PCOProjectStatus S ON S.ID = P.PCOStatusID'
      #9'LEFT OUTER JOIN ('
      #9#9'SELECT *'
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
      #9#9') AS FL ON FL.PlansContractAddendumID = P.ID'
      'WHERE P.ProjectID = :ProjectID'
      #9'AND P.ContractAddendumID = :CategoryID')
    Left = 81
    Top = 497
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 27
      end
      item
        Name = 'CATEGORYID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 4
      end>
  end
  object dsContractAddendumPlans: TDataSource
    DataSet = qryContractAddendumPlans
    Left = 113
    Top = 497
  end
  object qryOptionsPricing: TFDQuery
    Connection = dmPCOs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT P.ID'
      #9',P.ProjectID'
      #9',P.[Version]'
      #9',SH.OptionsPricingNotes AS Comments'
      #9',P.LoggedBy'
      #9',P.LoggedDate'
      'FROM mpcs.dbo.ProjectOptionsPricingProgram P'
      
        #9'LEFT OUTER JOIN PCOProjectStakeHolders SH ON SH.ProjectID = P.P' +
        'rojectID AND SH.PCOID = :PCOID'
      'WHERE P.ProjectID = :ProjectID'
      #9'AND P.ID = :CategoryID')
    Left = 192
    Top = 316
    ParamData = <
      item
        Name = 'PCOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 27
      end
      item
        Name = 'CATEGORYID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 4
      end>
  end
  object qryOptionsPricingPlans: TFDQuery
    Connection = dmPCOs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT P.ID'
      #9',P.ProjectID'
      #9',P.PlanID'
      #9',P.OptionsPricingID AS CategoryID'
      #9',P.Comments AS Notes'
      #9',P.LoggedBy'
      #9',P.LoggedDate'
      #9',P.PCOStatusID'
      #9',S.Description AS PCOStatus'
      #9',PP.[Plan]'
      #9',FL.Notes AS LastPCOStatusNotes'
      ' '#9',FL.LoggedDate AS LastPCOStatusLoggedDate'
      #9',FL.LoggedBy AS LastPCOStatusLoggedBy'
      
        ' '#9',(SELECT COUNT(*) FROM ChangeLog_OptionsPricingPlanEdits WHERE' +
        ' PlansOptionsPricingID = P.ID ) AS EditsCount'
      'FROM ProjectPlansOptionsPricingProgram P'
      
        #9'INNER JOIN ProjectPlans PP ON PP.ProjectID = P.ProjectID AND PP' +
        '.ID = P.PlanID'
      #9'LEFT OUTER JOIN PCOProjectStatus S ON S.ID = P.PCOStatusID'
      #9'LEFT OUTER JOIN ('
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
      #9#9') AS FL ON FL.PlansOptionsPricingID = P.ID'
      'WHERE P.ProjectID = :ProjectID'
      #9'AND P.OptionsPricingID = :CategoryID')
    Left = 80
    Top = 544
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CATEGORYID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsPlans: TDataSource
    DataSet = qryOptionsPricingPlans
    Left = 320
    Top = 712
  end
  object qryApprovedDrawingsPlans: TFDQuery
    Connection = dmPCOs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT P.ID'
      #9',P.ProjectID'
      #9',P.PlanID'
      #9',P.ApprovedDrawingsID AS CategoryID'
      #9',P.Notes'
      #9',P.LoggedBy'
      #9',P.LoggedDate'
      #9',P.PCOStatusID'
      #9',S.Description AS PCOStatus'
      #9',PP.[Plan]'
      #9',FL.Notes AS LastPCOStatusNotes'
      ' '#9',FL.LoggedDate AS LastPCOStatusLoggedDate'
      #9',FL.LoggedBy AS LastPCOStatusLoggedBy'
      
        ' '#9',(SELECT COUNT(*) FROM ChangeLog_ApprovedDrawingsPlanEdits WHE' +
        'RE PlansApprovedDrawingsID = P.ID ) AS EditsCount'
      'FROM ProjectPlansApprovedDrawings P'
      
        #9'INNER JOIN ProjectPlans PP ON PP.ProjectID = P.ProjectID AND PP' +
        '.ID = P.PlanID'
      #9'LEFT OUTER JOIN PCOProjectStatus S ON S.ID = P.PCOStatusID'
      #9'LEFT OUTER JOIN ('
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
      #9#9') AS FL ON FL.PlansApprovedDrawingsID = P.ID'
      'WHERE P.ProjectID = :ProjectID'
      #9'AND P.ApprovedDrawingsID = :CategoryID')
    Left = 80
    Top = 592
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CATEGORYID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryAPCSpecificationsPlans: TFDQuery
    Connection = dmPCOs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT P.ID'
      #9',P.ProjectID'
      #9',P.PlanID'
      #9',P.APCSpecificationsID AS CategoryID'
      #9',P.Notes'
      #9',P.LoggedBy'
      #9',P.LoggedDate'
      #9',P.PCOStatusID'
      #9',S.Description AS PCOStatus'
      #9',PP.[Plan]'
      #9',FL.Notes AS LastPCOStatusNotes'
      ' '#9',FL.LoggedDate AS LastPCOStatusLoggedDate'
      #9',FL.LoggedBy AS LastPCOStatusLoggedBy'
      
        ' '#9',(SELECT COUNT(*) FROM ChangeLog_APCSpecificationsPlanEdits WH' +
        'ERE PlansAPCSpecificationsID = P.ID ) AS EditsCount'
      'FROM ProjectPlansAPCSpecifications P'
      
        #9'INNER JOIN ProjectPlans PP ON PP.ProjectID = P.ProjectID AND PP' +
        '.ID = P.PlanID'
      #9'LEFT OUTER JOIN PCOProjectStatus S ON S.ID = P.PCOStatusID'
      #9'LEFT OUTER JOIN ('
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
      #9#9') AS FL ON FL.PlansAPCSpecificationsID = P.ID'
      'WHERE P.ProjectID = :ProjectID'
      #9'AND P.APCSpecificationsID = :CategoryID')
    Left = 80
    Top = 640
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CATEGORYID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryBuyerOptionsPlans: TFDQuery
    Connection = dmPCOs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT P.ID'
      #9',P.ProjectID'
      #9',P.PlanID'
      #9',P.BuyerOptionsProgramID AS CategoryID'
      #9',P.Notes'
      #9',P.LoggedBy'
      #9',P.LoggedDate'
      #9',P.PCOStatusID'
      #9',S.Description AS PCOStatus'
      #9',PP.[Plan]'
      #9',FL.Notes AS LastPCOStatusNotes'
      ' '#9',FL.LoggedDate AS LastPCOStatusLoggedDate'
      #9',FL.LoggedBy AS LastPCOStatusLoggedBy'
      
        '  '#9',(SELECT COUNT(*) FROM ChangeLog_BuyerOptionsProgramPlanEdits' +
        ' WHERE PlansBuyerOptionsProgramID = P.ID ) AS EditsCount'
      'FROM ProjectPlansBuyerOptionsProgram P'
      
        #9'INNER JOIN ProjectPlans PP ON PP.ProjectID = P.ProjectID AND PP' +
        '.ID = P.PlanID'
      #9'LEFT OUTER JOIN PCOProjectStatus S ON S.ID = P.PCOStatusID'
      #9'LEFT OUTER JOIN ('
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
      #9#9') AS FL ON FL.PlansBuyerOptionsProgramID = P.ID'
      'WHERE P.ProjectID = :ProjectID'
      #9'AND P.BuyerOptionsProgramID = :CategoryID')
    Left = 80
    Top = 696
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 339
      end
      item
        Name = 'CATEGORYID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 23
      end>
  end
  object qryMasterCabinetFilePlans: TFDQuery
    Connection = dmPCOs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT P.ID'
      #9',P.ProjectID'
      #9',P.PlanID'
      #9',P.MasterCabinetFileID AS CategoryID'
      #9',P.Notes'
      #9',P.LoggedBy'
      #9',P.LoggedDate'
      #9',P.PCOStatusID'
      #9',S.Description AS PCOStatus'
      #9',PP.[Plan]'
      #9',FL.Notes AS LastPCOStatusNotes'
      ' '#9',FL.LoggedDate AS LastPCOStatusLoggedDate'
      #9',FL.LoggedBy AS LastPCOStatusLoggedBy'
      
        ' '#9',(SELECT COUNT(*) FROM ChangeLog_MasterCabinetFilePlanEdits WH' +
        'ERE PlansMasterCabinetFileID = P.ID ) AS EditsCount'
      'FROM ProjectPlansMasterCabinetFile P'
      
        #9'INNER JOIN ProjectPlans PP ON PP.ProjectID = P.ProjectID AND PP' +
        '.ID = P.PlanID'
      #9'LEFT OUTER JOIN PCOProjectStatus S ON S.ID = P.PCOStatusID'
      #9'LEFT OUTER JOIN ('
      #9#9'SELECT *'
      #9#9'FROM ChangeLog_ProjectPlansMasterCabinetFile AS LF1'
      #9#9'WHERE ('
      #9#9#9#9'ID = ('
      #9#9#9#9#9'SELECT MAX(ID) AS MaxID'
      #9#9#9#9#9'FROM ChangeLog_ProjectPlansMasterCabinetFile AS LF2'
      
        #9#9#9#9#9'WHERE (LF2.PlansMasterCabinetFileID = LF1.PlansMasterCabine' +
        'tFileID)'
      #9#9#9#9#9'GROUP BY PlansMasterCabinetFileID'
      #9#9#9#9#9')'
      #9#9#9#9')'
      #9#9') AS FL ON FL.PlansMasterCabinetFileID = P.ID'
      'WHERE P.ProjectID = :ProjectID'
      #9'AND P.MasterCabinetFileID = :CategoryID')
    Left = 320
    Top = 488
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CATEGORYID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryApprovedDrawings: TFDQuery
    Connection = dmPCOs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT P.ID'
      #9',P.ProjectID'
      #9',P.[Version]'
      #9',SH.ApprovedDrawingsNotes AS Comments'
      #9',P.LoggedBy'
      #9',P.LoggedDate'
      'FROM mpcs.dbo.ProjectApprovedDrawings P'
      
        #9'LEFT OUTER JOIN PCOProjectStakeHolders SH ON SH.ProjectID = P.P' +
        'rojectID AND SH.PCOID = :PCOID'
      'WHERE P.ProjectID = :ProjectID'
      #9'AND P.ID = :CategoryID')
    Left = 224
    Top = 316
    ParamData = <
      item
        Name = 'PCOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 27
      end
      item
        Name = 'CATEGORYID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 4
      end>
  end
  object qryAPCSpecifications: TFDQuery
    Connection = dmPCOs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT P.ID'
      #9',P.ProjectID'
      #9',P.Revision AS [Version]'
      #9',SH.APCSpecificationsNotes AS Comments'
      #9',P.LoggedBy'
      #9',P.LoggedDate'
      'FROM mpcs.dbo.ProjectAPCSpecifications P'
      
        #9'LEFT OUTER JOIN PCOProjectStakeHolders SH ON SH.ProjectID = P.P' +
        'rojectID AND SH.PCOID = :PCOID'
      'WHERE P.ProjectID = :ProjectID'
      #9'AND P.ID = :CategoryID')
    Left = 256
    Top = 316
    ParamData = <
      item
        Name = 'PCOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 27
      end
      item
        Name = 'CATEGORYID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 4
      end>
  end
  object qryBuyerOptions: TFDQuery
    Connection = dmPCOs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT P.ID'
      #9',P.ProjectID'
      #9',P.Revision AS [Version]'
      #9',SH.BuyerOptionsProgramNotes AS Comments'
      #9',P.LoggedBy'
      #9',P.LoggedDate'
      'FROM mpcs.dbo.ProjectBuyerOptionsProgram P'
      
        #9'LEFT OUTER JOIN PCOProjectStakeHolders SH ON SH.ProjectID = P.P' +
        'rojectID AND SH.PCOID = :PCOID'
      'WHERE P.ProjectID = :ProjectID'
      #9'AND P.ID = :CategoryID')
    Left = 288
    Top = 316
    ParamData = <
      item
        Name = 'PCOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 27
      end
      item
        Name = 'CATEGORYID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 4
      end>
  end
  object qryMasterCabinetFile: TFDQuery
    Connection = dmPCOs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT P.ID'
      #9',P.ProjectID'
      #9',P.[Version]'
      #9',SH.MasterCabinetFileNotes AS Comments'
      #9',P.LoggedBy'
      #9',P.LoggedDate'
      'FROM mpcs.dbo.ProjectMasterCabinetFile P'
      
        #9'LEFT OUTER JOIN PCOProjectStakeHolders SH ON SH.ProjectID = P.P' +
        'rojectID AND SH.PCOID = :PCOID'
      'WHERE P.ProjectID = :ProjectID'
      #9'AND P.ID = :CategoryID')
    Left = 320
    Top = 316
    ParamData = <
      item
        Name = 'PCOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 27
      end
      item
        Name = 'CATEGORYID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 4
      end>
  end
  object qryMasterContract: TFDQuery
    Connection = dmPCOs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT P.ID'
      #9',P.ProjectID'
      #9',P.Revision As [Version]'
      #9',SH.MasterContractNotes AS Comments'
      #9',P.LoggedBy'
      #9',P.LoggedDate'
      'FROM mpcs.dbo.ProjectMasterContract P'
      
        #9'LEFT OUTER JOIN PCOProjectStakeHolders SH ON SH.ProjectID = P.P' +
        'rojectID AND SH.PCOID = :PCOID'
      'WHERE P.ProjectID = :ProjectID'
      #9'AND P.ID = :CategoryID')
    Left = 344
    Top = 316
    ParamData = <
      item
        Name = 'PCOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 27
      end
      item
        Name = 'CATEGORYID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 4
      end>
  end
  object qryFieldMeasureBooks: TFDQuery
    Connection = dmPCOs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT P.ID'
      #9',P.ProjectID'
      #9',P.Revision AS [Version]'
      #9',SH.FieldMeasureBooksNotes AS Comments'
      #9',P.LoggedBy'
      #9',P.LoggedDate'
      'FROM mpcs.dbo.ProjectFieldMeasureBooks P'
      
        #9'LEFT OUTER JOIN PCOProjectStakeHolders SH ON SH.ProjectID = P.P' +
        'rojectID AND SH.PCOID = :PCOID'
      'WHERE P.ProjectID = :ProjectID'
      #9'AND P.ID = :CategoryID')
    Left = 376
    Top = 316
    ParamData = <
      item
        Name = 'PCOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 27
      end
      item
        Name = 'CATEGORYID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 4
      end>
  end
  object qryMasterContractPlans: TFDQuery
    Connection = dmPCOs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT P.ID'
      #9',P.ProjectID'
      #9',P.PlanID'
      #9',P.MasterContractID AS CategoryID'
      #9',P.Notes'
      #9',P.LoggedBy'
      #9',P.LoggedDate'
      #9',P.PCOStatusID'
      #9',S.Description AS PCOStatus'
      #9',PP.[Plan]'
      #9',FL.Notes AS LastPCOStatusNotes'
      ' '#9',FL.LoggedDate AS LastPCOStatusLoggedDate'
      #9',FL.LoggedBy AS LastPCOStatusLoggedBy'
      
        ' '#9',(SELECT COUNT(*) FROM ChangeLog_MasterContractPlanEdits WHERE' +
        ' PlansMasterContractID = P.ID ) AS EditsCount'
      'FROM ProjectPlansMasterContract P'
      
        #9'INNER JOIN ProjectPlans PP ON PP.ProjectID = P.ProjectID AND PP' +
        '.ID = P.PlanID'
      #9'LEFT OUTER JOIN PCOProjectStatus S ON S.ID = P.PCOStatusID'
      #9'LEFT OUTER JOIN ('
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
      #9#9') AS FL ON FL.PlansMasterContractID = P.ID'
      'WHERE P.ProjectID = :ProjectID'
      #9'AND P.MasterContractID = :CategoryID')
    Left = 320
    Top = 536
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CATEGORYID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryFieldMeasureBooksPlans: TFDQuery
    Connection = dmPCOs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT P.*'
      #9',S.Description AS PCOStatus'
      #9',PP.[Plan]'
      #9',FL.Notes AS LastPCOStatusNotes'
      ' '#9',FL.LoggedDate AS LastPCOStatusLoggedDate'
      #9',FL.LoggedBy AS LastPCOStatusLoggedBy'
      
        ' '#9',(SELECT COUNT(*) FROM ChangeLog_FieldMeasureBooksPlanEdits WH' +
        'ERE PlansFieldMeasureBooksID = P.ID ) AS EditsCount'
      'FROM ProjectPlansFieldMeasureBooks P'
      
        #9'INNER JOIN ProjectPlans PP ON PP.ProjectID = P.ProjectID AND PP' +
        '.ID = P.PlanID'
      #9'LEFT OUTER JOIN PCOProjectStatus S ON S.ID = P.PCOStatusID'
      #9'LEFT OUTER JOIN ('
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
      #9#9') AS FL ON FL.PlansFieldMeasureBooksID = P.ID'
      'WHERE P.ProjectID = :ProjectID'
      #9'AND P.FieldMeasureBooksID = :CategoryID')
    Left = 320
    Top = 592
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CATEGORYID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 512
    Top = 496
    PixelsPerInch = 96
    object styPCOStatus: TcxStyle
    end
  end
  object qryPCOStatus: TFDQuery
    Connection = dmPCOs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM PCOProjectStatus')
    Left = 616
    Top = 496
  end
  object qryMerchandisingDrawings: TFDQuery
    Connection = dmPCOs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT P.ID'
      #9',P.ProjectID'
      #9',P.[Version]'
      #9',SH.MerchandisingDrawingsNotes AS Comments'
      #9',P.LoggedBy'
      #9',P.LoggedDate'
      'FROM mpcs.dbo.ProjectMerchandisingDrawings P'
      
        #9'LEFT OUTER JOIN PCOProjectStakeHolders SH ON SH.ProjectID = P.P' +
        'rojectID AND SH.PCOID = :PCOID'
      'WHERE P.ProjectID = :ProjectID'
      #9'AND P.ID = :CategoryID')
    Left = 408
    Top = 316
    ParamData = <
      item
        Name = 'PCOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 27
      end
      item
        Name = 'CATEGORYID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 4
      end>
  end
  object qryMerchandisingDrawingsPlans: TFDQuery
    Connection = dmPCOs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT P.ID'
      #9',P.ProjectID'
      #9',P.PlanID'
      #9',P.MerchandisingDrawingsID AS CategoryID'
      #9',P.Notes'
      #9',P.LoggedBy'
      #9',P.LoggedDate'
      #9',P.PCOStatusID'
      #9',S.Description AS PCOStatus'
      #9',PP.[Plan]'
      #9',FL.Notes AS LastPCOStatusNotes'
      ' '#9',FL.LoggedDate AS LastPCOStatusLoggedDate'
      #9',FL.LoggedBy AS LastPCOStatusLoggedBy'
      
        ' '#9',(SELECT COUNT(*) FROM ChangeLog_MerchandisingDrawingsPlanEdit' +
        's WHERE PlansMerchandisingDrawingsID = P.ID ) AS EditsCount'
      'FROM ProjectPlansMerchandisingDrawings P'
      
        #9'INNER JOIN ProjectPlans PP ON PP.ProjectID = P.ProjectID AND PP' +
        '.ID = P.PlanID'
      #9'LEFT OUTER JOIN PCOProjectStatus S ON S.ID = P.PCOStatusID'
      #9'LEFT OUTER JOIN ('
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
      #9#9') AS FL ON FL.PlansMerchandisingDrawingsID = P.ID'
      'WHERE P.ProjectID = :ProjectID'
      #9'AND P.MerchandisingDrawingsID = :CategoryID')
    Left = 320
    Top = 648
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CATEGORYID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
