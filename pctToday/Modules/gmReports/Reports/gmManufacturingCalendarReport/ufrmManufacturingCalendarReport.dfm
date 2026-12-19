inherited frmManufacturingCalendarReport: TfrmManufacturingCalendarReport
  Left = 2104
  Top = 53
  Caption = 'Manufacturing Calendar Report'
  Position = poOwnerFormCenter
  TextHeight = 13
  object grdReport: TcxGrid [1]
    Left = 0
    Top = 58
    Width = 658
    Height = 281
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 893
    ExplicitHeight = 735
    object tvReport: TcxGridDBTableView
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
      OnCustomDrawCell = tvReportCustomDrawCell
      OnEditing = tvReportEditing
      DataController.DataSource = dsReport
      DataController.KeyFieldNames = 'CalendarDays'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0;-,0'
          Kind = skSum
          Column = tvReportMfgLF
        end
        item
          Format = ',0;-,0'
          Kind = skSum
          Column = tvReportMfgShopHours
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsSelection.HideSelection = True
      OptionsSelection.InvertSelect = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.OnGetContentStyle = tvReportStylesGetContentStyle
      object tvReportID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvReportCalendarDays: TcxGridDBColumn
        Caption = 'Calendar Days'
        DataBinding.FieldName = 'CalendarDays'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 80
      end
      object tvReportWeekDays: TcxGridDBColumn
        Caption = 'Day of the Week'
        DataBinding.FieldName = 'WeekDays'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportTotalTeamMembers: TcxGridDBColumn
        Caption = 'Head Count'
        DataBinding.FieldName = 'TotalTeamMembers'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        HeaderAlignmentHorz = taCenter
      end
      object tvReportShopOutputCalculated: TcxGridDBColumn
        Caption = 'Shop Output (Calculated)'
        DataBinding.FieldName = 'ShopOutputCalculated'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0;-,0'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvReportMfgWorkHours: TcxGridDBColumn
        Caption = 'Mfg Work Hours'
        DataBinding.FieldName = 'MfgWorkHours'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReportCalculatedShopOutput: TcxGridDBColumn
        Caption = 'Shop Output (Actual)'
        DataBinding.FieldName = 'CalculatedShopOutput'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0;-,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReportProductivityAdjustment: TcxGridDBColumn
        Caption = 'Productivity Adjustment'
        DataBinding.FieldName = 'ProductivityAdjustment'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0 %;-,0 %'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReportCalculatedMFGShopHours: TcxGridDBColumn
        Caption = 'Load'
        DataBinding.FieldName = 'CalcMfgShopHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0;-,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReportOfficeWorkdays: TcxGridDBColumn
        Caption = 'Shop Schedule'
        DataBinding.FieldName = 'OfficeWorkdays'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object tvReportWorkorderDays: TcxGridDBColumn
        Caption = 'Workorder Schedule'
        DataBinding.FieldName = 'WorkorderDays'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object tvReportOrderDoors: TcxGridDBColumn
        Caption = 'Order Doors'
        DataBinding.FieldName = 'OrderDoors'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object tvReportCalcOrderDoors: TcxGridDBColumn
        Caption = 'Calculated Order Doors'
        DataBinding.FieldName = 'CalcOrderDoors'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object tvReportEmpTaskHours: TcxGridDBColumn
        Caption = 'Emp Task Hours'
        DataBinding.FieldName = 'EmpTaskHours'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReportStartRange: TcxGridDBColumn
        Caption = 'Start Range'
        DataBinding.FieldName = 'StartRange'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvReportEndRange: TcxGridDBColumn
        Caption = 'End Range'
        DataBinding.FieldName = 'EndRange'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvReportAdjRange: TcxGridDBColumn
        Caption = 'Daily End Range'
        DataBinding.FieldName = 'MfgEndRange'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;-0.00'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReportAdj_By: TcxGridDBColumn
        Caption = 'Adjusted By'
        DataBinding.FieldName = 'Adj_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportAdj_Date: TcxGridDBColumn
        Caption = 'Adjusted Date'
        DataBinding.FieldName = 'Adj_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportTotalBodiesAvailable: TcxGridDBColumn
        Caption = 'Current Scheduled Staff'
        DataBinding.FieldName = 'CurrentScheduledStaff'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
      end
      object tvReportDailyWorkLoadInclEng: TcxGridDBColumn
        Caption = 'Adjusted Daily Workload Incl Eng.'
        DataBinding.FieldName = 'DailyWorkLoadInclEng'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0;(0)'
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvReportEngineeringHours: TcxGridDBColumn
        Caption = 'Engineering Hours'
        DataBinding.FieldName = 'EngineeringHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvReportMfgLF: TcxGridDBColumn
        Caption = 'Adjusted Daily Workload'
        DataBinding.FieldName = 'MfgLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;-,0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReportWorkdayValue: TcxGridDBColumn
        Caption = 'Workday Value'
        DataBinding.FieldName = 'WorkdayValue'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReportCumulutiveValue: TcxGridDBColumn
        Caption = 'Cumulutive Value'
        DataBinding.FieldName = 'CumulutiveValue'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvReportDoorsDue: TcxGridDBColumn
        Caption = 'Doors Due'
        DataBinding.FieldName = 'DoorsDue'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvReportDrawersDue: TcxGridDBColumn
        Caption = 'Drawers Due'
        DataBinding.FieldName = 'DrawersDue'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvReportCalendarWeek: TcxGridDBColumn
        Caption = 'Calendar Week'
        DataBinding.FieldName = 'CalendarWeek'
        Visible = False
        Width = 60
      end
      object tvReportCriticalHours: TcxGridDBColumn
        Caption = 'Adjusted Critical Hours Excl Eng.'
        DataBinding.FieldName = 'CriticalHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvReportDailyWorkLoadExclCritical: TcxGridDBColumn
        Caption = 'Adjusted Daily WorkLoad Excl Critical'
        DataBinding.FieldName = 'DailyWorkLoadExclCritical'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvReportMfgShopHours: TcxGridDBColumn
        Caption = 'Mfg Shop Hours'
        DataBinding.FieldName = 'MfgShopHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0;-,0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReportOutputHours: TcxGridDBColumn
        Caption = 'Calc. Shop Output - Calc. MFG Shop Hours'
        DataBinding.ValueType = 'Float'
        DataBinding.Expression = #1'[Calculated Shop Output]-[Calc. MFG Shop Hours]'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 106
      end
      object tvReportCumulativeHoursBehind: TcxGridDBColumn
        Caption = 'Cumulative Hours Behind'
        DataBinding.FieldName = 'CumulativeHoursBehind'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.0;-,0.0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object tvReportOutputLoad: TcxGridDBColumn
        Caption = 'Output - Load'
        DataBinding.ValueType = 'Float'
        DataBinding.Expression = #1'[Shop Output (Actual)]-[Load]'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',#;-,#'
        HeaderAlignmentHorz = taCenter
      end
      object tvReportShopHoursBehind: TcxGridDBColumn
        Caption = 'Late / Ahead Task Hours'
        DataBinding.FieldName = 'ShopHoursBehind'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;-,0'
        HeaderAlignmentHorz = taCenter
        HeaderHint = 
          'Hours Represented by Late/Early Schedules Tasks (Negative is Lat' +
          'e)'
        Width = 86
      end
      object tvReportHoursBehind: TcxGridDBColumn
        Caption = 'Hours Behind'
        DataBinding.FieldName = 'HoursBehind'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;-0.00'
        HeaderAlignmentHorz = taCenter
        HeaderHint = 
          'Manufacturings current position against the current Production P' +
          'lan'
        Width = 65
      end
      object tvReportDaysOut: TcxGridDBColumn
        Caption = 'Days Out'
        DataBinding.FieldName = 'DaysOut'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 63
      end
      object tvReportWeeksOut: TcxGridDBColumn
        Caption = 'Weeks Out'
        DataBinding.ValueType = 'Float'
        DataBinding.Expression = #1'[Days Out]/7'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;-,0'
        Width = 63
      end
    end
    object lvReport: TcxGridLevel
      GridView = tvReport
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 658
    Height = 58
    Align = alTop
    TabOrder = 2
    ExplicitWidth = 893
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 383
      Height = 56
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmManufacturingCalendarReport.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdReport
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdReport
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
        dxPrinter = dxComponentPrinter1
      end
      object btnPreview: TPCTPrintPreview
        Left = 125
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPageSetup: TPCTPageSetup
        Left = 164
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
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
        GridLink = grdReport
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdReport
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
      object ToolButton4: TToolButton
        Left = 336
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 12
        Style = tbsSeparator
      end
      object btnDateRange: TToolButton
        Left = 344
        Top = 0
        Caption = 'btnDateRange'
        ImageIndex = 10
        OnClick = btnDateRangeClick
      end
    end
    object lblDateRange: TcxLabel
      Left = 401
      Top = 11
      Caption = 'Start Date: 1/1/2007 '
      ParentColor = False
      Style.Color = clBtnFace
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      Properties.Alignment.Vert = taVCenter
      TabOrder = 1
      AnchorY = 20
    end
    object cxLabel1: TcxLabel
      Left = 580
      Top = 5
      Caption = 'Days Average'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 652
    end
    object edtAverageDays: TcxCurrencyEdit
      Left = 658
      Top = 4
      EditValue = 10.000000000000000000
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      TabOrder = 3
      OnKeyDown = edtAverageDaysKeyDown
      Width = 70
    end
    object cxLabel2: TcxLabel
      Left = 533
      Top = 32
      Caption = 'Productivity Adjustment'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 652
    end
    object edtProductivtyAdjustment: TcxCurrencyEdit
      Left = 658
      Top = 31
      EditValue = 10.000000000000000000
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 1
      Properties.DisplayFormat = '.0 %'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 70
    end
    object edtAverageHeadCount: TcxCurrencyEdit
      Left = 515
      Top = 4
      EditValue = 0.000000000000000000
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      TabOrder = 6
      Visible = False
      Width = 50
    end
    object cxLabel3: TcxLabel
      Left = 743
      Top = 5
      Caption = 'Head Count'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 7
      AnchorX = 804
    end
    object cxLabel4: TcxLabel
      Left = 766
      Top = 32
      Caption = 'Output'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 8
      AnchorX = 804
    end
    object edtHeadCount: TcxCurrencyEdit
      Left = 810
      Top = 5
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 55
    end
    object edtOutput: TcxCurrencyEdit
      Left = 810
      Top = 31
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 2
      Properties.DisplayFormat = ',0;-,0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 55
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 514
    Top = 596
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 551
    Top = 596
  end
  inherited tmrCheckUpdate: TTimer
    Left = 478
    Top = 596
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 587
    Top = 596
  end
  object dsReport: TDataSource
    DataSet = qryReport
    Left = 256
    Top = 240
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 656
    Top = 596
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 624
    Top = 596
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdReport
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
        'Perint P F Ls')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45590.559822488420000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel File|*.xlsx|All Files|*.*'
    Left = 384
    Top = 184
  end
  object qryReport: TFDQuery
    CachedUpdates = True
    Indexes = <
      item
        Name = 'idx_CalendarDays'
        Fields = 'CalendarDays'
        Options = [soUnique, soPrimary]
      end>
    Connection = dmManufacturingCalendarReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate;'
      'DECLARE @ENDDATE   DATETIME = :EndDate;'
      'DECLARE @TODAY     DATE = CAST(GETDATE() AS DATE);'
      ''
      'DECLARE @TOTALMFGEMPLOYEES INT;'
      'SELECT @TOTALMFGEMPLOYEES = COUNT(DISTINCT E.BadgeNumber)'
      'FROM HR.dbo.vEmployeeList E'
      'JOIN vTraining_Employees ME ON ME.BadgeNumber = E.BadgeNumber'
      'WHERE EmployeeStatus IN ('#39'Active'#39','#39'Leave'#39')'
      '  AND MainDepartment = '#39'Manufacturing'#39
      '  AND ISNULL(ME.Position,'#39#39') NOT LIKE '#39'%Manager%'#39
      
        '  AND ME.Dept NOT IN ('#39'Maintenance'#39','#39'Engineering'#39','#39'Moulding & Ma' +
        'intenance'#39','#39'Work Order'#39','#39'Misc'#39');'
      ''
      'DECLARE @HOURSBEHIND FLOAT;'
      'SELECT @HOURSBEHIND = '
      '    ISNULL(SUM(Baseline),0) * -1'
      'FROM [mpcs].[dbo].[Mfg_Workload]'
      'WHERE Sort_Dept <> '#39'01 - Engineering'#39
      '  AND StartRange > -2000'
      '  AND JobSchedule_Adj < 0.000;'
      ''
      ';WITH PTOCounts AS'
      '('
      
        '    -- Pre-aggregate PTO per date to avoid repeated DISTINCT cou' +
        'nts'
      '    SELECT CAST(P.PTODate AS DATE) AS PTODate,'
      '           COUNT(DISTINCT E.BadgeNumber) AS PTO_Badge_Count'
      '    FROM Employee_PTO P'
      '    JOIN vTraining_Employees E ON E.EmployeeID = P.EmployeeID'
      '    WHERE ISNULL(P.Partial,0) = 0'
      
        '      AND E.Dept NOT IN ('#39'Maintenance'#39','#39'Engineering'#39','#39'Moulding &' +
        ' Maintenance'#39','#39'Work Order'#39','#39'Misc'#39')'
      '    GROUP BY CAST(P.PTODate AS DATE)'
      '),'
      'CSO AS'
      '('
      
        '    SELECT CAST(CM.TaskCompleteDate AS DATE) AS TaskCompleteDate' +
        ','
      '           SUM(CM.ProdBaselineHrs) AS ProdBaselineHrs'
      '    FROM dbo.ChangeLog_MfgQuantities CM'
      '    WHERE CM.Difference <> 0'
      '      AND CM.Department <> '#39'01 - Engineering'#39
      '    GROUP BY CAST(CM.TaskCompleteDate AS DATE)'
      '),'
      'DO AS'
      '('
      
        '    SELECT ID, (ROW_NUMBER() OVER(ORDER BY CalendarDays) - 1) AS' +
        ' DaysOut'
      '    FROM Calendar'
      '    WHERE WorkorderDays = '#39'workday'#39
      '      AND CAST(CalendarDays AS DATE) >= @Today'
      ')'
      ''
      'SELECT WL.*'
      '    ,CalculatedShopOutput AS CalculatedShopOutputOriginal'
      
        '    ,(CalculatedShopOutput / ShopOutputCalculated) * 100 AS Prod' +
        'uctivityAdjustment'
      '    ,SUM('
      '         CASE '
      '           WHEN WL.CalendarDate < @Today THEN 0'
      
        '           WHEN WL.CalendarDate = @Today THEN @HOURSBEHIND + (IS' +
        'NULL(WL.CalculatedShopOutput,0) - ISNULL(WL.CalcMFGShopHours,0))'
      
        '           ELSE (ISNULL(WL.CalculatedShopOutput,0) - ISNULL(WL.C' +
        'alcMFGShopHours,0))'
      '         END'
      
        '       ) OVER (ORDER BY WL.CalendarDays ROWS UNBOUNDED PRECEDING' +
        ') AS CumulativeHoursBehind'
      'FROM'
      '('
      '    SELECT C.*,'
      '           SH.*,'
      '           --DO.DaysOut,'
      '           DATEDIFF(dd,GETDATE(), C.CalendarDays) AS Daysout,'
      '           CAST(C.CalendarDays AS DATE) AS CalendarDate,'
      '           C.DailyWorkLoadInclEng - C.MfgLF AS EngineeringHours,'
      '           -- CurrentScheduledStaff using precomputed PTOCounts'
      '           CASE '
      
        '             WHEN CAST(C.CalendarDays AS DATE) <= @Today THEN To' +
        'talTeamMembers'
      
        '             ELSE @TOTALMFGEMPLOYEES - ISNULL(PTO.PTO_Badge_Coun' +
        't,0) - 3'
      '           END AS CurrentScheduledStaff,'
      '           -- CalculatedShopOutput using same PTOCounts and CSO'
      '           CASE '
      
        '             WHEN CAST(C.CalendarDays AS DATE) < @Today THEN CSO' +
        '.ProdBaselineHrs'
      '             ELSE C.EmpTaskHours *'
      
        '                  (CASE WHEN CAST(C.CalendarDays AS DATE) <= @To' +
        'day THEN TotalTeamMembers'
      
        '                        ELSE @TOTALMFGEMPLOYEES - ISNULL(PTO.PTO' +
        '_Badge_Count,0) - 3'
      '                   END)'
      '           END AS CalculatedShopOutput,'
      
        '           TotalTeamMembers * (MfgWorkHours - 0.5) AS ShopOutput' +
        'Calculated'
      '    FROM Calendar C'
      '    LEFT JOIN DO ON DO.ID = C.ID'
      
        '    LEFT JOIN _MfgShopHours SH ON CAST(SH.Mfg_Start AS DATE) = C' +
        'AST(C.CalendarDays AS DATE)'
      
        '    LEFT JOIN CSO ON CSO.TaskCompleteDate = CAST(C.CalendarDays ' +
        'AS DATE)'
      
        '    LEFT JOIN PTOCounts PTO ON PTO.PTODate = CAST(C.CalendarDays' +
        ' AS DATE)'
      
        '    WHERE CAST(C.CalendarDays AS DATE) BETWEEN CAST(@STARTDATE A' +
        'S DATE) AND CAST(@ENDDATE AS DATE)'
      ') WL;')
    Left = 224
    Top = 240
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 46023d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 46234d
      end>
    object qryReportID: TFMTBCDField
      AutoGenerateValue = arAutoInc
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInWhere]
      ReadOnly = True
      Precision = 18
      Size = 0
    end
    object qryReportCalendarDays: TSQLTimeStampField
      FieldName = 'CalendarDays'
      Origin = 'CalendarDays'
      Required = True
    end
    object qryReportWeekDays: TWideStringField
      FieldName = 'WeekDays'
      Origin = 'WeekDays'
      Size = 50
    end
    object qryReportOfficeWorkdays: TWideStringField
      FieldName = 'OfficeWorkdays'
      Origin = 'OfficeWorkdays'
      Size = 50
    end
    object qryReportWorkorderDays: TWideStringField
      FieldName = 'WorkorderDays'
      Origin = 'WorkorderDays'
      Size = 50
    end
    object qryReportPDSWorkDays: TWideStringField
      FieldName = 'PDSWorkDays'
      Origin = 'PDSWorkDays'
      Size = 50
    end
    object qryReportMfgWorkHours: TFloatField
      FieldName = 'MfgWorkHours'
      Origin = 'MfgWorkHours'
    end
    object qryReportEmpTaskHours: TFloatField
      FieldName = 'EmpTaskHours'
      Origin = 'EmpTaskHours'
      ReadOnly = True
    end
    object qryReportMfgEndRange: TFloatField
      FieldName = 'MfgEndRange'
      Origin = 'MfgEndRange'
    end
    object qryReportMfgLF: TFloatField
      FieldName = 'MfgLF'
      Origin = 'MfgLF'
    end
    object qryReportWorkdayValue: TFloatField
      FieldName = 'WorkdayValue'
      Origin = 'WorkdayValue'
    end
    object qryReportCumulutiveValue: TFloatField
      FieldName = 'CumulutiveValue'
      Origin = 'CumulutiveValue'
    end
    object qryReportMfg_Cap: TCurrencyField
      FieldName = 'Mfg_Cap'
      Origin = 'Mfg_Cap'
    end
    object qryReportDel_Cap: TCurrencyField
      FieldName = 'Del_Cap'
      Origin = 'Del_Cap'
    end
    object qryReportInst_Cap: TCurrencyField
      FieldName = 'Inst_Cap'
      Origin = 'Inst_Cap'
    end
    object qryReportCumulative: TCurrencyField
      FieldName = 'Cumulative'
      Origin = 'Cumulative'
    end
    object qryReportOrderDoors: TSQLTimeStampField
      FieldName = 'OrderDoors'
      Origin = 'OrderDoors'
    end
    object qryReportCalcOrderDoors: TSQLTimeStampField
      FieldName = 'CalcOrderDoors'
      Origin = 'CalcOrderDoors'
    end
    object qryReportDoorsDue: TSQLTimeStampField
      FieldName = 'DoorsDue'
      Origin = 'DoorsDue'
    end
    object qryReportDrawersDue: TSQLTimeStampField
      FieldName = 'DrawersDue'
      Origin = 'DrawersDue'
    end
    object qryReportTech1Pickup: TSQLTimeStampField
      FieldName = 'Tech1Pickup'
      Origin = 'Tech1Pickup'
    end
    object qryReportTech2Pickup: TSQLTimeStampField
      FieldName = 'Tech2Pickup'
      Origin = 'Tech2Pickup'
    end
    object qryReportTech3Pickup: TSQLTimeStampField
      FieldName = 'Tech3Pickup'
      Origin = 'Tech3Pickup'
    end
    object qryReportTech4Pickup: TSQLTimeStampField
      FieldName = 'Tech4Pickup'
      Origin = 'Tech4Pickup'
    end
    object qryReportCalendarWeek: TSQLTimeStampField
      FieldName = 'CalendarWeek'
      Origin = 'CalendarWeek'
      ReadOnly = True
      Required = True
    end
    object qryReportStartRange: TFloatField
      FieldName = 'StartRange'
      Origin = 'StartRange'
    end
    object qryReportEndRange: TFloatField
      FieldName = 'EndRange'
      Origin = 'EndRange'
    end
    object qryReportAdjRange: TFloatField
      FieldName = 'AdjRange'
      Origin = 'AdjRange'
    end
    object qryReportAdj_By: TWideStringField
      FieldName = 'Adj_By'
      Origin = 'Adj_By'
      Size = 50
    end
    object qryReportAdj_Date: TSQLTimeStampField
      FieldName = 'Adj_Date'
      Origin = 'Adj_Date'
    end
    object qryReportDailyWorkLoadInclEng: TFloatField
      FieldName = 'DailyWorkLoadInclEng'
      Origin = 'DailyWorkLoadInclEng'
    end
    object qryReportCriticalHours: TFloatField
      FieldName = 'CriticalHours'
      Origin = 'CriticalHours'
    end
    object qryReportTotalTeamMembers: TIntegerField
      FieldName = 'TotalTeamMembers'
      Origin = 'TotalTeamMembers'
    end
    object qryReportDailyWorkLoadExclCritical: TFloatField
      FieldName = 'DailyWorkLoadExclCritical'
      Origin = 'DailyWorkLoadExclCritical'
    end
    object qryReportHoursBehind: TFloatField
      FieldName = 'HoursBehind'
      Origin = 'HoursBehind'
      ReadOnly = True
    end
    object qryReportPCTOfficeSchedule: TWideStringField
      FieldName = 'PCTOfficeSchedule'
      Origin = 'PCTOfficeSchedule'
      Size = 50
    end
    object qryReportRemainingBaselineHours: TFloatField
      FieldName = 'RemainingBaselineHours'
      Origin = 'RemainingBaselineHours'
    end
    object qryReportMfg_Start: TSQLTimeStampField
      FieldName = 'Mfg_Start'
      Origin = 'Mfg_Start'
    end
    object qryReportMfgShopHours: TFloatField
      FieldName = 'MfgShopHours'
      Origin = 'MfgShopHours'
    end
    object qryReportCompletedShopHours: TFloatField
      FieldName = 'CompletedShopHours'
      Origin = 'CompletedShopHours'
    end
    object qryReportCompletedHours: TFloatField
      FieldName = 'CompletedHours'
      Origin = 'CompletedHours'
    end
    object qryReportCalcMfgShopHours: TFloatField
      FieldName = 'CalcMfgShopHours'
      Origin = 'CalcMfgShopHours'
    end
    object qryReportDaysout: TIntegerField
      FieldName = 'Daysout'
      Origin = 'Daysout'
      ReadOnly = True
    end
    object qryReportCalendarDate: TDateField
      FieldName = 'CalendarDate'
      Origin = 'CalendarDate'
      ReadOnly = True
    end
    object qryReportEngineeringHours: TFloatField
      FieldName = 'EngineeringHours'
      Origin = 'EngineeringHours'
      ReadOnly = True
    end
    object qryReportCurrentScheduledStaff: TIntegerField
      FieldName = 'CurrentScheduledStaff'
      Origin = 'CurrentScheduledStaff'
      ReadOnly = True
    end
    object qryReportCalculatedShopOutput: TFloatField
      FieldName = 'CalculatedShopOutput'
      Origin = 'CalculatedShopOutput'
    end
    object qryReportCumulativeHoursBehind: TFloatField
      FieldName = 'CumulativeHoursBehind'
      Origin = 'CumulativeHoursBehind'
      ReadOnly = True
    end
    object qryReportCalculatedShopOutputOriginal: TFloatField
      FieldName = 'CalculatedShopOutputOriginal'
      Origin = 'CalculatedShopOutputOriginal'
      ReadOnly = True
    end
    object qryReportShopHoursBehind: TFloatField
      FieldName = 'ShopHoursBehind'
      Origin = 'ShopHoursBehind'
    end
    object qryReportShopOutputCalculated: TFloatField
      FieldName = 'ShopOutputCalculated'
      Origin = 'ShopOutputCalculated'
    end
    object qryReportProductivityAdjustment: TFloatField
      FieldName = 'ProductivityAdjustment'
      Origin = 'ProductivityAdjustment'
      ReadOnly = True
    end
  end
  object pmPeriod: TPopupMenu
    Left = 288
    Top = 178
    object GroupByDayMeet: TMenuItem
      Caption = 'Group By Day'
      Checked = True
    end
    object GroupByWeekMeet: TMenuItem
      Caption = 'Group By Week'
      ImageIndex = 9
    end
    object GroupByMonthMeet: TMenuItem
      Caption = 'Group By Month'
      ImageIndex = 10
    end
    object GroupByQuarterMeet: TMenuItem
      Caption = 'Group By Quarter'
      ImageIndex = 11
    end
    object GroupYearMeet: TMenuItem
      Caption = 'Group By Year'
      ImageIndex = 11
    end
    object MenuItem1: TMenuItem
      Caption = '-'
    end
    object Clear1: TMenuItem
      Caption = 'Clear'
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdReport
    PopupMenus = <>
    Left = 240
    Top = 297
  end
  object mReport: TFDMemTable
    FieldDefs = <>
    IndexDefs = <
      item
        Name = 'mReportIndex1'
        Fields = 'CalendarDays'
        Options = [ixPrimary]
      end>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Left = 384
    Top = 264
  end
  object DataSource1: TDataSource
    DataSet = mReport
    Left = 448
    Top = 272
  end
end
