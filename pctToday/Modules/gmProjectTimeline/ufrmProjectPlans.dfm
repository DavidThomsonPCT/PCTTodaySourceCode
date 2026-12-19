object frmProjectPlans: TfrmProjectPlans
  Left = 0
  Top = 0
  Caption = 'Project Plans'
  ClientHeight = 650
  ClientWidth = 1238
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1238
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 1103
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 211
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
      object PCTRefreshButton1: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'PCTRefreshButton1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPlans
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPlans
      end
      object ToolButton2: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 86
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPlans
      end
      object btnExpandAll: TPCTExpandAll
        Left = 125
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPlans
      end
      object ToolButton1: TToolButton
        Left = 164
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 6
        Style = tbsSeparator
      end
      object btnNewPlan: TToolButton
        Left = 172
        Top = 0
        Hint = 'Create a New Plan'
        Caption = 'New Plan'
        ImageIndex = 2
        OnClick = btnNewPlanClick
      end
    end
  end
  object pnlLookups: TJvCaptionPanel
    Left = 0
    Top = 130
    Width = 1238
    Height = 520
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
    TabOrder = 1
    ExplicitWidth = 1103
    object grdPlans: TcxGrid
      Left = 1
      Top = 24
      Width = 1230
      Height = 489
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 1095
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
            Column = tvPlansDescription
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
        object tvPlansPlan: TcxGridDBColumn
          DataBinding.FieldName = 'Plan'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvPlansDescription: TcxGridDBColumn
          Caption = 'Plans Name'
          DataBinding.FieldName = 'PlanName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 280
        end
        object tvPlansSQFT: TcxGridDBColumn
          Caption = 'Sqft'
          DataBinding.FieldName = 'SQFT'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvPlansPlanUsedCount: TcxGridDBColumn
          Caption = '# of Times Plan is Used'
          DataBinding.FieldName = 'PlanUsedCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvPlansStructuralOptions: TcxGridDBColumn
          Caption = '# of Structural Options'
          DataBinding.FieldName = 'StructuralOptions'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 100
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
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvPlansLoggedBy: TcxGridDBColumn
          DataBinding.FieldName = 'LoggedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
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
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPlansDiscontinuedBy: TcxGridDBColumn
          Caption = 'Discontinued By'
          DataBinding.FieldName = 'DiscontinuedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object lvPlans: TcxGridLevel
        Caption = 'Type'
        GridView = tvPlans
      end
    end
  end
  object pnlProjectInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1238
    Height = 89
    Align = alTop
    Buttons = []
    Caption = 'Project Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 1103
    object Label1: TLabel
      Left = 41
      Top = 27
      Width = 37
      Height = 15
      Alignment = taRightJustify
      Caption = 'Builder'
    end
    object Label2: TLabel
      Left = 6
      Top = 56
      Width = 72
      Height = 15
      Alignment = taRightJustify
      Caption = 'Project Name'
    end
    object Label3: TLabel
      Left = 337
      Top = 56
      Width = 93
      Height = 15
      Alignment = taRightJustify
      Caption = 'Martketing Name'
    end
    object edtBuilder: TcxDBTextEdit
      Left = 84
      Top = 24
      DataBinding.DataField = 'Builder'
      DataBinding.DataSource = dsProjectInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 200
    end
    object edtProjectName: TcxDBTextEdit
      Left = 84
      Top = 53
      DataBinding.DataField = 'ProjectName'
      DataBinding.DataSource = dsProjectInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 200
    end
    object edtMarketingName: TcxDBTextEdit
      Left = 436
      Top = 53
      DataBinding.DataField = 'MarketingName'
      DataBinding.DataSource = dsProjectInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 200
    end
  end
  object qryPlans: TFDQuery
    Connection = dmProjectTimeline.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM ProjectPlans'
      'WHERE ProjectID = :ProjectID')
    Left = 264
    Top = 321
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 10
      end>
  end
  object dsPlans: TDataSource
    DataSet = qryPlans
    Left = 264
    Top = 377
  end
  object qryProjectInfo: TFDQuery
    Connection = dmProjectTimeline.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT PP.ID'
      #9',PP.BuilderID'
      #9',C.Name AS Builder'
      #9',PP.ProjectName'
      #9',PP.ProjectLocation'
      #9',PP.MarketingName'
      #9',PP.ProjectType'
      #9',PP.Status'
      #9',PP.StatusLoggedDate'
      #9',PP.StatusLoggedBy'
      #9',PP.FieldMeasureWeeks'
      #9',PP.SelectionCutOffWeeks'
      #9',PP.DeliveryConfirmedWeeks'
      #9',PP.FieldMeasureRequiredID'
      #9',PP.SelectionHoldWeeks'
      #9',PP.SheetRockHoldWeeks'
      #9',PP.FramingHoldWeeks'
      #9',PP.FieldMeasureStartRange'
      #9',PP.FieldMeasureEndRange'
      #9',PP.FieldMeasureDay'
      'FROM ProductProjects PP'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = PP.BuilderID'
      'WHERE PP.ID = :ProjectID')
    Left = 80
    Top = 281
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 17
      end>
  end
  object dsProjectInfo: TDataSource
    DataSet = qryProjectInfo
    Left = 80
    Top = 337
  end
end
