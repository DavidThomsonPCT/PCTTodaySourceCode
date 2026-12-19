object frmContractAmendments: TfrmContractAmendments
  Left = 0
  Top = 0
  Caption = 'Contract Amendments'
  ClientHeight = 771
  ClientWidth = 787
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
    Width = 787
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 783
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 456
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmProdSchedule.imgList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdContractAmendments
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdContractAmendments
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
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdContractAmendments
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 125
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdContractAmendments
      end
      object ToolButton2: TToolButton
        Left = 164
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 6
        Style = tbsSeparator
      end
      object btnAddAmendment: TToolButton
        Left = 172
        Top = 0
        Hint = 'Add Amendment'
        Caption = 'Add Amendment'
        ImageIndex = 35
        OnClick = btnAddAmendmentClick
      end
    end
  end
  object grdContractAmendments: TcxGrid
    Left = 0
    Top = 41
    Width = 787
    Height = 730
    Align = alClient
    TabOrder = 1
    RootLevelOptions.DetailTabsPosition = dtpTop
    ExplicitWidth = 783
    ExplicitHeight = 729
    object tvSummary: TcxGridDBTableView
      OnDblClick = tvSummaryDblClick
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvSummaryEditing
      DataController.DataSource = dsSummary
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvSummaryBuilderName
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvSummaryCACount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvSummaryBuilderName
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvSummaryCACount
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProdSchedule.styOddRow
      OnCustomDrawColumnHeader = tvSummaryCustomDrawColumnHeader
      object tvSummaryID: TcxGridDBColumn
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
      object tvSummaryBuilderName: TcxGridDBColumn
        Caption = 'Builder Name'
        DataBinding.FieldName = 'BuilderName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvSummaryProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvSummaryProjectType: TcxGridDBColumn
        Caption = 'Project Type'
        DataBinding.FieldName = 'ProjectType'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSummaryStatus: TcxGridDBColumn
        DataBinding.FieldName = 'Status'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSummaryCACount: TcxGridDBColumn
        Caption = '# of CA'#39's'
        DataBinding.FieldName = 'CACount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
      end
    end
    object tvDetails: TcxGridDBTableView
      OnDblClick = tvDetailsDblClick
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvSummaryEditing
      DataController.DataSource = dsDetails
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvDetailsBuilderName
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvDetailsBuilderName
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProdSchedule.styOddRow
      OnCustomDrawColumnHeader = tvSummaryCustomDrawColumnHeader
      object tvDetailsID: TcxGridDBColumn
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
      object tvDetailsProjectID: TcxGridDBColumn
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
      object tvDetailsBuilderName: TcxGridDBColumn
        Caption = 'Builder Name'
        DataBinding.FieldName = 'BuilderName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvDetailsProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvDetailsCode: TcxGridDBColumn
        Caption = 'Amdt.'
        DataBinding.FieldName = 'Code'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvDetailsComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvDetailsLoggedBy: TcxGridDBColumn
        Caption = 'Logged By'
        DataBinding.FieldName = 'LoggedBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvDetailsLoggedDate: TcxGridDBColumn
        Caption = 'Logged Date'
        DataBinding.FieldName = 'LoggedDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvDetailsProjectType: TcxGridDBColumn
        Caption = 'Project Type'
        DataBinding.FieldName = 'ProjectType'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
    end
    object lvSummary: TcxGridLevel
      Caption = 'Projects'
      GridView = tvSummary
    end
    object lvDetails: TcxGridLevel
      Caption = 'Amendments'
      GridView = tvDetails
    end
  end
  object qrySummary: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'PP.ID'#13#10#9',PP.ProjectName'#13#10#9',C.Name AS BuilderName'#13#10#9',(S' +
      'ELECT COUNT(*) FROM ProjectContractAmendments WHERE ProjectID = ' +
      'PP.ID) AS CACount'#13#10#9',PP.Status'#13#10#9',PP.ProjectType'#13#10'FROM ProductPr' +
      'ojects PP'#13#10#9'LEFT OUTER JOIN  Contractor C ON C.ID = PP.BuilderID'
    Parameters = <>
    Left = 136
    Top = 184
  end
  object dsSummary: TDataSource
    DataSet = qrySummary
    Left = 136
    Top = 240
  end
  object qryDetails: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT CA.ID'#13#10#9',CA.ProjectID'#13#10#9',CA.Code'#13#10#9',CA.Comments'#13#10#9',CA.Log' +
      'gedBy'#13#10#9',CA.LoggedDate'#13#10#9',PP.ProjectName'#13#10#9',PP.ProjectType'#13#10#9',C.' +
      'Name AS BuilderName'#13#10'FROM ProjectContractAmendments CA'#13#10#9'LEFT OU' +
      'TER JOIN ProductProjects PP ON PP.ID = CA.ProjectID'#13#10#9'LEFT OUTER' +
      ' JOIN Contractor C ON C.ID = PP.BuilderID'
    Parameters = <>
    Left = 240
    Top = 184
  end
  object dsDetails: TDataSource
    DataSet = qryDetails
    Left = 240
    Top = 240
  end
end
