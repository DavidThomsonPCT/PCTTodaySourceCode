inherited frmInstallEmployees: TfrmInstallEmployees
  Left = 2104
  Top = 53
  Caption = 'Install Employees'
  ClientHeight = 526
  ClientWidth = 343
  Position = poOwnerFormCenter
  ExplicitWidth = 361
  ExplicitHeight = 567
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 507
    Width = 343
    ExplicitTop = 507
    ExplicitWidth = 343
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 343
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 352
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Images = dmInstallEmployees.ButtonImageList
      TabOrder = 0
      object btnRefresh: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Data'
        ImageIndex = 23
        ParentShowHint = False
        ShowHint = True
        GridLink = grdInstallers
      end
      object btnReset: TPCTResetGrid
        Left = 41
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 24
        ParentShowHint = False
        ShowHint = True
        GridLink = grdInstallers
      end
      object ToolButton1: TToolButton
        Left = 82
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 90
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
      end
      object btnPreview: TPCTPrintPreview
        Left = 131
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 25
        ParentShowHint = False
        ShowHint = True
      end
      object btnPaeSetup: TPCTPageSetup
        Left = 172
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
        ImageIndex = 26
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton3: TToolButton
        Left = 213
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 19
        Style = tbsSeparator
      end
      object btnNewInstaller: TToolButton
        Left = 221
        Top = 0
        Caption = 'New Installer'
        ImageIndex = 2
        OnClick = btnNewInstallerClick
      end
    end
  end
  object grdInstallers: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 343
    Height = 466
    Align = alClient
    TabOrder = 2
    object tvInstallers: TcxGridDBTableView
      OnDblClick = tvInstallersDblClick
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvInstallersEditing
      DataController.DataSource = dsInstallers
      DataController.KeyFieldNames = 'EmployeeName'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmInstallEmployees.styOddRow
      object tvInstallersEmployeeName: TcxGridDBColumn
        Caption = 'Installer Name'
        DataBinding.FieldName = 'EmployeeName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 150
      end
      object tvInstallersSubDept: TcxGridDBColumn
        Caption = 'Sub Dept.'
        DataBinding.FieldName = 'SubDept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvInstallersDriver: TcxGridDBColumn
        DataBinding.FieldName = 'Driver'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        Properties.ValueChecked = '1'
        Properties.ValueUnchecked = '0'
        HeaderAlignmentHorz = taCenter
      end
      object tvInstallersHelper: TcxGridDBColumn
        DataBinding.FieldName = 'Helper'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        Properties.ValueChecked = '1'
        Properties.ValueUnchecked = '0'
        HeaderAlignmentHorz = taCenter
      end
      object tvInstallersHelperRemoved: TcxGridDBColumn
        Caption = 'Helper Removed'
        DataBinding.FieldName = 'HelperRemoved'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        Properties.ValueChecked = '1'
        Properties.ValueUnchecked = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvInstallersDriverRemoved: TcxGridDBColumn
        Caption = 'Driver Removed'
        DataBinding.FieldName = 'DriverRemoved'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        Properties.ValueChecked = '1'
        Properties.ValueUnchecked = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
    end
    object lvInstallers: TcxGridLevel
      GridView = tvInstallers
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 62
    Top = 88
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 62
  end
  inherited tmrCheckUpdate: TTimer
    Left = 62
    Top = 52
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 60
    Top = 200
  end
  object qryInstallers: TADODataSet
    Connection = dmInstallEmployees.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' [EmployeeName]'#13#10#9',[SubDept]'#13#10#9',SUM(CASE WHEN Title  =' +
      ' '#39'Helper'#39' THEN 1 ELSE 0 END) AS Helper'#13#10#9',SUM(CASE WHEN Title  =' +
      ' '#39'Driver'#39' THEN 1 ELSE 0 END) AS Driver'#13#10#9',SUM(CASE WHEN Title  =' +
      ' '#39'Helper - Del'#39' THEN 1 ELSE 0 END) AS HelperRemoved'#13#10#9',SUM(CASE ' +
      'WHEN Title  = '#39'Driver - Del'#39' THEN 1 ELSE 0 END) AS DriverRemoved' +
      #13#10'FROM Install_Employees'#13#10'WHERE Title IS NOT NULL'#13#10'GROUP BY '#13#10#9' ' +
      '[EmployeeName]'#13#10#9',[SubDept]'
    Parameters = <>
    Left = 192
    Top = 184
  end
  object dsInstallers: TDataSource
    DataSet = qryInstallers
    Left = 192
    Top = 248
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 80
    Top = 248
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdInstallers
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
        'Installers')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 44530.502978043980000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
end
