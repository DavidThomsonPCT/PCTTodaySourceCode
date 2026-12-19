object frmProjectSetup: TfrmProjectSetup
  Left = 0
  Top = 0
  Caption = 'Project Set Up'
  ClientHeight = 819
  ClientWidth = 1833
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Menu = MainMenu1
  Position = poOwnerFormCenter
  WindowState = wsMaximized
  OnShow = FormShow
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1833
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 1821
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 336
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmProjectTimeline.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProjects
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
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
      object btnPrint: TPCTPrint
        Left = 86
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPreview: TPCTPrintPreview
        Left = 125
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPageSetup: TPCTPageSetup
        Left = 164
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 203
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnNew: TToolButton
        Left = 211
        Top = 0
        Hint = 'Create a New Project'
        Caption = 'New Project'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnNewClick
      end
      object ToolButton2: TToolButton
        Left = 250
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 258
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProjects
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 297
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
  object grdProjects: TcxGrid
    Left = 0
    Top = 41
    Width = 1833
    Height = 778
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 1821
    object tvProjects: TcxGridDBTableView
      PopupMenu = PopupMenu1
      OnDblClick = tvProjectsDblClick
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
          Column = tvProjectsBuilderName
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvProjectsCabinetOptionsCount
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvProjectsJobsNotShippedCount
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvProjectsLatestAmendmentCount
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvProjectsPackagesCount
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvProjectsPlanCount
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvProjectsArchitecturalCount
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvProjectsJobsAssignedCount
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvProjectsNoConcernsCount
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvProjectsNoIssuesCount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvProjectsBuilderName
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvProjectsPlanCount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvProjectsLatestAmendmentCount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvProjectsArchitecturalCount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvProjectsJobsNotShippedCount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvProjectsCabinetOptionsCount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvProjectsPackagesCount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvProjectsJobsAssignedCount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvProjectsNoConcernsCount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvProjectsNoIssuesCount
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProjectTimeline.styOddRow
      OnCustomDrawColumnHeader = tvProjectsCustomDrawColumnHeader
      object tvProjectsID: TcxGridDBColumn
        Caption = 'Project ID'
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvProjectsBuilderID: TcxGridDBColumn
        DataBinding.FieldName = 'BuilderID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvProjectsJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProjectsBuilderName: TcxGridDBColumn
        Caption = 'Builder Name'
        DataBinding.FieldName = 'BuilderName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 190
      end
      object tvProjectsProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 190
      end
      object tvProjectsStage: TcxGridDBColumn
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 181
      end
      object tvProjectsManagedSelfManaged: TcxGridDBColumn
        Caption = 'Managed / Self Managed'
        DataBinding.FieldName = 'ManagedSelfManaged'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 74
      end
      object tvProjectsOptionProgram: TcxGridDBColumn
        Caption = 'Options Program'
        DataBinding.FieldName = 'OptionsProgram'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvProjectsJobsAssignedCount: TcxGridDBColumn
        Caption = '# of Jobs Assigned'
        DataBinding.FieldName = 'JobsAssignedCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvProjectsMarketingName: TcxGridDBColumn
        Caption = 'Project MKTG Name'
        DataBinding.FieldName = 'MarketingName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 190
      end
      object tvProjectsJobsNotShippedCount: TcxGridDBColumn
        Caption = '# of Jobs Not Shipped'
        DataBinding.FieldName = 'JobsNotShippedCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProjectsLocation: TcxGridDBColumn
        DataBinding.FieldName = 'Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvProjectsPlanCount: TcxGridDBColumn
        Caption = '# of Plans'
        DataBinding.FieldName = 'PlanCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvProjectsLatestAmendmentCount: TcxGridDBColumn
        Caption = '# of  Base Contracts'
        DataBinding.FieldName = 'AmendmentCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvProjectsArchitecturalCount: TcxGridDBColumn
        Caption = '# of Arch. Changes'
        DataBinding.FieldName = 'ArchitecturalCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvProjectsProjectType: TcxGridDBColumn
        Caption = 'Project Type'
        DataBinding.FieldName = 'ProjectType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 95
      end
      object tvProjectsCabinetOptionsCount: TcxGridDBColumn
        Caption = '# of Cabinet Options'
        DataBinding.FieldName = 'CabinetOptionsCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvProjectsPackagesCount: TcxGridDBColumn
        Caption = '# of Designer Packages'
        DataBinding.FieldName = 'PackagesCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvProjectsNoConcernsCount: TcxGridDBColumn
        Caption = '#of Site Concerns not Req.'
        DataBinding.FieldName = 'NoConcernsCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvProjectsNoIssuesCount: TcxGridDBColumn
        Caption = '#of Sales Issues not Req.'
        DataBinding.FieldName = 'NoIssuesCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvProjectsProjectFolderLink: TcxGridDBColumn
        Caption = 'Project Folder Link'
        DataBinding.FieldName = 'ProjectFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        HeaderAlignmentHorz = taCenter
        Width = 421
      end
      object tvProjectsStatus: TcxGridDBColumn
        DataBinding.FieldName = 'Status'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvProjectsJobBillingProfile: TcxGridDBColumn
        Caption = 'Job Billing Profile'
        DataBinding.FieldName = 'JobBillingProfile'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvProjectsWorkorderBillingProfile: TcxGridDBColumn
        Caption = 'Workorder Billing Profile'
        DataBinding.FieldName = 'WorkorderBillingProfile'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvProjectsBuilderProjectID: TcxGridDBColumn
        Caption = 'Builder Project ID'
        DataBinding.FieldName = 'BuilderProjectID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
    end
    object lvProjects: TcxGridLevel
      GridView = tvProjects
    end
  end
  object qryProjects: TFDQuery
    Connection = dmProjectTimeline.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'P.ID'
      #9',P.BuilderID'
      #9',C.Name As BuilderName'
      #9',P.ProjectName'
      #9',P.MarketingName'
      #9',P.ProjectType'
      #9',P.Status'
      #9',P.StatusLoggedDate'
      #9',P.StatusLoggedBy'
      
        #9',(SELECT COUNT(*) FROM ProductProjectTasksSchedule PTS WHERE PT' +
        'S.ProjectID = P.ID) AS ProjectTaskCount'
      
        ' '#9',(SELECT COUNT(*) FROM PCJobData JD WHERE JD.ProjectID = P.ID ' +
        'AND JD.Part IN ('#39#39','#39'A'#39')) AS JobCount'
      
        '   '#9',(SELECT COUNT(*) FROM ProjectPackages PP WHERE PP.ProjectID' +
        ' = P.ID) AS PackagesCount'
      
        #9',(SELECT COUNT(*) FROM ProjectNoConcernTypes WHERE ProjectID = ' +
        'P.ID) AS NoConcernsCount'
      
        #9',(SELECT COUNT(*) FROM ProjectNoIssueTypes WHERE ProjectID = P.' +
        'ID) AS NoIssuesCount'
      #9',P.FieldMeasureWeeks'
      #9',P.SelectionCutOffWeeks'
      #9',P.DeliveryConfirmedWeeks'
      #9',FM.Description AS FieldMeasureRequired'
      #9',P.SelectionHoldWeeks'
      #9',P.SheetRockHoldWeeks'
      #9',P.FramingHoldWeeks'
      #9',P.FieldMeasureDay'
      
        #9',CASE WHEN P.FieldMeasureStartRange IS NOT NULL THEN CAST(P.Fie' +
        'ldMeasureStartRange AS VARCHAR(10))+'#39'-'#39'+CAST(P.FieldMeasureEndRa' +
        'nge AS VARCHAR(10))+'#39' Wks'#39' ELSE NULL END AS FieldMeasureRange'
      #9',P.ProjectLocation AS Location'
      
        #9',(SELECT COUNT(*) FROM ProjectPlans WHERE ProjectID = P.ID) AS ' +
        'PlanCount'
      
        ' '#9',(SELECT COUNT(DISTINCT ContractAddendumID) FROM ProjectPlansC' +
        'ontractAddendum WHERE ProjectID = P.ID) AS AmendmentCount'
      
        ' '#9',(SELECT COUNT(*) FROM ProjectPlansArchitecturalPlan WHERE Pro' +
        'jectID = P.ID) AS ArchitecturalCount'
      #9',P.ProjectFolderLink'
      
        ' '#9',(SELECT COUNT(*) FROM OptionsCabinets WHERE ProjectID = P.ID)' +
        ' As CabinetOptionsCount'
      #9',BP.Description AS OptionsProgram'
      #9',P.ManagedSelfManaged'
      #9',P.BuilderProjectID'
      #9',PS.Stage'
      #9',PS.JobNum'
      #9',(SELECT COUNT(JD.ID) AS Expr1'
      #9'  FROM dbo.PCJobData AS JD'
      #9#9'INNER JOIN dbo.PCProductionData AS PD ON PD.JobID = JD.ID'
      #9#9'INNER JOIN CustomTeamLog CTL ON CTL.jobnum = JD.ID'
      #9'  WHERE (JD.Part IN ('#39#39','#39'A'#39'))'
      #9#9#9'AND (JD.Qualifying_Close_Date IS NULL)'
      #9#9#9'AND (JD.ProjectID = P.ID)'
      #9#9#9'AND (JD.PCProjectTypeID = 2)'
      #9#9#9'AND (ISNULL(PD.IgnoreUnitCount, 0) = 0)'
      #9#9#9'AND CTL.bidresult IS NULL'
      #9#9') AS JobsAssignedCount'
      ''
      #9',(SELECT COUNT(JD.ID) AS Expr1'
      #9'  FROM dbo.PCJobData AS JD'
      #9#9'INNER JOIN dbo.PCProductionData AS PD ON PD.JobID = JD.ID'
      #9#9'INNER JOIN CustomTeamLog CTL ON CTL.jobnum = JD.ID'
      #9'  WHERE (JD.Part IN ('#39#39','#39'A'#39'))'
      #9#9#9'AND (JD.Qualifying_Close_Date IS NULL)'
      #9#9#9'AND (JD.ProjectID = P.ID)'
      #9#9#9'AND (JD.PCProjectTypeID = 2)'
      #9#9#9'AND (ISNULL(PD.IgnoreUnitCount, 0) = 0)'
      #9#9#9'AND (JD.Shipped IS NULL)'
      #9#9#9'AND CTL.bidresult IS NULL'
      #9#9') AS JobsNotShippedCount'
      #9',JP.ProfileName AS JobBillingProfile'
      #9',WP.ProfileName AS WorkorderBillingProfile'
      'FROM ProductProjects P'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = P.BuilderID'
      
        #9'LEFT OUTER JOIN ProductFieldMeasureRequired FM ON FM.ID = P.Fie' +
        'ldMeasureRequiredID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.BuilderProgram BP ON BP.ID =' +
        ' P.OptionsProgramID'
      #9'LEFT OUTER JOIN ('
      #9#9'SELECT JD.ProjectID'
      #9#9#9',PS.ProductionStage AS Stage'
      #9#9#9',JD.JobNum'
      #9#9#9',JD.ID'
      #9#9'FROM PCJobData JD'
      #9#9#9'LEFT OUTER JOIN dbo.vProjectStage AS PS ON PS.JobID = JD.ID'
      
        #9#9'WHERE JD.PCProjectTypeID = 1 AND JD.ProjectID IS NOT NULL) PS ' +
        'ON PS.ProjectID = P.ID'
      #9'LEFT OUTER JOIN CustomTeamLog CTL ON CTL.jobnum = PS.ID'
      
        #9'LEFT OUTER JOIN BuilderBillingProfiles JP ON JP.ID = P.JobBilli' +
        'ngProfileID '
      
        #9'LEFT OUTER JOIN BuilderBillingProfiles WP ON WP.ID = P.WorkOrde' +
        'rBillingProfileID '
      'WHERE CTL.bidresult IS NULL AND CTL.Lost_Sales_Date IS NULL')
    Left = 160
    Top = 328
  end
  object dsProjects: TDataSource
    DataSet = qryProjects
    Left = 192
    Top = 328
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 200
    Top = 176
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdProjects
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Product Projects')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45757.398861886580000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object pmDeleteProject: TPopupMenu
    Left = 344
    Top = 136
    object DeleteProject1: TMenuItem
      Caption = 'Delete Project'
      OnClick = DeleteProject1Click
    end
  end
  object cmdDeleteProject: TFDCommand
    Connection = dmProjectTimeline.conMPCS
    CommandText.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      ''
      
        'DELETE FROM ProductProjectProductLines WHERE ProjectID = @PROJEC' +
        'TID'
      'DELETE FROM ProductProjects WHERE ID = @PROJECTID'
      
        'UPDATE PCJobData SET ProjectID = NULL WHERE ProjectID = @PROJECT' +
        'ID')
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 344
    Top = 200
  end
  object JvCreateProcess1: TJvCreateProcess
    Left = 200
    Top = 216
  end
  object MainMenu1: TMainMenu
    Left = 56
    Top = 152
    object Modules1: TMenuItem
      Caption = 'Modules'
      object CompanyOptions1: TMenuItem
        Caption = '&Company Options'
        OnClick = CompanyOptions1Click
      end
      object BuilderOptionProgram1: TMenuItem
        Caption = '&Builder Option Program'
        OnClick = BuilderOptionProgram1Click
      end
      object SiteConcernsCategories1: TMenuItem
        Caption = 'Site Concerns Categories'
        OnClick = SiteConcernsCategories1Click
      end
      object SiteConcernsTypes1: TMenuItem
        Caption = 'Site Concerns Types'
        OnClick = SiteConcernsTypes1Click
      end
      object NoSiteConcernsReq1: TMenuItem
        Caption = 'No Site Concerns Req.'
        OnClick = NoSiteConcernsReq1Click
      end
      object NoSalesIssuesReq1: TMenuItem
        Caption = 'No Sales Issues Req.'
        OnClick = NoSalesIssuesReq1Click
      end
    end
    object Reports1: TMenuItem
      Caption = 'Reports'
      object ProjectSiteConcernsNotRequired1: TMenuItem
        Caption = 'Project Site Concerns Not Required'
        OnClick = ProjectSiteConcernsNotRequired1Click
      end
      object ProjectSalesIssuesNotRequired1: TMenuItem
        Caption = 'Project Sales Issues Not Required'
        OnClick = ProjectSalesIssuesNotRequired1Click
      end
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 344
    Top = 264
    object ProjectNoSiteConcernsRequired1: TMenuItem
      Caption = 'No Site Concerns Req.'
      OnClick = ProjectNoSiteConcernsRequired1Click
    end
    object NoSalesIssuesReq2: TMenuItem
      Caption = 'No Sales Issues Req.'
      OnClick = NoSalesIssuesReq2Click
    end
  end
end
