object frmArchitecturalPlanInfo: TfrmArchitecturalPlanInfo
  Left = 0
  Top = 0
  Caption = 'Architectural Data Entry'
  ClientHeight = 731
  ClientWidth = 994
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlArchitecturalPlanInfo: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 994
    Height = 731
    Align = alClient
    Buttons = []
    Caption = 'Architectural Plan Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object Panel1: TPanel
      Left = 1
      Top = 24
      Width = 986
      Height = 41
      Align = alTop
      TabOrder = 0
      object ToolBar2: TToolBar
        Left = 1
        Top = 1
        Width = 172
        Height = 39
        Align = alLeft
        ButtonHeight = 38
        ButtonWidth = 39
        Caption = 'ToolBar1'
        DrawingStyle = dsGradient
        Images = dmProjectTimeline.ButtonImageList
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
        object ToolButton3: TToolButton
          Left = 8
          Top = 0
          Action = acSavePlans
        end
        object ToolButton4: TToolButton
          Left = 47
          Top = 0
          Action = acCancelPlans
        end
        object ToolButton5: TToolButton
          Left = 86
          Top = 0
          Width = 8
          Caption = 'ToolButton1'
          ImageIndex = 2
          Style = tbsSeparator
        end
        object btnCollapseAll: TPCTCollapseAll
          Left = 94
          Top = 0
          Hint = 'Collapse All Groups'
          Caption = 'Collapse All'
          ImageIndex = 6
          ParentShowHint = False
          ShowHint = True
          GridLink = grdPlansArchitecturals
        end
        object btnExpandAll: TPCTExpandAll
          Left = 133
          Top = 0
          Hint = 'Expand All Groups'
          Caption = 'Expand All'
          ImageIndex = 5
          ParentShowHint = False
          ShowHint = True
        end
      end
      object cxLabel1: TcxLabel
        Left = 184
        Top = 10
        Caption = 'Project Name'
        TabOrder = 1
      end
      object cxLabel2: TcxLabel
        Left = 600
        Top = 11
        Caption = 'Builder'
        TabOrder = 2
      end
      object edtProjectName: TcxDBTextEdit
        Left = 266
        Top = 9
        DataBinding.DataField = 'ProjectName'
        DataBinding.DataSource = dsProjectInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 315
      end
      object edtContractorName: TcxDBTextEdit
        Left = 647
        Top = 10
        DataBinding.DataField = 'ContractorName'
        DataBinding.DataSource = dsProjectInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 315
      end
    end
    object grdPlansArchitecturals: TcxGrid
      Left = 1
      Top = 65
      Width = 986
      Height = 659
      Align = alClient
      TabOrder = 1
      object tvPlansArchitecturals: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvPlansArchitecturalsEditing
        DataController.DataSource = dsPlansArchitecturals
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProjectTimeline.styOddRow
        OnCustomDrawColumnHeader = tvPlansArchitecturalsCustomDrawColumnHeader
        object tvPlansArchitecturalsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPlansArchitecturalsProjectID: TcxGridDBColumn
          DataBinding.FieldName = 'ProjectID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPlansArchitecturalsPlanID: TcxGridDBColumn
          DataBinding.FieldName = 'PlanID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPlansArchitecturalsPlanName: TcxGridDBColumn
          DataBinding.FieldName = 'Plan'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 1
          SortOrder = soAscending
          Width = 95
        end
        object tvPlansArchitecturalsVersion: TcxGridDBColumn
          Caption = 'Delta #'
          DataBinding.FieldName = 'DeltaNumber'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Width = 110
        end
        object tvPlansArchitecturalsNotes: TcxGridDBColumn
          DataBinding.FieldName = 'Notes'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          HeaderAlignmentHorz = taCenter
          Width = 460
        end
        object tvPlansArchitecturalsLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvPlansArchitecturalsLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
      end
      object lvPlansArchitecturals: TcxGridLevel
        GridView = tvPlansArchitecturals
      end
    end
  end
  object alPlans: TActionList
    Images = dmProjectTimeline.ButtonImageList
    OnUpdate = alPlansUpdate
    Left = 201
    Top = 184
    object acSavePlans: TAction
      Caption = 'Save Plans'
      Hint = 'Save'
      ImageIndex = 0
      OnExecute = acSavePlansExecute
    end
    object acCancelPlans: TAction
      Caption = 'Cancel Plans'
      Hint = 'Cancel'
      ImageIndex = 1
    end
  end
  object datPlansArchitecturals: TFDQuery
    AfterOpen = datPlansArchitecturalsAfterOpen
    Connection = dmProjectTimeline.conMPCS
    SQL.Strings = (
      'SELECT PPA.*'
      #9',PP.[Plan]'
      'FROM ProjectPlansArchitecturals PPA'
      #9'INNER JOIN ProjectPlans PP ON PP.ID = PPA.PlanID'
      'WHERE PPA.ProjectID = :ProjectID'
      '')
    Left = 369
    Top = 280
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 31
      end>
  end
  object dsPlansArchitecturals: TDataSource
    DataSet = datPlansArchitecturals
    Left = 369
    Top = 336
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
    Left = 104
    Top = 219
  end
  object dsPlans: TDataSource
    DataSet = qryPlans
    Left = 104
    Top = 275
  end
  object qryDeltaExists: TFDQuery
    Connection = dmProjectTimeline.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS ArchitecturalCount'
      'FROM ProjectArchitecturals'
      'WHERE ProjectID = :ProjectID'
      #9'AND DeltaNumber = :DeltaNumber')
    Left = 296
    Top = 203
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DELTANUMBER'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryProjectInfo: TFDQuery
    Connection = dmProjectTimeline.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'PP.ProjectName'
      #9',C.Name AS ContractorName'
      'FROM ProductProjects PP '
      #9'LEFT OUTER JOIN Contractor C ON C.ID = PP.BuilderID'
      'WHERE PP.ID = :ProjectID')
    Left = 640
    Top = 264
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsProjectInfo: TDataSource
    DataSet = qryProjectInfo
    Left = 640
    Top = 320
  end
end
