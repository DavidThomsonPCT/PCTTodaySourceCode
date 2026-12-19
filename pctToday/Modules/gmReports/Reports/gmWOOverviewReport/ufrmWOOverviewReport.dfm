inherited frmWOOverviewReport: TfrmWOOverviewReport
  Left = 1980
  Top = 25
  Caption = 'WO Overview Report'
  ClientHeight = 718
  ClientWidth = 1099
  Position = poMainFormCenter
  WindowState = wsMaximized
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1117
  ExplicitHeight = 759
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 699
    Width = 1099
    ExplicitTop = 699
    ExplicitWidth = 1099
  end
  object cxTabControl1: TcxTabControl [1]
    Left = 0
    Top = 41
    Width = 1099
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
    ClientRectBottom = 24
    ClientRectLeft = 4
    ClientRectRight = 1095
    ClientRectTop = 24
  end
  object grdOverview: TcxGrid [2]
    Left = 0
    Top = 65
    Width = 1099
    Height = 634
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
      FilterBox.Visible = fvAlways
      DataController.DataSource = dsOverview
      DataController.KeyFieldNames = 'JobID'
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
          Column = tvOverviewAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvOverviewMiscChargeAmount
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
          Column = tvOverviewAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvOverviewMiscChargeAmount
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
      Styles.ContentOdd = dmWOOverviewReport.styOddRow
      OnCustomDrawColumnHeader = tvOverviewCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvOverviewCustomDrawGroupCell
      object tvOverviewJobID: TcxGridDBColumn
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
      object tvOverviewProductID: TcxGridDBColumn
        DataBinding.FieldName = 'ProductID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvOverviewProductLineID: TcxGridDBColumn
        Caption = 'Product Line ID'
        DataBinding.FieldName = 'ProductLineID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewJobNum: TcxGridDBColumn
        Caption = 'Job#'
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
      object tvOverviewPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvOverviewProductline: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'Productline'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvOverviewProductlineStylesGetContentStyle
        Width = 96
      end
      object tvOverviewContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Builder'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvOverviewJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvOverviewWOID: TcxGridDBColumn
        Caption = 'WO#'
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewStage: TcxGridDBColumn
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 160
      end
      object tvOverviewTypeID: TcxGridDBColumn
        Caption = 'WO Type ID'
        DataBinding.FieldName = 'TypeID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvPOsWOType: TcxGridDBColumn
        Caption = 'WO Type'
        DataBinding.FieldName = 'WOType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvOverviewDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
      object tvOverviewBillable: TcxGridDBColumn
        DataBinding.FieldName = 'Billable'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewAmount: TcxGridDBColumn
        Caption = 'WO Amount'
        DataBinding.FieldName = 'Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOverviewMiscChargeAmount: TcxGridDBColumn
        Caption = 'Misc Charge Amount'
        DataBinding.FieldName = 'MiscChargeAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOverviewReportDate: TcxGridDBColumn
        Caption = 'Report Date'
        DataBinding.FieldName = 'ReportDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        DateTimeGrouping = dtgByDateAndTime
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvOverviewBuilder: TcxGridDBColumn
        DataBinding.FieldName = 'Builder'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvOverviewLoginDate: TcxGridDBColumn
        Caption = 'Login Date'
        DataBinding.FieldName = 'LoginDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvOverviewLoginBy: TcxGridDBColumn
        Caption = 'Login By'
        DataBinding.FieldName = 'LoginBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewProcessedDate: TcxGridDBColumn
        Caption = 'Processed Date'
        DataBinding.FieldName = 'ProcessedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvOverviewProcessedBy: TcxGridDBColumn
        Caption = 'Processed By'
        DataBinding.FieldName = 'ProcessedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewStartDate: TcxGridDBColumn
        Caption = 'Start Date'
        DataBinding.FieldName = 'StartDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvOverviewStartBy: TcxGridDBColumn
        Caption = 'Start By'
        DataBinding.FieldName = 'StartBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewCompleteDate: TcxGridDBColumn
        Caption = 'Complete Date'
        DataBinding.FieldName = 'CompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvOverviewCompleteBy: TcxGridDBColumn
        Caption = 'Complete By'
        DataBinding.FieldName = 'CompleteBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
    end
    object lvOverview: TcxGridLevel
      GridView = tvOverview
    end
  end
  object pnlToolBar: TPanel [3]
    Left = 0
    Top = 0
    Width = 1099
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 3
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 516
      Height = 38
      Align = alNone
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmWOOverviewReport.imgList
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
      object lblDateRange: TcxLabel
        Left = 391
        Top = 0
        AutoSize = False
        Caption = 'Start Date: 1/1/2007 '
        ParentColor = False
        Style.Color = clBtnFace
        Style.LookAndFeel.Kind = lfUltraFlat
        StyleDisabled.LookAndFeel.Kind = lfUltraFlat
        StyleFocused.LookAndFeel.Kind = lfUltraFlat
        StyleHot.LookAndFeel.Kind = lfUltraFlat
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        TabOrder = 0
        Height = 38
        Width = 117
        AnchorX = 450
        AnchorY = 19
      end
      object ToolButton7: TToolButton
        Left = 508
        Top = 0
        Width = 8
        Caption = 'ToolButton7'
        ImageIndex = 11
        Style = tbsSeparator
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 618
    Top = 6
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 650
    Top = 6
  end
  inherited tmrCheckUpdate: TTimer
    Left = 586
    Top = 6
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 172
    Top = 216
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdOverview
    PopupMenus = <>
    Left = 428
    Top = 188
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 428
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
    Left = 680
    Top = 4
  end
  object JvCreateProcess: TJvCreateProcess
    WaitForTerminate = False
    Left = 714
    Top = 4
  end
  object dsOverview: TDataSource
    DataSet = qryOverview
    Left = 50
    Top = 224
  end
  object qryOverview: TADODataSet
    Connection = dmWOOverviewReport.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @STARTDATE DATETIME = :StartDate'#13#10'DECLARE @ENDDATE DATET' +
      'IME = :EndDate'#13#10#13#10'SELECT '#13#10#9'WO.ID'#13#10#9',WO.JobID'#13#10#9',WO.ProductID'#13#10#9 +
      ',WO.ProductLineID'#13#10#9',PL.ProductLine'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',J' +
      'D.Builder'#13#10#9',JD.Job_Name'#13#10#9',WO.TypeID'#13#10#9',WT.Description AS WOTyp' +
      'e'#13#10#9',WO.Description'#13#10#9',WO.Billable'#13#10#9',WO.Amount'#13#10#9',(SELECT SUM(A' +
      'mount) FROM _MTO_PurchaseOrders WHERE WOID = WO.ID AND WO.TypeID' +
      ' = 3) as MiscChargeAmount'#13#10#9',CAST(CAST(WOI.ReportDate AS DATE) A' +
      'S DATETIME) AS ReportDate'#13#10#9',WO.LoginDate'#13#10#9',WO.LoginBy'#13#10#9',WO.Pr' +
      'ocessedDate'#13#10#9',WO.ProcessedBy'#13#10#9',WO.StartDate'#13#10#9',WO.StartBy'#13#10#9',W' +
      'O.CompleteDate'#13#10#9',WO.CompleteBy'#13#10#9',WOI.Stage'#13#10'FROM ProductWorkOr' +
      'ders WO'#13#10#9'INNER JOIN '#13#10#9'('#13#10#9'SELECT ID'#13#10#9#9','#39'6 - Cancelled'#39' AS Sta' +
      'ge'#13#10#9#9',CancelledDate AS ReportDate'#13#10#9'FROM ProductWorkOrders '#13#10#9'W' +
      'HERE CancelledDate IS NOT NULL'#13#10#9'UNION ALL'#13#10#9'SELECT ID'#13#10#9#9','#39'5 - ' +
      'Complete'#39' AS Stage'#13#10#9#9',CompleteDate AS ReportDate'#13#10#9'FROM Product' +
      'WorkOrders '#13#10#9'WHERE CompleteDate IS NOT NULL'#13#10#9'UNION ALL'#13#10#9'SELEC' +
      'T ID'#13#10#9#9','#39'4 - Started'#39' AS Stage'#13#10#9#9',StartDate AS ReportDate'#13#10#9'FR' +
      'OM ProductWorkOrders '#13#10#9'WHERE StartDate IS NOT NULL'#13#10#9'UNION ALL'#13 +
      #10#9'SELECT ID'#13#10#9#9','#39'3 - Ready To Schedule'#39' AS Stage'#13#10#9#9',ReadyToSche' +
      'duleDate AS ReportDate'#13#10#9'FROM ProductWorkOrders '#13#10#9'WHERE ReadyTo' +
      'ScheduleDate IS NOT NULL'#13#10#9'UNION ALL'#13#10#9'SELECT ID'#13#10#9#9','#39'2 - Proces' +
      'sed'#39' AS Stage'#13#10#9#9',ProcessedDate AS ReportDate'#13#10#9'FROM ProductWork' +
      'Orders '#13#10#9'WHERE ProcessedDate IS NOT NULL'#13#10#9'UNION ALL'#13#10#9'SELECT I' +
      'D'#13#10#9#9','#39'1 - Requested'#39' AS Stage'#13#10#9#9',LoginDate AS ReportDate'#13#10#9'FRO' +
      'M ProductWorkOrders '#13#10#9'WHERE LoginDate IS NOT NULL'#13#10#9') WOI ON WO' +
      '.ID = WOI.ID'#13#10#9'LEFT OUTER JOIN ProductLine PL ON PL.ID = WO.Prod' +
      'uctLineID'#13#10#9'LEFT OUTER JOIN (SELECT JDI.ID, JDI.JobNum, JDI.Part' +
      ', C.Name AS Builder, JDI.Job_Name FROM PCJobData JDI LEFT OUTER ' +
      'JOIN Contractor C ON C.ID = JDI.ContractorID) JD ON JD.ID = WO.J' +
      'obID'#13#10#9'LEFT OUTER JOIn ProductWOType WT ON WT.ID = WO.TypeID'#13#10'WH' +
      'ERE CONVERT(VARCHAR(10),WOI.ReportDate,120) '#13#10#9'BETWEEN CONVERT(V' +
      'ARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)' +
      #13#10
    Parameters = <
      item
        Name = 'StartDate'
        Attributes = [paNullable]
        DataType = ftDateTime
        NumericScale = 3
        Precision = 23
        Size = 16
        Value = 44927d
      end
      item
        Name = 'EndDate'
        Attributes = [paNullable]
        DataType = ftDateTime
        NumericScale = 3
        Precision = 23
        Size = 16
        Value = 45291d
      end>
    Left = 48
    Top = 176
  end
end
