inherited frmApplianceProviderandBrands: TfrmApplianceProviderandBrands
  Left = 1980
  Top = 25
  Caption = 'Appliance Provider and Brands'
  ClientHeight = 736
  ClientWidth = 1082
  Position = poMainFormCenter
  WindowState = wsMaximized
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1100
  ExplicitHeight = 777
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 717
    Width = 1082
    ExplicitTop = 717
    ExplicitWidth = 1082
  end
  object cxTabControl1: TcxTabControl [1]
    Left = 0
    Top = 41
    Width = 1082
    Height = 24
    Align = alTop
    TabOrder = 1
    Properties.CustomButtons.Buttons = <>
    Properties.TabIndex = 0
    Properties.Tabs.Strings = (
      'Current Week'
      'Last Week'
      'Date Range - By Week'
      'Date Range - By Month'
      'Date Range - By Quarter'
      'Date Range - By Year'
      'Date Range - By Market')
    OnChange = cxTabControl1Change
    ClientRectBottom = 24
    ClientRectLeft = 4
    ClientRectRight = 1078
    ClientRectTop = 24
  end
  object grdOverview: TcxGrid [2]
    Left = 0
    Top = 65
    Width = 1082
    Height = 652
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.NativeStyle = False
    LookAndFeel.ScrollbarMode = sbmClassic
    LookAndFeel.SkinName = ''
    object tvOverview: TcxGridDBTableView
      OnDblClick = tvOverviewDblClick
      FilterBox.Visible = fvAlways
      DataController.DataSource = dsApplianceProviderandBrands
      DataController.KeyFieldNames = 'ID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvOverviewJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvOverviewFinalized_Sales_Amount_Gross
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvOverviewLF_Size_Final
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvOverviewJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvOverviewFinalized_Sales_Amount_Gross
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvOverviewLF_Size_Final
        end>
      DataController.OnCompare = tvOverviewDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmApplianceProviderandBrands.styOddRow
      OnCustomDrawColumnHeader = tvOverviewCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvOverviewCustomDrawGroupCell
      object tvOverviewID: TcxGridDBColumn
        Caption = 'JobID'
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewJobNum: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvOverviewMarkets: TcxGridDBColumn
        DataBinding.FieldName = 'Markets'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOverviewContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 155
      end
      object tvOverviewJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvOverviewJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvOverviewSales_Initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvOverviewFinalized_Sales_Amount_Gross: TcxGridDBColumn
        Caption = 'Gross Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount_Gross'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvOverviewLF_Size_Final: TcxGridDBColumn
        Caption = 'Finalized LF'
        DataBinding.FieldName = 'LF_Size'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvOverviewRequiresAppliances: TcxGridDBColumn
        Caption = 'Req. App'
        DataBinding.FieldName = 'RequiresAppliances'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
          end
          item
            Description = 'No'
            Value = False
          end
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = True
          end>
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvOverviewApplianceBid: TcxGridDBColumn
        Caption = 'App. Bid'
        DataBinding.FieldName = 'ApplianceBid'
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
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvOverviewApplianceBidComment: TcxGridDBColumn
        Caption = 'App. Bid Comment'
        DataBinding.FieldName = 'ApplianceBidComment'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvOverviewNoApplianceBidReason: TcxGridDBColumn
        Caption = 'No App. Bid Reason'
        DataBinding.FieldName = 'NoApplianceBidReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvOverviewApplianceStage: TcxGridDBColumn
        Caption = 'App. Stage'
        DataBinding.FieldName = 'ApplianceStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOverviewApplianceStageAmount: TcxGridDBColumn
        Caption = 'App. Stage Amount'
        DataBinding.FieldName = 'ApplianceStageAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOverviewApplianceStageDate: TcxGridDBColumn
        Caption = 'App. Stage Date'
        DataBinding.FieldName = 'ApplianceStageDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvOverviewProvider: TcxGridDBColumn
        Caption = 'Appliance Provider'
        DataBinding.FieldName = 'Provider'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvOverviewAppCount: TcxGridDBColumn
        Caption = '# of Product Type'
        DataBinding.FieldName = 'AppCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',#'
        HeaderAlignmentHorz = taCenter
      end
      object tvOverviewRefrigerator: TcxGridDBColumn
        DataBinding.FieldName = 'Refrigerator'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOverviewRange: TcxGridDBColumn
        DataBinding.FieldName = 'Range'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOverviewCooktop: TcxGridDBColumn
        DataBinding.FieldName = 'Cooktop'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOverviewHood: TcxGridDBColumn
        DataBinding.FieldName = 'Hood'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOverviewOven: TcxGridDBColumn
        DataBinding.FieldName = 'Oven'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOverviewMicrowave: TcxGridDBColumn
        DataBinding.FieldName = 'Microwave'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOverviewWarmingDrawer: TcxGridDBColumn
        DataBinding.FieldName = 'Warming Drawer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOverviewDishwasher: TcxGridDBColumn
        DataBinding.FieldName = 'Dishwasher'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOverviewCompactor: TcxGridDBColumn
        DataBinding.FieldName = 'Compactor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOverviewUCRefrigerator: TcxGridDBColumn
        DataBinding.FieldName = 'UC Refrigerator'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOverviewUCBeverage: TcxGridDBColumn
        DataBinding.FieldName = 'UC Beverage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOverviewWineCooler: TcxGridDBColumn
        DataBinding.FieldName = 'Wine Cooler'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOverviewUCIceMaker: TcxGridDBColumn
        DataBinding.FieldName = 'UC Ice Maker'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOverviewCoffeeMaker: TcxGridDBColumn
        DataBinding.FieldName = 'Coffee Maker'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOverviewWashingMachine: TcxGridDBColumn
        DataBinding.FieldName = 'Washing Machine'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOverviewDryer: TcxGridDBColumn
        DataBinding.FieldName = 'Dryer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOverviewJobFolderLink: TcxGridDBColumn
        Caption = 'Job Folder Link'
        DataBinding.FieldName = 'JobFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 420
      end
    end
    object lvOverview: TcxGridLevel
      GridView = tvOverview
    end
  end
  object pnlToolBar: TPanel [3]
    Left = 0
    Top = 0
    Width = 1082
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 3
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 400
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmApplianceProviderandBrands.imgList
      ParentColor = False
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnRefresh: TToolButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'btnRefresh'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        OnClick = btnRefreshClick
      end
      object btnResetFilters: TToolButton
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default Settings'
        Caption = 'btnResetFilters'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        OnClick = btnResetFiltersClick
      end
      object ToolButton4: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object PCTPrint1: TPCTPrint
        Left = 94
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 133
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 172
        Top = 0
        Hint = 'Page Setup'
        Caption = 'PCTPageSetup1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton5: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 219
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdOverview
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdOverview
      end
      object ToolButton2: TToolButton
        Left = 297
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 9
        Style = tbsSeparator
      end
      object btnExport: TToolButton
        Left = 305
        Top = 0
        Caption = 'btnExport'
        ImageIndex = 15
        OnClick = btnExportClick
      end
      object btnDateRange: TToolButton
        Left = 344
        Top = 0
        Hint = 'Select a specified date range'
        ImageIndex = 10
        ParentShowHint = False
        ShowHint = True
        OnClick = btnDateRangeClick
      end
      object ToolButton3: TToolButton
        Left = 383
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
    end
    object lblDateRange: TcxLabel
      Left = 401
      Top = 7
      Caption = 'Start Date: 1/1/2007 '
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      TabOrder = 1
      AnchorX = 455
      AnchorY = 16
    end
    object Panel1: TPanel
      Left = 864
      Top = 1
      Width = 217
      Height = 39
      Align = alRight
      Caption = 'Appliance'
      Color = clMoneyGreen
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -27
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 2
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 514
    Top = 214
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 514
    Top = 262
  end
  inherited tmrCheckUpdate: TTimer
    Left = 514
    Top = 166
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdOverview
    PopupMenus = <>
    Left = 308
    Top = 188
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 308
    Top = 243
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Component = grdOverview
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
        '[Date & Time Printed]  [Page # of Pages #]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        '')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 656
    Top = 156
  end
  object JvCreateProcess: TJvCreateProcess
    WaitForTerminate = False
    Left = 658
    Top = 212
  end
  object qryApplianceProviderandBrands: TADOQuery
    Connection = dmApplianceProviderandBrands.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <
      item
        Name = 'FromDate'
        DataType = ftDateTime
        Size = -1
        Value = 44197d
      end
      item
        Name = 'ToDate'
        DataType = ftDateTime
        Size = -1
        Value = 44561d
      end>
    SQL.Strings = (
      'DECLARE @FROMDATE DATETIME = :FromDate'
      'DECLARE @TODATE DATETIME = :ToDate'
      'SELECT '
      #9' JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',CTL.bidtype AS Markets'
      #9',JD.Contractor'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.Sales_Initial'
      #9',JD.Finalized_Sales'
      #9',JD.Finalized_Sales_Amount_Gross'
      #9',JD.LF_Size'
      #9',JD.JobFolderLink'
      #9',JA.RequiresAppliances'
      #9',AP.Name AS Provider'
      #9',A.*'
      #9',PLB.RequestApplianceBid AS ApplianceBid'
      #9',PLB.ApplianceBidComment'
      #9',PLB.NoApplianceBidReasonID'
      #9',ABR.NoApplianceBidReason'
      #9',ST.ApplianceStage'
      #9',ST.ApplianceStageAmount'
      #9',ST.ApplianceStageDate'
      'FROM dbo.PCJobData AS JD'
      #9'INNER JOIN dbo.customteamlog AS CTL ON JD.ID = CTL.jobnum'
      #9'LEFT OUTER JOIN dbo.JobAppliance JA ON JA.JobID = JD.ID'
      
        #9'LEFT OUTER JOIN dbo.Appliance_Provider AP ON AP.ID = JD.Applian' +
        'ceProviderID'
      #9'LEFT OUTER JOIN '
      #9#9'('
      #9#9'SELECT JAB.JobID,'
      
        #9#9#9#39'Refrigerator'#39' = MAX(CASE JAB.ApplianceID WHEN 1 THEN AB.Bran' +
        'dName ELSE NULL END), '
      
        #9#9#9#39'Range'#39' = MAX(CASE JAB.ApplianceID WHEN 2 THEN AB.BrandName E' +
        'LSE NULL END), '
      
        #9#9#9#39'Cooktop'#39' = MAX(CASE JAB.ApplianceID WHEN 3 THEN AB.BrandName' +
        ' ELSE NULL END), '
      
        #9#9#9#39'Hood'#39' = MAX(CASE JAB.ApplianceID WHEN 4 THEN AB.BrandName EL' +
        'SE NULL END), '
      
        #9#9#9#39'Oven'#39' = MAX(CASE JAB.ApplianceID WHEN 5 THEN AB.BrandName EL' +
        'SE NULL END), '
      
        #9#9#9#39'Microwave'#39' = MAX(CASE JAB.ApplianceID WHEN 6 THEN AB.BrandNa' +
        'me ELSE NULL END), '
      
        #9#9#9#39'Warming Drawer'#39' = MAX(CASE JAB.ApplianceID WHEN 7 THEN AB.Br' +
        'andName ELSE NULL END), '
      
        #9#9#9#39'Dishwasher'#39' = MAX(CASE JAB.ApplianceID WHEN 8 THEN AB.BrandN' +
        'ame ELSE NULL END), '
      
        #9#9#9#39'Compactor'#39' = MAX(CASE JAB.ApplianceID WHEN 9 THEN AB.BrandNa' +
        'me ELSE NULL END), '
      
        #9#9#9#39'UC Refrigerator'#39' = MAX(CASE JAB.ApplianceID WHEN 10 THEN AB.' +
        'BrandName ELSE NULL END), '
      
        #9#9#9#39'UC Beverage'#39' = MAX(CASE JAB.ApplianceID WHEN 11 THEN AB.Bran' +
        'dName ELSE NULL END), '
      
        #9#9#9#39'Wine Cooler'#39' = MAX(CASE JAB.ApplianceID WHEN 12 THEN AB.Bran' +
        'dName ELSE NULL END), '
      
        #9#9#9#39'UC Ice Maker'#39' = MAX(CASE JAB.ApplianceID WHEN 13 THEN AB.Bra' +
        'ndName ELSE NULL END), '
      
        #9#9#9#39'Coffee Maker'#39' = MAX(CASE JAB.ApplianceID WHEN 14 THEN AB.Bra' +
        'ndName ELSE NULL END), '
      
        #9#9#9#39'Washing Machine'#39' = MAX(CASE JAB.ApplianceID WHEN 15 THEN AB.' +
        'BrandName ELSE NULL END), '
      
        #9#9#9#39'Dryer'#39' = MAX( CASE JAB.ApplianceID WHEN 16 THEN AB.BrandName' +
        ' ELSE NULL END)'
      #9#9'FROM JobApplianceBrands JAB'
      #9#9#9'LEFT OUTER JOIN ApplianceBrand AB ON AB.ID = JAB.BrandID'
      #9#9'GROUP BY JobID) A  ON A.JobID = JD.ID'
      #9'LEFT OUTER JOIN ProductLineBids PLB ON PLB.JobID = JD.ID'
      
        #9'LEFT OUTER JOIN NoApplianceBidReasons ABR ON ABR.ID  = PLB.NoAp' +
        'plianceBidReasonID'
      
        #9'LEFT OUTER JOIN (SELECT AJ.JobID, VAS.*  FROM Appliance_Jobs AJ' +
        '  INNER JOIN vApplianceStage VAS ON VAS.App_Job_ID = AJ.App_Job_' +
        'ID) ST ON ST.JobID = JD.ID'
      'WHERE JD.Finalized_Sales BETWEEN @FROMDATE AND @TODATE')
    Left = 132
    Top = 273
  end
  object dsApplianceProviderandBrands: TDataSource
    DataSet = cdsApplianceProviderandBrands
    Left = 138
    Top = 472
  end
  object cdsApplianceProviderandBrands: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspApplianceProviderandBrands'
    OnCalcFields = cdsApplianceProviderandBrandsCalcFields
    Left = 136
    Top = 400
    object cdsApplianceProviderandBrandsID: TBCDField
      FieldName = 'ID'
      ReadOnly = True
      Precision = 19
      Size = 0
    end
    object cdsApplianceProviderandBrandsJobNum: TFloatField
      FieldName = 'JobNum'
    end
    object cdsApplianceProviderandBrandsPart: TWideStringField
      FieldName = 'Part'
      Size = 10
    end
    object cdsApplianceProviderandBrandsMarkets: TWideStringField
      FieldName = 'Markets'
      Size = 50
    end
    object cdsApplianceProviderandBrandsContractor: TWideStringField
      FieldName = 'Contractor'
      Size = 125
    end
    object cdsApplianceProviderandBrandsJob_Name: TWideStringField
      FieldName = 'Job_Name'
      Size = 125
    end
    object cdsApplianceProviderandBrandsJob_Location: TWideStringField
      FieldName = 'Job_Location'
      Size = 125
    end
    object cdsApplianceProviderandBrandsSales_Initial: TWideStringField
      FieldName = 'Sales_Initial'
      Size = 10
    end
    object cdsApplianceProviderandBrandsFinalized_Sales: TDateTimeField
      FieldName = 'Finalized_Sales'
    end
    object cdsApplianceProviderandBrandsFinalized_Sales_Amount_Gross: TBCDField
      FieldName = 'Finalized_Sales_Amount_Gross'
      Precision = 19
    end
    object cdsApplianceProviderandBrandsLF_Size: TFloatField
      FieldName = 'LF_Size'
    end
    object cdsApplianceProviderandBrandsJobFolderLink: TWideStringField
      FieldName = 'JobFolderLink'
      Size = 90
    end
    object cdsApplianceProviderandBrandsRequiresAppliances: TBooleanField
      FieldName = 'RequiresAppliances'
    end
    object cdsApplianceProviderandBrandsProvider: TStringField
      FieldName = 'Provider'
      Size = 150
    end
    object cdsApplianceProviderandBrandsJobID: TIntegerField
      FieldName = 'JobID'
    end
    object cdsApplianceProviderandBrandsRefrigerator: TStringField
      FieldName = 'Refrigerator'
      ReadOnly = True
      Size = 150
    end
    object cdsApplianceProviderandBrandsRange: TStringField
      FieldName = 'Range'
      ReadOnly = True
      Size = 150
    end
    object cdsApplianceProviderandBrandsCooktop: TStringField
      FieldName = 'Cooktop'
      ReadOnly = True
      Size = 150
    end
    object cdsApplianceProviderandBrandsHood: TStringField
      FieldName = 'Hood'
      ReadOnly = True
      Size = 150
    end
    object cdsApplianceProviderandBrandsOven: TStringField
      FieldName = 'Oven'
      ReadOnly = True
      Size = 150
    end
    object cdsApplianceProviderandBrandsMicrowave: TStringField
      FieldName = 'Microwave'
      ReadOnly = True
      Size = 150
    end
    object cdsApplianceProviderandBrandsWarmingDrawer: TStringField
      FieldName = 'Warming Drawer'
      ReadOnly = True
      Size = 150
    end
    object cdsApplianceProviderandBrandsDishwasher: TStringField
      FieldName = 'Dishwasher'
      ReadOnly = True
      Size = 150
    end
    object cdsApplianceProviderandBrandsCompactor: TStringField
      FieldName = 'Compactor'
      ReadOnly = True
      Size = 150
    end
    object cdsApplianceProviderandBrandsUCRefrigerator: TStringField
      FieldName = 'UC Refrigerator'
      ReadOnly = True
      Size = 150
    end
    object cdsApplianceProviderandBrandsUCBeverage: TStringField
      FieldName = 'UC Beverage'
      ReadOnly = True
      Size = 150
    end
    object cdsApplianceProviderandBrandsWineCooler: TStringField
      FieldName = 'Wine Cooler'
      ReadOnly = True
      Size = 150
    end
    object cdsApplianceProviderandBrandsUCIceMaker: TStringField
      FieldName = 'UC Ice Maker'
      ReadOnly = True
      Size = 150
    end
    object cdsApplianceProviderandBrandsCoffeeMaker: TStringField
      FieldName = 'Coffee Maker'
      ReadOnly = True
      Size = 150
    end
    object cdsApplianceProviderandBrandsWashingMachine: TStringField
      FieldName = 'Washing Machine'
      ReadOnly = True
      Size = 150
    end
    object cdsApplianceProviderandBrandsDryer: TStringField
      FieldName = 'Dryer'
      ReadOnly = True
      Size = 150
    end
    object cdsApplianceProviderandBrandsAppCount: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'AppCount'
      Calculated = True
    end
    object cdsApplianceProviderandBrandsApplianceBid: TBooleanField
      FieldName = 'ApplianceBid'
    end
    object cdsApplianceProviderandBrandsApplianceBidComment: TWideStringField
      FieldName = 'ApplianceBidComment'
      Size = 250
    end
    object cdsApplianceProviderandBrandsNoApplianceBidReasonID: TIntegerField
      FieldName = 'NoApplianceBidReasonID'
    end
    object cdsApplianceProviderandBrandsNoApplianceBidReason: TStringField
      FieldName = 'NoApplianceBidReason'
      Size = 250
    end
    object cdsApplianceProviderandBrandsApplianceStage: TStringField
      FieldName = 'ApplianceStage'
    end
    object cdsApplianceProviderandBrandsApplianceStageAmount: TFMTBCDField
      FieldName = 'ApplianceStageAmount'
      Precision = 20
      Size = 4
    end
    object cdsApplianceProviderandBrandsApplianceStageDate: TDateTimeField
      FieldName = 'ApplianceStageDate'
    end
  end
  object dspApplianceProviderandBrands: TDataSetProvider
    DataSet = qryApplianceProviderandBrands
    Left = 136
    Top = 336
  end
end
