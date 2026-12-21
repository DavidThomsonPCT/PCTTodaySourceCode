inherited frmCalDoorProfiles: TfrmCalDoorProfiles
  Left = 2104
  Top = 53
  Caption = 'Caldoor Profiles'
  ClientHeight = 775
  ClientWidth = 1573
  Menu = MainMenu1
  Position = poOwnerFormCenter
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 756
    Width = 1573
    ExplicitWidth = 1489
  end
  object grdDoorProfiles: TcxGrid [1]
    Left = 0
    Top = 41
    Width = 1573
    Height = 715
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 1489
    object tvDoorProfiles: TcxGridDBTableView
      OnDblClick = tvDoorProfilesDblClick
      OnEditing = tvDoorProfilesEditing
      DataController.DataSource = dsDoorProfiles
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
        end
        item
          Format = ',0'
          Kind = skSum
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmCalDoorProfiles.styOddRow
      OnCustomDrawColumnHeader = tvDoorProfilesCustomDrawColumnHeader
      object tvDoorProfilesID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDoorProfilesConstructionID: TcxGridDBColumn
        Caption = 'Construction ID'
        DataBinding.FieldName = 'ConstructionID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDoorProfilesPanelID: TcxGridDBColumn
        Caption = 'Panel ID'
        DataBinding.FieldName = 'PanelID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDoorProfilesPanelDetailID: TcxGridDBColumn
        Caption = 'Panel Detail ID'
        DataBinding.FieldName = 'PanelDetailID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDoorProfilesStyleSizeID: TcxGridDBColumn
        Caption = 'Style Size ID'
        DataBinding.FieldName = 'StyleSizeID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDoorProfilesRailSizeID: TcxGridDBColumn
        Caption = 'Rail Size ID'
        DataBinding.FieldName = 'RailSizeID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDoorProfilesAppliedMoldingID: TcxGridDBColumn
        Caption = 'Applied Molding ID'
        DataBinding.FieldName = 'AppliedMoldingID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDoorProfilesInsideEdgeID: TcxGridDBColumn
        Caption = 'Inside Edge ID'
        DataBinding.FieldName = 'InsideEdgeID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDoorProfilesOutsideEdgeID: TcxGridDBColumn
        Caption = 'Outside Edge ID'
        DataBinding.FieldName = 'OutsideEdgeID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDoorProfilesStandardOverlayOutsideEdgeID: TcxGridDBColumn
        Caption = 'Standard Overlay Outside Edge ID'
        DataBinding.FieldName = 'StandardOverlayOutsideEdgeID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDoorProfilesFullOverlayFramelessOutsideEdgeID: TcxGridDBColumn
        Caption = 'FullOverlay Frameless Outside Edge ID'
        DataBinding.FieldName = 'FullOverlayFramelessOutsideEdgeID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDoorProfilesInsetOutsideEdgeID: TcxGridDBColumn
        Caption = 'Inset Outside Edge ID'
        DataBinding.FieldName = 'InsetOutsideEdgeID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDoorProfilesBeadedInsetOutsideEdgeID: TcxGridDBColumn
        Caption = 'Beaded Inset Outside Edge ID'
        DataBinding.FieldName = 'BeadedInsetOutsideEdgeID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDoorProfilesDoorNumber: TcxGridDBColumn
        Caption = 'Door #'
        DataBinding.FieldName = 'DoorNumber'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvDoorProfilesDoorName: TcxGridDBColumn
        Caption = 'Door Name'
        DataBinding.FieldName = 'DoorName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvDoorProfilesConstruction: TcxGridDBColumn
        DataBinding.FieldName = 'Construction'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 115
      end
      object tvDoorProfilesPanel: TcxGridDBColumn
        DataBinding.FieldName = 'Panel'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDoorProfilesAppliedMolding: TcxGridDBColumn
        Caption = 'Applied Molding'
        DataBinding.FieldName = 'AppliedMolding'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDoorProfilesRailSize: TcxGridDBColumn
        Caption = 'Rail Size'
        DataBinding.FieldName = 'RailSize'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDoorProfilesInsideEdge: TcxGridDBColumn
        Caption = 'Inside Edge'
        DataBinding.FieldName = 'InsideEdge'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvDoorProfilesOutsideEdge: TcxGridDBColumn
        Caption = 'Outside Edge'
        DataBinding.FieldName = 'OutsideEdge'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvDoorProfilesProfile: TcxGridDBColumn
        DataBinding.FieldName = 'Profile'
        PropertiesClassName = 'TcxImageProperties'
        Properties.GraphicClassName = 'TdxSmartImage'
        HeaderAlignmentHorz = taCenter
        Width = 121
      end
      object tvDoorProfilesGSeriesDoorNumber: TcxGridDBColumn
        Caption = 'G Series Door #'
        DataBinding.FieldName = 'GSeriesDoorNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvDoorProfilesDrawerStyle: TcxGridDBColumn
        Caption = 'Drawer Style'
        DataBinding.FieldName = 'DrawerStyle'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvDoorProfilesMinimumDoorSizeWH: TcxGridDBColumn
        Caption = 'Minimum Door Size WH'
        DataBinding.FieldName = 'MinimumDoorSizeWH'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvDoorProfilesMinimumSolidDrawerFrontSizeWH: TcxGridDBColumn
        Caption = 'Minimum Solid Drawer Front Size WH'
        DataBinding.FieldName = 'MinimumSolidDrawerFrontSizeWH'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvDoorProfilesMinimumDB1RoutedDrawerFrontSizeWH: TcxGridDBColumn
        Caption = 'Minimum DB1 Routed Drawer Front Size WH'
        DataBinding.FieldName = 'MinimumDB1RoutedDrawerFrontSizeWH'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvDoorProfilesMinimumDB3RoutedDrawerFrontSizeWH: TcxGridDBColumn
        Caption = 'Minimum DB3 Routed Drawer Front Size WH'
        DataBinding.FieldName = 'MinimumDB3RoutedDrawerFrontSizeWH'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvDoorProfilesMinimum5PieceDrawerFrontSizeWH: TcxGridDBColumn
        Caption = 'Minimum 5 Piece Drawer Front Size WH'
        DataBinding.FieldName = 'Minimum5PieceDrawerFrontSizeWH'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvDoorProfilesPanelDetail: TcxGridDBColumn
        Caption = 'Panel Detail'
        DataBinding.FieldName = 'PanelDetail'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDoorProfilesStyleSize: TcxGridDBColumn
        Caption = 'Style Size'
        DataBinding.FieldName = 'StyleSize'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDoorProfilesStandardOverlayOutsideEdge: TcxGridDBColumn
        Caption = 'Standard Overlay Outside Edge'
        DataBinding.FieldName = 'StandardOverlayOutsideEdge'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvDoorProfilesFullOverlayFramelessOutsideEdge: TcxGridDBColumn
        Caption = 'Full Overlay Frameless Outside Edge'
        DataBinding.FieldName = 'FullOverlayFramelessOutsideEdge'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvDoorProfilesInsetOutsideEdge: TcxGridDBColumn
        Caption = 'Inset Outside Edge'
        DataBinding.FieldName = 'InsetOutsideEdge'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvDoorProfilesBeadedInsetOutsideEdge: TcxGridDBColumn
        Caption = 'Beaded Inset Outside Edge'
        DataBinding.FieldName = 'BeadedInsetOutsideEdge'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvDoorProfilesProfileID: TcxGridDBColumn
        DataBinding.FieldName = 'ProfileID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvDoorProfilesMaple: TcxGridDBColumn
        DataBinding.FieldName = 'Maple'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDoorProfilesCherry: TcxGridDBColumn
        DataBinding.FieldName = 'Cherry'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDoorProfilesAlder: TcxGridDBColumn
        DataBinding.FieldName = 'Alder'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDoorProfilesBeech: TcxGridDBColumn
        DataBinding.FieldName = 'Beech'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDoorProfilesRedOak: TcxGridDBColumn
        DataBinding.FieldName = 'Red Oak'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDoorProfilesRusticAlder: TcxGridDBColumn
        DataBinding.FieldName = 'Rustic Alder'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDoorProfilesPaintGrade: TcxGridDBColumn
        DataBinding.FieldName = 'Paint Grade'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDoorProfilesMDF: TcxGridDBColumn
        DataBinding.FieldName = 'MDF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDoorProfilesWhiteOak: TcxGridDBColumn
        DataBinding.FieldName = 'White Oak'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object tvDoorProfilesRiftWhiteOak: TcxGridDBColumn
        DataBinding.FieldName = 'Rift White Oak'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDoorProfilesWalnut: TcxGridDBColumn
        DataBinding.FieldName = 'Walnut'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object lvDoorProfiles: TcxGridLevel
      GridView = tvDoorProfiles
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 1573
    Height = 41
    Align = alTop
    TabOrder = 2
    ExplicitWidth = 1489
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 336
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmCalDoorProfiles.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdDoorProfiles
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdDoorProfiles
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
        GridLink = grdDoorProfiles
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdDoorProfiles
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
    object btnNew: TcxButton
      Left = 376
      Top = 9
      Width = 165
      Height = 25
      Caption = 'Create New Door Style'
      TabOrder = 1
      OnClick = btnNewClick
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 464
    Top = 8
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 496
    Top = 8
  end
  inherited tmrCheckUpdate: TTimer
    Left = 432
    Top = 8
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 528
    Top = 8
  end
  object dsDoorProfiles: TDataSource
    DataSet = qryDoorProfiles
    Left = 72
    Top = 288
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 400
    Top = 8
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 560
    Top = 8
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdDoorProfiles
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
      ReportDocument.CreationDate = 45287.601956111110000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel File|*.xls|All Files|*.*'
    Left = 248
    Top = 256
  end
  object qryDoorProfiles: TFDQuery
    Connection = dmCalDoorProfiles.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @cols nvarchar(MAX);'
      'DECLARE @sql  nvarchar(MAX);'
      ''
      'SELECT @cols ='
      '    STRING_AGG(QUOTENAME(Description), '#39','#39')'
      'FROM CalDoorWoodTypes;'
      ''
      'SET @sql = N'#39
      ''
      ';WITH PricePivot AS'
      '('
      '    SELECT *'
      '    FROM'
      '    ('
      '        SELECT'
      '            PR.ProfileID,'
      '            WT.Description AS WoodType,'
      '            PR.Price'
      '        FROM CalDoorProfilePrices PR'
      '            INNER JOIN CalDoorWoodTypes WT'
      '                ON WT.ID = PR.WoodTypeID'
      '    ) S'
      '    PIVOT'
      '    ('
      '        MAX(Price)'
      '        FOR WoodType IN ('#39' + @cols + '#39')'
      '    ) P'
      ')'
      ''
      'SELECT'
      '    CDP.ID,'
      '    CDP.DoorNumber,'
      '    CDP.DoorName,'
      '    CDP.ConstructionID,'
      '    CDP.PanelID,'
      '    CDP.PanelDetailID,'
      '    CDP.StyleSizeID,'
      '    CDP.RailSizeID,'
      '    CDP.AppliedMoldingID,'
      '    CDP.InsideEdgeID,'
      '    CDP.OutsideEdgeID,'
      '    CDP.StandardOverlayOutsideEdgeID,'
      '    CDP.FullOverlayFramelessOutsideEdgeID,'
      '    CDP.InsetOutsideEdgeID,'
      '    CDP.BeadedInsetOutsideEdgeID,'
      '    CDP.GSeriesDoorNumber,'
      '    CDP.DrawerStyle,'
      '    CDP.MinimumDoorSizeWH,'
      '    CDP.MinimumSolidDrawerFrontSizeWH,'
      '    CDP.MinimumDB1RoutedDrawerFrontSizeWH,'
      '    CDP.MinimumDB3RoutedDrawerFrontSizeWH,'
      '    CDP.Minimum5PieceDrawerFrontSizeWH,'
      '    CDP.Profile,'
      '    C.Description  AS Construction,'
      '    P.Description  AS Panel,'
      '    PD.Description AS PanelDetail,'
      '    SS.Description AS StyleSize,'
      '    RS.Description AS RailSize,'
      '    AM.Description AS AppliedMolding,'
      '    IE.Description AS InsideEdge,'
      '    OE1.Description AS OutsideEdge,'
      '    OE2.Description AS StandardOverlayOutsideEdge,'
      '    OE3.Description AS FullOverlayFramelessOutsideEdge,'
      '    OE4.Description AS InsetOutsideEdge,'
      '    OE5.Description AS BeadedInsetOutsideEdge,'
      '    PP.*'
      'FROM CalDoorProfiles CDP'
      
        '    LEFT JOIN CalDoorConstructions C ON C.ID = CDP.ConstructionI' +
        'D'
      '    LEFT JOIN CalDoorPanels P ON P.ID = CDP.PanelID'
      
        '    LEFT JOIN CalDoorPanelDetails PD ON PD.ID = CDP.PanelDetailI' +
        'D'
      '    LEFT JOIN CalDoorStyleSizes SS ON SS.ID = CDP.StyleSizeID'
      '    LEFT JOIN CalDoorRailSizes RS ON RS.ID = CDP.RailSizeID'
      
        '    LEFT JOIN CalDoorAppliedMoldings AM ON AM.ID = CDP.AppliedMo' +
        'ldingID'
      '    LEFT JOIN CalDoorInsideEdges IE ON IE.ID = CDP.InsideEdgeID'
      
        '    LEFT JOIN CalDoorOutsideEdges OE1 ON OE1.ID = CDP.OutsideEdg' +
        'eID'
      
        '    LEFT JOIN CalDoorOutsideEdges OE2 ON OE2.ID = CDP.StandardOv' +
        'erlayOutsideEdgeID'
      
        '    LEFT JOIN CalDoorOutsideEdges OE3 ON OE3.ID = CDP.FullOverla' +
        'yFramelessOutsideEdgeID'
      
        '    LEFT JOIN CalDoorOutsideEdges OE4 ON OE4.ID = CDP.InsetOutsi' +
        'deEdgeID'
      
        '    LEFT JOIN CalDoorOutsideEdges OE5 ON OE5.ID = CDP.BeadedInse' +
        'tOutsideEdgeID'
      '    LEFT JOIN PricePivot PP ON PP.ProfileID = CDP.ID'
      'ORDER BY CDP.ID;'
      #39';'
      ''
      'EXEC sp_executesql @sql;')
    Left = 72
    Top = 232
  end
  object MainMenu1: TMainMenu
    Left = 96
    Top = 160
    object Modules1: TMenuItem
      Caption = 'Modules'
      object CaldoorConstruction1: TMenuItem
        Caption = 'Caldoor Construction'
        OnClick = CaldoorConstruction1Click
      end
      object CaldoorRailSizes1: TMenuItem
        Caption = 'Caldoor Rail Sizes'
        OnClick = CaldoorRailSizes1Click
      end
      object CaldoorAppliedMoldings1: TMenuItem
        Caption = 'Caldoor Applied Moldings'
        OnClick = CaldoorAppliedMoldings1Click
      end
      object CaldoorOutsideEdges1: TMenuItem
        Caption = 'Caldoor Outside Edges'
        OnClick = CaldoorOutsideEdges1Click
      end
      object CaldoorWoodTypes1: TMenuItem
        Caption = 'Caldoor  Wood Types'
        OnClick = CaldoorWoodTypes1Click
      end
      object CaldoorPanels1: TMenuItem
        Caption = 'Caldoor Panels'
        OnClick = CaldoorPanels1Click
      end
      object CaldoorPanelDetails1: TMenuItem
        Caption = 'Caldoor Panel Details'
        OnClick = CaldoorPanelDetails1Click
      end
      object CaldoorInsideEdges1: TMenuItem
        Caption = 'Caldoor Inside Edges'
        OnClick = CaldoorInsideEdges1Click
      end
      object CaldoorStyleSizes1: TMenuItem
        Caption = 'Caldoor Style Sizes'
        OnClick = CaldoorStyleSizes1Click
      end
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdDoorProfiles
    PopupMenus = <>
    Left = 480
    Top = 289
  end
end
