inherited frmProjectTimeline: TfrmProjectTimeline
  Left = 2104
  Top = 53
  Caption = 'Project Timeline'
  ClientHeight = 789
  ClientWidth = 1066
  Menu = MainMenu1
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1084
  ExplicitHeight = 850
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 770
    Width = 1066
    ExplicitTop = 770
    ExplicitWidth = 1066
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 1066
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 320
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
        GridLink = grdProjectTimeline
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProjectTimeline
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
        GridLink = grdProjectTimeline
      end
      object ToolButton2: TToolButton
        Left = 250
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnExpandAll: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProjectTimeline
      end
    end
  end
  object grdProjectTimeline: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 1066
    Height = 729
    Align = alClient
    TabOrder = 2
    object tvProjectTimeline: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnCellDblClick = tvProjectTimelineCellDblClick
      OnEditing = tvProjectTimelineEditing
      DataController.DataSource = dsTimelines
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvProjectTimelineName
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvProjectTimelineName
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProjectTimeline.styOddRow
      OnCustomDrawColumnHeader = tvProjectTimelineCustomDrawColumnHeader
      object tvProjectTimelineID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        Width = 55
      end
      object tvProjectTimelineBuilderID: TcxGridDBColumn
        DataBinding.FieldName = 'BuilderID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProjectTimelineName: TcxGridDBColumn
        Caption = 'Builder'
        DataBinding.FieldName = 'Name'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupIndex = 0
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvProjectTimelineProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvProjectTimelineProjectType: TcxGridDBColumn
        Caption = 'Project Type'
        DataBinding.FieldName = 'ProjectType'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvProjectTimelineJobCount: TcxGridDBColumn
        Caption = 'Job Count'
        DataBinding.FieldName = 'JobCount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvProjectTimelineProductLine: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLine'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvProjectTimelineProductLineStylesGetContentStyle
        Width = 150
      end
      object tvProjectTimelineMaterialReceived: TcxGridDBColumn
        Caption = 'Material Scheduled Received'
        DataBinding.FieldName = 'MaterialReceived'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0 Days'
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvProjectTimelineMaterialDelivery: TcxGridDBColumn
        Caption = 'Material Scheduled Delivery'
        DataBinding.FieldName = 'MaterialDelivery'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0 Days'
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvProjectTimelineInstallStart: TcxGridDBColumn
        Caption = 'Scheduled Install Start from Cab. Delivery'
        DataBinding.FieldName = 'InstallStart'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0 Days'
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvProjectTimelineInstallComplete: TcxGridDBColumn
        Caption = 'Scheduled Install Complete'
        DataBinding.FieldName = 'InstallComplete'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0 Days'
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
    end
    object lvProjectTimeline: TcxGridLevel
      GridView = tvProjectTimeline
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 490
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 527
    Top = 4
  end
  inherited tmrCheckUpdate: TTimer
    Left = 454
    Top = 4
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 563
    Top = 4
  end
  object dsTimelines: TDataSource
    DataSet = qryTimelines
    Left = 136
    Top = 208
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 80
    Top = 104
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 600
    Top = 4
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdProjectTimeline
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
      ReportDocument.CreationDate = 45589.550239479170000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object qryTimelines: TFDQuery
    Connection = dmProjectTimeline.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'PP.ID'
      #9',PP.BuilderID'
      #9',C.Name'
      #9',PP.ProjectName'
      #9',PP.ProjectType'
      #9',PL.ProductLine'
      #9',PPL.MaterialReceived'
      #9',PPL.MaterialDelivery'
      #9',PPL.InstallStart'
      #9',PPL.InstallComplete'
      #9',CASE '
      #9#9'WHEN PL.ProductLine = '#39'Appliance'#39' THEN APP.JobCount '
      #9#9'WHEN PL.ProductLine = '#39'Solid Surface'#39' THEN SS.JobCount '
      #9#9'WHEN PL.ProductLine = '#39'Tile'#39' THEN TL.JobCount '
      #9#9'WHEN PL.ProductLine = '#39'Wood'#39' THEN WD.JobCount '
      #9#9'WHEN PL.ProductLine = '#39'Carpet'#39' THEN CP.JobCount '
      #9#9'WHEN PL.ProductLine = '#39'Window Covering'#39' THEN WC.JobCount '
      #9'END AS JobCount'
      'FROM ProductProjects PP'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = PP.BuilderID'
      
        #9'LEFT OUTER JOIN ProductProjectProductLines PPL ON PPL.ProjectID' +
        ' = PP.ID'
      #9'LEFT OUTER JOIN ProductLine PL ON PL.ID = PPL.ProductLineID'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT ProjectID, COUNT(*) AS JobCount'
      #9#9' FROM PCJobData JD'
      #9#9#9'INNER JOIN Appliance_Jobs AJ ON AJ.JobID = JD.ID'
      
        #9#9' WHERE JD.PART IN ('#39#39','#39'A'#39') AND AJ.Sold_Date IS NOT NULL AND JD' +
        '.ProjectID IS NOT NULL'
      #9#9' GROUP BY ProjectID) APP ON APP.ProjectID = PP.ID'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT ProjectID, COUNT(*) AS JobCount'
      #9#9' FROM PCJobData JD'
      
        #9#9#9'INNER JOIN CounterTop_Jobs AJ ON AJ.JobID = JD.ID AND AJ.Sold' +
        '_Date IS NOT NULL'
      
        #9#9' WHERE JD.PART IN ('#39#39','#39'A'#39') AND AJ.Sold_Date IS NOT NULL AND JD' +
        '.ProjectID IS NOT NULL '
      #9#9' GROUP BY ProjectID) SS ON SS.ProjectID = PP.ID'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT ProjectID, COUNT(*) AS JobCount'
      #9#9' FROM PCJobData JD'
      
        #9#9#9'INNER JOIN Tile_Jobs AJ ON AJ.JobID = JD.ID AND AJ.Sold_Date ' +
        'IS NOT NULL'
      
        #9#9' WHERE JD.PART IN ('#39#39','#39'A'#39') AND AJ.Sold_Date IS NOT NULL AND JD' +
        '.ProjectID IS NOT NULL '
      #9#9' GROUP BY ProjectID) TL ON TL.ProjectID = PP.ID'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT ProjectID, COUNT(*) AS JobCount'
      #9#9' FROM PCJobData JD'
      
        #9#9#9'INNER JOIN Wood_Jobs AJ ON AJ.JobID = JD.ID AND AJ.Sold_Date ' +
        'IS NOT NULL'
      
        #9#9' WHERE JD.PART IN ('#39#39','#39'A'#39') AND AJ.Sold_Date IS NOT NULL AND JD' +
        '.ProjectID IS NOT NULL '
      #9#9' GROUP BY ProjectID) WD ON WD.ProjectID = PP.ID'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT ProjectID, COUNT(*) AS JobCount'
      #9#9' FROM PCJobData JD'
      
        #9#9#9'INNER JOIN Carpet_Jobs AJ ON AJ.JobID = JD.ID AND AJ.Sold_Dat' +
        'e IS NOT NULL'
      
        #9#9' WHERE JD.PART IN ('#39#39','#39'A'#39') AND AJ.Sold_Date IS NOT NULL AND JD' +
        '.ProjectID IS NOT NULL '
      #9#9' GROUP BY ProjectID) CP ON CP.ProjectID = PP.ID'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT ProjectID, COUNT(*) AS JobCount'
      #9#9' FROM PCJobData JD'
      
        #9#9#9'INNER JOIN Window_Jobs AJ ON AJ.JobID = JD.ID AND AJ.Sold_Dat' +
        'e IS NOT NULL'
      
        #9#9' WHERE JD.PART IN ('#39#39','#39'A'#39') AND AJ.Sold_Date IS NOT NULL AND JD' +
        '.ProjectID IS NOT NULL '
      #9#9' GROUP BY ProjectID) WC ON WC.ProjectID = PP.ID'
      'ORDER BY PP.ID')
    Left = 136
    Top = 160
  end
  object MainMenu1: TMainMenu
    Left = 232
    Top = 144
    object Reports1: TMenuItem
      Caption = 'Reports'
      object AppliancePL1: TMenuItem
        Caption = 'Appliance P&&L'
        OnClick = AppliancePL1Click
      end
      object SolidSurfacePL1: TMenuItem
        Caption = 'Solid Surface P&&L'
      end
      object FlooringPL1: TMenuItem
        Caption = 'Flooring P&&L'
      end
      object WindowCoveringPL1: TMenuItem
        Caption = 'Window Covering P&&L'
      end
      object DesignServicesPL1: TMenuItem
        Caption = 'Design Services P&&L'
      end
    end
    object Modules1: TMenuItem
      Caption = 'Modules'
      object Projects1: TMenuItem
        Caption = 'Projects'
        OnClick = Projects1Click
      end
      object ConstructionStatus1: TMenuItem
        Caption = 'Construction Status'
        OnClick = ConstructionStatus1Click
      end
    end
  end
  object JvCreateProcess: TJvCreateProcess
    Left = 88
    Top = 328
  end
end
