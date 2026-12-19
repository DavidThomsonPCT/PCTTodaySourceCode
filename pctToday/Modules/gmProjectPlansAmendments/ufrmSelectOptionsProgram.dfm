object frmSelectOptionsProgram: TfrmSelectOptionsProgram
  Left = 0
  Top = 0
  Caption = 'Select Options Program'
  ClientHeight = 687
  ClientWidth = 789
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 789
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitLeft = 152
    ExplicitTop = 72
    ExplicitWidth = 185
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 164
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmProjectPlansAmendments.ButtonImageList
      TabOrder = 0
      object PCTRefreshButton1: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'PCTRefreshButton1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProjects
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProjects
      end
      object ToolButton1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 86
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProjects
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 125
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProjects
      end
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 789
    Height = 646
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Builder Projects'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitLeft = 16
    ExplicitTop = 47
    ExplicitWidth = 585
    ExplicitHeight = 378
    object grdProjects: TcxGrid
      Left = 1
      Top = 24
      Width = 781
      Height = 615
      Align = alClient
      TabOrder = 0
      ExplicitLeft = -2
      ExplicitWidth = 679
      object tvProjects: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvProjectsEditing
        DataController.DataSource = dsProjects
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvProjectsProjectName
          end
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = tvProjectsOptionsCount
          end
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = tvProjectsPCOCount
          end
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = tvProjectsPricingCount
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvProjectsProjectName
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvProjectsOptionsCount
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvProjectsPCOCount
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvProjectsPricingCount
          end>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProjectPlansAmendments.styOddRow
        OnCustomDrawColumnHeader = tvProjectsCustomDrawColumnHeader
        object tvProjectsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvProjectsBuilderID: TcxGridDBColumn
          DataBinding.FieldName = 'BuilderID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvProjectsProjectName: TcxGridDBColumn
          Caption = 'Project Name'
          DataBinding.FieldName = 'ProjectName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 1
          SortOrder = soAscending
          Width = 200
        end
        object tvProjectsMarketingName: TcxGridDBColumn
          Caption = 'Marketing Name'
          DataBinding.FieldName = 'MarketingName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvProjectsBuilder: TcxGridDBColumn
          DataBinding.FieldName = 'Builder'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 200
        end
        object tvProjectsManagedSelfManaged: TcxGridDBColumn
          Caption = 'Managed / Self Managed'
          DataBinding.FieldName = 'ManagedSelfManaged'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvProjectsProjectOptionsStatus: TcxGridDBColumn
          Caption = 'Project Options Status'
          DataBinding.FieldName = 'ProjectOptionsStatus'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvProjectsPCOCount: TcxGridDBColumn
          Caption = '# of PCOs'
          DataBinding.FieldName = 'PCOCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvProjectsPricingCount: TcxGridDBColumn
          Caption = '# of Pricing Versions'
          DataBinding.FieldName = 'PricingCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvProjectsOptionsCount: TcxGridDBColumn
          Caption = '# of Options'
          DataBinding.FieldName = 'OptionsCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object lvProjects: TcxGridLevel
        GridView = tvProjects
      end
    end
  end
  object qryProjects: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT P.ID'
      #9',P.BuilderID'
      #9',P.ProjectName'
      #9',P.ManagedSelfManaged'
      #9',P.MarketingName'
      #9',C.Name AS Builder'
      
        #9',(SELECT COUNT(*) FROM PCOProjectStakeHolders WHERE ProjectID =' +
        ' P.ID) AS PCOCount'
      
        #9',(SELECT COUNT (DISTINCT ProjectOptionsPricingProgramID) FROM C' +
        'ompanyOptions.dbo.OptionsProjectPricing WHERE ProjectID = P.ID) ' +
        'AS PricingCount'
      
        #9',(SELECT COUNT(ID) FROM CompanyOptions.dbo.ProjectOptions WHERE' +
        ' ProjectID = P.ID AND InActiveDate IS NULL) AS OptionsCount'
      #9',S.Description AS ProjectOptionsStatus'
      'FROM ProductProjects P'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = P.BuilderID'
      
        #9'LEFt OUTER JOIN CompanyOptions.dbo.ProjectOptionsStatus S ON S.' +
        'ID = P.ProjectOptionsStatusID'
      '--WHERE P.BuilderID  = :BuilderID'
      ''
      '')
    Left = 200
    Top = 185
  end
  object dsProjects: TDataSource
    DataSet = qryProjects
    Left = 200
    Top = 217
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdProjects
    PopupMenus = <>
    Left = 240
    Top = 449
  end
end
