inherited frmLaborChangeLogReport: TfrmLaborChangeLogReport
  Left = 1981
  Top = 65
  Caption = 'Task Change Log Report'
  ClientHeight = 884
  ClientWidth = 1829
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1847
  ExplicitHeight = 925
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 863
    Width = 1829
    Height = 21
    ExplicitTop = 863
    ExplicitWidth = 1829
    ExplicitHeight = 21
  end
  object grdReport: TcxGrid [1]
    Left = 0
    Top = 73
    Width = 1829
    Height = 790
    Align = alClient
    TabOrder = 1
    LookAndFeel.ScrollbarMode = sbmClassic
    object tvReport: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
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
      ScrollbarAnnotations.CustomAnnotations = <>
      OnCanFocusRecord = tvReportCanFocusRecord
      OnEditing = tvReportEditing
      OnEditKeyDown = tvReportEditKeyDown
      DataController.DataSource = dsReport
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      DataController.OnCompare = tvReportDataControllerCompare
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
      Styles.ContentOdd = dmLaborChangeLogReport.styOddRow
      OnColumnHeaderClick = tvReportColumnHeaderClick
      OnCustomDrawGroupCell = tvReportCustomDrawGroupCell
      object tvReportID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvReportLaborID: TcxGridDBColumn
        Caption = 'Labor ID'
        DataBinding.FieldName = 'LaborID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvReportLast_Changed_By: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'Last_Changed_By'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportLast_Changed_Date: TcxGridDBColumn
        Caption = 'Logged In Date'
        DataBinding.FieldName = 'Last_Changed_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soDescending
        Width = 75
      end
      object tvReportComments: TcxGridDBColumn
        Caption = 'Task Reference Comments'
        DataBinding.FieldName = 'Comments'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvReportDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 140
      end
      object tvReportSort_Dept: TcxGridDBColumn
        Caption = 'Sort Dept'
        DataBinding.FieldName = 'Sort_Dept'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.OnValidate = gvManufLaborRatesLogSort_DeptPropertiesValidate
        HeaderAlignmentHorz = taCenter
        Width = 143
      end
      object tvReportWorkGroup: TcxGridDBColumn
        Caption = 'Workgroup'
        DataBinding.FieldName = 'WorkGroup'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvReportWorkCell: TcxGridDBColumn
        Caption = 'Workcell'
        DataBinding.FieldName = 'WorkCell'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.OnValidate = gvManufLaborRatesLogWorkCellPropertiesValidate
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvReportTask_Group: TcxGridDBColumn
        Caption = 'Workstation'
        DataBinding.FieldName = 'Task_Group'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.OnValidate = gvManufLaborRatesLogTask_GroupPropertiesValidate
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvReportTask_Type: TcxGridDBColumn
        Caption = 'Task Type'
        DataBinding.FieldName = 'Task_Type'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.OnValidate = gvManufLaborRatesLogTask_TypePropertiesValidate
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvReportSort_Task: TcxGridDBColumn
        Caption = 'Sort Task'
        DataBinding.FieldName = 'Sort_Task'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.OnValidate = gvManufLaborRatesLogSort_TaskPropertiesValidate
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvReportTask_Time_MinsPerUnit: TcxGridDBColumn
        Caption = 'Task Time (Mins/Unit)'
        DataBinding.FieldName = 'Task_Time_MinsPerUnit'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Properties.OnValidate = gvManufLaborRatesLogTask_Time_MinsPerUnitPropertiesValidate
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportTask_Time_UnitsPerHour: TcxGridDBColumn
        Caption = 'Task Time (Units/Hour)'
        DataBinding.FieldName = 'Task_Time_UnitsPerHour'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Properties.OnValidate = gvManufLaborRatesLogTask_Time_UnitsPerHourPropertiesValidate
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportBaseline_UnitsPerHour: TcxGridDBColumn
        Caption = 'Baseline (Units/Hour)'
        DataBinding.FieldName = 'Baseline_UnitsPerHour'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportStartRange: TcxGridDBColumn
        Caption = 'Start Range'
        DataBinding.FieldName = 'StartRange'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        Properties.OnValidate = gvManufLaborRatesLogStartRangePropertiesValidate
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportEndRange: TcxGridDBColumn
        Caption = 'End Range'
        DataBinding.FieldName = 'EndRange'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportLateRange: TcxGridDBColumn
        Caption = 'Late Range'
        DataBinding.FieldName = 'LateRange'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportJob_Quantity: TcxGridDBColumn
        Caption = 'Job Quantity'
        DataBinding.FieldName = 'Job_Quantity'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvReportFinish_Quantity: TcxGridDBColumn
        Caption = 'Finish Quantity'
        DataBinding.FieldName = 'Finish_Quantity'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.OnValidate = gvManufLaborRatesLogFinish_QuantityPropertiesValidate
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvReportTask_Caption: TcxGridDBColumn
        Caption = 'Task Caption'
        DataBinding.FieldName = 'Task_Caption'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.OnValidate = gvManufLaborRatesLogTask_CaptionPropertiesValidate
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvReportTask_Code: TcxGridDBColumn
        Caption = 'Task Code'
        DataBinding.FieldName = 'Task_Code'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.OnValidate = gvManufLaborRatesLogTask_CodePropertiesValidate
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvReportTask_Split: TcxGridDBColumn
        Caption = 'Task Split'
        DataBinding.FieldName = 'Task_Split'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.OnValidate = gvManufLaborRatesLogTask_SplitPropertiesValidate
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvReportConstruction_Type: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvReportQuantity_ID: TcxGridDBColumn
        Caption = 'Quantity ID'
        DataBinding.FieldName = 'QuantityID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvReportFinish_Complete: TcxGridDBColumn
        Caption = 'Finish Complete'
        DataBinding.FieldName = 'Finish_Complete'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.OnValidate = gvManufLaborRatesLogFinish_CompletePropertiesValidate
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvReportUnitType: TcxGridDBColumn
        Caption = 'Unit Type'
        DataBinding.FieldName = 'UnitType'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.OnValidate = gvManufLaborRatesLogUnitTypePropertiesValidate
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvReportCompletedType: TcxGridDBColumn
        Caption = 'Completed Type'
        DataBinding.FieldName = 'CompletedType'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvReportMaster_Schedule_ID: TcxGridDBColumn
        Caption = 'Master Schedule ID'
        DataBinding.FieldName = 'Master_Schedule_ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
    end
    object lvReport: TcxGridLevel
      GridView = tvReport
    end
  end
  object cxTabControl1: TcxTabControl [2]
    Left = 0
    Top = 49
    Width = 1829
    Height = 24
    Align = alTop
    Color = clBtnFace
    ParentBackground = False
    ParentColor = False
    TabOrder = 2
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
    ClientRectRight = 1825
    ClientRectTop = 24
  end
  object ToolBar1: TToolBar [3]
    Left = 0
    Top = 0
    Width = 1829
    Height = 49
    ButtonHeight = 38
    ButtonWidth = 41
    Caption = 'ToolBar1'
    DrawingStyle = dsGradient
    Images = dmLaborChangeLogReport.imgList
    TabOrder = 3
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
      GridLink = grdReport
    end
    object PCTResetGrid1: TPCTResetGrid
      Left = 49
      Top = 0
      Hint = 'Reset Grid to Default View'
      Caption = 'PCTResetGrid1'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      GridLink = grdReport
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
      dxPrinter = dxComponentPrinter1
    end
    object PCTPrintPreview1: TPCTPrintPreview
      Left = 139
      Top = 0
      Hint = 'Print Preview'
      Caption = 'PCTPrintPreview1'
      ImageIndex = 4
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPageSetup1: TPCTPageSetup
      Left = 180
      Top = 0
      Hint = 'Page Setup'
      Caption = 'PCTPageSetup1'
      ImageIndex = 5
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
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
      GridLink = grdReport
    end
    object PCTExpandAll1: TPCTExpandAll
      Left = 270
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'PCTExpandAll1'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      GridLink = grdReport
    end
    object ToolButton4: TToolButton
      Left = 311
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object btnDateRange: TToolButton
      Left = 319
      Top = 0
      Hint = 'Select a specified date range'
      ImageIndex = 10
      ParentShowHint = False
      ShowHint = True
      OnClick = btnDateRangeClick
    end
    object lblDateRange: TcxLabel
      Left = 360
      Top = 0
      AutoSize = False
      Caption = 'Start Date: 1/1/2007 '
      ParentColor = False
      Style.Color = clBtnFace
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      TabOrder = 0
      Height = 38
      Width = 117
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 728
    Top = 18
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 544
    Top = 10
  end
  inherited tmrCheckUpdate: TTimer
    Left = 826
    Top = 16
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 598
    Top = 12
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdReport
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Manufacturing Labor Rates')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.Caption = 'Manufacturing Scheduling Total Hours'
      ReportDocument.CreationDate = 45587.629172210650000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdReport
    PopupMenus = <>
    Left = 894
    Top = 18
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 648
    Top = 9
  end
  object qryReport: TFDQuery
    Connection = dmLaborChangeLogReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM ChangeLog_Manuf_Reference_Labor'
      'ORDER BY Last_Changed_Date DESC'
      '')
    Left = 224
    Top = 288
  end
  object dsReport: TDataSource
    DataSet = qryReport
    Left = 224
    Top = 344
  end
end
