inherited frmCompetitors: TfrmCompetitors
  Left = 2104
  Top = 53
  Caption = 'Competitors'
  ClientHeight = 808
  ClientWidth = 1119
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1137
  ExplicitHeight = 849
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 789
    Width = 1119
    ExplicitTop = 789
    ExplicitWidth = 1119
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 1119
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 336
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmCompetitors.ButtonImageList
      TabOrder = 0
      object btnRefresh: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        GridLink = grdCompetitors
      end
      object btnReset: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Filters'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdCompetitors
      end
      object ToolButton1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 86
        Top = 0
        Hint = 'Print'
        Caption = 'btnPrint'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
      end
      object btnPreview: TPCTPrintPreview
        Left = 125
        Top = 0
        Hint = 'Print Preview'
        Caption = 'btnPreview'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
      end
      object btnPageSetup: TPCTPageSetup
        Left = 164
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton2: TToolButton
        Left = 203
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnCollapse: TPCTCollapseAll
        Left = 211
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdCompetitors
      end
      object btnExpand: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdCompetitors
      end
      object ToolButton3: TToolButton
        Left = 289
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 7
        Style = tbsSeparator
      end
    end
    object Button1: TButton
      Left = 736
      Top = 9
      Width = 129
      Height = 25
      Caption = 'Find Competitor'
      TabOrder = 1
      OnClick = Button1Click
    end
  end
  object grdCompetitors: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 1119
    Height = 748
    Align = alClient
    TabOrder = 2
    object tvCompetitors: TcxGridDBTableView
      PopupMenu = pmLostJobs
      OnDblClick = tvCompetitorsDblClick
      OnMouseDown = tvCompetitorsMouseDown
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvCompetitorsEditing
      DataController.DataSource = dsCompetitors
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvCompetitorsCompanyName
        end
        item
          Format = '$,0;-$,0'
          Kind = skSum
          Position = spFooter
          Column = tvCompetitorsLostBidAmount3Yrs
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvCompetitorsLostBidQty3Yrs
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvCompetitorsCompanyName
        end
        item
          Format = '$,0;-$,0'
          Kind = skSum
          Column = tvCompetitorsLostBidAmount3Yrs
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvCompetitorsLostBidQty3Yrs
        end>
      DataController.Summary.SummaryGroups = <>
      DataController.OnCompare = tvCompetitorsDataControllerCompare
      DateTimeHandling.IgnoreTimeForFiltering = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmCompetitors.styOddRow
      OnCustomDrawColumnHeader = tvCompetitorsCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvCompetitorsCustomDrawGroupCell
      object tvCompetitorsID: TcxGridDBColumn
        Caption = 'Competitor ID'
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 46
      end
      object tvCompetitorsLoggedDate: TcxGridDBColumn
        Caption = 'Logged Date'
        DataBinding.FieldName = 'LoggedDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        Width = 65
      end
      object tvCompetitorsLoggedBy: TcxGridDBColumn
        Caption = 'Logged By'
        DataBinding.FieldName = 'LoggedBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvCompetitorsProductLine: TcxGridDBColumn
        Caption = 'Competitor Type'
        DataBinding.FieldName = 'ProductLine'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Styles.OnGetContentStyle = tvCompetitorsProductLineStylesGetContentStyle
        Width = 150
      end
      object tvCompetitorsLostBidQty3Yrs: TcxGridDBColumn
        Caption = 'Past 3 Yrs Lost Bid Qty'
        DataBinding.FieldName = 'LostBidQty3Yrs'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 84
      end
      object tvCompetitorsCompanyName: TcxGridDBColumn
        Caption = 'Company Name'
        DataBinding.FieldName = 'CompanyName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 200
      end
      object tvCompetitorsCity: TcxGridDBColumn
        Caption = 'Location'
        DataBinding.FieldName = 'City'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvCompetitorsLostBidAmount3Yrs: TcxGridDBColumn
        Caption = 'Past 3 Yrs Lost Bid Amount'
        DataBinding.FieldName = 'LostBidAmount3Yrs'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;-$,0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvCompetitorsWebSiteURL: TcxGridDBColumn
        Caption = 'WebSite Link'
        DataBinding.FieldName = 'WebSiteURL'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        HeaderAlignmentHorz = taCenter
        Width = 306
      end
      object tvCompetitorsClosedDate: TcxGridDBColumn
        Caption = 'Closed Date'
        DataBinding.FieldName = 'ClosedDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvCompetitorsClosedBy: TcxGridDBColumn
        Caption = 'Closed By'
        DataBinding.FieldName = 'ClosedBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvCompetitorsClosedComments: TcxGridDBColumn
        Caption = 'Closed Comments'
        DataBinding.FieldName = 'ClosedComments'
        DataBinding.IsNullValueType = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
    end
    object lvCompetitors: TcxGridLevel
      GridView = tvCompetitors
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 392
    Top = 8
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 426
    Top = 8
  end
  inherited tmrCheckUpdate: TTimer
    Left = 358
    Top = 8
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 460
    Top = 8
  end
  object qryCompetitors: TADODataSet
    Connection = dmCompetitors.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT C.ID'#13#10#9',CASE '#13#10#9#9'WHEN C.ProductLine = '#39'Cabinets'#39' THEN '#39'1 ' +
      '- Cabinets'#39#13#10#9#9'WHEN C.ProductLine = '#39'Appliance'#39' THEN '#39'2 - Applia' +
      'nce'#39#13#10#9#9'WHEN C.ProductLine = '#39'Solid Surface'#39' THEN '#39'3 - Solid Sur' +
      'face'#39#13#10#9#9'WHEN C.ProductLine = '#39'Flooring'#39' THEN '#39'4 - Flooring'#39#13#10#9#9 +
      'WHEN C.ProductLine = '#39'Design Service'#39' THEN '#39'5 - Design Service'#39#13 +
      #10#9#9'WHEN C.ProductLine = '#39'Window Covering'#39' THEN '#39'6 - Window Cover' +
      'ing'#39#13#10#9#9'ELSE '#39'No Competitor Type'#39#13#10#9'END AS ProductLine'#13#10#9',C.Comp' +
      'anyName'#13#10#9',CIT.City'#13#10#9',C.WebSiteURL'#13#10#9',CASE '#13#10#9#9'WHEN C.ProductLi' +
      'ne = '#39'Cabinets'#39' THEN CTL.LostBidQty3Yrs'#13#10#9#9'WHEN C.ProductLine = ' +
      #39'Appliance'#39' THEN AJ.LostBidQty3Yrs'#13#10#9#9'WHEN C.ProductLine = '#39'Soli' +
      'd Surface'#39' THEN CJ.LostBidQty3Yrs'#13#10#9#9'WHEN C.ProductLine = '#39'Floor' +
      'ing'#39' THEN FJ.LostBidQty3Yrs'#13#10#9#9'WHEN C.ProductLine = '#39'Design Serv' +
      'ice'#39' THEN DJ.LostBidQty3Yrs'#13#10#9#9'WHEN C.ProductLine = '#39'Window Cove' +
      'ring'#39' THEN WJ.LostBidQty3Yrs'#13#10#9'END AS LostBidQty3Yrs'#13#10#9',CASE '#13#10#9 +
      #9'WHEN C.ProductLine = '#39'Cabinets'#39' THEN CTL.LostBidAmount3Yrs'#13#10#9#9'W' +
      'HEN C.ProductLine = '#39'Appliance'#39' THEN AJ.LostBidAmount3Yrs'#13#10#9#9'WHE' +
      'N C.ProductLine = '#39'Solid Surface'#39' THEN CJ.LostBidAmount3Yrs'#13#10#9#9'W' +
      'HEN C.ProductLine = '#39'Flooring'#39' THEN FJ.LostBidAmount3Yrs'#13#10#9#9'WHEN' +
      ' C.ProductLine = '#39'Design Service'#39' THEN DJ.LostBidAmount3Yrs'#13#10#9#9'W' +
      'HEN C.ProductLine = '#39'Window Covering'#39' THEN WJ.LostBidAmount3Yrs'#13 +
      #10#9'END AS LostBidAmount3Yrs'#13#10#9',C.LoggedDate'#13#10#9',C.LoggedBy'#13#10#9',C.Cl' +
      'osedDate'#13#10#9',C.ClosedBy'#13#10#9',C.ClosedComments'#13#10'FROM Competitors.dbo' +
      '.Competitors C'#13#10#9'LEFT OUTER JOIN Cities CIT ON CIT.ID = C.City'#13#10 +
      #9'LEFT OUTER JOIN '#13#10#9#9'(SELECT CompetitorID, COUNT(*) AS LostBidQt' +
      'y3Yrs , SUM(bidamount) AS LostBidAmount3Yrs'#13#10#9#9' FROM customteaml' +
      'og '#13#10#9#9' WHERE bidresultdate BETWEEN DATEADD(mm,-36,GETDATE()) AN' +
      'D GETDATE() GROUP BY CompetitorID) CTL ON CTL.CompetitorID = C.I' +
      'D'#13#10#13#10#9'LEFT OUTER JOIN '#13#10#9#9'(SELECT CompetitorID, COUNT(*) AS Lost' +
      'BidQty3Yrs , SUM(BidSent_Amount) AS LostBidAmount3Yrs'#13#10#9#9' FROM A' +
      'ppliance_Jobs '#13#10#9#9' WHERE LostBid_Date BETWEEN DATEADD(mm,-36,GET' +
      'DATE()) AND GETDATE() GROUP BY CompetitorID) AJ ON AJ.Competitor' +
      'ID = C.ID'#13#10#13#10#9'LEFT OUTER JOIN '#13#10#9#9'(SELECT CompetitorID, COUNT(*)' +
      ' AS LostBidQty3Yrs , SUM(BidSent_Amount) AS LostBidAmount3Yrs'#13#10#9 +
      #9' FROM CounterTop_Jobs '#13#10#9#9' WHERE LostBid_Date BETWEEN DATEADD(m' +
      'm,-36,GETDATE()) AND GETDATE() GROUP BY CompetitorID) CJ ON CJ.C' +
      'ompetitorID = C.ID'#13#10#13#10#9'LEFT OUTER JOIN '#13#10#9#9'(SELECT CompetitorID,' +
      ' COUNT(*) AS LostBidQty3Yrs , SUM(BidSent_Amount) AS LostBidAmou' +
      'nt3Yrs'#13#10#9#9' FROM Floor_Jobs '#13#10#9#9' WHERE LostBid_Date BETWEEN DATEA' +
      'DD(mm,-36,GETDATE()) AND GETDATE() GROUP BY CompetitorID) FJ ON ' +
      'FJ.CompetitorID = C.ID'#13#10#13#10#9'LEFT OUTER JOIN '#13#10#9#9'(SELECT Competito' +
      'rID, COUNT(*) AS LostBidQty3Yrs , SUM(BidSent_Amount) AS LostBid' +
      'Amount3Yrs'#13#10#9#9' FROM Design_Jobs '#13#10#9#9' WHERE LostBid_Date BETWEEN ' +
      'DATEADD(mm,-36,GETDATE()) AND GETDATE() GROUP BY CompetitorID) D' +
      'J ON DJ.CompetitorID = C.ID'#13#10#13#10#9'LEFT OUTER JOIN '#13#10#9#9'(SELECT Comp' +
      'etitorID, COUNT(*) AS LostBidQty3Yrs , SUM(BidSent_Amount) AS Lo' +
      'stBidAmount3Yrs'#13#10#9#9' FROM Window_Jobs '#13#10#9#9' WHERE LostBid_Date BET' +
      'WEEN DATEADD(mm,-36,GETDATE()) AND GETDATE() GROUP BY Competitor' +
      'ID) WJ ON WJ.CompetitorID = C.ID'
    Parameters = <>
    Left = 384
    Top = 144
  end
  object dsCompetitors: TDataSource
    DataSet = qryCompetitors
    Left = 384
    Top = 200
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 494
    Top = 8
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdCompetitors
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
        'Competitors')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 44910.656677604170000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 528
    Top = 8
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdCompetitors
    PopupMenus = <>
    Left = 264
    Top = 408
  end
  object imgSortGlyphs: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 12058744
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
  object pmPeriod: TPopupMenu
    Images = imgSortGlyphs
    Left = 122
    Top = 230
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
  end
  object pmLostJobs: TPopupMenu
    Left = 120
    Top = 280
    object LostJobsReport1: TMenuItem
      Caption = 'Lost Jobs History'
      OnClick = LostJobsReport1Click
    end
  end
end
