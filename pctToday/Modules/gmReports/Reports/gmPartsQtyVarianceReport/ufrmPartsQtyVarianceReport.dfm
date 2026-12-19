inherited frmPartsQtyVarianceReport: TfrmPartsQtyVarianceReport
  Left = 1980
  Top = 25
  Caption = 'Parts Qty Variance Report'
  ClientHeight = 785
  ClientWidth = 874
  Position = poMainFormCenter
  WindowState = wsMaximized
  ExplicitWidth = 888
  ExplicitHeight = 825
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 766
    Width = 874
    ExplicitTop = 765
    ExplicitWidth = 870
  end
  object cxTabControl1: TcxTabControl [1]
    Left = 0
    Top = 41
    Width = 874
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
    ExplicitWidth = 870
    ClientRectBottom = 24
    ClientRectLeft = 4
    ClientRectRight = 870
    ClientRectTop = 24
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 874
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 2
    ExplicitWidth = 870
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
      Images = dmPartsQtyVarianceReport.imgList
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
        GridLink = grdReport
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdReport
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
      AnchorX = 455
      AnchorY = 16
    end
  end
  object grdReport: TcxGrid [3]
    Left = 0
    Top = 65
    Width = 874
    Height = 701
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.NativeStyle = False
    LookAndFeel.ScrollbarMode = sbmClassic
    LookAndFeel.SkinName = ''
    ExplicitWidth = 870
    ExplicitHeight = 700
    object tvReport: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvReportEditing
      DataController.DataSource = dsReport
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvReportJobNum
        end
        item
          Format = ',0.0%;-,0.0%'
          Kind = skAverage
          Position = spFooter
          Column = tvReportVariance
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Position = spFooter
          Column = tvReportActualPartQty
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Position = spFooter
          Column = tvReportEstimatePartQty
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvReportJobNum
        end
        item
          Format = ',0.0%;,-,0.0%'
          Kind = skAverage
          Column = tvReportVariance
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Column = tvReportActualPartQty
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Column = tvReportEstimatePartQty
        end>
      DataController.Summary.SummaryGroups = <>
      DataController.Summary.OnAfterSummary = tvReportDataControllerSummaryAfterSummary
      DataController.OnCompare = tvReportDataControllerCompare
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmPartsQtyVarianceReport.styOddRow
      OnCustomDrawColumnHeader = tvReportCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvReportCustomDrawGroupCell
      object tvReportJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReportJobNum: TcxGridDBColumn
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
      object tvReportPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvReportMfgStart: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvReportConstructionType: TcxGridDBColumn
        Caption = 'Construction Style'
        DataBinding.FieldName = 'ConstructionType'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 86
      end
      object tvReportCADTool: TcxGridDBColumn
        Caption = 'CAD Tool'
        DataBinding.FieldName = 'CADTool'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvReportPartID: TcxGridDBColumn
        DataBinding.FieldName = 'PartID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReportPartDescription: TcxGridDBColumn
        Caption = 'Part Description'
        DataBinding.FieldName = 'PartDescription'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 255
      end
      object tvReportActualPartQty: TcxGridDBColumn
        Caption = 'Actual'
        DataBinding.FieldName = 'ActualPartQty'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvReportEstimatePartQty: TcxGridDBColumn
        Caption = 'Estimate'
        DataBinding.FieldName = 'EstimatePartQty'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvReportVariance: TcxGridDBColumn
        DataBinding.FieldName = 'Variance'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0%;-,0.0%'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
    end
    object lvReport: TcxGridLevel
      GridView = tvReport
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 410
    Top = 134
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 442
    Top = 134
  end
  inherited tmrCheckUpdate: TTimer
    Left = 378
    Top = 134
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 84
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    PopupMenus = <>
    Left = 572
    Top = 36
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 612
    Top = 35
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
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
    Left = 472
    Top = 132
  end
  object JvCreateProcess: TJvCreateProcess
    WaitForTerminate = False
    Left = 346
    Top = 132
  end
  object dsReport: TDataSource
    DataSet = qryReport
    Left = 66
    Top = 328
  end
  object qryReport: TFDQuery
    Connection = dmPartsQtyVarianceReport.conMPCS
    SQL.Strings = (
      '--SELECT ID, JobNum, Part FROM PCJobData WHERE JobNum = 43326'
      'SELECT  JD.ID AS JobID'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',JD.Mfg_Start'
      #9#9',JD.CADTool'
      #9#9',AQ.PartID'
      #9#9',AQ.TotalPartQty AS ActualPartQty'
      #9#9',EQ.TotalPartQty AS EstimatePartQty'
      
        #9#9',CASE WHEN AQ.TotalPartQty = 0 THEN 0 ELSE ((EQ.TotalPartQty/A' +
        'Q.TotalPartQty)-1)*100 END AS Variance '
      #9#9',P.Part AS PartDescription'
      #9#9',P.ConstructionType'
      'FROM PCJobData JD'
      #9'INNER JOIN _MfgPartsQty AQ ON AQ.JobID = JD.ID'
      
        #9'INNER JOIN _MfgPartsQty_Estimate EQ ON EQ.JobID = JD.ID AND EQ.' +
        'PartID = AQ.PartID'
      #9'INNER JOIN _vMfgAllParts P ON P.PartID = AQ.PartID'
      
        'WHERE (CONVERT(VARCHAR(10),JD.Mfg_Start,101) BETWEEN :StartDate ' +
        'AND :EndDate)'
      #9#9'AND (JD.JobNum NOT LIKE '#39'999'#39')'
      #9#9'AND (JD.Part <> '#39'S'#39' AND JD.Part NOT LIKE'#39'%R%'#39')'
      #9#9'AND  P.ConstructionTypeID IN (1,2)'
      'ORDER BY JD.Mfg_Start'
      #9#9',JD.ID'
      ''
      '')
    Left = 64
    Top = 264
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 44562d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45291d
      end>
  end
end
