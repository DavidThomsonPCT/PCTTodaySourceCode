object frmMockUpJobs: TfrmMockUpJobs
  Left = 0
  Top = 0
  Caption = 'Mock-Up Jobs'
  ClientHeight = 798
  ClientWidth = 818
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 818
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 879
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 424
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmMfgQuantities.imgList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object PCTRefreshButton1: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'PCTRefreshButton1'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdMockUpJobs
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 49
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdMockUpJobs
      end
      object ToolButton3: TToolButton
        Left = 90
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object PCTPrint1: TPCTPrint
        Left = 98
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 139
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 180
        Top = 0
        Hint = 'Page Setup'
        Caption = 'PCTPageSetup1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton2: TToolButton
        Left = 221
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 229
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdMockUpJobs
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 270
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdMockUpJobs
      end
      object ToolButton4: TToolButton
        Left = 311
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnExportExcel: TToolButton
        Left = 319
        Top = 0
        Hint = 'Export to Excel'
        ImageIndex = 15
        ParentShowHint = False
        ShowHint = True
        OnClick = btnExportExcelClick
      end
      object ToolButton5: TToolButton
        Left = 360
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 11
        Style = tbsSeparator
      end
      object btnNewMockUp: TToolButton
        Left = 368
        Top = 0
        Hint = 'New Mock-Up Job'
        Caption = 'New Work Order'
        ImageIndex = 37
        OnClick = btnNewMockUpClick
      end
    end
  end
  object grdMockUpJobs: TcxGrid
    Left = 0
    Top = 41
    Width = 818
    Height = 757
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 879
    object tvMockUpJobs: TcxGridDBTableView
      OnDblClick = tvMockUpJobsDblClick
      OnEditing = tvMockUpJobsEditing
      DataController.DataSource = dsMockUpJobs
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvMockUpJobsJobNum
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvMockUpJobsPartsCount
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvMockUpJobsTasksCount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvMockUpJobsJobNum
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvMockUpJobsPartsCount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvMockUpJobsTasksCount
        end>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmMfgQuantities.styOdder
      OnCustomDrawColumnHeader = tvMockUpJobsCustomDrawColumnHeader
      object tvMockUpJobsID: TcxGridDBColumn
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
      object tvMockUpJobsJobNum: TcxGridDBColumn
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
      object tvMockUpJobsPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMockUpJobsJobName: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvMockUpJobsSite_Ready_Date: TcxGridDBColumn
        Caption = 'Site Ready'
        DataBinding.FieldName = 'Site_Ready_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvMockUpJobsMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvMockUpJobsCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvMockUpJobsPlanned_Install_Date: TcxGridDBColumn
        Caption = 'Planned Install'
        DataBinding.FieldName = 'Planned_Install_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvMockUpJobsTotalPartQty: TcxGridDBColumn
        Caption = 'Total Part Qty'
        DataBinding.FieldName = 'TotalPartQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMockUpJobsPartsCount: TcxGridDBColumn
        Caption = '# of Parts'
        DataBinding.FieldName = 'PartsCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMockUpJobsTasksCount: TcxGridDBColumn
        Caption = '# of Tasks'
        DataBinding.FieldName = 'TasksCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMockUpJobsClosed_by_Mfg: TcxGridDBColumn
        Caption = 'Closed by Mfg'
        DataBinding.FieldName = 'Closed_by_Mfg'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvMockUpJobsCreatedDate: TcxGridDBColumn
        Caption = 'Created Date'
        DataBinding.FieldName = 'CreatedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soDescending
        Width = 70
      end
    end
    object lvMockUpJobs: TcxGridLevel
      GridView = tvMockUpJobs
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 296
    Top = 130
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdMockUpJobs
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
        'Work Order jobs')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45642.361164606480000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object qryMockUpJobs: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9'JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Job_Name'#13#10#9',JD.Site' +
      '_Ready_Date'#13#10#9',JD.Mfg_Start'#13#10#9',JD.Committed_Delivery_Date'#13#10#9',JD.' +
      'Planned_Install_Date'#13#10#9',JD.Closed_by_Mfg'#13#10#9',JD.CreatedDate'#13#10#9',CA' +
      'SE WHEN (COUNT(DISTINCT MTQ.PartID)) = 0 THEN NULL ELSE COUNT(DI' +
      'STINCT MTQ.PartID) END AS PartsCount'#13#10#9',CASE WHEN (COUNT(DISTINC' +
      'T MTQ.Task_ID))= 0 THEN NULL ELSE COUNT(DISTINCT MTQ.Task_ID) EN' +
      'D AS TasksCount'#13#10#9',(SELECT SUM(TotalPartQty) AS TotalPartQty FRO' +
      'M _MfgPartsQty WHERE JobID = JD.ID) AS TotalPartQty'#13#10'FROM PCJobD' +
      'ata JD'#13#10#9'LEFT OUTER JOIN Manuf_Task_Quantities MTQ ON MTQ.JobID ' +
      '= JD.ID'#13#10#9'LEFT OUTER JOIN _MfgJobInfo JI ON JI.JobID = JD.ID'#13#10'WH' +
      'ERE JD.JobNum = 777'#13#10'GROUP BY '#13#10#9'JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10 +
      #9',JD.Job_Name'#13#10#9',JD.Site_Ready_Date'#13#10#9',JD.Mfg_Start'#13#10#9',JD.Commit' +
      'ted_Delivery_Date'#13#10#9',JD.Planned_Install_Date'#13#10#9',JD.Closed_by_Mfg' +
      #13#10#9',JD.CreatedDate'#13#10
    Parameters = <>
    Left = 112
    Top = 152
  end
  object dsMockUpJobs: TDataSource
    DataSet = qryMockUpJobs
    Left = 112
    Top = 208
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 116
    Top = 263
  end
end
