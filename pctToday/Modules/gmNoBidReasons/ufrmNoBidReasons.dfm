inherited frmNoBidReasons: TfrmNoBidReasons
  Left = 2104
  Top = 53
  Caption = 'No Bid Reasons'
  ClientHeight = 686
  ClientWidth = 509
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 527
  ExplicitHeight = 727
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 667
    Width = 509
    ExplicitTop = 667
    ExplicitWidth = 509
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 509
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 352
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmNoBidReasons.imgList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnRefreshGrid: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        GridLink = grdNoBidReasons
      end
      object btnGridReset: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'btnGridReset'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdNoBidReasons
      end
      object ToolButton2: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 94
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPreview: TPCTPrintPreview
        Left = 133
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPrintSetup: TPCTPageSetup
        Left = 172
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 219
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdNoBidReasons
      end
      object btnExpandAll: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        GridLink = grdNoBidReasons
      end
      object ToolButton4: TToolButton
        Left = 297
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 9
        Style = tbsSeparator
      end
      object btnAddNew: TToolButton
        Left = 305
        Top = 0
        Caption = 'btnAddNew'
        ImageIndex = 1
        OnClick = btnAddNewClick
      end
      object ToolButton5: TToolButton
        Left = 344
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 2
        Style = tbsSeparator
      end
    end
  end
  object grdNoBidReasons: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 509
    Height = 626
    Align = alClient
    TabOrder = 2
    object tvNoBidReasons: TcxGridDBTableView
      OnDblClick = tvNoBidReasonsDblClick
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvNoBidReasonsEditing
      DataController.DataSource = dsNoBidReasons
      DataController.KeyFieldNames = 'UniqueKey'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvNoBidReasonsProductLine
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvNoBidReasonsUsedCount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvNoBidReasonsProductLine
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvNoBidReasonsUsedCount
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmNoBidReasons.styOddRow
      OnCustomDrawColumnHeader = tvNoBidReasonsCustomDrawColumnHeader
      object tvNoBidReasonsProductLine: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLine'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 120
      end
      object tvNoBidReasonsID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvNoBidReasonsNoBidReason: TcxGridDBColumn
        Caption = 'No Bid Reason'
        DataBinding.FieldName = 'NoBidReason'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 200
      end
      object tvNoBidReasonsActive: TcxGridDBColumn
        DataBinding.FieldName = 'Active'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            ImageIndex = 0
          end
          item
            Description = 'Yes'
            Value = True
          end
          item
            Description = 'No'
            Value = False
          end>
        HeaderAlignmentHorz = taCenter
        Width = 62
      end
      object tvNoBidReasonsUniqueKey: TcxGridDBColumn
        Caption = 'Unique Key'
        DataBinding.FieldName = 'UniqueKey'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvNoBidReasonsUsedCount: TcxGridDBColumn
        Caption = 'Used Count'
        DataBinding.FieldName = 'UsedCount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 84
      end
    end
    object lvNoBidReasons: TcxGridLevel
      GridView = tvNoBidReasons
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 62
    Top = 88
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 62
    Top = 142
  end
  inherited tmrCheckUpdate: TTimer
    Left = 62
    Top = 52
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 60
    Top = 192
  end
  object qryNoBidReasons: TADODataSet
    Connection = dmNoBidReasons.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9#39'1 - Appliance'#39' AS ProductLine'#13#10#9',App.ID'#13#10#9',App.NoAppl' +
      'ianceBidReason AS NoBidReason'#13#10#9',App.Active'#13#10#9','#39'App'#39'+CAST(App.ID' +
      ' AS VARCHAR(10)) AS UniqueKey'#13#10#9',(SELECT COUNT(NoApplianceBidRea' +
      'sonID) AS UsedCount FROM ProductLineBids JD WHERE JD.NoAppliance' +
      'BidReasonID = App.ID) AS UsedCount'#13#10'FROM NoApplianceBidReasons A' +
      'pp'#13#10'UNION ALL'#13#10'SELECT '#13#10#9#39'2 - Solid Surface'#39' AS ProductLine'#13#10#9',S' +
      'S.ID'#13#10#9',SS.NoCounterTopBidReason'#13#10#9',SS.Active'#13#10#9','#39'SS'#39'+CAST(SS.ID' +
      ' AS VARCHAR(10)) AS UniqueKey'#13#10#9',(SELECT COUNT(NoCounterTopBidRe' +
      'asonID) AS UsedCount FROM ProductLineBids JD WHERE JD.NoCounterT' +
      'opBidReasonID = SS.ID) AS UsedCount'#13#10'FROM NoCounterTopBidReasons' +
      ' SS'#13#10'UNION ALL'#13#10'SELECT '#13#10#9#39'3 - Flooring'#39#13#10#9',FL.ID'#13#10#9',FL.NoFloorB' +
      'idReason'#13#10#9',FL.Active'#13#10#9','#39'FL'#39'+CAST(FL.ID AS VARCHAR(10)) AS Uniq' +
      'ueKey'#13#10#9',(SELECT COUNT(NoFloorBidReasonID) AS UsedCount FROM Pro' +
      'ductLineBids JD WHERE JD.NoFloorBidReasonID = FL.ID) AS UsedCoun' +
      't'#13#10'FROM NoFloorBidReasons FL'#13#10'UNION ALL'#13#10'SELECT '#13#10#9#39'4 - Tile'#39#13#10#9 +
      ',TL.ID'#13#10#9',TL.NoTileBidReason'#13#10#9',TL.Active'#13#10#9','#39'TL'#39'+CAST(TL.ID AS ' +
      'VARCHAR(10)) AS UniqueKey'#13#10#9',(SELECT COUNT(NoTileBidReasonID) AS' +
      ' UsedCount FROM ProductLineBids JD WHERE JD.NoTileBidReasonID = ' +
      'TL.ID) AS UsedCount'#13#10'FROM NoTileBidReasons TL'#13#10#13#10'UNION ALL'#13#10'SELE' +
      'CT '#13#10#9#39'5 - Wood'#39#13#10#9',WD.ID'#13#10#9',WD.NoWoodBidReason'#13#10#9',WD.Active'#13#10#9',' +
      #39'WD'#39'+CAST(WD.ID AS VARCHAR(10)) AS UniqueKey'#13#10#9',(SELECT COUNT(No' +
      'WoodBidReasonID) AS UsedCount FROM ProductLineBids JD WHERE JD.N' +
      'oWoodBidReasonID = WD.ID) AS UsedCount'#13#10'FROM NoWoodBidReasons WD' +
      #13#10'UNION ALL'#13#10'SELECT '#13#10#9#39'6 - Carpet'#39#13#10#9',CP.ID'#13#10#9',CP.NoCarpetBidRe' +
      'ason'#13#10#9',CP.Active'#13#10#9','#39'CP'#39'+CAST(CP.ID AS VARCHAR(10)) AS UniqueKe' +
      'y'#13#10#9',(SELECT COUNT(NoCarpetBidReasonID) AS UsedCount FROM Produc' +
      'tLineBids JD WHERE JD.NoCarpetBidReasonID = CP.ID) AS UsedCount'#13 +
      #10'FROM NoCarpetBidReasons CP'#13#10'UNION ALL'#13#10'SELECT '#13#10#9#39'7 - Design Se' +
      'rvice'#39#13#10#9',DS.ID'#13#10#9',DS.NoDesignBidReason'#13#10#9',DS.Active'#13#10#9','#39'DS'#39'+CAS' +
      'T(DS.ID AS VARCHAR(10)) AS UniqueKey'#13#10#9',(SELECT COUNT(NoDesignBi' +
      'dReasonID) AS UsedCount FROM ProductLineBids JD WHERE JD.NoDesig' +
      'nBidReasonID = DS.ID) AS UsedCount'#13#10'FROM NoDesignBidReasons DS'#13#10 +
      'UNION ALL'#13#10'SELECT '#13#10#9#39'8 - Window Covering'#39#13#10#9',WC.ID'#13#10#9',WC.NoWind' +
      'owBidReason'#13#10#9',WC.Active'#13#10#9','#39'WC'#39'+CAST(WC.ID AS VARCHAR(10)) AS U' +
      'niqueKey'#13#10#9',(SELECT COUNT(NoWindowBidReasonID) AS UsedCount FROM' +
      ' ProductLineBids JD WHERE JD.NoWindowBidReasonID = WC.ID) AS Use' +
      'dCount'#13#10'FROM NoWindowBidReasons WC'#13#10#13#10
    Parameters = <>
    Left = 416
    Top = 152
  end
  object dsNoBidReasons: TDataSource
    DataSet = qryNoBidReasons
    Left = 416
    Top = 200
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 168
    Top = 160
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdNoBidReasons
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'No Bid Reasons')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45562.352585891200000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 264
    Top = 112
  end
end
