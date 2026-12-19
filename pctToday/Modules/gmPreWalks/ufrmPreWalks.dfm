inherited frmPreWalks: TfrmPreWalks
  Left = 2104
  Top = 53
  Caption = 'Pre-Walk'
  ClientHeight = 746
  ClientWidth = 1361
  Position = poOwnerFormCenter
  ExplicitLeft = -261
  ExplicitWidth = 1379
  ExplicitHeight = 787
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 727
    Width = 1361
    ExplicitTop = 727
    ExplicitWidth = 1361
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 1361
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 297
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmPreWalks.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object Separator1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnRefreshGrid: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 23
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPreWalks
      end
      object btnResetGrid: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 24
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPreWalks
      end
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 94
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
      end
      object btnPreview: TPCTPrintPreview
        Left = 133
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 25
        ParentShowHint = False
        ShowHint = True
      end
      object btnPageSetup: TPCTPageSetup
        Left = 172
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
        ImageIndex = 26
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton2: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object btnCollapse: TPCTCollapseAll
        Left = 219
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse'
        ImageIndex = 19
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPreWalks
      end
      object btnExpand: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand'
        ImageIndex = 18
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPreWalks
      end
    end
    object btnGetPreWalks: TButton
      Left = 336
      Top = 8
      Width = 105
      Height = 25
      Caption = 'Get Pre-Walks'
      TabOrder = 1
      OnClick = btnGetPreWalksClick
    end
  end
  object grdPreWalks: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 1361
    Height = 686
    Align = alClient
    TabOrder = 2
    object tvPreWalks: TcxGridDBTableView
      OnDblClick = tvPreWalksDblClick
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvPreWalksEditing
      DataController.DataSource = dsPreWalks
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvPreWalksJobNum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvPreWalksJobNum
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmPreWalks.styOddRow
      object tvPreWalksID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soDescending
        Width = 33
      end
      object tvPreWalksProcessed: TcxGridDBColumn
        DataBinding.FieldName = 'Processed'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPreWalksJobNum: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvPreWalksDateofPreWalk: TcxGridDBColumn
        Caption = 'Date of Pre Walk'
        DataBinding.FieldName = 'DateofPreWalk'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        HeaderAlignmentHorz = taCenter
        Width = 74
      end
      object tvPreWalksPreWalkBy: TcxGridDBColumn
        Caption = 'Pre Walk By'
        DataBinding.FieldName = 'PreWalkBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 74
      end
      object tvPreWalksIsThisaLivedinHouse: TcxGridDBColumn
        Caption = 'Is This a Lived in House'
        DataBinding.FieldName = 'IsThisaLivedinHouse'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvPreWalksSalePerson: TcxGridDBColumn
        Caption = 'Sale Person'
        DataBinding.FieldName = 'SalePerson'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 97
      end
      object tvPreWalksEmergencyCalls: TcxGridDBColumn
        Caption = 'Emergency Calls'
        DataBinding.FieldName = 'EmergencyCalls'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvPreWalksBreakers: TcxGridDBColumn
        DataBinding.FieldName = 'Breakers'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvPreWalksAreaClear: TcxGridDBColumn
        Caption = 'Area Clear'
        DataBinding.FieldName = 'AreaClear'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvPreWalksSafetyCones: TcxGridDBColumn
        Caption = 'Safety Cones'
        DataBinding.FieldName = 'SafetyCones'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvPreWalksHandRails: TcxGridDBColumn
        Caption = 'Hand Rails'
        DataBinding.FieldName = 'HandRails'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvPreWalksRestRooms: TcxGridDBColumn
        Caption = 'Rest Rooms'
        DataBinding.FieldName = 'RestRooms'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvPreWalksTruckAccess: TcxGridDBColumn
        Caption = 'Truck Access'
        DataBinding.FieldName = 'TruckAccess'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 175
      end
      object tvPreWalksBuildingEntrance: TcxGridDBColumn
        Caption = 'Building Entrance'
        DataBinding.FieldName = 'BuildingEntrance'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 111
      end
      object tvPreWalksFloorProtection: TcxGridDBColumn
        Caption = 'Floor Protection'
        DataBinding.FieldName = 'FloorProtection'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvPreWalksTypeFloorProtection: TcxGridDBColumn
        Caption = 'Type Floor Protection'
        DataBinding.FieldName = 'TypeFloorProtection'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 160
      end
      object tvPreWalksPlaceCabinets: TcxGridDBColumn
        Caption = 'Place Cabinets'
        DataBinding.FieldName = 'PlaceCabinets'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 219
      end
      object tvPreWalksInstallToeSkin: TcxGridDBColumn
        Caption = 'Install Toe Skin'
        DataBinding.FieldName = 'InstallToeSkin'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvPreWalksCutDownCabinets: TcxGridDBColumn
        Caption = 'Cut Down Cabinets'
        DataBinding.FieldName = 'CutDownCabinets'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvPreWalksInstallDays: TcxGridDBColumn
        Caption = 'Install Days'
        DataBinding.FieldName = 'InstallDays'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvPreWalksInstallerCount: TcxGridDBColumn
        Caption = 'Installer Count'
        DataBinding.FieldName = 'InstallerCount'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvPreWalksPlaceGarbage: TcxGridDBColumn
        Caption = 'Place Garbage'
        DataBinding.FieldName = 'PlaceGarbage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 166
      end
      object tvPreWalksChargeGarbage: TcxGridDBColumn
        Caption = 'PCT Charge Garbage'
        DataBinding.FieldName = 'ChargeGarbage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvPreWalksStartTime: TcxGridDBColumn
        Caption = 'Start Time'
        DataBinding.FieldName = 'StartTime'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
    end
    object lvPreWalks: TcxGridLevel
      GridView = tvPreWalks
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 62
    Top = 272
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 62
    Top = 326
  end
  inherited tmrCheckUpdate: TTimer
    Left = 62
    Top = 236
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 60
    Top = 384
  end
  object qryPreWalks: TADODataSet
    Connection = dmPreWalks.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM PreWalks'
    Parameters = <>
    Left = 160
    Top = 352
  end
  object dsPreWalks: TDataSource
    DataSet = qryPreWalks
    Left = 160
    Top = 408
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 432
    Top = 304
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 376
    Top = 136
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdPreWalks
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Walk Thrus')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 44553.437654560180000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
end
