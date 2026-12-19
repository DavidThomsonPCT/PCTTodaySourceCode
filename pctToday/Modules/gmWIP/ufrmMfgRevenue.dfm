object frmMfgRevenue: TfrmMfgRevenue
  Left = 1990
  Top = 189
  Caption = 'Manufacturing Revenue Report'
  ClientHeight = 815
  ClientWidth = 1666
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 1666
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Color = clBtnFace
    Images = dmWIP.imgList
    ParentColor = False
    TabOrder = 0
    ExplicitWidth = 1600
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
      GridLink = grdRevenue
    end
    object PCTResetGrid1: TPCTResetGrid
      Left = 49
      Top = 0
      Hint = 'Reset Grid to Default View'
      Caption = 'PCTResetGrid1'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      GridLink = grdRevenue
    end
    object ToolButton4: TToolButton
      Left = 90
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 1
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
    object ToolButton9: TToolButton
      Left = 221
      Top = 0
      Width = 8
      Caption = 'ToolButton9'
      ImageIndex = 5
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
      GridLink = grdRevenue
    end
    object PCTExpandAll1: TPCTExpandAll
      Left = 270
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'PCTExpandAll1'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      GridLink = grdRevenue
    end
    object ToolButton2: TToolButton
      Left = 311
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 9
      Style = tbsSeparator
    end
    object btnExport: TToolButton
      Left = 319
      Top = 0
      Caption = 'btnExport'
      ImageIndex = 15
      OnClick = btnExportClick
    end
    object btnDateRange: TToolButton
      Left = 360
      Top = 0
      Hint = 'Select a specified date range'
      ImageIndex = 10
      ParentShowHint = False
      ShowHint = True
      OnClick = btnDateRangeClick
    end
    object ToolButton3: TToolButton
      Left = 401
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 10
      Style = tbsSeparator
    end
    object lblDateRange: TcxLabel
      Left = 409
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
  object cxTabControl1: TcxTabControl
    Left = 0
    Top = 39
    Width = 1666
    Height = 24
    Align = alTop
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
    ExplicitWidth = 1600
    ClientRectBottom = 26
    ClientRectRight = 1666
    ClientRectTop = 26
  end
  object grdRevenue: TcxGrid
    Left = 0
    Top = 63
    Width = 1666
    Height = 752
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 1600
    object tvRevenue: TcxGridDBTableView
      Tag = 1
      DataController.DataSource = dsRevenue
      DataController.KeyFieldNames = 'ID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvRevenueJobnum
        end
        item
          Format = '$,0'
          Kind = skSum
          Position = spFooter
          Column = tvRevenueAddedAmount
        end
        item
          Format = '0,0 lf'
          Kind = skSum
          Position = spFooter
          Column = tvRevenueAddedLF
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Position = spFooter
          Column = tvRevenueProductivityBaseline
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skAverage
          Position = spFooter
          Column = tvRevenueRevenuePerMFG
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Position = spFooter
          Column = tvRevenueDifference1
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Position = spFooter
          Column = tvRevenueDifference2
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Position = spFooter
          Column = tvRevenueMFGRev
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skMax
          Position = spFooter
          Column = tvRevenueAverageRevMFG
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Position = spFooter
          Column = tvRevenueBaselineChange
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvRevenueJobnum
        end
        item
          Format = '$,0'
          Kind = skSum
          Column = tvRevenueAddedAmount
        end
        item
          Format = '0,0 lf'
          Kind = skSum
          Column = tvRevenueAddedLF
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Column = tvRevenueProductivityBaseline
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skAverage
          Column = tvRevenueRevenuePerMFG
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Column = tvRevenueDifference1
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Column = tvRevenueDifference2
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Column = tvRevenueMFGRev
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skMax
          Column = tvRevenueAverageRevMFG
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Column = tvRevenueBaselineChange
        end>
      DataController.Summary.Options = [soNullIgnore]
      DataController.Summary.OnAfterSummary = tvRevenueDataControllerSummaryAfterSummary
      DataController.OnCompare = tvRevenueDataControllerCompare
      DateTimeHandling.IgnoreTimeForFiltering = True
      DateTimeHandling.UseLongDateFormat = False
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
      Styles.ContentOdd = dmWIP.styOddRow
      OnCustomDrawColumnHeader = tvRevenueCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvRevenueCustomDrawGroupCell
      object tvRevenueID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvRevenueJobnum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'Jobnum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvRevenuePart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvRevenueContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvRevenueJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvRevenueCustomProduction: TcxGridDBColumn
        Caption = 'Department'
        DataBinding.FieldName = 'CustomProduction'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvRevenueSalesInitial: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvRevenuePercentDate: TcxGridDBColumn
        Caption = 'Percent Date'
        DataBinding.FieldName = 'PercentDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvRevenueCurrentPercent: TcxGridDBColumn
        Caption = 'Current Percent'
        DataBinding.FieldName = 'CurrentPercent'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = tvRevenueAddedPercentGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvRevenueCurrentAmount: TcxGridDBColumn
        Caption = 'Current Amount'
        DataBinding.FieldName = 'CurrentAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvRevenueCurrentLF: TcxGridDBColumn
        Caption = 'Current LF'
        DataBinding.FieldName = 'CurrentLF'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvRevenueAddedPercent: TcxGridDBColumn
        Caption = 'Added Percent'
        DataBinding.FieldName = 'AddedPercent'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = tvRevenueAddedPercentGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvRevenueAddedAmount: TcxGridDBColumn
        Caption = 'Added Amount'
        DataBinding.FieldName = 'AddedAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '$,0.00;($,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvRevenueAddedLF: TcxGridDBColumn
        Caption = 'Added LF'
        DataBinding.FieldName = 'AddedLF'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvRevenueLoggedInDate: TcxGridDBColumn
        DataBinding.FieldName = 'LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvRevenueLoggedInBy: TcxGridDBColumn
        DataBinding.FieldName = 'LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvRevenueFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvRevenueLF_Size_Final: TcxGridDBColumn
        Caption = 'LF Size Final'
        DataBinding.FieldName = 'LF_Size_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvRevenueFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales Date'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvRevenueMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start Date'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvRevenueShipped: TcxGridDBColumn
        Caption = 'Shipped Date'
        DataBinding.FieldName = 'Shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvRevenueWIP_LF: TcxGridDBColumn
        Caption = 'WIP LF'
        DataBinding.FieldName = 'WIP_LF'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvRevenueProductivityBaseline: TcxGridDBColumn
        Caption = 'Job Total Productivity Baseline'
        DataBinding.FieldName = 'MfgTotalHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvRevenueBaselineChange: TcxGridDBColumn
        Caption = 'Productivity Baseline Change'
        DataBinding.FieldName = 'ProductivityBaselineChange'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 4
        Properties.DisplayFormat = ',0.0000;(,0.0000)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvRevenueRevenuePerMFG: TcxGridDBColumn
        Caption = 'Revenue / MFG Task Hours'
        DataBinding.FieldName = 'RevenueMFGTaskHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvRevenueAverageRevMFG: TcxGridDBColumn
        Caption = 'Average Rev / MFG Hours'
        DataBinding.FieldName = 'AverageRevMFG'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvRevenueDifference1: TcxGridDBColumn
        Caption = 'Difference between Act. and Avg Rev / Task'
        DataBinding.FieldName = 'DifferenceActAvgRevTask'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvRevenueDifference2: TcxGridDBColumn
        Caption = 'Difference / Completed Task Hr'
        DataBinding.FieldName = 'DifferenceCompletedTaskHr'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvRevenueMFGRev: TcxGridDBColumn
        Caption = 'MFG Rev by Avg Rev/Task'
        DataBinding.FieldName = 'MFGRevAvgRevTask'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
    end
    object lvRevenue: TcxGridLevel
      GridView = tvRevenue
    end
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 760
    Top = 2
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdRevenue
    PopupMenus = <>
    Left = 844
    Top = 10
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 902
    Top = 11
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdRevenue
      DateFormat = 1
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
        'Manufacturing Revenue Report')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.Caption = 'Bid Report'
      ReportDocument.CreationDate = 45290.754253599540000000
      ReportTitle.Font.Charset = ANSI_CHARSET
      ReportTitle.Font.Color = clBlack
      ReportTitle.Font.Height = -19
      ReportTitle.Font.Name = 'Tahoma'
      ReportTitle.Font.Style = [fsBold]
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object qryRevenue: TADODataSet
    Active = True
    Connection = dmWIP.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @STARTDATE DATETIME = :StartDate'#13#10'DECLARE @ENDDATE DATET' +
      'IME = :EndDate'#13#10#13#10'SELECT W.ID'#13#10#9',JD.ID AS JobID'#13#10#9',W.Jobnum'#13#10#9',W' +
      '.Part'#13#10#9',W.LoggedInDate'#13#10#9',W.LoggedInBy'#13#10#9',W.PercentDate'#13#10#9',W.Cu' +
      'rrentPercent'#13#10#9',W.CurrentAmount'#13#10#9',W.AddedPercent'#13#10#9',W.AddedAmou' +
      'nt'#13#10#9',JD.Finalized_Sales'#13#10#9',JD.Finalized_Sales_Amount'#13#10#9',JD.Cut_' +
      'Job'#13#10#9',JD.Shipped'#13#10#9',JD.Contractor'#13#10#9',JD.Job_Name'#13#10#9',JD.LF_Size_' +
      'Final'#13#10#9',W.CurrentLF'#13#10#9',W.AddedLF'#13#10#9',JD.WIP_LF'#13#10#9',JD.Sales_Class' +
      #13#10#9',JD.Job_Location'#13#10#9',JD.Mfg_Start'#13#10#9',JD.Sales_Initial'#13#10#9',S.Mfg' +
      'TotalHours'#13#10#9',JD.CustomProduction'#13#10#13#10#9',(SELECT AVG(CASE WHEN ISN' +
      'ULL((S.MfgTotalHours*W.AddedPercent),0) = 0 THEN NULL ELSE W.Add' +
      'edAmount/(S.MfgTotalHours*W.AddedPercent) END) AS AverageRevMFG'#13 +
      #10#9'  FROM dbo.WIP W'#13#10#9#9'LEFT OUTER JOIN ProductivityBaselineSummar' +
      'y S ON S.JobID = W.JobID'#13#10#9'  WHERE CONVERT(VARCHAR(10),W.Percent' +
      'Date,120) BETWEEN CONVERT(VARCHAR(10),@STARTDATE,120) AND CONVER' +
      'T(VARCHAR(10),@ENDDATE,120)) AS AverageRevMFG'#13#10#13#10#9',(S.MfgTotalHo' +
      'urs*W.AddedPercent) AS ProductivityBaselineChange'#13#10#13#10#9',CASE WHEN' +
      ' ISNULL((S.MfgTotalHours*W.AddedPercent),0) = 0 THEN NULL ELSE W' +
      '.AddedAmount/(S.MfgTotalHours*W.AddedPercent) END AS RevenueMFGT' +
      'askHours'#13#10#13#10#9',(S.MfgTotalHours*W.AddedPercent) * (SELECT AVG(CAS' +
      'E WHEN ISNULL((S.MfgTotalHours*W.AddedPercent),0) = 0 THEN NULL ' +
      'ELSE W.AddedAmount/(S.MfgTotalHours*W.AddedPercent) END) AS Aver' +
      'ageRevMFG'#13#10#9'  FROM dbo.WIP W'#13#10#9#9'LEFT OUTER JOIN ProductivityBase' +
      'lineSummary S ON S.JobID = W.JobID'#13#10#9'  WHERE CONVERT(VARCHAR(10)' +
      ',W.PercentDate,120) BETWEEN CONVERT(VARCHAR(10),@STARTDATE,120) ' +
      'AND CONVERT(VARCHAR(10),@ENDDATE,120)) AS MFGRevAvgRevTask'#13#10#13#10#9',' +
      '(SELECT AVG(CASE WHEN ISNULL((S.MfgTotalHours*W.AddedPercent),0)' +
      ' = 0 THEN NULL ELSE W.AddedAmount/(S.MfgTotalHours*W.AddedPercen' +
      't) END) AS AverageRevMFG'#13#10#9'  FROM dbo.WIP W'#13#10#9#9'LEFT OUTER JOIN P' +
      'roductivityBaselineSummary S ON S.JobID = W.JobID'#13#10#9'  WHERE CONV' +
      'ERT(VARCHAR(10),W.PercentDate,120) BETWEEN CONVERT(VARCHAR(10),@' +
      'STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)) -'#13#10#9#9'CASE ' +
      'WHEN ISNULL((S.MfgTotalHours*W.AddedPercent),0) = 0 THEN NULL EL' +
      'SE W.AddedAmount/(S.MfgTotalHours*W.AddedPercent) END AS Differe' +
      'nceActAvgRevTask'#13#10#13#10#9',(SELECT AVG(CASE WHEN ISNULL((S.MfgTotalHo' +
      'urs*W.AddedPercent),0) = 0 THEN NULL ELSE W.AddedAmount/(S.MfgTo' +
      'talHours*W.AddedPercent) END) AS AverageRevMFG'#13#10#9'  FROM dbo.WIP ' +
      'W'#13#10#9#9'LEFT OUTER JOIN ProductivityBaselineSummary S ON S.JobID = ' +
      'W.JobID'#13#10#9'  WHERE CONVERT(VARCHAR(10),W.PercentDate,120) BETWEEN' +
      ' CONVERT(VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@EN' +
      'DDATE,120)) -'#13#10#9#9'CASE WHEN ISNULL((S.MfgTotalHours*W.AddedPercen' +
      't),0) = 0 THEN NULL ELSE W.AddedAmount/(S.MfgTotalHours*W.AddedP' +
      'ercent) END /'#13#10#9#9' (S.MfgTotalHours*W.AddedPercent) AS Difference' +
      'CompletedTaskHr'#13#10#13#10'FROM dbo.WIP W'#13#10#9'INNER JOIN dbo.PCJobData JD ' +
      'ON JD.ID = W.JobID'#13#10#9'LEFT OUTER JOIN ProductivityBaselineSummary' +
      ' S ON S.JobID = W.JobID'#13#10'WHERE (JD.JobNum NOT IN (888,999))'#13#10#9'AN' +
      'D CONVERT(VARCHAR(10),W.PercentDate,120) BETWEEN CONVERT(VARCHAR' +
      '(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'#9
    Parameters = <
      item
        Name = 'StartDate'
        DataType = ftDateTime
        Size = -1
        Value = 45658d
      end
      item
        Name = 'EndDate'
        DataType = ftDateTime
        Size = -1
        Value = 46022d
      end>
    Left = 192
    Top = 256
  end
  object dsRevenue: TDataSource
    DataSet = qryRevenue
    Left = 192
    Top = 312
  end
end
