object frmProjects: TfrmProjects
  Left = 0
  Top = 0
  Caption = 'Projects Schedule'
  ClientHeight = 815
  ClientWidth = 1838
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1838
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 336
      Height = 39
      Align = alLeft
      AutoSize = True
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
      object btnCollapseAll: TPCTCollapseAll
        Left = 211
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProjects
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProjects
      end
      object ToolButton2: TToolButton
        Left = 289
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object btnNew: TToolButton
        Left = 297
        Top = 0
        Hint = 'Create a New Project'
        Caption = 'New Project'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        Visible = False
      end
    end
  end
  object grdProjects: TcxGrid
    Left = 0
    Top = 41
    Width = 1838
    Height = 774
    Align = alClient
    TabOrder = 1
    object tvProjects: TcxGridDBTableView
      OnCellDblClick = tvProjectsCellDblClick
      OnEditing = tvProjectsEditing
      DataController.DataSource = dsProjects
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvProjectsBuilderName
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvProjectsProjectTaskCount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvProjectsJobCount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvProjectsJobsNotShippedCount
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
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
      object tvProjectsStage: TcxGridDBColumn
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 95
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
      object tvProjectsMarketingName: TcxGridDBColumn
        Caption = 'Project MKTG Name'
        DataBinding.FieldName = 'MarketingName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 190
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
      object tvProjectsAssignedJobsCount: TcxGridDBColumn
        Caption = '# of Assigned Jobs'
        DataBinding.FieldName = 'AssignedJobsCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 55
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
      object tvProjectsFieldMeasureRequired: TcxGridDBColumn
        Caption = 'Field Measure Required'
        DataBinding.FieldName = 'FieldMeasureRequired'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvProjectsProjectType: TcxGridDBColumn
        Caption = 'Project Type'
        DataBinding.FieldName = 'ProjectType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvProjectsProjectTaskCount: TcxGridDBColumn
        Caption = 'Project Tasks Count'
        DataBinding.FieldName = 'ProjectTaskCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 76
      end
      object tvProjectsJobCount: TcxGridDBColumn
        Caption = '# of Jobs'
        DataBinding.FieldName = 'JobCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 76
      end
      object tvProjectsStatus: TcxGridDBColumn
        DataBinding.FieldName = 'Status'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvProjectsStatusLoggedDate: TcxGridDBColumn
        Caption = 'Status Logged Date'
        DataBinding.FieldName = 'StatusLoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvProjectsStatusLoggedBy: TcxGridDBColumn
        Caption = 'Status Logged By'
        DataBinding.FieldName = 'StatusLoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvProjectsFieldMeasureDay: TcxGridDBColumn
        Caption = 'Field Measure Day of Week'
        DataBinding.FieldName = 'FieldMeasureDay'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectsFieldMeasureWeeks: TcxGridDBColumn
        Caption = 'Sch. Cab. Field Measure'
        DataBinding.FieldName = 'FieldMeasureWeeks'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0 Weeks'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvProjectsFieldMeasureRange: TcxGridDBColumn
        Caption = 'Sch. Cab. Field Measure Range'
        DataBinding.FieldName = 'FieldMeasureRange'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvProjectsSelectionCutOffWeeks: TcxGridDBColumn
        Caption = 'Selection Cut-off'
        DataBinding.FieldName = 'SelectionCutOffWeeks'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0 Wks'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvProjectsDeliveryConfirmedWeeks: TcxGridDBColumn
        Caption = 'Delivery Confirmed'
        DataBinding.FieldName = 'DeliveryConfirmedWeeks'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0 Wks'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvProjectsSelectionHoldWeeks: TcxGridDBColumn
        Caption = 'Selection Hold'
        DataBinding.FieldName = 'SelectionHoldWeeks'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0 Wks'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvProjectsFramingHoldWeeks: TcxGridDBColumn
        Caption = 'Framing Hold'
        DataBinding.FieldName = 'FramingHoldWeeks'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0 Wks'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvProjectsCustomerCutOffWeeks: TcxGridDBColumn
        Caption = 'Customer Cut-Off Weeks'
        DataBinding.FieldName = 'CustomerCutOffWeeks'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0 Wks'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvProjectsSheetRockHoldWeeks: TcxGridDBColumn
        Caption = 'Sheetrock Hold'
        DataBinding.FieldName = 'SheetRockHoldWeeks'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0 Wks'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvProjectsPlanCount: TcxGridDBColumn
        Caption = '# of Plans'
        DataBinding.FieldName = 'PlanCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvProjectsLatestAmendment: TcxGridDBColumn
        Caption = 'Current Latest Amendment'
        DataBinding.FieldName = 'LatestAmendment'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvProjectsProjectFolderLink: TcxGridDBColumn
        Caption = 'Project Folder Link'
        DataBinding.FieldName = 'ProjectFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.UsePrefix = upNever
        HeaderAlignmentHorz = taCenter
        Width = 379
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
      #9',ISNULL(P.Status,'#39'Active'#39') AS Status'
      #9',P.StatusLoggedDate'
      #9',P.StatusLoggedBy'
      
        #9',(SELECT COUNT(*) FROM ProductProjectTasksSchedule PTS WHERE PT' +
        'S.ProjectID = P.ID) AS ProjectTaskCount'
      
        ' '#9',(SELECT COUNT(*) FROM PCJobData JD WHERE JD.ProjectID = P.ID ' +
        'AND JD.Part IN ('#39#39','#39'A'#39')) AS JobCount'
      
        ' '#9',(SELECT COUNT(*) FROM PCJobData JD WHERE JD.ProjectID = P.ID ' +
        'AND JD.Shipped IS NULL) AS JobsNotShippedCount'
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
      
        ' '#9',(SELECT MAX(Version) FROM ProjectPlansAmendments WHERE Projec' +
        'tID = P.ID) AS LatestAmendment'
      #9',P.ProjectFolderLink'
      ' '#9',P.CustomerCutOffWeeks'
      #9',JD.JobNum'
      
        #9',(SELECT COUNT(ID) FROM PCJobData WHERE PRojectID = P.ID) AS As' +
        'signedJobsCount'
      #9',PS.Stage'
      'FROM ProductProjects P'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = P.BuilderID'
      
        #9'LEFT OUTER JOIN ProductFieldMeasureRequired FM ON FM.ID = P.Fie' +
        'ldMeasureRequiredID'
      
        #9'LEFT OUTER JOIN (SELECT JobNum, PCProjectTypeID FROM PCJObData)' +
        ' JD ON JD.JobNum = P.ID AND JD.PCProjectTypeID = 1'
      ' '#9'LEFT OUTER JOIN ('
      #9#9'SELECT JD.ProjectID'
      #9#9#9',PS.ProductionStage AS Stage'
      #9#9#9',JD.JobNum'
      #9#9'FROM PCJobData JD'
      #9#9#9'LEFT OUTER JOIN dbo.vProjectStage AS PS ON PS.JobID = JD.ID'
      
        #9#9'WHERE JD.PCProjectTypeID = 1 AND JD.ProjectID IS NOT NULL) PS ' +
        'ON PS.ProjectID = P.ID')
    Left = 72
    Top = 128
  end
  object dsProjects: TDataSource
    DataSet = qryProjects
    Left = 72
    Top = 192
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 184
    Top = 144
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
      ReportDocument.CreationDate = 45530.501402118050000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object pmDeleteProject: TPopupMenu
    Left = 352
    Top = 144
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
    Left = 392
    Top = 144
  end
end
