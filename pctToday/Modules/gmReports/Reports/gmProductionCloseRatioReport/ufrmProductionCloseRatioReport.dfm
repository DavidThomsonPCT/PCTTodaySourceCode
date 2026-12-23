inherited frmProductionCloseRatioReport: TfrmProductionCloseRatioReport
  Left = 2104
  Top = 53
  Caption = 'Production Close Ratio Report'
  ClientHeight = 727
  ClientWidth = 1062
  Position = poOwnerFormCenter
  WindowState = wsMaximized
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 708
    Width = 1062
  end
  object grdReport: TcxGrid [1]
    Left = 0
    Top = 65
    Width = 1062
    Height = 643
    Align = alClient
    TabOrder = 1
    object tvReport: TcxGridDBTableView
      OnDblClick = tvReportDblClick
      OnMouseDown = tvReportMouseDown
      OnEditing = tvReportEditing
      DataController.DataSource = dsReport
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvReportSoldCount
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvReportRecordCount
        end
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvReportJobNum
        end
        item
          Format = 'Close Ratio:  ,0%'
          Kind = skCount
          Position = spFooter
          Column = tvReportBidStatus
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportBidAmount
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvReportBidLF
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Position = spFooter
          Column = tvReportBidPricePerBidLF
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skSum
          Column = tvReportSoldCount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvReportRecordCount
        end
        item
          Format = ',0'
          Kind = skCount
          Column = tvReportJobNum
        end
        item
          Format = 'Close Ratio:  ,0%'
          Kind = skCount
          Column = tvReportBidStatus
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReportBidAmount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvReportBidLF
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Column = tvReportBidPricePerBidLF
        end>
      DataController.Summary.OnAfterSummary = tvReportDataControllerSummaryAfterSummary
      DataController.OnCompare = tvReportDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProductionCloseRatioReport.styOddRow
      OnCustomDrawColumnHeader = tvReportCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvReportCustomDrawGroupCell
      object tvReportJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReportJobNum: TcxGridDBColumn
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
      object tvReportBuilder: TcxGridDBColumn
        DataBinding.FieldName = 'Builder'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvReportProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 150
      end
      object tvReportPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvReportJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvReportPCProjectTypeID: TcxGridDBColumn
        Caption = 'PC Project Type ID'
        DataBinding.FieldName = 'PCProjectTypeID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReportJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvReportRegion: TcxGridDBColumn
        DataBinding.FieldName = 'Region'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportNumber_Of_Units: TcxGridDBColumn
        Caption = '# of Units'
        DataBinding.FieldName = 'Number_Of_Units'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportProjectType: TcxGridDBColumn
        Caption = 'Project Type'
        DataBinding.FieldName = 'ProjectType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvReportNumOfPlans: TcxGridDBColumn
        Caption = '# of Plans'
        DataBinding.FieldName = 'NumOfPlans'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportNumOfModels: TcxGridDBColumn
        Caption = '# of Models'
        DataBinding.FieldName = 'NumOfModels'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportNumOfBMRs: TcxGridDBColumn
        Caption = '# of BMRs'
        DataBinding.FieldName = 'NumOfBMRs'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportBuildersMarkUp: TcxGridDBColumn
        Caption = 'Builders Mark-Up'
        DataBinding.FieldName = 'BuildersMarkUp'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportOCIPRequired: TcxGridDBColumn
        Caption = 'OCIP Required'
        DataBinding.FieldName = 'OCIPRequired'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportHomeSqFtRangeFrom: TcxGridDBColumn
        Caption = 'Home SqFt Range From '
        DataBinding.FieldName = 'HomeSqFtRangeFrom'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReportHomeSqFtRangeTo: TcxGridDBColumn
        Caption = 'Home SqFt Range To'
        DataBinding.FieldName = 'HomeSqFtRangeTo'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReportSalesPriceRangeFrom: TcxGridDBColumn
        Caption = 'Sales Price Range From'
        DataBinding.FieldName = 'SalesPriceRangeFrom'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReportSalesPriceRangeTo: TcxGridDBColumn
        Caption = 'Sales Price Range To'
        DataBinding.FieldName = 'SalesPriceRangeTo'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReportAveragePricePerSQft: TcxGridDBColumn
        Caption = 'Average Price / Sqft'
        DataBinding.FieldName = 'AverageHomeSqFtPrice'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 72
      end
      object tvReportColumn2: TcxGridDBColumn
        Caption = 'Bid Date'
        DataBinding.FieldName = 'biddate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReportBidRevision: TcxGridDBColumn
        Caption = 'Bid Rev'
        DataBinding.FieldName = 'BidRevision'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportBidRevDate: TcxGridDBColumn
        Caption = 'Bid Rev Date'
        DataBinding.FieldName = 'BidRevDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReportExteriorMaterial: TcxGridDBColumn
        Caption = 'Exterior Material'
        DataBinding.FieldName = 'ExteriorMaterial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportExteriorFinish: TcxGridDBColumn
        Caption = 'Exterior Finish'
        DataBinding.FieldName = 'ExteriorFinish'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportHingesSlides: TcxGridDBColumn
        Caption = 'Hinges & Slides'
        DataBinding.FieldName = 'HingesSlides'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportDoorStyle: TcxGridDBColumn
        Caption = 'Door Style'
        DataBinding.FieldName = 'DoorStyle'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportHardware: TcxGridDBColumn
        DataBinding.FieldName = 'Hardware'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportCrownMolding: TcxGridDBColumn
        Caption = 'Crown Molding'
        DataBinding.FieldName = 'CrownMolding'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportDrawerBoxes: TcxGridDBColumn
        Caption = 'Drawer Boxes'
        DataBinding.FieldName = 'DrawerBoxes'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportKitchenCeilingHeight: TcxGridDBColumn
        Caption = 'Kitchen Ceiling Height'
        DataBinding.FieldName = 'KitchenCeilingHeight'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportUppers: TcxGridDBColumn
        DataBinding.FieldName = 'Uppers'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportFeaturesComment: TcxGridDBColumn
        Caption = 'Features Comment'
        DataBinding.FieldName = 'FeaturesComment'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportBiddingCompetitors: TcxGridDBColumn
        Caption = 'Bidding Competitors'
        DataBinding.FieldName = 'BiddingCompetitors'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvReportBidLF: TcxGridDBColumn
        Caption = 'Bid LF'
        DataBinding.FieldName = 'BidLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportBidPricePerBidLF: TcxGridDBColumn
        Caption = 'Bid Price / LF'
        DataBinding.ValueType = 'Float'
        DataBinding.Expression = #1'[Bid Amount]/[Bid LF]'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvReportBidAmount: TcxGridDBColumn
        Caption = 'Bid Amount'
        DataBinding.FieldName = 'BidAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 106
      end
      object tvReportSqFtCost: TcxGridDBColumn
        Caption = 'SqFt Cost'
        DataBinding.FieldName = 'SqFtCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReportPlan: TcxGridDBColumn
        DataBinding.FieldName = 'Plan'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportFoundationStartDate: TcxGridDBColumn
        Caption = 'Foundation Start Date'
        DataBinding.FieldName = 'FoundationStartDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 70
      end
      object tvReportBidBy: TcxGridDBColumn
        Caption = 'Bid By'
        DataBinding.FieldName = 'BidBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportStatus: TcxGridDBColumn
        DataBinding.FieldName = 'Status'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportBidStatus: TcxGridDBColumn
        DataBinding.FieldName = 'Decision'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 102
      end
      object tvReportDecisionDate: TcxGridDBColumn
        Caption = 'Decision Date'
        DataBinding.FieldName = 'DecisionDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 70
      end
      object tvReportLostDate: TcxGridDBColumn
        Caption = 'Lost Bid Date'
        DataBinding.FieldName = 'LostDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvReportSoldDate: TcxGridDBColumn
        Caption = 'Sold Date'
        DataBinding.FieldName = 'SoldDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvReportLostReason: TcxGridDBColumn
        Caption = 'Lost Reason'
        DataBinding.FieldName = 'LostReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvReportLostBidDetail: TcxGridDBColumn
        Caption = 'Lost Bid Detail'
        DataBinding.FieldName = 'LostBidDetail'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvReportCompetitor: TcxGridDBColumn
        DataBinding.FieldName = 'Competitor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvReportAwardedPriceLF: TcxGridDBColumn
        Caption = 'Awarded Price/LF'
        DataBinding.FieldName = 'AwardedPriceLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportAwardedAmount: TcxGridDBColumn
        Caption = 'Awarded Amount'
        DataBinding.FieldName = 'AwardedAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvReportLostComments: TcxGridDBColumn
        Caption = 'Lost Comments'
        DataBinding.FieldName = 'LostComments'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvReportSoldCount: TcxGridDBColumn
        Caption = 'Sold Count'
        DataBinding.FieldName = 'SoldCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReportRecordCount: TcxGridDBColumn
        Caption = 'Record Count'
        DataBinding.FieldName = 'RecordCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
    end
    object lvReport: TcxGridLevel
      GridView = tvReport
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 1062
    Height = 41
    Align = alTop
    TabOrder = 2
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 416
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmProductionCloseRatioReport.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdReport
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdReport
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
        GridLink = grdReport
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdReport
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
      object ToolButton4: TToolButton
        Left = 336
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 12
        Style = tbsSeparator
      end
      object btnDateRange: TToolButton
        Left = 344
        Top = 0
        Caption = 'btnDateRange'
        Enabled = False
        ImageIndex = 10
        Visible = False
        OnClick = btnDateRangeClick
      end
    end
    object lblDateRange: TcxLabel
      Left = 441
      Top = 12
      Caption = 'Start Date: 1/1/2007 '
      ParentColor = False
      Style.Color = clBtnFace
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      Properties.Alignment.Vert = taVCenter
      TabOrder = 1
      Visible = False
      AnchorY = 21
    end
  end
  object cxTabControl1: TcxTabControl [3]
    Left = 0
    Top = 41
    Width = 1062
    Height = 24
    Align = alTop
    TabOrder = 3
    Visible = False
    Properties.CustomButtons.Buttons = <>
    Properties.TabIndex = 0
    Properties.Tabs.Strings = (
      'Current Week'
      'Last Week'
      'Date Range - By Week'
      'Date Range - By Month'
      'Date Range - By Quarter'
      'Date Range - By Year')
    OnChange = cxTabControl1Change
    ClientRectBottom = 24
    ClientRectRight = 1062
    ClientRectTop = 24
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 514
    Top = 596
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 551
    Top = 596
  end
  inherited tmrCheckUpdate: TTimer
    Left = 478
    Top = 596
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 587
    Top = 596
  end
  object dsReport: TDataSource
    DataSet = qryReport
    Left = 376
    Top = 304
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 656
    Top = 596
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 624
    Top = 596
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdReport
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
    Left = 560
    Top = 264
  end
  object qryReport: TFDQuery
    Connection = dmProductionCloseRatioReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT CR.*'
      #9',CASE WHEN CR.Decision = '#39'Sold'#39' THEN 1 ELSE 0 END AS SoldCount'
      
        #9',CASE WHEN CR.Decision = '#39'Sold'#39' OR CR.Decision = '#39'Lost'#39' THEN 1 ' +
        'ELSE 0 END AS RecordCount'
      'FROM '
      #9'(SELECT JD.ID AS JobID'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',JD.Job_Name'
      #9#9',JD.Job_Location'
      #9#9',JD.ProjectID'
      #9#9',JD.PCProjectTypeID '
      #9#9',CI.Sub_Region AS Region'
      #9#9',PT.Description AS ProjectType'
      #9#9',C.Name AS Builder'
      #9#9',CTL.Number_Of_Units'
      #9#9',PP.NumOfPlans'
      #9#9',PP.NumOfModels'
      #9#9',PP.NumOfBMRs'
      #9#9',PP.BuildersMarkUp'
      
        #9#9',CASE WHEN ISNULL(P.OCIPRequired,0) = 0 THEN '#39'No'#39' ELSE '#39'Yes'#39' E' +
        'ND AS OCIPRequired'
      #9#9',PP.HomeSqFtRangeFrom'
      #9#9',PP.HomeSqFtRangeTo'
      #9#9',PP.SalesPriceRangeFrom'
      #9#9',PP.SalesPriceRangeTo'
      #9#9',PP.FoundationStartDate'
      
        #9#9',CASE WHEN PP.SalesPriceRangeFrom = 0 OR PP.SalesPriceRangeTo ' +
        '= 0 THEN NULL ELSE '
      
        #9#9' ((PP.HomeSqFtRangeFrom / PP.SalesPriceRangeFrom) + (PP.HomeSq' +
        'FtRangeTo / PP.SalesPriceRangeTo)) / 2 END AS AveragePricePerSQf' +
        't'
      #9#9',PP.AverageHomeSqFtPrice'
      #9#9',HI.CrownMolding'
      #9#9',HI.DrawerBoxes'
      #9#9',HI.FeaturesComment'
      #9#9',HI.ExteriorMaterial'
      #9#9',HI.ExteriorFinish'
      #9#9',HI.DoorStyle'
      #9#9',HI.HingesSlides'
      #9#9',HI.Hardware'
      #9#9',HI.Uppers'
      #9#9',HI.KitchenCeilingHeight'
      #9#9',CTL.bidresult AS LostReason'
      #9#9',CBD.Detail AS LostBidDetail'
      #9#9',CO.CompanyName AS Competitor'
      #9#9',CTL.awardreason AS LostComments'
      
        #9#9',CASE WHEN JD.Approved_Sales IS NOT NULL THEN JD.Approved_Sale' +
        's ELSE'
      #9#9#9'CASE '
      #9#9#9'WHEN CTL.bidresultdate IS NOT NULL THEN NULL '
      #9#9#9'ELSE '
      #9#9'(SELECT MIN(pc2.Approved_Sales)'
      #9#9#9'FROM pcjobdata pc2'
      #9#9#9'WHERE pc2.OWNER = JD.owner '
      #9#9#9'AND pc2.Approved_Sales IS NOT NULL) END END AS SoldDate'
      #9#9',CTL.bidresultdate As LostDate'
      #9#9',((SELECT ISNULL(C.CompanyName,'#39#39')+'#39', '#39' '
      
        #9#9#9#9'   FROM ProjectCompetitors PC INNER JOIN Competitors.dbo.Com' +
        'petitors C ON C.ID = PC.CompetitorID'
      #9#9#9#9'   WHERE PC.ProjectID = JD.ProjectID '
      #9#9#9#9'   GROUP BY ISNULL(C.CompanyName,'#39#39') '
      #9#9#9#9#9' FOR XML PATH('#39#39'))'
      #9#9')  AS BiddingCompetitors'
      
        #9#9',CASE WHEN PBR.RevisionType = '#39'Value Engineering'#39' THEN '#39'VE '#39'+C' +
        'AST(PBR.BidRevision AS VARCHAR(10))'
      #9#9' ELSE '#39'Rev '#39'+CAST(PBR.BidRevision AS VARCHAR(10))'
      #9#9' END AS BidRevision'
      #9#9',PBR.ID'
      #9#9',PBR.BidDate AS BidRevDate'
      #9#9',PBR.BidLF'
      #9#9',PBR.BidAmount'
      #9#9',PPD.Decision'
      #9#9',PPD.DecisionDate'
      #9#9',PBR.[Status]'
      #9#9',P.ProjectName'
      #9#9',CTL.bidsubmitted AS BidDate'
      #9#9',CTL.AwardedAmount'
      #9#9',CTL.AwardedPriceLF'
      #9#9',BR.SqFtCost'
      #9'FROM PCProjectData PPD '
      #9#9'INNER JOIN PCJobData JD ON JD.ID = PPD.JobID'
      #9#9'INNER JOIN customteamlog CTL ON CTL.jobnum = PPD.JobID'
      #9#9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9#9'LEFT OUTER JOIN Production_Process PP ON PP.JobID =PPD.JobID'
      #9#9'LEFT OUTER JOIN ProjectTypes PT ON PT.ID = PP.ProjectTypeID'
      #9#9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      
        #9#9'LEFT OUTER JOIN BidCloseDetail CBD ON CBD.ID = CTL.Close_Detai' +
        'l_ID'
      
        #9#9'LEFT OUTER JOIN Competitors.dbo.Competitors CO ON CO.ID = CTL.' +
        'CompetitorID'
      
        #9#9'LEFT OUTER JOIN ProjectBidBaseHouseInfo HI ON HI.BidRevisionID' +
        ' = PPD.DecisionBidRevisionID'
      
        #9#9'LEFT OUTER JOIN ProjectBidRevisions PBR ON PBR.ID = PPD.Decisi' +
        'onBidRevisionID'
      #9#9'LEFT OUTER JOIN Cities CI ON CI.City = JD.Job_Location'
      #9#9'OUTER APPLY'
      #9#9'('
      #9#9#9'SELECT'
      #9#9#9#9'SUM(P.PlanUsedCount * B.UnitPrice) /'
      #9#9#9#9#9'NULLIF(SUM(P.SQFT * P.PlanUsedCount), 0) AS SqFtCost'
      #9#9#9'FROM ProjectPlanBidRevisions B'
      #9#9#9#9'INNER JOIN ProjectPlans P ON P.ID = B.PlanID'
      #9#9#9'WHERE B.BidRevisionID = PBR.ID'
      #9#9#9#9'AND P.ProjectID = JD.ProjectID'
      #9#9#9#9'AND P.SQFT IS NOT NULL'
      #9#9#9#9'AND'
      #9#9#9#9'(PBR.BidDate IS NULL OR P.StartDate IS NULL'
      #9#9#9#9#9'OR'
      #9#9#9#9#9'(P.StartDate <= PBR.BidDate AND'
      
        #9#9#9#9#9#9'(P.DiscontinuedDate IS NULL OR P.DiscontinuedDate >= PBR.B' +
        'idDate)))'
      #9#9') BR'
      #9'WHERE JD.PCProjectTypeID = 1 AND PPD.DecisionDate IS NOT NULL'
      #9#9') CR'
      ''
      'UNION ALL'
      ''
      'SELECT CR.*'
      #9',CASE WHEN CR.Decision = '#39'Sold'#39' THEN 1 ELSE 0 END AS SoldCount'
      
        #9',CASE WHEN CR.Decision = '#39'Sold'#39' OR CR.Decision = '#39'Lost'#39' THEN 1 ' +
        'ELSE 0 END AS RecordCount'
      'FROM '
      #9'(SELECT JD.ID AS JobID'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',JD.Job_Name'
      #9#9',JD.Job_Location'
      #9#9',JD.ProjectID'
      #9#9',JD.PCProjectTypeID '
      #9#9',CI.Sub_Region AS Region'
      #9#9',PT.Description AS ProjectType'
      #9#9',C.Name AS Builder'
      #9#9',CTL.Number_Of_Units'
      #9#9',PP.NumOfPlans'
      #9#9',PP.NumOfModels'
      #9#9',PP.NumOfBMRs'
      #9#9',PP.BuildersMarkUp'
      
        #9#9',CASE WHEN ISNULL(P.OCIPRequired,0) = 0 THEN '#39'No'#39' ELSE '#39'Yes'#39' E' +
        'ND AS OCIPRequired'
      #9#9',PP.HomeSqFtRangeFrom'
      #9#9',PP.HomeSqFtRangeTo'
      #9#9',PP.SalesPriceRangeFrom'
      #9#9',PP.SalesPriceRangeTo'
      #9#9',PP.FoundationStartDate'
      
        #9#9',CASE WHEN PP.SalesPriceRangeFrom = 0 OR PP.SalesPriceRangeTo ' +
        '= 0 THEN NULL ELSE '
      
        #9#9' ((PP.HomeSqFtRangeFrom / PP.SalesPriceRangeFrom) + (PP.HomeSq' +
        'FtRangeTo / PP.SalesPriceRangeTo)) / 2 END AS AveragePricePerSQf' +
        't'
      #9#9',PP.AverageHomeSqFtPrice'
      #9#9',HI.CrownMolding'
      #9#9',HI.DrawerBoxes'
      #9#9',HI.FeaturesComment'
      #9#9',HI.ExteriorMaterial'
      #9#9',HI.ExteriorFinish'
      #9#9',HI.DoorStyle'
      #9#9',HI.HingesSlides'
      #9#9',HI.Hardware'
      #9#9',HI.Uppers'
      #9#9',HI.KitchenCeilingHeight'
      #9#9',CTL.bidresult AS LostReason'
      #9#9',CBD.Detail AS LostBidDetail'
      #9#9',CO.CompanyName AS Competitor'
      #9#9',CTL.awardreason AS LostComments'
      
        #9#9',CASE WHEN JD.Approved_Sales IS NOT NULL THEN JD.Approved_Sale' +
        's ELSE'
      #9#9#9'CASE '
      #9#9#9'WHEN CTL.bidresultdate IS NOT NULL THEN NULL '
      #9#9#9'ELSE '
      #9#9'(SELECT MIN(pc2.Approved_Sales)'
      #9#9#9'FROM pcjobdata pc2'
      #9#9#9'WHERE pc2.OWNER = JD.owner '
      #9#9#9'AND pc2.Approved_Sales IS NOT NULL) END END AS SoldDate'
      #9#9',CTL.bidresultdate As LostDate'
      #9#9',((SELECT ISNULL(C.CompanyName,'#39#39')+'#39', '#39' '
      
        #9#9#9#9'   FROM ProjectCompetitors PC INNER JOIN Competitors.dbo.Com' +
        'petitors C ON C.ID = PC.CompetitorID'
      #9#9#9#9'   WHERE PC.ProjectID = JD.ProjectID '
      #9#9#9#9'   GROUP BY ISNULL(C.CompanyName,'#39#39') '
      #9#9#9#9#9' FOR XML PATH('#39#39'))'
      #9#9')  AS BiddingCompetitors'
      
        #9#9',CASE WHEN PBR.RevisionType = '#39'Value Engineering'#39' THEN '#39'VE '#39'+C' +
        'AST(PBR.BidRevision AS VARCHAR(10))'
      #9#9' ELSE '#39'Rev '#39'+CAST(PBR.BidRevision AS VARCHAR(10))'
      #9#9' END AS BidRevision'
      #9#9',PBR.ID'
      #9#9',PBR.BidDate AS BidRevDate'
      #9#9',PBR.BidLF'
      #9#9',PBR.BidAmount'
      #9#9',PPD.Decision'
      #9#9',PPD.DecisionDate'
      #9#9',PBR.[Status]'
      #9#9',P.ProjectName'
      #9#9',CTL.bidsubmitted AS BidDate'
      #9#9',CTL.AwardedAmount'
      #9#9',CTL.AwardedPriceLF'
      #9#9',BR.SqFtCost'
      #9'FROM PCJobData JD '
      #9#9'INNER JOIN PCProjectData PPD ON PPD.JobID = JD.ID'
      #9#9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      #9#9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9#9'LEFT OUTER JOIN Cities CI ON CI.City = JD.Job_Location'
      #9#9'LEFT OUTER JOIN Production_Process PP ON PP.JobID = JD.ID'
      #9#9'LEFT OUTER JOIN ProjectTypes PT ON PT.ID = PP.ProjectTypeID'
      #9#9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      
        #9#9'LEFT OUTER JOIN BidCloseDetail CBD ON CBD.ID = CTL.Close_Detai' +
        'l_ID'
      
        #9#9'LEFT OUTER JOIN Competitors.dbo.Competitors CO ON CO.ID = CTL.' +
        'CompetitorID'
      #9#9'OUTER APPLY'
      #9#9#9'(SELECT TOP 1 PBR.*'
      #9#9#9' FROM ProjectBidRevisions PBR'
      #9#9#9' WHERE PBR.JobID = JD.ID'
      #9#9#9' ORDER BY PBR.BidRevision DESC'
      #9#9') PBR'
      
        #9#9'LEFT OUTER JOIN ProjectBidBaseHouseInfo HI ON HI.BidRevisionID' +
        ' = PBR.ID'
      #9#9'OUTER APPLY'
      #9#9'('
      #9#9#9'SELECT'
      #9#9#9#9'SUM(P.PlanUsedCount * B.UnitPrice) /'
      #9#9#9#9#9'NULLIF(SUM(P.SQFT * P.PlanUsedCount), 0) AS SqFtCost'
      #9#9#9'FROM ProjectPlanBidRevisions B'
      #9#9#9#9'INNER JOIN ProjectPlans P ON P.ID = B.PlanID'
      #9#9#9'WHERE B.BidRevisionID = PBR.ID'
      #9#9#9#9'AND P.ProjectID = JD.ProjectID'
      #9#9#9#9'AND P.SQFT IS NOT NULL'
      #9#9#9#9'AND'
      #9#9#9#9'(PBR.BidDate IS NULL OR P.StartDate IS NULL'
      #9#9#9#9#9'OR'
      #9#9#9#9#9'(P.StartDate <= PBR.BidDate AND'
      
        #9#9#9#9#9#9'(P.DiscontinuedDate IS NULL OR P.DiscontinuedDate >= PBR.B' +
        'idDate)))'
      #9#9') BR'
      #9'WHERE JD.PCProjectTypeID = 1 AND PPD.DecisionDate IS NULL'
      #9#9') CR'
      '')
    Left = 344
    Top = 304
  end
  object pmPeriod: TPopupMenu
    Left = 360
    Top = 242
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
    DesignInfo = 12583272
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
    Grid = grdReport
    PopupMenus = <>
    Left = 360
    Top = 377
  end
end
