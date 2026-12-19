inherited frmPermitVolumeReport: TfrmPermitVolumeReport
  Left = 1980
  Top = 25
  Caption = 'Permit Volume Report'
  ClientHeight = 814
  ClientWidth = 1430
  Position = poMainFormCenter
  ExplicitLeft = -306
  ExplicitWidth = 1444
  ExplicitHeight = 854
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 795
    Width = 1430
    ExplicitTop = 794
    ExplicitWidth = 1426
  end
  object cxTabControl1: TcxTabControl [1]
    Left = 0
    Top = 41
    Width = 1430
    Height = 24
    Align = alTop
    TabOrder = 1
    Properties.CustomButtons.Buttons = <>
    Properties.TabIndex = 0
    Properties.Tabs.Strings = (
      'Date Range - By Month'
      'Date Range - By Quarter'
      'Date Range - By Year')
    OnChange = cxTabControl1Change
    ExplicitWidth = 1426
    ClientRectBottom = 24
    ClientRectLeft = 4
    ClientRectRight = 1426
    ClientRectTop = 24
  end
  object grdOverview: TcxGrid [2]
    Left = 0
    Top = 65
    Width = 1430
    Height = 730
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
    ExplicitWidth = 1426
    ExplicitHeight = 729
    object tvOverview: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      FilterBox.Visible = fvAlways
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsOverview
      DataController.KeyFieldNames = 'FakeID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvOverviewReportDate
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvOverviewWorkValuation
        end
        item
          Format = ',0;(,0)'
          Kind = skAverage
          Position = spFooter
          Column = tvOverviewDaysBetween
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvOverviewReportDate
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvOverviewWorkValuation
        end
        item
          Format = ',0;(,0)'
          Kind = skAverage
          Column = tvOverviewDaysBetween
        end>
      DataController.Summary.SummaryGroups = <>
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
      Styles.ContentOdd = dmPermitVolumeReport.styOddRow
      OnCustomDrawColumnHeader = tvOverviewCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvOverviewCustomDrawGroupCell
      object tvOverviewFakeID: TcxGridDBColumn
        Caption = 'ID'
        DataBinding.FieldName = 'FakeID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvOverviewReportDate: TcxGridDBColumn
        Caption = 'Report Date'
        DataBinding.FieldName = 'ReportDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvOverviewDatePermitIssued: TcxGridDBColumn
        Caption = 'Date Permit Issued'
        DataBinding.FieldName = 'DatePermitIssued'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvOverviewDaysBetween: TcxGridDBColumn
        Caption = 'Days Between '
        DataBinding.FieldName = 'DaysBetween'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvOverviewCounty: TcxGridDBColumn
        DataBinding.FieldName = 'County'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvOverviewPermitStatus: TcxGridDBColumn
        Caption = 'Permit Status'
        DataBinding.FieldName = 'PermitStatus'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvOverviewNewRemodel: TcxGridDBColumn
        Caption = 'New or Remodel'
        DataBinding.FieldName = 'NewRemodel'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOverviewWorkIncludes: TcxGridDBColumn
        Caption = 'Work Includes'
        DataBinding.FieldName = 'WorkIncludes'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvOverviewWorkValuation: TcxGridDBColumn
        Caption = 'Work Valuation'
        DataBinding.FieldName = 'WorkValuation'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvOverviewPermitRank: TcxGridDBColumn
        Caption = 'Permit Ranking'
        DataBinding.FieldName = 'PermitRank'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewJobsBid: TcxGridDBColumn
        Caption = 'Jobs Bid'
        DataBinding.FieldName = 'JobsBid'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewPossibleMatches: TcxGridDBColumn
        Caption = 'Possible Matches'
        DataBinding.FieldName = 'PossibleMatches'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewSiteCity: TcxGridDBColumn
        Caption = 'Site City'
        DataBinding.FieldName = 'SiteCity'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvOverviewLinkedContractorName: TcxGridDBColumn
        Caption = 'Linked Contractor Name'
        DataBinding.FieldName = 'LinkedContractorName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvOverviewCompanyType: TcxGridDBColumn
        Caption = 'Company Type'
        DataBinding.FieldName = 'CompanyType'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOverviewStatus: TcxGridDBColumn
        DataBinding.FieldName = 'Status'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOverviewPermitCount: TcxGridDBColumn
        Caption = 'Permit Count'
        DataBinding.FieldName = 'PermitCount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewLicense: TcxGridDBColumn
        DataBinding.FieldName = 'License'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOverviewArchitect: TcxGridDBColumn
        DataBinding.FieldName = 'Architect'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvOverviewAssignedSalesRep: TcxGridDBColumn
        Caption = 'Cab. Rep'
        DataBinding.FieldName = 'AssignedSalesRep'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewPermitsSalesRep: TcxGridDBColumn
        Caption = 'Permits Sales Rep'
        DataBinding.FieldName = 'PermitsSalesRep'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewJobNum: TcxGridDBColumn
        Caption = 'Linked Job #'
        DataBinding.FieldName = 'JobNum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOverviewPart: TcxGridDBColumn
        Caption = 'Linked Part'
        DataBinding.FieldName = 'Part'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvOverviewClosedDate: TcxGridDBColumn
        Caption = 'Closed Date'
        DataBinding.FieldName = 'ClosedDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOverviewClosedReason: TcxGridDBColumn
        Caption = 'Closed Reason'
        DataBinding.FieldName = 'ClosedReason'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
    end
    object lvOverview: TcxGridLevel
      GridView = tvOverview
    end
  end
  object pnlToolBar: TPanel [3]
    Left = 0
    Top = 0
    Width = 1430
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 3
    ExplicitWidth = 1426
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 395
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmPermitVolumeReport.imgList
      ParentColor = False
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
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdOverview
      end
      object btnResetGrid: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdOverview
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
      object btnCollapseAll: TPCTCollapseAll
        Left = 219
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdOverview
      end
      object btnExpandAll: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'btnExpandAll'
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
        ImageIndex = 19
        OnClick = btnExportClick
      end
      object ToolButton3: TToolButton
        Left = 344
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnDateRange: TToolButton
        Left = 352
        Top = 0
        Hint = 'Select a specified date range'
        ImageIndex = 10
        ParentShowHint = False
        ShowHint = True
        OnClick = btnDateRangeClick
      end
      object ToolButton7: TToolButton
        Left = 391
        Top = 0
        Width = 4
        Caption = 'ToolButton7'
        ImageIndex = 11
        Style = tbsSeparator
      end
    end
    object lblDateRange: TcxLabel
      Left = 421
      Top = 9
      Caption = 'Start Date: 1/1/2007 '
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      AnchorX = 475
      AnchorY = 18
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 578
    Top = 214
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 578
    Top = 270
  end
  inherited tmrCheckUpdate: TTimer
    Left = 578
    Top = 166
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 68
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdOverview
    PopupMenus = <>
    Left = 276
    Top = 164
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 276
    Top = 219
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
    Left = 760
    Top = 228
  end
  object JvCreateProcess: TJvCreateProcess
    WaitForTerminate = False
    Left = 762
    Top = 284
  end
  object dsOverview: TDataSource
    DataSet = qryOverview
    Left = 66
    Top = 272
  end
  object qryOverview: TFDQuery
    Connection = dmPermitVolumeReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      ''
      'SELECT '#9'ROW_NUMBER() OVER(ORDER BY P.ReportDate) AS FakeID'
      
        #9',CAST(CONVERT(VARCHAR(10),P.ReportDate,120) AS DATETIME) AS Rep' +
        'ortDate'
      #9',P.County'
      #9',P.PermitStatus'
      #9',P.NewRemodel'
      #9',P.WorkIncludes'
      #9',P.WorkValuation'
      
        #9',CAST(CONVERT(VARCHAR(10),P.DatePermitIssued,120) AS DATETIME) ' +
        'AS DatePermitIssued'
      #9',P.Rank_Test AS PermitRank'
      
        #9',(SELECT COUNT(*) FROM mpcs.dbo.PCJobData WHERE PermitID = P.ID' +
        ') AS JobsBid'
      #9',(SELECT COUNT(*) FROM mpcs.dbo.PCJobData JD'
      #9#9'INNER JOIN mpcs.dbo.customteamlog CTL ON CTL.jobnum = JD.ID'
      #9'WHERE JD.Part IN ('#39#39','#39'A'#39') AND JD.Sales_Initial <> '#39'PD'#39' AND'
      #9#9'JD.Job_Location = P.SiteCity AND'
      #9#9'CTL.Street_Num = P.SiteStreetNumber AND '
      #9#9'LEFT(CTL.Street_Name,1) = LEFT(P.SiteStreetName,1) AND'
      #9#9'ISNULL(JD.PermitID,0) <> P.ID) '
      
        #9'- (SELECT COUNT(*) FROM mpcs.dbo.NotPossibleMatches WHERE Permi' +
        'tID = P.ID) AS PossibleMatches'
      #9',P.SiteCity'
      #9',C.Name AS LinkedContractorName'
      #9',C.Customer_Type AS CompanyType'
      #9',CASE '
      #9#9'WHEN C.ID IS NOT NULL'
      #9#9#9'THEN C.AcctStatus'
      #9#9'WHEN P.ClosedDate IS NOT NULL'
      #9#9#9'THEN '#39'Closed'#39
      #9#9'END AS Status'
      #9',('
      #9#9'SELECT COUNT(*) AS Expr1'
      #9#9'FROM dbo.Permits'
      #9#9'WHERE (ContractorName = P.ContractorName)'
      #9#9') AS PermitCount'
      #9',P.License'
      #9',P.Architect'
      #9',CASE '
      #9#9'WHEN C.Sales_Person IS NOT NULL'
      #9#9#9'THEN C.Sales_Person'
      #9#9'ELSE P.SalesRep'
      #9#9'END AS AssignedSalesRep'
      #9',P.SalesRep AS PermitsSalesRep'
      #9',JD.JobNum'
      #9',JD.Part'
      
        #9',CAST(CONVERT(VARCHAR(10),P.ClosedDate,120) AS DATETIME) AS Clo' +
        'sedDate'
      #9',PCR.Description AS ClosedReason'
      ' '#9',DATEDIFF(dd,P.DatePermitIssued,P.ReportDate) AS DaysBetween'
      'FROM dbo.Permits AS P'
      
        #9'LEFT OUTER JOIN dbo.PermitAssignedTo AS PAT ON P.ID = PAT.Permi' +
        'tID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.AccountManagers AS AM ON AM.ID = PAT.A' +
        'ccountManagerID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.Contractor AS C ON C.ID = P.Contractor' +
        'ID'
      
        #9'LEFT OUTER JOIN dbo.PermitClosedReason AS PCR ON PCR.PermitClos' +
        'edReasonID = P.ClosedReasonID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.PCJobData AS JD ON P.LinkedJobID = JD.' +
        'ID'
      
        'WHERE CONVERT(VARCHAR(10),P.ReportDate,120) BETWEEN CONVERT(VARC' +
        'HAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      '')
    Left = 64
    Top = 216
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45108d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45291d
      end>
  end
end
