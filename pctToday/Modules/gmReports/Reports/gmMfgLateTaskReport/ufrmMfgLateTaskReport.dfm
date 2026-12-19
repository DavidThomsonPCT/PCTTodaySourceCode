inherited frmMfgLateTaskReport: TfrmMfgLateTaskReport
  Left = 2071
  Top = 189
  Caption = 'Manufacturing Late Task Report'
  ClientHeight = 752
  ClientWidth = 1542
  Position = poMainFormCenter
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 733
    Width = 1542
  end
  object cxGrid1: TcxGrid [1]
    Left = 0
    Top = 65
    Width = 1542
    Height = 668
    Align = alClient
    TabOrder = 1
    LookAndFeel.ScrollbarMode = sbmClassic
    ExplicitWidth = 1245
    object gvMfgLateTaskReport: TcxGridDBTableView
      Navigator.Buttons.First.Visible = True
      Navigator.Buttons.PriorPage.Visible = True
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.Next.Visible = True
      Navigator.Buttons.NextPage.Visible = True
      Navigator.Buttons.Last.Visible = True
      Navigator.Buttons.Insert.Visible = True
      Navigator.Buttons.Append.Visible = False
      Navigator.Buttons.Delete.Visible = True
      Navigator.Buttons.Edit.Visible = True
      Navigator.Buttons.Post.Visible = True
      Navigator.Buttons.Cancel.Visible = True
      Navigator.Buttons.Refresh.Visible = True
      Navigator.Buttons.SaveBookmark.Visible = True
      Navigator.Buttons.GotoBookmark.Visible = True
      Navigator.Buttons.Filter.Visible = True
      DataController.DataSource = dsReport
      DataController.KeyFieldNames = 'ManufLateTasksID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = gvMfgLateTaskReportJobNum
        end
        item
          Kind = skSum
          Position = spFooter
          Column = gvMfgLateTaskReportBaseline_Remaining
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          Column = gvMfgLateTaskReportJobNum
        end
        item
          Kind = skSum
          Column = gvMfgLateTaskReportBaseline_Remaining
        end>
      DataController.OnCompare = gvMfgLateTaskReportDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsSelection.CellSelect = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmMfgLateTaskReport.styOddRow
      OnCustomDrawColumnHeader = gvMfgLateTaskReportCustomDrawColumnHeader
      OnCustomDrawGroupCell = gvMfgLateTaskReportCustomDrawGroupCell
      object gvMfgLateTaskReportManufLateTasksID: TcxGridDBColumn
        Caption = 'Mfg Late Task ID'
        DataBinding.FieldName = 'ManufLateTasksID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object gvMfgLateTaskReportJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 54
      end
      object gvMfgLateTaskReportJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 48
      end
      object gvMfgLateTaskReportPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object gvMfgLateTaskReportWONum: TcxGridDBColumn
        Caption = 'WO #'
        DataBinding.FieldName = 'WONum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvMfgLateTaskReportContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 145
      end
      object gvMfgLateTaskReportJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 193
      end
      object gvMfgLateTaskReportMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvMfgLateTaskReportMfg_StartGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 58
      end
      object gvMfgLateTaskReportOrders: TcxGridDBColumn
        Caption = 'Order'
        DataBinding.FieldName = 'Orders'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvMfgLateTaskReportSort_Dept: TcxGridDBColumn
        Caption = 'Department'
        DataBinding.FieldName = 'Sort_Dept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object gvMfgLateTaskReportWorkGroup: TcxGridDBColumn
        Caption = 'Work Group'
        DataBinding.FieldName = 'WorkGroup'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvMfgLateTaskReportTask_Group: TcxGridDBColumn
        Caption = 'Work Station'
        DataBinding.FieldName = 'Task_Group'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvMfgLateTaskReportWorkCell: TcxGridDBColumn
        Caption = 'Work Cell'
        DataBinding.FieldName = 'WorkCell'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 130
      end
      object gvMfgLateTaskReportTask_Type: TcxGridDBColumn
        Caption = 'Task Type'
        DataBinding.FieldName = 'Task_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvMfgLateTaskReportJobSchedule: TcxGridDBColumn
        DataBinding.FieldName = 'Job Schedule'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 61
      end
      object gvMfgLateTaskReportManufID: TcxGridDBColumn
        Caption = 'Manuf ID'
        DataBinding.FieldName = 'ManufID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 59
      end
      object gvMfgLateTaskReportManuf_Finish_ID: TcxGridDBColumn
        Caption = 'Mfg Finish ID'
        DataBinding.FieldName = 'Manuf_Finish_ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object gvMfgLateTaskReportTask_ID: TcxGridDBColumn
        Caption = 'Labor ID'
        DataBinding.FieldName = 'Task_ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 41
      end
      object gvMfgLateTaskReportManuf_Part: TcxGridDBColumn
        Caption = 'Mfg Part'
        DataBinding.FieldName = 'Manuf_Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvMfgLateTaskReportWood_Type: TcxGridDBColumn
        Caption = 'Wood Type'
        DataBinding.FieldName = 'Wood_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 114
      end
      object gvMfgLateTaskReportFinish_Type: TcxGridDBColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 109
      end
      object gvMfgLateTaskReportFinish_Color: TcxGridDBColumn
        Caption = 'Finish Color'
        DataBinding.FieldName = 'Finish_Color'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 126
      end
      object gvMfgLateTaskReportTotalQty: TcxGridDBColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 52
      end
      object gvMfgLateTaskReportCompletedQty: TcxGridDBColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 62
      end
      object gvMfgLateTaskReportRemainingQty: TcxGridDBColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvMfgLateTaskReportPercentComplete: TcxGridDBColumn
        Caption = 'Percent Complete'
        DataBinding.FieldName = 'PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvMfgLateTaskReportPercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
      end
      object gvMfgLateTaskReportNailing: TcxGridDBColumn
        Caption = 'Nailing Task'
        DataBinding.FieldName = 'Nailing'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 62
      end
      object gvMfgLateTaskReportBaseline_Remaining: TcxGridDBColumn
        Caption = 'Remaining Baseline'
        DataBinding.FieldName = 'Baseline_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object gvMfgLateTaskReportGroup_Comments: TcxGridDBColumn
        Caption = 'Task Comments'
        DataBinding.FieldName = 'Group_Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object gvMfgLateTaskReportWorkHours: TcxGridDBColumn
        Caption = 'Shop Hours'
        DataBinding.FieldName = 'WorkHours'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object gvMfgLateTaskReportAdj_Task: TcxGridDBColumn
        Caption = 'Adj Task'
        DataBinding.FieldName = 'Adj_Task'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvMfgLateTaskReportCumulativeTask: TcxGridDBColumn
        Caption = 'Cumulative Total'
        DataBinding.FieldName = 'CumulativeTask'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
      end
      object gvMfgLateTaskReportDeptCumulativeTask: TcxGridDBColumn
        Caption = 'Cumulative by Dept'
        DataBinding.FieldName = 'DeptCumulativeTask'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvMfgLateTaskReportCumulativeTaskExclEng: TcxGridDBColumn
        Caption = 'Shop Floor Cumulative '
        DataBinding.FieldName = 'CumulativeTaskExclEng'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object gvMfgLateTaskReportPartID: TcxGridDBColumn
        Caption = 'Part ID'
        DataBinding.FieldName = 'PartID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvMfgLateTaskReportPartsQtyID: TcxGridDBColumn
        Caption = 'Part Qty ID'
        DataBinding.FieldName = 'PartsQtyID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvMfgLateTaskReportSchedule: TcxGridDBColumn
        DataBinding.FieldName = 'Schedule'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 78
      end
      object gvMfgLateTaskReportTodayWas: TcxGridDBColumn
        Caption = 'Report Date'
        DataBinding.FieldName = 'TodayWas'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        OnGetDisplayText = gvMfgLateTaskReportTodayWasGetDisplayText
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 78
      end
      object gvMfgLateTaskReportLateDays: TcxGridDBColumn
        Caption = 'Days Late'
        DataBinding.FieldName = 'LateDays'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvMfgLateTaskReportRunDate: TcxGridDBColumn
        Caption = 'Run Date'
        DataBinding.FieldName = 'RunDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvMfgLateTaskReportLateReason: TcxGridDBColumn
        Caption = 'Late Reason'
        DataBinding.FieldName = 'LateReason'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = gvMfgLateTaskReport
    end
  end
  object cxTabControl1: TcxTabControl [2]
    Left = 0
    Top = 41
    Width = 1542
    Height = 24
    Align = alTop
    TabOrder = 2
    Properties.CustomButtons.Buttons = <>
    Properties.TabIndex = 0
    Properties.Tabs.Strings = (
      'Current Week'
      'Last Week'
      'Date Range - By Day'
      'Date Range - By Week'
      'Date Range - By Month'
      'Date Range - By Quarter'
      'Date Range - By Year'
      '')
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.SkinName = ''
    OnChange = cxTabControl1Change
    ExplicitWidth = 1245
    ClientRectBottom = 24
    ClientRectLeft = 4
    ClientRectRight = 1538
    ClientRectTop = 24
  end
  object Panel1: TPanel [3]
    Left = 0
    Top = 0
    Width = 1542
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 3
    ExplicitWidth = 1245
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 383
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      DrawingStyle = dsGradient
      Images = dmMfgLateTaskReport.imgList
      ParentColor = False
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
        GridLink = cxGrid1
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = cxGrid1
      end
      object ToolButton2: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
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
      object ToolButton3: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 0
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
        GridLink = cxGrid1
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = cxGrid1
      end
      object ToolButton4: TToolButton
        Left = 297
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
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
      object btndaterange: TToolButton
        Left = 344
        Top = 0
        Caption = 'btndaterange'
        ImageIndex = 10
        OnClick = btndaterangeClick
      end
    end
    object lblDateRange: TcxLabel
      Left = 384
      Top = 1
      Align = alLeft
      Caption = 'Start Date: 1/1/2007 '
      ParentColor = False
      Style.Color = clBtnFace
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      TabOrder = 1
      AnchorX = 438
      AnchorY = 21
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 760
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 792
    Top = 4
  end
  inherited tmrCheckUpdate: TTimer
    Left = 728
    Top = 4
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 648
    Top = 3
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 992
    Top = 5
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = cxGrid1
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
        '[Date & Time Printed]'
        '[Page # of Pages #]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Manufacturing Late Task Report')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45131.280102719910000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <>
    Left = 938
    Top = 4
  end
  object JvCreateProcess: TJvCreateProcess
    WaitForTerminate = False
    Left = 872
    Top = 4
  end
  object qryReport: TFDQuery
    Connection = dmMfgLateTaskReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'SELECT JD.JobNum,'
      
        '    CASE WHEN JD.JobNum = 888 THEN '#39'WO# '#39' + CAST(ISNULL(MJI.WONu' +
        'mber, '#39#39') AS VARCHAR(10)) END AS WONum,'
      '    JD.Part,'
      '    JD.Sales_Class,'
      '    JD.Contractor,'
      '    JD.Job_Name,'
      '    JD.JobSchedule,'
      '    JD.Orders,'
      '    JD.Mfg_Start,'
      '    MLT.ManufLateTasksID,'
      '    MLT.ManufID,'
      '    MLT.Manuf_Finish_ID,'
      '    MLT.JobID,'
      '    MLT.Task_ID,'
      '    MLT.Manuf_Part,'
      '    MLT.Wood_Type,'
      '    MLT.Finish_Type,'
      '    MLT.Finish_Color,'
      '    MLT.TotalQty,'
      '    MLT.CompletedQty,'
      '    MLT.RemainingQty,'
      '    MLT.PercentComplete,'
      '    MLT.Molding_Comments,'
      '    MLT.CheckSUM_Flagged_Date,'
      '    MLT.OldValue,'
      '    MLT.Mfg_GroupID,'
      '    MLT.Nailing,'
      '    MLT.LastUpdatedBy,'
      '    MLT.LastUpdated_Date,'
      '    MLT.Group_Comments,'
      '    MLT.Schedule,'
      '    MLT.WorkHours,'
      '    MLT.NewPercent,'
      '    MLT.Adj_Task,'
      '    MLT.CumulativeTask,'
      '    MLT.DeptCumulativeTask,'
      '    MLT.CumulativeTaskExclEng,'
      '    MLT.PartID,'
      '    MLT.PartsQtyID,'
      '    MLT.TodayWas,'
      '    MLT.LateDays,'
      '    MLT.RunDate,'
      '    dbo.Manuf_Reference_Labor.WorkGroup,'
      '    dbo.Manuf_Reference_Labor.WorkCell,'
      '    dbo.Manuf_Reference_Labor.Task_Type,'
      '    dbo.Manuf_Reference_Labor.Sort_Dept,'
      '    dbo.Manuf_Reference_Labor.Task_Group,'
      '    MLT.Baseline_UnitsPerHour,'
      
        '    MLT.RemainingQty / NULLIF (MLT.Baseline_UnitsPerHour, 0) AS ' +
        'Baseline_Remaining,'
      '    MLT.LateReason,'
      '    MJI.WONumber'
      'FROM dbo.Manuf_Late_Tasks MLT'
      '    INNER JOIN dbo.PCJobData JD ON MLT.JobID = JD.ID'
      
        '    INNER JOIN dbo.Manuf_Reference_Labor ON MLT.Task_ID = dbo.Ma' +
        'nuf_Reference_Labor.LaborID'
      '    LEFT OUTER JOIN _MfgJobInfo MJI ON MJI.JobID = MLT.JobID'
      
        'WHERE CAST(MLT.TodayWas AS DATE) BETWEEN CAST(@STARTDATE AS DATE' +
        ') AND CAST(@ENDDATE AS DATE)')
    Left = 152
    Top = 320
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
  object dsReport: TDataSource
    DataSet = qryReport
    Left = 152
    Top = 384
  end
end
