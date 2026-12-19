object frmWorkOrderJobs: TfrmWorkOrderJobs
  Left = 0
  Top = 0
  Caption = 'Work Order Jobs'
  ClientHeight = 798
  ClientWidth = 879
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
    Width = 879
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 861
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
        GridLink = grdWOJobs
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 49
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdWOJobs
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
        GridLink = grdWOJobs
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 270
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdWOJobs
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
      object btnNewWorkOrder: TToolButton
        Left = 368
        Top = 0
        Hint = 'New Work Order Job'
        Caption = 'New Work Order'
        ImageIndex = 37
        OnClick = btnNewWorkOrderClick
      end
    end
  end
  object grdWOJobs: TcxGrid
    Left = 0
    Top = 41
    Width = 879
    Height = 757
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 861
    object tvWOJobs: TcxGridDBTableView
      OnDblClick = tvWOJobsDblClick
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvWOJobsEditing
      DataController.DataSource = dsWOJobs
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvWOJobsJobNum
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvWOJobsPartsCount
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvWOJobsTasksCount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvWOJobsJobNum
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvWOJobsPartsCount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvWOJobsTasksCount
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmMfgQuantities.styOdder
      OnCustomDrawColumnHeader = tvWOJobsCustomDrawColumnHeader
      object tvWOJobsID: TcxGridDBColumn
        Caption = 'Job ID'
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
      object tvWOJobsJobNum: TcxGridDBColumn
        Caption = 'Job #'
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
      object tvWOJobsPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvWOJobsWONumber: TcxGridDBColumn
        Caption = 'WO #'
        DataBinding.FieldName = 'WONumber'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvWOJobsJobName: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvWOJobsSite_Ready_Date: TcxGridDBColumn
        Caption = 'Site Ready'
        DataBinding.FieldName = 'Site_Ready_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvWOJobsMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvWOJobsCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvWOJobsPlanned_Install_Date: TcxGridDBColumn
        Caption = 'Planned Install'
        DataBinding.FieldName = 'Planned_Install_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvWOJobsTotalPartQty: TcxGridDBColumn
        Caption = 'Total Part Qty'
        DataBinding.FieldName = 'TotalPartQty'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvWOJobsPartsCount: TcxGridDBColumn
        Caption = '# of Parts'
        DataBinding.FieldName = 'PartsCount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvWOJobsTasksCount: TcxGridDBColumn
        Caption = '# of Tasks'
        DataBinding.FieldName = 'TasksCount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvWOJobsClosed_by_Mfg: TcxGridDBColumn
        Caption = 'Closed by Mfg'
        DataBinding.FieldName = 'Closed_by_Mfg'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvWOJobsCreatedDate: TcxGridDBColumn
        Caption = 'Created Date'
        DataBinding.FieldName = 'CreatedDate'
        DataBinding.IsNullValueType = True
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
    object lvWOJobs: TcxGridLevel
      GridView = tvWOJobs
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
      Component = grdWOJobs
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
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
  object qryWOJobs: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9'JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Job_Name'#13#10#9',JD.Site' +
      '_Ready_Date'#13#10#9',JD.Mfg_Start'#13#10#9',JD.Committed_Delivery_Date'#13#10#9',JD.' +
      'Planned_Install_Date'#13#10#9',JD.Closed_by_Mfg'#13#10#9',JD.CreatedDate'#13#10#9',JI' +
      '.WONumber'#13#10#9',CASE WHEN (COUNT(DISTINCT MTQ.PartID)) = 0 THEN NUL' +
      'L ELSE COUNT(DISTINCT MTQ.PartID) END AS PartsCount'#13#10#9',CASE WHEN' +
      ' (COUNT(DISTINCT MTQ.Task_ID))= 0 THEN NULL ELSE COUNT(DISTINCT ' +
      'MTQ.Task_ID) END AS TasksCount'#13#10#9',(SELECT SUM(TotalPartQty) AS T' +
      'otalPartQty FROM _MfgPartsQty WHERE JobID = JD.ID) AS TotalPartQ' +
      'ty'#13#10'FROM PCJobData JD'#13#10#9'LEFT OUTER JOIN Manuf_Task_Quantities MT' +
      'Q ON MTQ.JobID = JD.ID'#13#10#9'LEFT OUTER JOIN _MfgJobInfo JI ON JI.Jo' +
      'bID = JD.ID'#13#10'WHERE JD.JobNum = 888 '#13#10'GROUP BY '#13#10#9'JD.ID'#13#10#9',JD.Job' +
      'Num'#13#10#9',JD.Part'#13#10#9',JD.Job_Name'#13#10#9',JD.Site_Ready_Date'#13#10#9',JD.Mfg_St' +
      'art'#13#10#9',JD.Committed_Delivery_Date'#13#10#9',JD.Planned_Install_Date'#13#10#9',' +
      'JD.Closed_by_Mfg'#13#10#9',JD.CreatedDate'#13#10#9',JI.WONumber'
    Parameters = <>
    Left = 112
    Top = 152
  end
  object dsWOJobs: TDataSource
    DataSet = qryWOJobs
    Left = 112
    Top = 208
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 116
    Top = 263
  end
end
