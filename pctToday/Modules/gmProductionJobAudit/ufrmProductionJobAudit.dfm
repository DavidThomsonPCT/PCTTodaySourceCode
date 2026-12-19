inherited frmProductionJobAudit: TfrmProductionJobAudit
  Left = 2104
  Top = 53
  Caption = 'Production Job Audit'
  ClientHeight = 779
  ClientWidth = 1360
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1378
  ExplicitHeight = 820
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 760
    Width = 1360
    ExplicitTop = 760
    ExplicitWidth = 1360
  end
  object grdAudit: TcxGrid [1]
    Left = 0
    Top = 41
    Width = 1360
    Height = 719
    Align = alClient
    TabOrder = 1
    RootLevelOptions.DetailTabsPosition = dtpTop
    object tvRelease: TcxGridDBTableView
      OnMouseDown = tvReleaseMouseDown
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvReleaseEditing
      DataController.DataSource = dsRelease
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvReleaseJobNum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvReleaseJobNum
        end>
      DataController.Summary.SummaryGroups = <>
      DataController.OnCompare = tvProductionJobAuditDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProductionJobAudit.styOddRow
      OnCustomDrawColumnHeader = tvReleaseCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvReleaseCustomDrawGroupCell
      object tvReleaseID: TcxGridDBColumn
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
      object tvReleaseJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReleasePart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvReleaseProjectID: TcxGridDBColumn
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
      object tvReleaseProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReleaseContractorID: TcxGridDBColumn
        Caption = 'Contractor ID'
        DataBinding.FieldName = 'ContractorID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReleaseBuilder: TcxGridDBColumn
        DataBinding.FieldName = 'Builder'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReleasepd_ConstructionReleaseDate: TcxGridDBColumn
        Caption = 'Construction Release Date'
        DataBinding.FieldName = 'pd_ConstructionReleaseDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReleaseNoPlan: TcxGridDBColumn
        Caption = 'No Plan'
        DataBinding.FieldName = 'NoPlan'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvReleaseNoProject: TcxGridDBColumn
        Caption = 'No Project'
        DataBinding.FieldName = 'NoProject'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvReleaseNoPCO: TcxGridDBColumn
        Caption = 'No PCO'
        DataBinding.FieldName = 'NoPCO'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvReleaseNoBuildingNumber: TcxGridDBColumn
        Caption = 'No Building #'
        DataBinding.FieldName = 'NoBuildingNumber'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvReleaseNoLotNumber: TcxGridDBColumn
        Caption = 'No Lot #'
        DataBinding.FieldName = 'NoLotNumber'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvReleaseNoArchitecturalLayout: TcxGridDBColumn
        Caption = 'No Architectural Layout'
        DataBinding.FieldName = 'NoArchitecturalLayout'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvReleaseNoRelease: TcxGridDBColumn
        Caption = 'No Release'
        DataBinding.FieldName = 'NoRelease'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvReleaseNoBuildSequence: TcxGridDBColumn
        Caption = 'No Build Sequence'
        DataBinding.FieldName = 'NoBuildSequence'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvReleaseNoSalesReleaseDate: TcxGridDBColumn
        Caption = 'No Sales Release Date'
        DataBinding.FieldName = 'NoSalesReleaseDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvReleaseNoElevation: TcxGridDBColumn
        Caption = 'No Elevation'
        DataBinding.FieldName = 'NoElevation'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
    end
    object tvComplete: TcxGridDBTableView
      OnMouseDown = tvReleaseMouseDown
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvReleaseEditing
      DataController.DataSource = dsComplete
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvCompleteJobNum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvCompleteJobNum
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProductionJobAudit.styOddRow
      OnCustomDrawColumnHeader = tvReleaseCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvReleaseCustomDrawGroupCell
      object tvCompleteID: TcxGridDBColumn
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
      object tvCompleteJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvCompletePart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvCompleteProjectID: TcxGridDBColumn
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
      object tvCompleteProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvCompleteContractorID: TcxGridDBColumn
        Caption = 'Contractor ID'
        DataBinding.FieldName = 'ContractorID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvCompleteBuilder: TcxGridDBColumn
        DataBinding.FieldName = 'Builder'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvCompleteCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvCompleteAuditReason: TcxGridDBColumn
        Caption = 'Audit'
        DataBinding.FieldName = 'AuditReason'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
    end
    object tvRelease2: TcxGridDBTableView
      OnMouseDown = tvReleaseMouseDown
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvReleaseEditing
      DataController.DataSource = dsRelease2
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvRelease2JobNum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvRelease2JobNum
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProductionJobAudit.styOddRow
      OnCustomDrawColumnHeader = tvReleaseCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvReleaseCustomDrawGroupCell
      object tvRelease2ID: TcxGridDBColumn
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
      object tvRelease2JobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvRelease2Part: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvRelease2ProjectID: TcxGridDBColumn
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
      object tvRelease2ProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvRelease2ContractorID: TcxGridDBColumn
        Caption = 'Contractor ID'
        DataBinding.FieldName = 'ContractorID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvRelease2Builder: TcxGridDBColumn
        DataBinding.FieldName = 'Builder'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvRelease2pd_ConstructionReleaseDate: TcxGridDBColumn
        Caption = 'Construction Release Date'
        DataBinding.FieldName = 'pd_ConstructionReleaseDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvRelease2AuditReason: TcxGridDBColumn
        Caption = 'Audit'
        DataBinding.FieldName = 'AuditReason'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
    end
    object lvRelease: TcxGridLevel
      Caption = 'Release'
      GridView = tvRelease
    end
    object lvRelease2: TcxGridLevel
      Caption = 'Release'
      GridView = tvRelease2
    end
    object lvComplete: TcxGridLevel
      Caption = 'Selections Complete'
      GridView = tvComplete
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 1360
    Height = 41
    Align = alTop
    TabOrder = 2
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 336
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmProductionJobAudit.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAudit
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAudit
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
        GridLink = grdAudit
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAudit
      end
      object ToolButton2: TToolButton
        Left = 289
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 6
        Style = tbsSeparator
      end
      object btnExcel: TToolButton
        Left = 297
        Top = 0
        Caption = 'Export to Excel'
        ImageIndex = 11
        OnClick = btnExcelClick
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 457
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 501
    Top = 4
  end
  inherited tmrCheckUpdate: TTimer
    Left = 414
    Top = 4
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 544
    Top = 4
  end
  object dsRelease: TDataSource
    DataSet = qryRelease
    Left = 96
    Top = 232
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 632
    Top = 3
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 588
    Top = 4
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdAudit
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
        'Perint P F Ls')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45590.559822488420000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel File|*.xls|All Files|*.*'
    Left = 376
    Top = 144
  end
  object qryRelease: TFDQuery
    Connection = dmProductionJobAudit.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT'
      #9'JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.ProjectID'
      #9',P.ProjectName'
      #9',JD.ContractorID'
      #9',C.Name AS Builder'
      #9',JD.pd_ConstructionReleaseDate'
      #9',CASE WHEN PD.PlanID IS NULL THEN '#39'No Plan'#39' END AS NoPlan'
      
        #9',CASE WHEN JD.ProjectID IS NULL THEN '#39'No Project'#39' END AS NoProj' +
        'ect'
      #9',CASE WHEN PD.PCOID IS NULL THEN '#39'No PCO'#39' END AS NoPCO'
      
        #9',CASE WHEN PD.BuildingNumber IS NULL THEN '#39'No Building #'#39' END A' +
        'S NoBuildingNumber'
      
        #9',CASE WHEN JD.Lot_Num IS NULL THEN '#39'No Lot #'#39' END AS NoLotNumbe' +
        'r'
      
        #9',CASE WHEN PD.ArchitecturalLayout IS NULL THEN '#39'No Arch. Layout' +
        #39' END AS NoArchitecturalLayout'
      
        #9',CASE WHEN JD.pd_Release IS NULL THEN '#39'No Release'#39' END AS NoRel' +
        'ease'
      
        #9',CASE WHEN JD.pd_BuildSequence IS NULL THEN '#39'No Build Sequence'#39 +
        ' END AS NoBuildSequence'
      
        #9',CASE WHEN PD.SalesReleaseDate IS NULL THEN '#39'No Sales Release D' +
        'ate'#39' END AS NoSalesReleaseDate'
      
        #9',CASE WHEN JD.Elevation IS NULL THEN '#39'No Elevation'#39' END AS NoEl' +
        'evation'
      'FROM PCJobData JD'
      #9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = P.BuilderID'
      'WHERE JD.pd_ConstructionReleaseDate IS NOT NULL'
      #9'AND '
      #9'(PD.PlanID IS NULL OR'
      #9'JD.ProjectID IS NULL OR'
      #9'PD.PCOID IS NULL OR'
      #9'PD.BuildingNumber IS NULL OR'
      #9'JD.Lot_Num IS NULL OR'
      #9'PD.ArchitecturalLayout IS NULL OR'
      #9'JD.pd_Release IS NULL OR'
      #9'JD.pd_BuildSequence IS NULL OR'
      #9'PD.SalesReleaseDate IS NULL OR'
      #9'JD.Elevation IS NULL )'
      '')
    Left = 64
    Top = 232
  end
  object pmPeriod: TPopupMenu
    Left = 376
    Top = 258
    object GroupByDayMeet: TMenuItem
      Caption = 'Group By Day'
      Checked = True
      OnClick = GroupByDayMeetClick
    end
    object GroupByWeekMeet: TMenuItem
      Caption = 'Group By Week'
      ImageIndex = 9
      OnClick = GroupByWeekMeetClick
    end
    object GroupByMonthMeet: TMenuItem
      Caption = 'Group By Month'
      ImageIndex = 10
      OnClick = GroupByMonthMeetClick
    end
    object GroupByQuarterMeet: TMenuItem
      Caption = 'Group By Quarter'
      ImageIndex = 11
      OnClick = GroupByQuarterMeetClick
    end
    object GroupYearMeet: TMenuItem
      Caption = 'Group By Year'
      ImageIndex = 11
      OnClick = GroupYearMeetClick
    end
    object MenuItem1: TMenuItem
      Caption = '-'
    end
    object Clear1: TMenuItem
      Caption = 'Clear'
      OnClick = Clear1Click
    end
  end
  object imgSortGlyphs: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 20447608
    ImageInfo = <
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF00000000000000
          000000000000FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF0000000000FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF0000000000FF00FF00FF00FF00FF00FF000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF0000000000000000000000000000000000FF00FF00FF00FF00FF00FF000000
          0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF0000000000000000000000000000000000FF00FF00FF00FF00FF00FF000000
          0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00BDBDBD00A5A5A500A5A5A500A5A5A500A5A5
          A50042424200FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C9C9C00DEDEDE00CECECE00DEDEDE00EFEFEF00DEDEDE00DEDE
          DE00C6C6C6006363630063636300FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF009C9C9C00CECECE00C6C6C6009C9C9C00ADADAD00ADADAD00ADADAD009494
          9400CECECE00C6C6C6009494940063636300FF00FF00FF00FF00FF00FF009C9C
          9C00CECECE00C6C6C600C6C6C600CECECE00B5B5B500C6C6C600C6C6C600C6C6
          C600B5B5B500A5A5A500C6C6C6009494940063636300FF00FF00FF00FF00CECE
          CE00C6C6C600C6C6C600C6C6C600CECECE00ADADAD00C6C6C600C6C6C600C6C6
          C600CECECE00CECECE00A5A5A500C6C6C60052525200FF00FF00FF00FF00DEDE
          DE00CECECE00CECECE00C6C6C600C6C6C600DEDEDE00A5A5A500C6C6C600C6C6
          C600CECECE00CECECE00DEDEDE00CECECE0063636300FF00FF00BDBDBD00C6C6
          C600CECECE00CECECE00CECECE00B5B5B500FF00FF0094949400C6C6C600C6C6
          C600CECECE00A5A5A500C6C6C600C6C6C600C6C6C60042424200BDBDBD00C6C6
          C600C6C6C600C6C6C600C6C6C600DEDEDE00B5B5B500ADADAD00A5A5A500ADAD
          AD00ADADAD00C6C6C600C6C6C600C6C6C600C6C6C60042424200BDBDBD00C6C6
          C600C6C6C600C6C6C600CECECE00DEDEDE00C6C6C600CECECE00CECECE00C6C6
          C600BDBDBD00BDBDBD00C6C6C600C6C6C600C6C6C600424242009C9C9C00CECE
          CE00C6C6C600C6C6C600C6C6C600BDBDBD00A5A5A500C6C6C600B5B5B500A5A5
          A500BDBDBD00CECECE00C6C6C600C6C6C6009494940063636300FF00FF00DEDE
          DE00C6C6C600C6C6C600C6C6C600DEDEDE00BDBDBD00B5B5B500C6C6C600C6C6
          C600BDBDBD00C6C6C600C6C6C600C6C6C60063636300FF00FF00FF00FF00BDBD
          BD00C6C6C600C6C6C600CECECE00C6C6C600EFEFEF00CECECE00B5B5B500ADAD
          AD00CECECE00C6C6C600C6C6C600C6C6C60042424200FF00FF00FF00FF00FF00
          FF00CECECE00CECECE00CECECE00CECECE00CECECE00DEDEDE00CECECE00C6C6
          C600C6C6C600DEDEDE00CECECE0052525200FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00CECECE00CECECE00DEDEDE00DEDEDE00CECECE00DEDEDE00DEDE
          DE00EFEFEF00CECECE0052525200FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00BDBDBD00DEDEDE00CECECE00CECECE00DEDEDE00C6C6
          C600FF00FF0063636300FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end>
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdAudit
    PopupMenus = <>
    Left = 376
    Top = 201
  end
  object qryComplete: TFDQuery
    Connection = dmProductionJobAudit.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT'
      #9'JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.ProjectID'
      #9',P.ProjectName'
      #9',JD.ContractorID'
      #9',C.Name AS Builder'
      #9',JD.pd_ConstructionReleaseDate'
      #9',JD.Committed_Delivery_Date'
      #9','#39'No Final Field Measure'#39' AS AuditReason'
      'FROM PCJobData JD'
      #9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = P.BuilderID'
      
        'WHERE PD.SelectionsComplete IS NOT NULL AND JD.Final_Field_Measu' +
        're IS NULL'
      'UNION ALL'
      'SELECT'
      #9'JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.ProjectID'
      #9',P.ProjectName'
      #9',JD.ContractorID'
      #9',C.Name AS Builder'
      #9',JD.pd_ConstructionReleaseDate'
      #9',JD.Committed_Delivery_Date'
      #9','#39'No Lot Status'#39
      'FROM PCJobData JD'
      #9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = P.BuilderID'
      
        'WHERE PD.SelectionsComplete IS NOT NULL AND JD.SpecHomeID IS NUL' +
        'L'
      ''
      'UNION ALL'
      'SELECT'
      #9'JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.ProjectID'
      #9',P.ProjectName'
      #9',JD.ContractorID'
      #9',C.Name AS Builder'
      #9',JD.pd_ConstructionReleaseDate'
      #9',JD.Committed_Delivery_Date'
      #9','#39'No Order Proc. PM'#39
      'FROM PCJobData JD'
      #9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = P.BuilderID'
      'WHERE PD.SelectionsComplete IS NOT NULL AND JD.pd_pctPM IS NULL'
      ''
      'UNION ALL'
      'SELECT'
      #9'JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.ProjectID'
      #9',P.ProjectName'
      #9',JD.ContractorID'
      #9',C.Name AS Builder'
      #9',JD.pd_ConstructionReleaseDate'
      #9',JD.Committed_Delivery_Date'
      #9','#39'No PCT Designer'#39
      'FROM PCJobData JD'
      #9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = P.BuilderID'
      'WHERE PD.SelectionsComplete IS NOT NULL AND JD.pd_pctDES IS NULL'
      ''
      'UNION ALL'
      'SELECT'
      #9'JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.ProjectID'
      #9',P.ProjectName'
      #9',JD.ContractorID'
      #9',C.Name AS Builder'
      #9',JD.pd_ConstructionReleaseDate'
      #9',JD.Committed_Delivery_Date'
      #9','#39'Field Measure Less 6 Weeks Delivery'#39
      'FROM PCJobData JD'
      #9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = P.BuilderID'
      
        'WHERE PD.SelectionsComplete IS NOT NULL AND JD.Final_Field_Measu' +
        're < DATEADD(WEEK,-6, JD.Committed_Delivery_Date)'
      ''
      '')
    Left = 64
    Top = 360
  end
  object dsComplete: TDataSource
    DataSet = qryComplete
    Left = 96
    Top = 360
  end
  object qryRelease2: TFDQuery
    Connection = dmProductionJobAudit.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT'
      #9'JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.ProjectID'
      #9',P.ProjectName'
      #9',JD.ContractorID'
      #9',C.Name AS Builder'
      #9',JD.pd_ConstructionReleaseDate'
      #9','#39'No Plan'#39' AS AuditReason'
      'FROM PCJobData JD'
      #9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = P.BuilderID'
      
        'WHERE JD.pd_ConstructionReleaseDate IS NOT NULL AND PD.PlanID IS' +
        ' NULL'
      ''
      'UNION ALL'
      'SELECT'
      #9'JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.ProjectID'
      #9',P.ProjectName'
      #9',JD.ContractorID'
      #9',C.Name AS Builder'
      #9',JD.pd_ConstructionReleaseDate'
      #9','#39'No Project'#39
      'FROM PCJobData JD'
      #9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = P.BuilderID'
      
        'WHERE JD.pd_ConstructionReleaseDate IS NOT NULL AND JD.ProjectID' +
        ' IS NULL'
      'UNION ALL'
      'SELECT'
      #9'JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.ProjectID'
      #9',P.ProjectName'
      #9',JD.ContractorID'
      #9',C.Name AS Builder'
      #9',JD.pd_ConstructionReleaseDate'
      #9','#39'No PCO'#39
      'FROM PCJobData JD'
      #9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = P.BuilderID'
      
        'WHERE JD.pd_ConstructionReleaseDate IS NOT NULL AND PD.PCOID IS ' +
        'NULL'
      'UNION ALL'
      'SELECT'
      #9'JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.ProjectID'
      #9',P.ProjectName'
      #9',JD.ContractorID'
      #9',C.Name AS Builder'
      #9',JD.pd_ConstructionReleaseDate'
      #9','#39'No Building #'#39
      'FROM PCJobData JD'
      #9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = P.BuilderID'
      
        'WHERE JD.pd_ConstructionReleaseDate IS NOT NULL AND PD.BuildingN' +
        'umber IS NULL'
      'UNION ALL'
      'SELECT'
      #9'JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.ProjectID'
      #9',P.ProjectName'
      #9',JD.ContractorID'
      #9',C.Name AS Builder'
      #9',JD.pd_ConstructionReleaseDate'
      #9','#39'No Lot #'#39
      'FROM PCJobData JD'
      #9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = P.BuilderID'
      
        'WHERE JD.pd_ConstructionReleaseDate IS NOT NULL AND JD.Lot_Num I' +
        'S NULL'
      'UNION ALL'
      'SELECT'
      #9'JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.ProjectID'
      #9',P.ProjectName'
      #9',JD.ContractorID'
      #9',C.Name AS Builder'
      #9',JD.pd_ConstructionReleaseDate'
      #9','#39'No Arch. Layout'#39
      'FROM PCJobData JD'
      #9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = P.BuilderID'
      
        'WHERE JD.pd_ConstructionReleaseDate IS NOT NULL AND PD.Architect' +
        'uralLayout IS NULL'
      'UNION ALL'
      'SELECT'
      #9'JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.ProjectID'
      #9',P.ProjectName'
      #9',JD.ContractorID'
      #9',C.Name AS Builder'
      #9',JD.pd_ConstructionReleaseDate'
      #9','#39'No Release'#39
      'FROM PCJobData JD'
      #9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = P.BuilderID'
      
        'WHERE JD.pd_ConstructionReleaseDate IS NOT NULL AND JD.pd_Releas' +
        'e IS NULL'
      'UNION ALL'
      'SELECT'
      #9'JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.ProjectID'
      #9',P.ProjectName'
      #9',JD.ContractorID'
      #9',C.Name AS Builder'
      #9',JD.pd_ConstructionReleaseDate'
      #9','#39'No Build Sequence'#39
      'FROM PCJobData JD'
      #9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = P.BuilderID'
      
        'WHERE JD.pd_ConstructionReleaseDate IS NOT NULL AND JD.pd_BuildS' +
        'equence IS NULL'
      'UNION ALL'
      'SELECT'
      #9'JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.ProjectID'
      #9',P.ProjectName'
      #9',JD.ContractorID'
      #9',C.Name AS Builder'
      #9',JD.pd_ConstructionReleaseDate'
      #9','#39'No Sales Release Date'#39
      'FROM PCJobData JD'
      #9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = P.BuilderID'
      
        'WHERE JD.pd_ConstructionReleaseDate IS NOT NULL AND PD.SalesRele' +
        'aseDate IS NULL'
      'UNION ALL'
      'SELECT'
      #9'JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.ProjectID'
      #9',P.ProjectName'
      #9',JD.ContractorID'
      #9',C.Name AS Builder'
      #9',JD.pd_ConstructionReleaseDate'
      #9','#39'No Elevation'#39
      'FROM PCJobData JD'
      #9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = P.BuilderID'
      
        'WHERE JD.pd_ConstructionReleaseDate IS NOT NULL AND JD.Elevation' +
        ' IS NULL'
      '')
    Left = 64
    Top = 296
  end
  object dsRelease2: TDataSource
    DataSet = qryRelease2
    Left = 96
    Top = 296
  end
end
