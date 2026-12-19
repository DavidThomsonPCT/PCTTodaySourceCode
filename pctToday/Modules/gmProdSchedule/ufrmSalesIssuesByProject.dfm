object frmSalesIssuesByProject: TfrmSalesIssuesByProject
  Left = 0
  Top = 0
  Caption = 'Sales Issues By Project'
  ClientHeight = 792
  ClientWidth = 1368
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object grdIssues: TcxGrid
    Left = 0
    Top = 41
    Width = 1368
    Height = 751
    Align = alClient
    TabOrder = 0
    object tvIssues: TcxGridDBTableView
      DataController.DataSource = dsIssues
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvIssuesJobNum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvIssuesJobNum
        end>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmSalesIssuesByProject.styOdd
      object tvIssuesJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvIssuesJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvIssuesPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvIssuesBuilder: TcxGridDBColumn
        DataBinding.FieldName = 'Builder'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvIssuesProjectID: TcxGridDBColumn
        DataBinding.FieldName = 'ProjectID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvIssuesProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvIssuesElevation: TcxGridDBColumn
        DataBinding.FieldName = 'Elevation'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvIssuesArchitecturalLayout: TcxGridDBColumn
        Caption = 'Arch. Layout'
        DataBinding.FieldName = 'ArchitecturalLayout'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvIssuesGarageLocation: TcxGridDBColumn
        Caption = 'Garage Loc.'
        DataBinding.FieldName = 'GarageLocation'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvIssuesBuildingNumber: TcxGridDBColumn
        Caption = 'Building #'
        DataBinding.FieldName = 'BuildingNumber'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvIssuespd_Release: TcxGridDBColumn
        Caption = 'Release'
        DataBinding.FieldName = 'pd_Release'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvIssuespd_BuildSequence: TcxGridDBColumn
        Caption = 'Build Seq.'
        DataBinding.FieldName = 'pd_BuildSequence'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvIssuesID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvIssuesPlan: TcxGridDBColumn
        DataBinding.FieldName = 'Plan'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 65
      end
      object tvIssuesRoomNum: TcxGridDBColumn
        Caption = 'Room #'
        DataBinding.FieldName = 'RoomNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvIssuesRoomName: TcxGridDBColumn
        Caption = 'Room Name'
        DataBinding.FieldName = 'RoomName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvIssuesIssueLoggedInDate: TcxGridDBColumn
        Caption = 'Issue Login Date'
        DataBinding.FieldName = 'IssueLoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvIssuesIssueLoggedInBy: TcxGridDBColumn
        Caption = 'Issue Login By'
        DataBinding.FieldName = 'IssueLoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvIssuespd_pctPM: TcxGridDBColumn
        Caption = 'Order Processing PM'
        DataBinding.FieldName = 'pd_pctPM'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvIssuesSolutionLoggedInDate: TcxGridDBColumn
        Caption = 'Solution Logged Date'
        DataBinding.FieldName = 'SolutionLoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvIssuesSolutionLoggedInBy: TcxGridDBColumn
        Caption = 'Solution Logged By'
        DataBinding.FieldName = 'SolutionLoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvIssuesIssueType: TcxGridDBColumn
        Caption = 'Issue Type'
        DataBinding.FieldName = 'IssueType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvIssuesIssueCategory: TcxGridDBColumn
        Caption = 'Issue Category'
        DataBinding.FieldName = 'IssueCategory'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 200
      end
      object tvIssuesDescription: TcxGridDBColumn
        Caption = 'Issue Description'
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
      object tvIssuesSolution: TcxGridDBColumn
        Caption = 'Issue Solution'
        DataBinding.FieldName = 'Solution'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
      object tvIssuesTaskName: TcxGridDBColumn
        Caption = 'Task Where Issue Occurred'
        DataBinding.FieldName = 'TaskName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
    end
    object lvIssues: TcxGridLevel
      GridView = tvIssues
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1368
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 180
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      DrawingStyle = dsGradient
      Images = dmSalesIssuesByProject.imgList
      ParentColor = False
      TabOrder = 0
      object ToolButton3: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnRefreshGrid: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'btnRefreshGrid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdIssues
      end
      object btnResetGrid: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'btnResetGrid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdIssues
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 86
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'btnCollapseAll'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdIssues
      end
      object ToolButton1: TToolButton
        Left = 125
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnExpandAll: TPCTExpandAll
        Left = 133
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'btnExpandAll'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdIssues
      end
      object ToolButton2: TToolButton
        Left = 172
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 9
        Style = tbsSeparator
      end
    end
  end
  object dsIssues: TDataSource
    DataSet = qryIssues
    Left = 712
    Top = 264
  end
  object qryIssues: TFDQuery
    Connection = dmSalesIssuesByProject.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT JD.ID AS JobID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',C.Name AS Builder'
      #9',JD.ProjectID'
      #9',P.ProjectName'
      #9',PP.[Plan]'
      #9',JD.Elevation'
      #9',PD.ArchitecturalLayout'
      #9',CASE '
      
        #9#9'WHEN PD.ArchitecturalLayout = '#39'Standard'#39' THEN StandardGarageLo' +
        'cation '
      
        #9#9'WHEN PD.ArchitecturalLayout = '#39'Reverse'#39' THEN ReverseGarageLoca' +
        'tion '
      #9'END AS GarageLocation'
      #9',PD.BuildingNumber'
      #9',JD.pd_Release'
      #9',JD.pd_BuildSequence'
      #9',JD.pd_pctPM'
      #9',SI.ID'
      #9',SI.IssueType'
      #9',SI.IssueCategory'
      #9',SI.Description'
      #9',SI.Solution'
      #9',SI.IssueLoggedInDate'
      #9',SI.IssueLoggedInBy'
      #9',SI.SolutionLoggedInDate'
      #9',SI.SolutionLoggedInBy'
      #9',SI.RoomNum'
      #9',SI.RoomName'
      #9',SI.TaskID'
      #9',T.Name AS TaskName'
      'FROM PCJobData JD '
      #9'INNER JOIN Sales_Issues SI ON CAST(SI.JobID AS INT) = JD.ID'
      #9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      
        #9'LEFT OUTER JOIN ProjectPlans PP ON PP.ID = PD.PlanID AND PP.Pro' +
        'jectID = JD.ProjectID'
      #9'LEFT OUTER JOIN DesEngTasks T ON T.TaskID = SI.TaskID'
      'WHERE JD.ProjectID = :ProjectID')
    Left = 712
    Top = 208
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
