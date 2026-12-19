object frmProjectForecast: TfrmProjectForecast
  Left = 0
  Top = 0
  Caption = 'Project Forecast'
  ClientHeight = 817
  ClientWidth = 892
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 15
  object grdForecast: TcxGrid
    Left = 0
    Top = 41
    Width = 892
    Height = 776
    Align = alClient
    TabOrder = 0
    object tvForecast: TcxGridDBTableView
      OnDblClick = tvForecastDblClick
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvForecastEditing
      DataController.DataSource = dsForecast
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvForecastBuilderName
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvForecastJobsNotShippedCount
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvForecastJobsShippedCount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvForecastForecastFinalizedAmount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvForecastBuilderName
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvForecastJobsNotShippedCount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvForecastJobsShippedCount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvForecastForecastFinalizedAmount
        end>
      DataController.Summary.SummaryGroups = <>
      NewItemRow.InfoText = 'Click here to add a new Type'
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProductionLotsForecast.styOddRow
      OnCustomDrawColumnHeader = tvForecastCustomDrawColumnHeader
      object tvForecastID: TcxGridDBColumn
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
      object tvForecastBuilderID: TcxGridDBColumn
        DataBinding.FieldName = 'BuilderID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvForecastBuilderName: TcxGridDBColumn
        Caption = 'Builder Name'
        DataBinding.FieldName = 'BuilderName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvForecastProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvForecastJobsNotShippedCount: TcxGridDBColumn
        Caption = '# of Jobs Not Shipped'
        DataBinding.FieldName = 'JobsNotShippedCount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvForecastJobsShippedCount: TcxGridDBColumn
        Caption = '# of Jobs Shipped'
        DataBinding.FieldName = 'JobsShippedCount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvForecastStartMonth: TcxGridDBColumn
        Caption = 'Project Start'
        DataBinding.FieldName = 'StartMonth'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvForecastForecastFinalizedAmount: TcxGridDBColumn
        Caption = 'Forecast Finalized Amount'
        DataBinding.FieldName = 'ForecastFinalizedAmount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvForecastForecastUnitsPerMonth: TcxGridDBColumn
        Caption = 'Forecast Units Per Month'
        DataBinding.FieldName = 'ForecastUnitsPerMonth'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvForecastProjectType: TcxGridDBColumn
        Caption = 'Project Type'
        DataBinding.FieldName = 'ProjectType'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvForecastStatus: TcxGridDBColumn
        DataBinding.FieldName = 'Status'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object lvForecast: TcxGridLevel
      Caption = 'Type'
      GridView = tvForecast
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 892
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
      Images = dmProductionLotsForecast.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdForecast
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdForecast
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
      end
      object btnPreview: TPCTPrintPreview
        Left = 125
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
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
        GridLink = grdForecast
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdForecast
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
    end
    object btnUpdateForecast: TButton
      Left = 704
      Top = 9
      Width = 155
      Height = 25
      Caption = 'Update Past Project Start'
      TabOrder = 1
      OnClick = btnUpdateForecastClick
    end
  end
  object qryForecast: TFDQuery
    Connection = dmProductionLotsForecast.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT '
      #9'P.ID'
      #9',P.BuilderID'
      #9',C.Name As BuilderName'
      #9',P.ProjectName'
      ' '#9',(SELECT COUNT(*) '
      #9'  FROM PCJobData JD '
      #9'  WHERE JD.ProjectID = P.ID AND '
      #9#9'JD.Sales_Initial = '#39'PD'#39' AND '
      #9#9'JD.Part IN ('#39'A'#39','#39#39') AND '
      #9#9'JD.Approved_Sales IS NOT NULL AND '
      #9#9'JD.Shipped IS NULL) AS JobsNotShippedCount '#9
      ' '#9',(SELECT COUNT(*) '
      #9'  FROM PCJobData JD '
      #9'  WHERE JD.ProjectID = P.ID AND '
      #9#9'JD.Sales_Initial = '#39'PD'#39' AND '
      #9#9'JD.Part IN ('#39'A'#39','#39#39') AND '
      #9#9'JD.Approved_Sales IS NOT NULL AND '
      #9#9'JD.Shipped IS NOT NULL) AS JobsShippedCount '#9
      #9',P.StartMonth'
      #9',P.ForecastFinalizedAmount'
      #9',P.ForecastUnitsPerMonth'
      #9',P.ProjectType'
      #9',ISNULL(P.Status,'#39'Active'#39') AS Status'
      'FROM ProductProjects P'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = P.BuilderID'
      ''
      '')
    Left = 96
    Top = 153
  end
  object dsForecast: TDataSource
    DataSet = qryForecast
    Left = 96
    Top = 209
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 400
    Top = 4
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdForecast
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Production Project Forecast')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45475.600830879630000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel File|*.xls|All Files|*.*'
    Left = 272
    Top = 184
  end
  object spRecalculateForecastShipDates: TFDStoredProc
    Connection = dmProductionLotsForecast.conMPCS
    StoredProcName = 'mpcs.dbo.spRecalculateForecastShipDates'
    Left = 704
    Top = 176
    ParamData = <
      item
        Position = 1
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        ParamType = ptResult
      end>
  end
end
