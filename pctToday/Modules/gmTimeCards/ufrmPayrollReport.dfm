object frmPayrollReport: TfrmPayrollReport
  Left = 0
  Top = 0
  Caption = 'Payroll Report'
  ClientHeight = 789
  ClientWidth = 732
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 732
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 237
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      GradientEndColor = clBtnFace
      Images = dmTimeCards.ButtonImageList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnRefreshData: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Data'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPayrollReport
      end
      object btnResetGrid: TPCTResetGrid
        Left = 49
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPayrollReport
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 90
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPayrollReport
      end
      object ToolButton2: TToolButton
        Left = 131
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnExpandAll: TPCTExpandAll
        Left = 139
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPayrollReport
      end
      object ToolButton4: TToolButton
        Left = 180
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnExcel: TToolButton
        Left = 188
        Top = 0
        Caption = 'Export to Excel'
        ImageIndex = 4
        OnClick = btnExcelClick
      end
      object ToolButton3: TToolButton
        Left = 229
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 5
        Style = tbsSeparator
      end
    end
    object GroupBox1: TGroupBox
      Left = 249
      Top = 1
      Width = 352
      Height = 39
      TabOrder = 1
      object Label1: TLabel
        Left = 11
        Top = 11
        Width = 81
        Height = 13
        Caption = 'Start Date From:'
      end
      object Label2: TLabel
        Left = 199
        Top = 11
        Width = 16
        Height = 13
        Caption = ' to '
      end
      object deFrom: TDateTimePicker
        Left = 98
        Top = 7
        Width = 95
        Height = 21
        Date = 44788.000000000000000000
        Time = 0.408780081015720500
        TabOrder = 0
        OnChange = deFromChange
      end
      object deTo: TDateTimePicker
        Left = 225
        Top = 7
        Width = 97
        Height = 21
        Date = 44788.000000000000000000
        Time = 0.408806666666350800
        TabOrder = 1
        OnChange = deFromChange
      end
    end
  end
  object grdPayrollReport: TcxGrid
    Left = 0
    Top = 41
    Width = 732
    Height = 748
    Align = alClient
    TabOrder = 1
    object tvPayrollReport: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsPayrollReport
      DataController.KeyFieldNames = 'EmployeeID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvPayrollReportInstallerName
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Position = spFooter
          Column = tvPayrollReportTotalHours
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvPayrollReportInstallerName
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Column = tvPayrollReportTotalHours
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      object tvPayrollReportInstallerName: TcxGridDBColumn
        Caption = 'Installer Name'
        DataBinding.FieldName = 'InstallerName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupIndex = 0
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 143
      end
      object tvPayrollReportEmployeeID: TcxGridDBColumn
        Caption = 'Employee ID'
        DataBinding.FieldName = 'EmployeeID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
      end
      object tvPayrollReportJobNum: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 78
      end
      object tvPayrollReportDateStartTime: TcxGridDBColumn
        Caption = 'Date Worked'
        DataBinding.FieldName = 'DateStartTime'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        Width = 73
      end
      object tvPayrollReportTotalHours: TcxGridDBColumn
        Caption = 'Total Hours'
        DataBinding.FieldName = 'TotalHours'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 78
      end
      object tvPayrollReportPrevailingWageJob: TcxGridDBColumn
        Caption = 'Prevailing Wage Job'
        DataBinding.FieldName = 'PrevailingWageJob'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
    end
    object lvPayrollReport: TcxGridLevel
      GridView = tvPayrollReport
    end
  end
  object qryPayrollReport: TADODataSet
    Connection = dmTimeCards.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @STARTDATE'#9'DATETIME = :StartDate'#13#10'DECLARE @ENDDATE'#9'DATET' +
      'IME = :EndDate'#13#10'SELECT '#13#10#9' H.InstallerName'#13#10#9',H.EmployeeID'#13#10#9',D.' +
      'JobNum'#13#10#9',H.DateStartTime'#13#10#9',D.PrevailingWageJob'#13#10#9',ISNULL(SUM(D' +
      '.InstallHours),0)'#13#10#9' +ISNULL(SUM(D.FixInstallHours),0)'#13#10#9' +ISNUL' +
      'L(SUM(D.WorkorderHours),0)'#13#10#9' +ISNULL(SUM(D.DeliveryHours),0)'#13#10#9 +
      ' +ISNULL(SUM(D.TouchUpDetailHours),0)'#13#10#9' +ISNULL(SUM(D.FieldMeas' +
      'ureHours),0) AS TotalHours'#13#10'FROM _dmJobHoursHeader H'#13#10#9'INNER JOI' +
      'N _dmJobHoursDetail D ON D.HeaderID = H.ID'#13#10'WHERE CONVERT(VARCHA' +
      'R(10),H.DateStartTime, 120) BETWEEN CONVERT(VARCHAR(10),@STARTDA' +
      'TE, 120) AND CONVERT(VARCHAR(10),@ENDDATE, 120)'#13#10'GROUP BY '#13#10#9' H.' +
      'InstallerName'#13#10#9',H.EmployeeID'#13#10#9',D.JobNum'#13#10#9',H.DateStartTime'#13#10#9',' +
      'D.PrevailingWageJob'#13#10'ORDER BY'#13#10#9' CONVERT(VARCHAR(10),H.DateStart' +
      'Time,101)'#13#10#9' ,H.InstallerName'#13#10
    Parameters = <
      item
        Name = 'StartDate'
        DataType = ftDateTime
        Size = -1
        Value = 44531d
      end
      item
        Name = 'EndDate'
        DataType = ftDateTime
        Size = -1
        Value = 44561d
      end>
    Left = 432
    Top = 264
  end
  object dsPayrollReport: TDataSource
    DataSet = qryPayrollReport
    Left = 432
    Top = 312
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 486
    Top = 141
  end
end
