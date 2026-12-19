object frmNoTimeCardSubmissions: TfrmNoTimeCardSubmissions
  Left = 1990
  Top = 16
  Caption = 'Who Didn'#39't Submit Time Cards'
  ClientHeight = 649
  ClientWidth = 807
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object cxTabControl1: TcxTabControl
    Left = 0
    Top = 41
    Width = 807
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
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.SkinName = ''
    OnChange = cxTabControl1Change
    ClientRectBottom = 24
    ClientRectRight = 807
    ClientRectTop = 24
  end
  object grd: TcxGrid
    Left = 0
    Top = 65
    Width = 807
    Height = 584
    Align = alClient
    TabOrder = 0
    LookAndFeel.ScrollbarMode = sbmClassic
    object tv: TcxGridDBTableView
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
      OnEditing = tvEditing
      OnEditKeyDown = tvEditKeyDown
      DataController.DataSource = dsNoJobHours
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvInstallerName
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvInstallerName
        end>
      DataController.OnCompare = gvMfgTaskHoursDataControllerCompare
      DateTimeHandling.IgnoreTimeForFiltering = True
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderHeight = 30
      OptionsView.Indicator = True
      Styles.ContentOdd = dmTimeCards.styOddRow
      Styles.Header = dmTimeCards.styBold
      OnCustomDrawColumnHeader = tvCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvCustomDrawGroupCell
      object tvStartDate: TcxGridDBColumn
        Caption = 'Start Date'
        DataBinding.FieldName = 'StartDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 82
      end
      object tvDay: TcxGridDBColumn
        DataBinding.FieldName = 'Day'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 66
      end
      object tvCrewName: TcxGridDBColumn
        Tag = 1
        DataBinding.FieldName = 'Manager'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soDescending
        Width = 174
      end
      object tvInstallerName: TcxGridDBColumn
        Caption = 'Installer Name'
        DataBinding.FieldName = 'InstallerName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 258
      end
      object tvPhoneNumber: TcxGridDBColumn
        Caption = 'Phone Number'
        DataBinding.FieldName = 'WorkPhone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 109
      end
      object tvLeaveStatus: TcxGridDBColumn
        Caption = 'Leave Status'
        DataBinding.FieldName = 'LeaveStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
    end
    object lv: TcxGridLevel
      GridView = tv
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 807
    Height = 41
    Align = alTop
    TabOrder = 2
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 432
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmTimeCards.ButtonImageList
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
        Hint = 'Refresh Data'
        Caption = 'btnRefresh'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        OnClick = btnRefreshClick
      end
      object btnReset: TToolButton
        Left = 47
        Top = 0
        Hint = 'Reset Filters'
        Caption = 'btnReset'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        OnClick = btnResetClick
      end
      object ToolButton3: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 94
        Top = 0
        Hint = 'Print'
        Caption = 'btnPrint'
        ImageIndex = 10
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPrintPreview: TPCTPrintPreview
        Left = 133
        Top = 0
        Hint = 'Print Preview'
        Caption = 'btnPrintPreview'
        ImageIndex = 11
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPageSetup: TPCTPageSetup
        Left = 172
        Top = 0
        Hint = 'Page Setup'
        Caption = 'btnPageSetup'
        ImageIndex = 13
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton4: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnCollapse: TPCTCollapseAll
        Left = 219
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'btnCollapse'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grd
      end
      object btnExpand: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'btnExpand'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        GridLink = grd
      end
      object ToolButton5: TToolButton
        Left = 297
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnExport: TToolButton
        Left = 305
        Top = 0
        Hint = 'Export to Excel'
        Caption = 'btnExport'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        OnClick = btnExportClick
      end
      object btnDateRange: TToolButton
        Left = 344
        Top = 0
        Hint = 'Enter Date Range'
        Caption = 'btnDateRange'
        ImageIndex = 12
        ParentShowHint = False
        ShowHint = True
        OnClick = btnDateRangeClick
      end
      object ToolButton6: TToolButton
        Left = 383
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 2
        Style = tbsSeparator
      end
    end
    object lblDateRange: TcxLabel
      Left = 399
      Top = 7
      Caption = 'Start Date: 1/1/2007 '
      ParentColor = False
      Style.Color = clBtnFace
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      TabOrder = 1
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grd
    PopupMenus = <>
    Left = 74
    Top = 228
  end
  object JvCreateProcess: TJvCreateProcess
    WaitForTerminate = False
    Left = 72
    Top = 172
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 236
    Top = 169
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    OnGetPrintTitle = dxComponentPrinter1GetPrintTitle
    Left = 72
    Top = 293
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grd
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
        '')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Manufacturing Process Improvement')
      PrinterPage.PageHeader.Font.Charset = DEFAULT_CHARSET
      PrinterPage.PageHeader.Font.Color = clBlack
      PrinterPage.PageHeader.Font.Height = -13
      PrinterPage.PageHeader.Font.Name = 'Tahoma'
      PrinterPage.PageHeader.Font.Style = [fsBold]
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45764.318562418980000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object qryNoJobHours: TADODataSet
    Connection = dmTimeCards.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @STARTDATE'#9'DATETIME = :StartDate'#13#10'DECLARE @ENDDATE'#9'DATET' +
      'IME = :EndDate'#13#10'DECLARE @TBLDATE'#9'DATETIME '#13#10#13#10'SET  @TBLDATE = @S' +
      'TARTDATE'#13#10#13#10'IF (OBJECT_ID('#39'TEMPDB..#tmpInstallers'#39') IS NOT NULL)' +
      #13#10#9'DROP TABLE #tmpInstallers'#13#10#160#13#10'CREATE TABLE #tmpInstallers (Ba' +
      'dgeNumber INT, StartDate DATETIME)'#13#10#13#10'WHILE @TBLDATE <= @ENDDATE' +
      #13#10'BEGIN'#13#10#9'IF DATENAME(weekday,@TBLDATE) <> '#39'Sunday'#39#13#10#9'BEGIN'#13#10#9#9'I' +
      'NSERT INTO #tmpInstallers '#13#10#9#9'SELECT BadgeNumber, @TBLDATE '#13#10#9#9'F' +
      'ROM _vdmHRInstallers'#13#10#9#9'WHERE StatusID = 1 AND @TBLDATE >= HireD' +
      'ate'#13#10#9'END'#13#10#13#10#9'SET @TBLDATE = DATEADD(dd, 1, @TBLDATE)'#13#10'END'#13#10#13#10'--' +
      'SELECT * FROM #tmpInstallers'#13#10#13#10'SELECT'#13#10#9' T.StartDate'#13#10#9',DATENAM' +
      'E(weekday,T.StartDate) AS Day'#13#10#9',I.Manager'#13#10#9',I.FullName AS Inst' +
      'allerName'#13#10#9',I.WorkPhone'#13#10#9',I.EmployeeID'#13#10#9',(SELECT CASE WHEN CO' +
      'UNT(ID) > 0 THEN '#39'On Leave'#39' ELSE NULL END'#13#10#9' FROM HR.dbo.Employe' +
      'eOnLeaveDates'#13#10#9' WHERE EmployeeID = I.EmployeeID AND T.StartDate' +
      ' BETWEEN OnLeaveStartDate AND ISNULL(OnLeaveEndDate,GETDATE())) ' +
      'AS LeaveStatus'#13#10'FROM #tmpInstallers T '#13#10#9'INNER JOIN _vdmHRInstal' +
      'lers I ON T.BadgeNumber = I.BadgeNumber'#13#10#9'LEFT OUTER JOIN TimeCa' +
      'rds TC ON TC.EmployeeBadgeNumber = T.BadgeNumber AND CONVERT(VAR' +
      'CHAR(10),TC.DateWorked, 120) = CONVERT(VARCHAR(10),T.StartDate, ' +
      '120)'#13#10#9'LEFT OUTER JOIN PCJobData JD ON CASE WHEN LEN(JD.Part) > ' +
      '0 THEN CAST(JD.JobNum AS VARCHAR(10))+ '#39'-'#39'+JD.Part ELSE CAST(JD.' +
      'JobNum AS VARCHAR(10)) END = TC.JobNum'#13#10'WHERE  CONVERT(VARCHAR(1' +
      '0),T.StartDate, 120) BETWEEN CONVERT(VARCHAR(10),@STARTDATE, 120' +
      ') AND CONVERT(VARCHAR(10),@ENDDATE, 120)'#13#10#9'AND ISNULL(TC.ID,0) =' +
      ' 0'#13#10'ORDER BY'#13#10#9' T.StartDate'#13#10#9',I.Manager'#13#10#9',I.FullName'#13#10#13#10'IF (OB' +
      'JECT_ID('#39'TEMPDB..#tmpInstallers'#39') IS NOT NULL)'#13#10#9'DROP TABLE #tmp' +
      'Installers'
    Parameters = <
      item
        Name = 'StartDate'
        DataType = ftDateTime
        Size = -1
        Value = 45323d
      end
      item
        Name = 'EndDate'
        DataType = ftDateTime
        Size = -1
        Value = 45351d
      end>
    Left = 424
    Top = 168
  end
  object dsNoJobHours: TDataSource
    DataSet = qryNoJobHours
    Left = 424
    Top = 224
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 424
    Top = 280
  end
end
