inherited frmProductionDeliveryForecastReport: TfrmProductionDeliveryForecastReport
  Left = 2104
  Top = 53
  Caption = 'Production Delivery Forecast Report'
  ClientHeight = 792
  ClientWidth = 1823
  Position = poOwnerFormCenter
  WindowState = wsMaximized
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 773
    Width = 1823
  end
  object grdReport: TcxGrid [1]
    Left = 0
    Top = 65
    Width = 1823
    Height = 708
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 658
    ExplicitHeight = 274
    object tvReport: TcxGridDBTableView
      OnDblClick = tvReportDblClick
      OnMouseDown = tvReportMouseDown
      OnEditing = tvReportEditing
      DataController.DataSource = dsReport
      DataController.Filter.Options = [fcoCaseInsensitive, fcoSoftNull]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvReportNoOfUnits
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportFinalized_Sales_Amount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportFinalized_Sales_Amount_Gross
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportCabinetCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportComputerCost
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Position = spFooter
          Column = tvReportFactor
        end
        item
          Format = ',0 %;(,0) %'
          Kind = skSum
          Position = spFooter
          Column = tvReportTrueJobMargin
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportTotalCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportTargetFinalizedAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportpd_POAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skSum
          Column = tvReportNoOfUnits
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReportFinalized_Sales_Amount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReportFinalized_Sales_Amount_Gross
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReportCabinetCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReportComputerCost
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Column = tvReportFactor
        end
        item
          Format = ',0 %;(,0) %'
          Kind = skSum
          Column = tvReportTrueJobMargin
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReportTotalCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReportTargetFinalizedAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReportpd_POAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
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
      Styles.ContentOdd = dmProductionDeliveryForecastReport.styOddRow
      OnCustomDrawColumnHeader = tvReportCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvReportCustomDrawGroupCell
      object tvReportID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'ID'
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
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReportPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvReportBuilder: TcxGridDBColumn
        DataBinding.FieldName = 'Builder'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        Width = 155
      end
      object tvReportProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvReportJobName: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 145
      end
      object tvReportSalesInitial: TcxGridDBColumn
        Caption = 'Cab. Rep'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReportLotStatus: TcxGridDBColumn
        Caption = 'Lot Status'
        DataBinding.FieldName = 'LotStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportStage: TcxGridDBColumn
        Caption = 'Selections Stage'
        DataBinding.FieldName = 'SelectionsStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvReportMarketingName: TcxGridDBColumn
        Caption = 'Project MKTG Name'
        DataBinding.FieldName = 'MarketingName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvReportManagedSelfManaged: TcxGridDBColumn
        Caption = 'Managed / Self-Managed'
        DataBinding.FieldName = 'ManagedSelfManaged'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvReportLot_Num: TcxGridDBColumn
        Caption = 'Lot #'
        DataBinding.FieldName = 'Lot_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportPlan: TcxGridDBColumn
        DataBinding.FieldName = 'Plan'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReportElevation: TcxGridDBColumn
        DataBinding.FieldName = 'Elevation'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportProjectType: TcxGridDBColumn
        Caption = 'Project Type'
        DataBinding.FieldName = 'ProjectType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportArchitecturalLayout: TcxGridDBColumn
        Caption = 'Arch. Layout'
        DataBinding.FieldName = 'ArchitecturalLayout'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportSelectionStatus: TcxGridDBColumn
        Caption = 'Selection Status'
        DataBinding.FieldName = 'SelectionStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvReportSelectionStatusStylesGetContentStyle
        Width = 95
      end
      object tvReportBuildingNumber: TcxGridDBColumn
        Caption = 'Building #'
        DataBinding.FieldName = 'BuildingNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportpd_Release: TcxGridDBColumn
        Caption = 'Release'
        DataBinding.FieldName = 'pd_Release'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportReleaseDate: TcxGridDBColumn
        Caption = 'Release Date'
        DataBinding.FieldName = 'ReleaseDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReportNoOfUnits: TcxGridDBColumn
        Caption = '# of Units'
        DataBinding.FieldName = 'NoOfUnits'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReportProjectedReleaseDate: TcxGridDBColumn
        Caption = 'Projected Release Date'
        DataBinding.FieldName = 'ProjectedReleaseDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvReportIgnoreUnitCount: TcxGridDBColumn
        Caption = 'Ignore Unit Count'
        DataBinding.FieldName = 'IgnoreUnitCount'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = True
          end
          item
            Description = 'No'
            Value = False
          end
          item
          end>
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReportFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Date'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReportTargetFinalizedAmount: TcxGridDBColumn
        Caption = 'Target Finalized Amount'
        DataBinding.FieldName = 'Target_Finalized_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvReportpd_POAmount: TcxGridDBColumn
        Caption = 'PO Amount'
        DataBinding.FieldName = 'pd_POAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvReportFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportFinalized_Sales_Amount_Gross: TcxGridDBColumn
        Caption = 'Gross Finalized Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount_Gross'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportCabinetCost: TcxGridDBColumn
        Caption = 'Cabinet Cost'
        DataBinding.FieldName = 'CabinetCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportComputerCost: TcxGridDBColumn
        Caption = 'Computer Cost'
        DataBinding.FieldName = 'ComputerCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportTrueJobMargin: TcxGridDBColumn
        Caption = 'Margin'
        DataBinding.FieldName = 'TrueJobMargin'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0 %;(,0) %'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportSiteReadyDate: TcxGridDBColumn
        Caption = 'Site Ready Date'
        DataBinding.FieldName = 'Site_Ready_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReportCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        OnGetDisplayText = tvReportCommitted_Delivery_DateGetDisplayText
        OnGetFilterDisplayText = tvReportCommitted_Delivery_DateGetFilterDisplayText
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportWeeksToSiteReady: TcxGridDBColumn
        Caption = '# of Weeks from Site Ready to Today'
        DataBinding.FieldName = 'WeeksToSiteReady'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
      end
      object tvReportWeeksToCommittedDelivery: TcxGridDBColumn
        Caption = '# of Weeks from Committed to Today'
        DataBinding.FieldName = 'WeeksToCommittedDelivery'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
      end
      object tvReportShipped: TcxGridDBColumn
        DataBinding.FieldName = 'Shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReportFactor: TcxGridDBColumn
        Caption = 'Markup'
        DataBinding.FieldName = 'Factor'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportTotalCost: TcxGridDBColumn
        Caption = 'Total Cost'
        DataBinding.FieldName = 'TotalCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportCalculatedFinalizedColor: TcxGridDBColumn
        Caption = 'Calculated Finalized Color'
        DataBinding.FieldName = 'CalculatedFinalizedColor'
        Visible = False
        VisibleForCustomization = False
      end
      object tvReportPMComments: TcxGridDBColumn
        Caption = 'PM Comments'
        DataBinding.FieldName = 'PMComments'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
    end
    object lvReport: TcxGridLevel
      GridView = tvReport
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 1823
    Height = 41
    Align = alTop
    TabOrder = 2
    ExplicitWidth = 658
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 416
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmProductionDeliveryForecastReport.ButtonImageList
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
        ImageIndex = 10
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
      AnchorY = 21
    end
  end
  object cxTabControl1: TcxTabControl [3]
    Left = 0
    Top = 41
    Width = 1823
    Height = 24
    Align = alTop
    TabOrder = 3
    Properties.CustomButtons.Buttons = <>
    Properties.TabIndex = 0
    Properties.Tabs.Strings = (
      'Date Range - By Week'
      'Date Range - By Month'
      'Date Range - By Quarter'
      'Date Range - By Year')
    OnChange = cxTabControl1Change
    ExplicitWidth = 658
    ClientRectBottom = 24
    ClientRectRight = 1823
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
    DataSet = qryReportDefault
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
    Connection = dmProductionDeliveryForecastReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      ''
      'SELECT JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      
        #9',CASE WHEN JD.Part IN ('#39#39', '#39'A'#39') AND ISNULL(PD.IgnoreUnitCount,0' +
        ') = 0 THEN 1 ELSE 0 END AS NoOfUnits'
      
        #9',ISNULL(JD.Committed_Delivery_Date,'#39'12/31/2310'#39') AS Committed_D' +
        'elivery_Date'
      #9',JD.Job_Name'
      #9',JD.Sales_Initial'
      #9',P.ProjectName'
      #9',P.ManagedSelfManaged'
      #9',C.Name AS Builder'
      #9',P.MarketingName'
      #9',JD.Lot_Num'
      #9',PP.[Plan]'
      #9',JD.Elevation'
      #9',PD.ArchitecturalLayout'
      #9',PD.BuildingNumber'
      #9',PD.IgnoreUnitCount'
      #9',SH.Description AS LotStatus'
      #9',CASE'
      
        #9#9'WHEN ISNULL(LCD.CabinetDesign,0) = 1 AND ISNULL(LCD.CabinetDes' +
        'ignComplete,0) = 0 THEN (SELECT Description FROM [dbo].[Selectio' +
        'nsStage] WHERE ID = 1) -- 0 Late Change'
      
        #9#9'WHEN JD.Shipped IS NOT NULL THEN (SELECT Description FROM [dbo' +
        '].[SelectionsStage] WHERE ID = 12) -- 7 Shipped'
      
        #9#9'WHEN JD.Finalized_Sales IS NOT NULL THEN (SELECT Description F' +
        'ROM [dbo].[SelectionsStage] WHERE ID = 11) -- 6 Manufacting'
      
        #9#9'WHEN JD.Green_Folder_Completed IS NOT NULL THEN (SELECT Descri' +
        'ption FROM [dbo].[SelectionsStage] WHERE ID = 10) -- 5 Green Fol' +
        'der Complete'
      
        #9#9'WHEN JD.Final_Field_Measure IS NOT NULL AND pd_POApproval IS N' +
        'OT NULL THEN (SELECT Description FROM [dbo].[SelectionsStage] WH' +
        'ERE ID = 9) -- 4 Order Processing'#9#9#9
      
        #9#9'WHEN JD.pd_POApproval IS NOT NULL THEN (SELECT Description FRO' +
        'M [dbo].[SelectionsStage] WHERE ID = 8) -- 3 Selections Complete'
      
        #9#9'WHEN PD.SelectionsReceived IS NOT NULL THEN (SELECT Descriptio' +
        'n FROM [dbo].[SelectionsStage] WHERE ID = 13) -- 2.5 Selections ' +
        'Processing '
      
        #9#9'WHEN JD.pd_CustomerApproval IS NOT NULL THEN (SELECT Descripti' +
        'on FROM [dbo].[SelectionsStage] WHERE ID = 7) -- 2.4 Builder App' +
        'roval'
      
        #9#9'WHEN JD.pd_SelectionsAuth IS NOT NULL THEN (SELECT Description' +
        ' FROM [dbo].[SelectionsStage] WHERE ID = 6) -- 2.3 Customer Draw' +
        'ing Approval'
      
        #9#9'WHEN JD.pd_ProposalSent IS NOT NULL THEN (SELECT Description F' +
        'ROM [dbo].[SelectionsStage] WHERE ID = 5) -- 2.2 Customer Select' +
        'ion Approval'
      
        #9#9'WHEN JD.pd_BuyerNotification IS NOT NULL THEN (SELECT Descript' +
        'ion FROM [dbo].[SelectionsStage] WHERE ID = 4) -- 2.1 Customer M' +
        'eeting'
      
        #9#9'WHEN JD.pd_ConstructionReleaseDate IS NOT NULL OR PD.SalesRele' +
        'aseDate IS NOT NULL THEN (SELECT Description FROM [dbo].[Selecti' +
        'onsStage] WHERE ID = 3) -- 2- Sales Release'
      
        #9' ELSE (SELECT Description FROM [dbo].[SelectionsStage] WHERE ID' +
        ' = 2)'
      #9' END SelectionsStage'
      #9',CASE WHEN PD.IgnoreSelectionHold = 1'
      
        #9#9#9'AND JD.pd_POApproval IS NULL THEN '#39'Ignore Selection Hold'#39' ELS' +
        'E CASE WHEN JD.pd_SelectionHold = '#39'Complete'#39' THEN JD.pd_Selectio' +
        'nHold WHEN JD.Shipped IS NULL'
      #9#9#9#9#9'AND JD.pd_POApproval IS NULL'
      
        #9#9#9#9#9'AND JD.Committed_Delivery_Date < DATEADD(ww, P.SelectionHol' +
        'dWeeks, GETDATE())'
      #9#9#9#9#9'AND JD.PART NOT LIKE '#39'%R%'#39' THEN '#39'Selection Hold'#39' END '
      #9' END AS SelectionStatus'
      #9',JD.pd_Release'
      #9',JD.pd_ConstructionReleaseDate AS ReleaseDate'
      #9',JD.Finalized_Sales'
      #9',JD.Finalized_Sales_Amount'
      ' '#9',JD.Finalized_Sales_Amount_Gross'
      #9',JC.TrueJobMargin * 100 AS TrueJobMargin'
      #9',JC.CabinetCost'
      #9',JC.ComputerCost'
      #9',JC.Factor'
      #9',JC.TotalCost'
      #9',JD.Shipped'
      #9',JD.Site_Ready_Date'
      #9',DATEDIFF(wk,GETDATE(),JD.Site_Ready_Date) AS WeeksToSiteReady'
      
        #9',DATEDIFF(wk,GETDATE(),JD.Committed_Delivery_Date) AS WeeksToCo' +
        'mmittedDelivery'
      #9',CASE '
      
        #9#9'WHEN JD.Finalized_Sales IS NOT NULL THEN JD.Finalized_Sales_Am' +
        'ount'
      #9#9'ELSE JD.Target_Finalized_Amount'
      #9' END AS CalculatedFinalizedAmount '
      #9',CASE '
      #9#9'WHEN JD.Finalized_Sales IS NOT NULL THEN '#39'Green'#39
      #9#9'ELSE '#39'Yellow'#39
      #9' END AS CalculatedFinalizedColor '
      #9',PD.ProjectedReleaseDate'
      'FROM PCJobData JD'
      #9'INNER JOIN CustomTeamLog CTL ON CTL.jobnum = JD.ID'
      #9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      #9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN SpecHome SH ON SH.ID = JD.SpecHomeID'
      #9'LEFT OUTER JOIN ProjectPlans PP ON PP.ID = PD.PlanID'
      #9'LEFT OUTER JOIN JobCosting JC ON JC.ExternalID = JD.ID'
      
        ' '#9'LEFT OUTER JOIN mpcs.dbo.LateChangesByDepartment LCD ON LCD.Jo' +
        'bID = JD.ID'
      'WHERE JD.Sales_Initial = '#39'PD'#39
      
        #9'AND (JD.Approved_Sales IS NOT NULL OR JD.Finalized_Sales IS NOT' +
        ' NULL)'
      #9'AND (CTL.bidresultdate IS NULL AND CTL.Lost_Sales_Date IS NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),JD.Committed_Delivery_Date,120) BETWEE' +
        'N CONVERT(VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@E' +
        'NDDATE,120) '
      #9#9'OR JD.Committed_Delivery_Date IS NULL)'
      '')
    Left = 296
    Top = 304
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45839d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45869d
      end>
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
  object qryReportDefault: TFDQuery
    Connection = dmProductionDeliveryForecastReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME'
      ''
      'SET @STARTDATE = '#39'01/01/'#39'+CAST(YEAR(GETDATE()) AS VARCHAR(4))'
      ''
      'SELECT JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      
        #9',CASE WHEN JD.Part IN ('#39#39', '#39'A'#39') AND ISNULL(PD.IgnoreUnitCount,0' +
        ') = 0 THEN 1 ELSE 0 END AS NoOfUnits'
      
        #9',ISNULL(JD.Committed_Delivery_Date,'#39'12/31/2310'#39') AS Committed_D' +
        'elivery_Date'
      #9',JD.Job_Name'
      #9',JD.Sales_Initial'
      #9',P.ProjectName'
      #9',P.ManagedSelfManaged'
      #9',C.Name AS Builder'
      #9',P.MarketingName'
      #9',JD.Lot_Num'
      #9',PP.[Plan]'
      #9',JD.Elevation'
      #9',PD.ArchitecturalLayout'
      #9',PD.BuildingNumber'
      #9',PD.IgnoreUnitCount'
      #9',SH.Description AS LotStatus'
      #9',CASE'
      
        #9#9'WHEN ISNULL(LCD.CabinetDesign,0) = 1 AND ISNULL(LCD.CabinetDes' +
        'ignComplete,0) = 0 THEN (SELECT Description FROM [dbo].[Selectio' +
        'nsStage] WHERE ID = 1) -- 0 Late Change'
      
        #9#9'WHEN JD.Shipped IS NOT NULL THEN (SELECT Description FROM [dbo' +
        '].[SelectionsStage] WHERE ID = 12) -- 7 Shipped'
      
        #9#9'WHEN JD.Finalized_Sales IS NOT NULL THEN (SELECT Description F' +
        'ROM [dbo].[SelectionsStage] WHERE ID = 11) -- 6 Manufacting'
      
        #9#9'WHEN JD.Green_Folder_Completed IS NOT NULL THEN (SELECT Descri' +
        'ption FROM [dbo].[SelectionsStage] WHERE ID = 10) -- 5 Green Fol' +
        'der Complete'
      
        #9#9'WHEN JD.Final_Field_Measure IS NOT NULL AND pd_POApproval IS N' +
        'OT NULL THEN (SELECT Description FROM [dbo].[SelectionsStage] WH' +
        'ERE ID = 9) -- 4 Order Processing'#9#9#9
      
        #9#9'WHEN JD.pd_POApproval IS NOT NULL THEN (SELECT Description FRO' +
        'M [dbo].[SelectionsStage] WHERE ID = 8) -- 3 Selections Complete'
      
        #9#9'WHEN PD.SelectionsReceived IS NOT NULL THEN (SELECT Descriptio' +
        'n FROM [dbo].[SelectionsStage] WHERE ID = 13) -- 2.5 Selections ' +
        'Processing '
      
        #9#9'WHEN JD.pd_CustomerApproval IS NOT NULL THEN (SELECT Descripti' +
        'on FROM [dbo].[SelectionsStage] WHERE ID = 7) -- 2.4 Builder App' +
        'roval'
      
        #9#9'WHEN JD.pd_SelectionsAuth IS NOT NULL THEN (SELECT Description' +
        ' FROM [dbo].[SelectionsStage] WHERE ID = 6) -- 2.3 Customer Draw' +
        'ing Approval'
      
        #9#9'WHEN JD.pd_ProposalSent IS NOT NULL THEN (SELECT Description F' +
        'ROM [dbo].[SelectionsStage] WHERE ID = 5) -- 2.2 Customer Select' +
        'ion Approval'
      
        #9#9'WHEN JD.pd_BuyerNotification IS NOT NULL THEN (SELECT Descript' +
        'ion FROM [dbo].[SelectionsStage] WHERE ID = 4) -- 2.1 Customer M' +
        'eeting'
      
        #9#9'WHEN JD.pd_ConstructionReleaseDate IS NOT NULL OR PD.SalesRele' +
        'aseDate IS NOT NULL THEN (SELECT Description FROM [dbo].[Selecti' +
        'onsStage] WHERE ID = 3) -- 2- Sales Release'
      
        #9' ELSE (SELECT Description FROM [dbo].[SelectionsStage] WHERE ID' +
        ' = 2)'
      #9' END SelectionsStage'
      #9',CASE WHEN PD.IgnoreSelectionHold = 1'
      
        #9#9#9'AND JD.pd_POApproval IS NULL THEN '#39'Ignore Selection Hold'#39' ELS' +
        'E CASE WHEN JD.pd_SelectionHold = '#39'Complete'#39' THEN JD.pd_Selectio' +
        'nHold WHEN JD.Shipped IS NULL'
      #9#9#9#9#9'AND JD.pd_POApproval IS NULL'
      
        #9#9#9#9#9'AND JD.Committed_Delivery_Date < DATEADD(ww, P.SelectionHol' +
        'dWeeks, GETDATE())'
      #9#9#9#9#9'AND JD.PART NOT LIKE '#39'%R%'#39' THEN '#39'Selection Hold'#39' END '
      #9' END AS SelectionStatus'
      #9',JD.pd_Release'
      #9',JD.pd_ConstructionReleaseDate AS ReleaseDate'
      #9',JD.Finalized_Sales'
      #9',JD.Finalized_Sales_Amount'
      ' '#9',JD.Finalized_Sales_Amount_Gross'
      #9',JC.TrueJobMargin * 100 AS TrueJobMargin'
      #9',JC.CabinetCost'
      #9',JC.ComputerCost'
      #9',JC.Factor'
      #9',JC.TotalCost'
      #9',JD.Shipped'
      #9',JD.Site_Ready_Date'
      #9',JD.PMComments'
      #9',DATEDIFF(wk,GETDATE(),JD.Site_Ready_Date) AS WeeksToSiteReady'
      
        #9',DATEDIFF(wk,GETDATE(),JD.Committed_Delivery_Date) AS WeeksToCo' +
        'mmittedDelivery'
      #9',JD.Target_Finalized_Amount'
      #9',JD.pd_POAmount'
      #9',CASE '
      
        #9#9'WHEN JD.Finalized_Sales IS NOT NULL THEN JD.Finalized_Sales_Am' +
        'ount'
      #9#9'ELSE JD.Target_Finalized_Amount'
      #9' END AS CalculatedFinalizedAmount '
      #9',CASE '
      #9#9'WHEN JD.Finalized_Sales IS NOT NULL THEN '#39'Green'#39
      #9#9'ELSE '#39'Yellow'#39
      #9' END AS CalculatedFinalizedColor '
      #9',PD.ProjectedReleaseDate'
      #9',PT1.Description AS ProjectType'
      'FROM PCJobData JD'
      #9'INNER JOIN CustomTeamLog CTL ON CTL.jobnum = JD.ID'
      #9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      #9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN SpecHome SH ON SH.ID = JD.SpecHomeID'
      #9'LEFT OUTER JOIN ProjectPlans PP ON PP.ID = PD.PlanID'
      #9'LEFT OUTER JOIN JobCosting JC ON JC.ExternalID = JD.ID'
      
        ' '#9'LEFT OUTER JOIN LateChangesByDepartment LCD ON LCD.JobID = JD.' +
        'ID'
      
        #9'LEFT OUTER JOIN PCProjectType PT1 ON PT1.ID = JD.PCProjectTypeI' +
        'D'
      'WHERE JD.Sales_Initial = '#39'PD'#39
      
        #9'AND (JD.Approved_Sales IS NOT NULL OR JD.Finalized_Sales IS NOT' +
        ' NULL)'
      #9'AND (CTL.bidresultdate IS NULL AND CTL.Lost_Sales_Date IS NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),JD.Committed_Delivery_Date,120) >= @ST' +
        'ARTDATE OR JD.Committed_Delivery_Date IS NULL)'
      ' ')
    Left = 176
    Top = 304
  end
end
