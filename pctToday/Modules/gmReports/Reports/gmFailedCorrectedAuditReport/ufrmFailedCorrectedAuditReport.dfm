inherited frmFailedCorrectedAuditReport: TfrmFailedCorrectedAuditReport
  Left = 1980
  Top = 25
  Caption = 'Failed/Corrected Audit Report'
  ClientHeight = 814
  ClientWidth = 1469
  Position = poMainFormCenter
  ExplicitWidth = 1483
  ExplicitHeight = 854
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 795
    Width = 1469
    ExplicitTop = 794
    ExplicitWidth = 1465
  end
  object cxTabControl1: TcxTabControl [1]
    Left = 0
    Top = 41
    Width = 1469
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
      'Date Range - By Year')
    OnChange = cxTabControl1Change
    ExplicitWidth = 1465
    ClientRectBottom = 24
    ClientRectLeft = 4
    ClientRectRight = 1465
    ClientRectTop = 24
  end
  object grdOverview: TcxGrid [2]
    Left = 0
    Top = 65
    Width = 1469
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
    ExplicitWidth = 1465
    ExplicitHeight = 729
    object tvOverview: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      FilterBox.Visible = fvAlways
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsOverview
      DataController.KeyFieldNames = 'ID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvOverviewJobNum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvOverviewJobNum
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
      Styles.ContentOdd = dmFailedCorrectedAuditReport.styOddRow
      OnCustomDrawColumnHeader = tvOverviewCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvOverviewCustomDrawGroupCell
      object tvOverviewID: TcxGridDBColumn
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
      object tvOverviewProductID: TcxGridDBColumn
        DataBinding.FieldName = 'ProductID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewProductLineID: TcxGridDBColumn
        Caption = 'Product Line ID'
        DataBinding.FieldName = 'ProductLineID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewProductLine: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLine'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvOverviewProductLineStylesGetContentStyle
        Width = 90
      end
      object tvOverviewJobNum: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvOverviewContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvOverviewBuyer: TcxGridDBColumn
        DataBinding.FieldName = 'Buyer'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvOverviewOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvOverviewJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvOverviewProdSalesRep: TcxGridDBColumn
        Caption = 'Prod. Sales Rep'
        DataBinding.FieldName = 'ProdSalesRep'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewScoredDate: TcxGridDBColumn
        Caption = 'Date'
        DataBinding.FieldName = 'ScoredDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvOverviewType: TcxGridDBColumn
        DataBinding.FieldName = 'Type'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOverviewSortOrder: TcxGridDBColumn
        Caption = 'Number'
        DataBinding.FieldName = 'SortOrder'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvOverviewScore: TcxGridDBColumn
        DataBinding.FieldName = 'Score'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 107
      end
    end
    object lvOverview: TcxGridLevel
      GridView = tvOverview
    end
  end
  object pnlToolBar: TPanel [3]
    Left = 0
    Top = 0
    Width = 1469
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 3
    ExplicitWidth = 1465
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
      Images = dmFailedCorrectedAuditReport.imgList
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
      Left = 525
      Top = 12
      Caption = 'Start Date: 1/1/2007 '
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      AnchorX = 579
      AnchorY = 21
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
    Connection = dmFailedCorrectedAuditReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'SELECT '
      #9'L.ID'
      #9',L.ProductID'
      #9',PL.ProductLine'
      #9',L.JobID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',C.Name AS Contractor'
      #9',JD.Buyer'
      #9',JD.Owner'
      #9',JD.Job_Name'
      #9',P.SalesRep AS ProdSalesRep'
      #9',CAST(CAST(L.ScoredDate AS DATE) AS DATETIME) AS ScoredDate'
      #9',CASE '
      #9#9'WHEN L.Stage = '#39'Bid'#39' THEN '#39'01 - Bid'#39
      #9#9'WHEN L.Stage = '#39'Sold'#39' THEN '#39'02 - Sold'#39
      #9#9'WHEN L.Stage = '#39'Finalized'#39' THEN '#39'03 - Finalized'#39' '
      #9'END AS [Type]'
      #9',T.SortOrder'
      #9',T.Description'
      #9',L.Score'
      'FROM ProductLineAuditLog L'
      #9'INNER JOIN ProductLineAuditTemplate T ON T.ID = L.AuditID'
      #9'INNER JOIN PCJobData JD ON JD.ID = L.JobID'
      #9'INNER JOIN ProductLine PL ON PL.ProductLine = L.ProductLine'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'INNER JOIN '
      #9#9'('
      
        #9#9'SELECT ID, Sales_Initial AS SalesRep, 1 AS ProductLineID FROM ' +
        'PCJobData'
      #9#9'UNION ALL'
      #9#9'SELECT ID, SalesRep, 2 AS ProductLineID FROM Appliance_Jobs'
      #9#9'UNION ALL'
      #9#9'SELECT ID, SalesRep, 3 AS ProductLineID FROM CounterTop_Jobs'
      #9#9'UNION ALL'
      #9#9'SELECT ID, SalesRep, 4 AS ProductLineID FROM Floor_Jobs'
      #9#9'UNION ALL'
      #9#9'SELECT ID, SalesRep, 5 AS ProductLineID FROM Tile_Jobs'
      #9#9'UNION ALL'
      #9#9'SELECT ID, SalesRep, 6 AS ProductLineID FROM Wood_Jobs'
      #9#9'UNION ALL'
      #9#9'SELECT ID, SalesRep, 7 AS ProductLineID FROM Carpet_Jobs'
      #9#9'UNION ALL'
      #9#9'SELECT ID, SalesRep, 8 AS ProductLineID FROM Window_Jobs'
      #9#9'UNION ALL'
      #9#9'SELECT ID, SalesRep, 9 AS ProductLineID FROM Design_Jobs'
      #9#9') P ON P.ID = L.ProductID AND P.ProductLineID = PL.ID'
      
        'WHERE CONVERT(VARCHAR(10),L.ScoredDate,120) BETWEEN CONVERT(VARC' +
        'HAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      #9'AND '
      #9'L.ID IN ('
      #9'SELECT ID'
      #9'FROM dbo.[ProductLineAuditLog] AS CLG'
      #9'WHERE ID IN ('
      #9#9#9#9'SELECT MAX(ID) AS MaxID'
      #9#9#9#9'FROM dbo.[ProductLineAuditLog] AS CL2'
      #9#9#9#9'WHERE (CL2.JobID = L.JobID)'
      #9#9#9#9#9'AND (CL2.ProductLine = L.ProductLine)'
      #9#9#9#9#9'AND (CL2.Score IN ('#39'Fail'#39','#39'Corrected'#39'))'
      #9#9#9#9'GROUP BY JobID, ProductLine'
      #9#9#9#9'))')
    Left = 64
    Top = 216
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
end
