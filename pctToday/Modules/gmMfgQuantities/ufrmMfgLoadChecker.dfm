object frmMfgLoadChecker: TfrmMfgLoadChecker
  Left = 0
  Top = 0
  Caption = 'Mfg Load Checker'
  ClientHeight = 837
  ClientWidth = 1831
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
    Width = 1831
    Height = 41
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 582
      Top = 12
      Width = 115
      Height = 15
      Caption = 'Latest Site Ready Date'
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 399
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      DrawingStyle = dsGradient
      GradientEndColor = clBtnFace
      GradientStartColor = clBtnFace
      Images = dmMfgQuantities.imgList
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
        Caption = 'Refresh Data'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grd
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grd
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
      end
      object ToolButton5: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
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
        GridLink = grd
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grd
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
        Hint = 'Export to Excel'
        Caption = 'Export'
        ImageIndex = 15
        ParentShowHint = False
        ShowHint = True
        OnClick = btnExportClick
      end
      object ToolButton7: TToolButton
        Left = 344
        Top = 0
        Width = 8
        Caption = 'ToolButton7'
        ImageIndex = 12
        Style = tbsSeparator
      end
    end
    object edtSiteReadyDate: TcxDateEdit
      Left = 703
      Top = 9
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnEditValueChanged = edtBalanceDatePropertiesEditValueChanged
      TabOrder = 1
      Width = 98
    end
  end
  object grd: TcxGrid
    Left = 0
    Top = 41
    Width = 1831
    Height = 796
    Align = alClient
    TabOrder = 1
    object tv: TcxGridDBTableView
      OnMouseDown = tvMouseDown
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvEditing
      DataController.DataSource = dsRevenue
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvFinalized_Sales_Amount
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvLF_Size_Final
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Position = spFooter
          Column = tvHoursPerJob
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvFinalized_Sales_Amount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvLF_Size_Final
        end
        item
          Format = ',0.00;(0,.00)'
          Kind = skSum
          Column = tvHoursPerJob
        end>
      DataController.Summary.SummaryGroups = <>
      DataController.OnCompare = tvDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmMfgQuantities.styOdder
      OnCustomDrawColumnHeader = tvCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvCustomDrawGroupCell
      object tvJobID: TcxGridDBColumn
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
      object tvJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvOrders: TcxGridDBColumn
        DataBinding.FieldName = 'Orders'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvOrdersStylesGetContentStyle
        Width = 35
      end
      object tvContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvSales_Initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Initial'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvWood_Type_Final: TcxGridDBColumn
        Caption = 'Wood Type'
        DataBinding.FieldName = 'Wood_Type_Final'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvWood_Type_FinalStylesGetContentStyle
        Width = 60
      end
      object tvFinish_Type: TcxGridDBColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvConstruction_Type: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvConstruction_TypeStylesGetContentStyle
        Width = 130
      end
      object tvCADTool: TcxGridDBColumn
        Caption = 'CAD Tool'
        DataBinding.FieldName = 'CADTool'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales Date'
        DataBinding.FieldName = 'Finalized_Sales'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvDoors_Due: TcxGridDBColumn
        Caption = 'Doors Due'
        DataBinding.FieldName = 'Doors_Due'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvDoors_DueStylesGetContentStyle
        Width = 70
      end
      object tvDrawers_Due: TcxGridDBColumn
        Caption = 'Dovetails Due'
        DataBinding.FieldName = 'Drawers_Due'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSite_Ready_Date: TcxGridDBColumn
        Caption = 'Site Ready Date'
        DataBinding.FieldName = 'Site_Ready_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvDaysBetween_CommitSite: TcxGridDBColumn
        Caption = 'Days from Site to Committ'
        DataBinding.FieldName = 'DaysBetween_CommitSite'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvStorageToCommit: TcxGridDBColumn
        Caption = 'Storage To Commit'
        DataBinding.FieldName = 'StorageToCommit'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvEarliestMfgStart: TcxGridDBColumn
        Caption = 'Earliest Mfg Start'
        DataBinding.FieldName = 'EarliestMfgStart'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvLF_Size_Final: TcxGridDBColumn
        Caption = 'Finalized Sales LF'
        DataBinding.FieldName = 'LF_Size_Final'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0;(,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvHoursPerJob: TcxGridDBColumn
        Caption = 'Shop Hours'
        DataBinding.FieldName = 'HoursPerJob'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvCalc_HoursPerJob: TcxGridDBColumn
        Caption = 'Calc Shop Hours'
        DataBinding.FieldName = 'Calc_HoursPerJob'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvJobSchedule: TcxGridDBColumn
        Caption = 'Job Schedule'
        DataBinding.FieldName = 'JobSchedule'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvManufHoursStage: TcxGridDBColumn
        Caption = 'Manuf Hours Stage'
        DataBinding.FieldName = 'ManufHoursStage'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvLongLeadMaterial: TcxGridDBColumn
        Caption = 'Long Lead Material'
        DataBinding.FieldName = 'LongLeadMaterial'
        DataBinding.IsNullValueType = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvMfgStartvsDoorDel: TcxGridDBColumn
        Caption = 'Mfg Start vs Door Del'
        DataBinding.FieldName = 'MfgStartvsDoorDel'
        DataBinding.IsNullValueType = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvWeekDays: TcxGridDBColumn
        DataBinding.FieldName = 'WeekDays'
        DataBinding.IsNullValueType = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvGreen_Folder_Completed: TcxGridDBColumn
        Caption = 'Green Folder Completed'
        DataBinding.FieldName = 'Green_Folder_Completed'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 70
      end
    end
    object lv: TcxGridLevel
      GridView = tv
    end
  end
  object qryRevenue: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @STARTDATE DATETIME = :LatestSiteReadyDate'#13#10'SELECT'#13#10#9' JD' +
      '.ID AS JobID'#13#10#9',CASE '#13#10#9#9'WHEN JD.JobNum = 888'#13#10#9#9#9'THEN '#39'WO# '#39' + ' +
      'CAST(ISNULL(JI.WONumber, '#39#39') AS VARCHAR(10))'#13#10#9#9'ELSE CAST(JD.Job' +
      'Num AS VARCHAR(10))'#13#10#9#9'END AS JobNum'#13#10#9',JD.Part'#13#10#9',JD.Orders'#13#10#9',' +
      'JD.Contractor'#13#10#9',JD.Job_Name'#13#10#9',JD.Sales_Initial'#13#10#9',JD.Wood_Type' +
      '_Final'#13#10#9',JD.Finish_Type'#13#10#9',JD.Construction_Type'#13#10#9',JD.CADTool'#13#10 +
      #9',JD.Finalized_Sales'#13#10#9',JD.Doors_Due'#13#10#9',JD.Drawers_Due'#13#10#9',JD.Sit' +
      'e_Ready_Date'#13#10#9',(SELECT COUNT(*) - 1 AS SCCount'#13#10#9'  FROM dbo.Cal' +
      'endar'#13#10#9'  WHERE (OfficeWorkdays = '#39'WorkDay'#39')'#13#10#9#9#9'AND (CalendarDa' +
      'ys BETWEEN JD.Site_Ready_Date'#13#10#9#9#9#9#9'AND JD.Committed_Delivery_Da' +
      'te)'#13#10#9#9') AS DaysBetween_CommitSite'#13#10#9',JD.Mfg_Start'#13#10#9',JD.pd_Days' +
      'StartCommit - 7 AS StorageToCommit'#13#10#9',JD.Committed_Delivery_Date' +
      #13#10#9',('#13#10#9#9'SELECT MIN(CalendarDays) AS Expr1'#13#10#9#9'FROM ('#13#10#9#9#9'SELECT ' +
      'TOP (8) CalendarDays'#13#10#9#9#9'FROM dbo.Calendar AS Calendar_4'#13#10#9#9#9'WHE' +
      'RE (CalendarDays <= JD.Site_Ready_Date)'#13#10#9#9#9#9'AND (OfficeWorkdays' +
      ' = '#39'Workday'#39')'#13#10#9#9#9'ORDER BY CalendarDays DESC'#13#10#9#9#9') AS This'#13#10#9#9') ' +
      'AS EarliestMfgStart'#13#10#9',JD.Finalized_Sales_Amount'#13#10#9',JD.LF_Size_F' +
      'inal'#13#10#9',JD.HoursPerJob'#13#10#9',JD.LongLeadMaterial'#13#10#9',JD.Green_Folder' +
      '_Completed'#13#10#9',JD.JobSchedule'#13#10#9',JH.Calc_HoursPerJob'#13#10#9',JI.ManufH' +
      'oursStage'#13#10#9',CASE '#13#10#9#9'WHEN DATEDIFF(dd, JD.Doors_Due, JD.Mfg_Sta' +
      'rt) = 0'#13#10#9#9#9'THEN NULL'#13#10#9#9'WHEN DATEDIFF(dd, JD.Doors_Due, JD.Mfg_' +
      'Start) > 0'#13#10#9#9#9'THEN ('#13#10#9#9#9#9#9'SELECT COUNT(ID)'#13#10#9#9#9#9#9'FROM Calendar' +
      #13#10#9#9#9#9#9'WHERE CalendarDays BETWEEN JD.Doors_Due'#13#10#9#9#9#9#9#9#9'AND JD.Mf' +
      'g_Start'#13#10#9#9#9#9#9#9'AND OfficeWorkdays = '#39'WorkDay'#39#13#10#9#9#9#9#9')'#13#10#9#9'WHEN DA' +
      'TEDIFF(dd, JD.Doors_Due, JD.Mfg_Start) < 0'#13#10#9#9#9'THEN ('#13#10#9#9#9#9#9'SELE' +
      'CT (COUNT(ID) - 1) * - 1'#13#10#9#9#9#9#9'FROM Calendar'#13#10#9#9#9#9#9'WHERE Calenda' +
      'rDays BETWEEN JD.Mfg_Start'#13#10#9#9#9#9#9#9#9'AND JD.Doors_Due'#13#10#9#9#9#9#9#9'AND O' +
      'fficeWorkdays = '#39'WorkDay'#39#13#10#9#9#9#9#9')'#13#10#9#9'END AS MfgStartvsDoorDel'#13#10#9 +
      ',CAL.WeekDays'#13#10'FROM dbo.PCJobData AS JD'#13#10#9'LEFT OUTER JOIN ('#13#10#9#9'S' +
      'ELECT JobID'#13#10#9#9#9',WONumber'#13#10#9#9#9',CASE '#13#10#9#9#9#9'WHEN LEN(ISNULL(FinalT' +
      'askPostBy, '#39#39')) = 0'#13#10#9#9#9#9#9'THEN 0'#13#10#9#9#9#9'ELSE 1'#13#10#9#9#9#9'END AS FinalPo' +
      'st'#13#10#9#9#9',CASE '#13#10#9#9#9#9'WHEN ISNULL(FinalTaskPostBy, '#39#39') = '#39'Incomplet' +
      'e'#39#13#10#9#9#9#9#9'THEN '#39'Incomplete Actual'#39#13#10#9#9#9#9'WHEN ISNULL(EstimateCompl' +
      'eteBy, '#39#39') = '#39'Incomplete'#39#13#10#9#9#9#9#9'THEN '#39'Incomplete Estimate'#39#13#10#9#9#9#9 +
      'WHEN LEN(ISNULL(FinalTaskPostBy, '#39#39')) <> 0'#13#10#9#9#9#9#9'THEN '#39'Actual Co' +
      'mplete'#39#13#10#9#9#9#9'WHEN LEN(ISNULL(ClearEstimateBy, '#39#39')) <> 0'#13#10#9#9#9#9#9'TH' +
      'EN '#39'In Process'#39#13#10#9#9#9#9'WHEN LEN(ISNULL(EstimateCompleteBy, '#39#39')) <>' +
      ' 0'#13#10#9#9#9#9#9'THEN '#39'Estimate Complete'#39#13#10#9#9#9#9'WHEN LEN(ISNULL(EstimateC' +
      'ompleteBy, '#39#39')) = 0'#13#10#9#9#9#9#9'AND LEN(ISNULL(FinalTaskPostBy, '#39#39')) =' +
      ' 0'#13#10#9#9#9#9#9'THEN '#39#39#13#10#9#9#9#9'END AS ManufHoursStage'#13#10#9#9'FROM dbo._MfgJob' +
      'Info'#13#10#9#9') AS JI ON JI.JobID = JD.ID'#13#10'LEFT OUTER JOIN ('#13#10#9'SELECT ' +
      'dbo.Manuf_Task_Quantities.JobID'#13#10#9#9',SUM((dbo.Manuf_Task_Quantiti' +
      'es.TotalQty / dbo.Manuf_Reference_Labor.Baseline_UnitsPerHour) *' +
      ' (1 / ISNULL(MTD.ProductivityPercent, 1)) / derivedtbl_1_2.Outpu' +
      't_Per_Shop_Hour) AS Calc_HoursPerJob'#13#10#9'FROM dbo.Manuf_Task_Quant' +
      'ities'#13#10#9'INNER JOIN dbo.Manuf_Reference_Labor ON dbo.Manuf_Task_Q' +
      'uantities.Task_ID = dbo.Manuf_Reference_Labor.LaborID'#13#10#9'INNER JO' +
      'IN dbo.Manuf_Task_Department AS MTD ON dbo.Manuf_Reference_Labor' +
      '.TaskDepartmentID = MTD.TaskDepartmentID'#13#10#9'INNER JOIN ('#13#10#9#9'SELEC' +
      'T ID'#13#10#9#9#9',Mfg_Start'#13#10#9#9'FROM dbo.PCJobData'#13#10#9#9') AS JD1 ON dbo.Man' +
      'uf_Task_Quantities.JobID = JD1.ID'#13#10#9'INNER JOIN ('#13#10#9#9'SELECT JD2.M' +
      'fg_Start'#13#10#9#9#9',SUM((Manuf_Task_Quantities_1.TotalQty / MRL.Baseli' +
      'ne_UnitsPerHour) * (1 / ISNULL(MTD.ProductivityPercent, 1)) / CA' +
      'L2.MfgWorkHours) AS Output_Per_Shop_Hour'#13#10#9#9'FROM dbo.Manuf_Task_' +
      'Quantities AS Manuf_Task_Quantities_1'#13#10#9#9'INNER JOIN dbo.Manuf_Re' +
      'ference_Labor AS MRL ON Manuf_Task_Quantities_1.Task_ID = MRL.La' +
      'borID'#13#10#9#9'INNER JOIN ('#13#10#9#9#9'SELECT ID'#13#10#9#9#9#9',Mfg_Start'#13#10#9#9#9'FROM dbo' +
      '.PCJobData AS PCJobData_1'#13#10#9#9#9') AS JD2 ON JD2.ID = Manuf_Task_Qu' +
      'antities_1.JobID'#13#10#9#9'INNER JOIN dbo.Manuf_Task_Department AS MTD ' +
      'ON MRL.TaskDepartmentID = MTD.TaskDepartmentID'#13#10#9#9'INNER JOIN ('#13#10 +
      #9#9#9'SELECT CalendarDays'#13#10#9#9#9#9',MfgWorkHours'#13#10#9#9#9#9',OrderDoors'#13#10#9#9#9'F' +
      'ROM dbo.Calendar AS CAL1'#13#10#9#9#9'WHERE (OfficeWorkdays = '#39'Workday'#39')'#13 +
      #10#9#9#9#9'AND (CalendarDays >= DATEADD(day, - 1, GETDATE()))'#13#10#9#9#9#9'AND' +
      ' ('#13#10#9#9#9#9#9'CalendarDays <= ('#13#10#9#9#9#9#9#9'SELECT TOP (1) OrderDoors'#13#10#9#9#9 +
      #9#9#9'FROM dbo.Calendar AS Calendar_1'#13#10#9#9#9#9#9#9'WHERE (CalendarDays >=' +
      ' CAST(GETDATE() AS DATE))'#13#10#9#9#9#9#9#9')'#13#10#9#9#9#9#9')'#13#10#9#9#9') AS CAL2 ON JD2.' +
      'Mfg_Start = CAL2.CalendarDays'#13#10#9#9'WHERE (MRL.Department NOT LIKE ' +
      #39'engineering'#39')'#13#10#9#9'GROUP BY JD2.Mfg_Start'#13#10#9#9') AS derivedtbl_1_2 ' +
      'ON JD1.Mfg_Start = derivedtbl_1_2.Mfg_Start'#13#10#9'WHERE (dbo.Manuf_R' +
      'eference_Labor.Department NOT LIKE '#39'engineering'#39')'#13#10#9'GROUP BY dbo' +
      '.Manuf_Task_Quantities.JobID'#13#10#9') AS JH ON JH.JobID = JD.ID'#13#10'LEFT' +
      ' OUTER JOIN dbo.Calendar AS CAL ON CAL.CalendarDays = JD.Mfg_Sta' +
      'rt'#13#10'WHERE JD.Site_Ready_Date <= @STARTDATE'
    Parameters = <
      item
        Name = 'LatestSiteReadyDate'
        DataType = ftDateTime
        Size = -1
        Value = 45735d
      end>
    Left = 408
    Top = 272
  end
  object dsRevenue: TDataSource
    DataSet = qryRevenue
    Left = 408
    Top = 328
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 140
    Top = 191
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 284
    Top = 176
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxCustomContainerReportLink
      Active = True
      Component = Owner
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 292
      PrinterPage.Header = 292
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Mfg Revenue')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45719.541243240740000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
  end
  object imgLstSortGlyphs: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 16253488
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
  object pmPeriod: TPopupMenu
    Left = 562
    Top = 190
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
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grd
    PopupMenus = <>
    Left = 1392
    Top = 504
  end
end
