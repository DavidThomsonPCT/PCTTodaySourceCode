inherited frmShippedReport: TfrmShippedReport
  Left = 1939
  Top = 10
  Caption = 'Shipped Report'
  ClientHeight = 1060
  ClientWidth = 1794
  Position = poMainFormCenter
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 1041
    Width = 1794
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1794
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Color = clBtnFace
    Images = dmShippedReport.imgLstButtonGlyphs
    ParentColor = False
    TabOrder = 1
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
      ImageIndex = 12
      OnClick = btnExportClick
    end
    object btnDateRange: TToolButton
      Left = 360
      Top = 0
      Hint = 'Select a specified date range'
      ImageIndex = 13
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
      Height = 39
      Width = 117
    end
    object ToolButton6: TToolButton
      Left = 526
      Top = 0
      Width = 8
      Caption = 'ToolButton6'
      ImageIndex = 11
      Style = tbsSeparator
    end
    object btnUpdate: TToolButton
      Left = 534
      Top = 0
      Hint = 'Update Sub Dept from Errors'
      ImageIndex = 15
      ParentShowHint = False
      ShowHint = True
      OnClick = btnUpdateClick
    end
    object ToolButton5: TToolButton
      Left = 575
      Top = 0
      Width = 8
      Caption = 'ToolButton5'
      ImageIndex = 16
      Style = tbsSeparator
    end
    object btnDoors: TToolButton
      Left = 583
      Top = 0
      Caption = 'btnDoors'
      ImageIndex = 16
      OnClick = btnDoorsClick
    end
    object ToolButton8: TToolButton
      Left = 624
      Top = 0
      Width = 8
      Caption = 'ToolButton8'
      ImageIndex = 17
      Style = tbsSeparator
    end
  end
  object cxTabControl1: TcxTabControl [2]
    Left = 0
    Top = 39
    Width = 1794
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
    ClientRectBottom = 24
    ClientRectRight = 1794
    ClientRectTop = 24
  end
  object grdReport: TcxGrid [3]
    Left = 0
    Top = 63
    Width = 1794
    Height = 978
    Align = alClient
    TabOrder = 3
    LookAndFeel.ScrollbarMode = sbmClassic
    object tvReport: TcxGridDBTableView
      Tag = 1
      OnDblClick = tvReportDblClick
      OnMouseDown = tvReportMouseDown
      DataController.DataSource = dsReport
      DataController.KeyFieldNames = 'ctJobID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skCount
          Position = spFooter
          Column = tvReportJobNum
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportLF_SIZE_Final
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportFinalized_Sales_Amount
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          OnGetText = tvReportTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems3GetText
          FieldName = 'Percent_Complete_Of_Job'
          Column = tvReportteam
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          OnGetText = tvReportTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems3GetText
          FieldName = 'Percent_Complete_Delivery'
          Column = tvReportDelivery_Complete
        end
        item
          Format = '0.0'
          Kind = skAverage
          Position = spFooter
          Column = tvReportDays_ClosedShipped
        end
        item
          Format = '0.0'
          Kind = skAverage
          Position = spFooter
          Column = tvReportDays_StartClosed
        end
        item
          Format = '0.0'
          Kind = skAverage
          Position = spFooter
          Column = tvReportDaysBetween_ShippedDelivery
        end
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvReportMissing_Comments
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          OnGetText = tvReportTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems3GetText
          FieldName = 'Percent_Complete_CabInstall'
          Column = tvReportCabInstall_Complete
        end
        item
          Format = '0.0'
          Kind = skAverage
          Position = spFooter
          Column = tvReportDaysBetween_CommCabInstall
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          OnGetText = tvReportTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems3GetText
          FieldName = 'PunchMfg_SalesPer'
          Column = tvReportPunchMfg_SalesCom
        end
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvReportCabInstall_Missing_Comments
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          OnGetText = tvReportTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems3GetText
          FieldName = 'Percent_Complete_Of_Job'
          Column = tvReportShipped_Complete
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          OnGetText = tvReportTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems3GetText
          FieldName = 'PunchMfg_MfgPer'
          Column = tvReportPunchMfg_MfgCom
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          OnGetText = tvReportTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems3GetText
          FieldName = 'PunchMfg_OSPer'
          Column = tvReportPunchMfg_OSCom
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          OnGetText = tvReportTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems3GetText
          FieldName = 'Punch_Inst_Percent'
          Column = tvReportPunch_Inst_Complete
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportContractAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportDiscountAmount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skCount
          Column = tvReportJobNum
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = tvReportLF_SIZE_Final
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReportFinalized_Sales_Amount
        end
        item
          Format = '0.00'
          Kind = skAverage
          OnGetText = tvReportTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems3GetText
          FieldName = 'Percent_Complete_Of_Job'
          Column = tvReportShipped_Complete
        end
        item
          Format = '0.00'
          Kind = skAverage
          OnGetText = tvReportTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems3GetText
          FieldName = 'Percent_Complete_Delivery'
          Column = tvReportDelivery_Complete
        end
        item
          Format = '0.0'
          Kind = skAverage
          Column = tvReportDays_ClosedShipped
        end
        item
          Format = '0.0'
          Kind = skAverage
          Column = tvReportDays_StartClosed
        end
        item
          Format = '0.0'
          Kind = skAverage
          Column = tvReportDaysBetween_ShippedDelivery
        end
        item
          Format = ',0'
          Kind = skCount
          Column = tvReportMissing_Comments
        end
        item
          Format = '0.00'
          Kind = skAverage
          OnGetText = tvReportTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems3GetText
          FieldName = 'Percent_Complete_CabInstall'
          Column = tvReportCabInstall_Complete
        end
        item
          Format = '0.0'
          Kind = skAverage
          Column = tvReportDaysBetween_CommCabInstall
        end
        item
          Format = '0.00'
          Kind = skAverage
          OnGetText = tvReportTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems3GetText
          FieldName = 'Punch_Inst_Percent'
          Column = tvReportPunch_Inst_Complete
        end
        item
          Format = ',0'
          Kind = skCount
          Column = tvReportCabInstall_Missing_Comments
        end
        item
          Format = '0.00'
          Kind = skAverage
          OnGetText = tvReportTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems3GetText
          FieldName = 'PunchMfg_SalesPer'
          Column = tvReportPunchMfg_SalesCom
        end
        item
          Format = '0.00'
          Kind = skAverage
          OnGetText = tvReportTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems3GetText
          FieldName = 'PunchMfg_MfgPer'
          Column = tvReportPunchMfg_MfgCom
        end
        item
          Format = '0.00'
          Kind = skAverage
          OnGetText = tvReportTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems3GetText
          FieldName = 'PunchMfg_OSPer'
          Column = tvReportPunchMfg_OSCom
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReportDiscountAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReportContractAmount
        end>
      DataController.Summary.Options = [soNullIgnore]
      DataController.OnCompare = grdFinalizedSalesReportYearToDateDataControllerCompare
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
      Styles.ContentOdd = styOddRow
      OnCustomDrawColumnHeader = tvReportCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvReportCustomDrawGroupCell
      object tvReportctJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'ctJobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 73
      end
      object tvReportJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvReportSales_Class: TcxGridDBColumn
        Caption = 'Sales Class'
        DataBinding.FieldName = 'Sales_Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvReportbidtype: TcxGridDBColumn
        Caption = 'Market'
        DataBinding.FieldName = 'bidtype'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvReportBuyer: TcxGridDBColumn
        DataBinding.FieldName = 'Buyer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvReportOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvReportConstruction_Type: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvReportProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvReportJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvReportStreetNum: TcxGridDBColumn
        Caption = 'Street #'
        DataBinding.FieldName = 'Street_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportStreetName: TcxGridDBColumn
        Caption = 'Street Name'
        DataBinding.FieldName = 'Street_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvReportJob_Location: TcxGridDBColumn
        Caption = 'Job Location / City'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvReportZip: TcxGridDBColumn
        DataBinding.FieldName = 'Zip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReportCounty: TcxGridDBColumn
        DataBinding.FieldName = 'County'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvReportInstallCrew: TcxGridDBColumn
        Caption = 'Install Foreman'
        DataBinding.FieldName = 'InstallCrew'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReportsvc_CompletedBy: TcxGridDBColumn
        Caption = 'Install Supervisor'
        DataBinding.FieldName = 'svc_CompletedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportMiles_From_Shop: TcxGridDBColumn
        Caption = 'Miles From Shop'
        DataBinding.FieldName = 'Miles_From_Shop'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0;(0)'
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvReportSales_Initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvReportCustomProduction: TcxGridDBColumn
        Caption = 'Department'
        DataBinding.FieldName = 'CustomProduction'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvReportteam: TcxGridDBColumn
        Caption = 'Team'
        DataBinding.FieldName = 'team'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportContractAmount: TcxGridDBColumn
        Caption = 'Contract Amount'
        DataBinding.FieldName = 'ContractAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 85
      end
      object tvReportDiscountAmount: TcxGridDBColumn
        Caption = 'Discount Amount'
        DataBinding.FieldName = 'DiscountAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 85
      end
      object tvReportFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvReportFinalizedSalesComments: TcxGridDBColumn
        Caption = 'Finalized Sales Comments'
        DataBinding.FieldName = 'Expr3'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvReportLF_SIZE_Final: TcxGridDBColumn
        Caption = 'LF SIZE Final'
        DataBinding.FieldName = 'LF_SIZE_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportNumber_Of_Units: TcxGridDBColumn
        Caption = 'Number Of Units'
        DataBinding.FieldName = 'Number_Of_Units'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportsite_ready_date: TcxGridDBColumn
        Caption = 'Site Ready Date'
        DataBinding.FieldName = 'site_ready_date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportcommitted_delivery_date: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'committed_delivery_date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportinstalled: TcxGridDBColumn
        Caption = 'Install'
        DataBinding.FieldName = 'installed'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvReportServices: TcxGridDBColumn
        DataBinding.FieldName = 'Services'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvReportplanned_install_date: TcxGridDBColumn
        Caption = 'Planed Install Date'
        DataBinding.FieldName = 'planned_install_date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportplanned_shipped_date: TcxGridDBColumn
        Caption = 'Planned Ship Date'
        DataBinding.FieldName = 'planned_shipped_date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportWeekdays: TcxGridDBColumn
        DataBinding.FieldName = 'Weekdays'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportpd_DaysStartCommit: TcxGridDBColumn
        AlternateCaption = 'Between Mfg Start / Comm. Delivery'
        Caption = 'Days Past Committed'
        DataBinding.FieldName = 'pd_DaysStartCommit'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderGlyph.SourceDPI = 96
        HeaderGlyph.Data = {
          424D1E040000000000003600000028000000190000000A000000010020000000
          000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FCFCFCFF747474FFF9F9F9FFFFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFBFBFF7474
          74FFFAFAFAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00EFEFEFFF686868FF111111FFF6F6F6FFFFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFA
          FAFF252525FF616161FFEAEAEAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FEFEFEFFC5C5C5FF262626FF101010FF111111FF898989FFD9D9
          D9FFD0D0D0FFD0D0D0FFD0D0D0FFD0D0D0FFD1D1D1FFD0D0D0FFD1D1D1FFDADA
          DAFF9B9B9BFF282828FF2C2C2CFF313131FFBCBCBCFFFEFEFEFFFFFFFF00FFFF
          FF00FFFFFF00F8F8F8FF7C7C7CFF0E0E0EFF0F0F0FFF101010FF121212FF1313
          13FF141414FF171717FF181818FF191919FF1B1B1BFF1D1D1DFF1F1F1FFF2121
          21FF232323FF252525FF262626FF292929FF2D2D2DFF2D2D2DFF747474FFF4F4
          F4FFFFFFFF00D6D6D6FF313131FF0C0C0CFF0D0D0DFF0F0F0FFF101010FF1111
          11FF121212FF141414FF161616FF171717FF191919FF1B1B1BFF1C1C1CFF1F1F
          1FFF202020FF232323FF252525FF262626FF2A2A2AFF2C2C2CFF303030FF3434
          34FF444444FFCFCFCFFFD4D4D4FF2A2A2AFF0B0B0BFF0D0D0DFF0E0E0EFF0F0F
          0FFF111111FF131313FF141414FF151515FF171717FF191919FF1B1B1BFF1C1C
          1CFF1F1F1FFF202020FF232323FF252525FF272727FF2B2B2BFF2D2D2DFF3131
          31FF363636FF444444FFCDCDCDFFFFFFFF00F8F8F8FF7B7B7BFF0D0D0DFF0E0E
          0EFF0F0F0FFF111111FF121212FF141414FF161616FF171717FF191919FF1B1B
          1BFF1C1C1CFF1E1E1EFF202020FF232323FF252525FF272727FF2A2A2AFF2F2F
          2FFF2E2E2EFF797979FFF5F5F5FFFFFFFF00FFFFFF00FFFFFF00FEFEFEFFC9C9
          C9FF282828FF0F0F0FFF111111FF898989FFE1E1E1FFD9D9D9FFD9D9D9FFD9D9
          D9FFD9D9D9FFDADADAFFDADADAFFDADADAFFE1E1E1FF9D9D9DFF282828FF2C2C
          2CFF383838FFC2C2C2FFFEFEFEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00F1F1F1FF6E6E6EFF111111FFF4F4F4FFFFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFAFAFF2525
          25FF6D6D6DFFEEEEEEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FDFDFDFF7F7F7FFFF9F9F9FFFFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFB
          FBFF7D7D7DFFFCFCFCFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
        HeaderGlyphAlignmentHorz = taCenter
        HeaderGlyphAlignmentVert = vaBottom
        Width = 50
      end
      object tvReportMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportorders: TcxGridDBColumn
        Caption = 'Orders'
        DataBinding.FieldName = 'orders'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvReportDays_StartClosed: TcxGridDBColumn
        AlternateCaption = 'Between Mfg Start / Mfg Complete'
        Caption = 'Between'
        DataBinding.FieldName = 'DaysBetween_StartClosed'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderGlyph.SourceDPI = 96
        HeaderGlyph.Data = {
          424D1E040000000000003600000028000000190000000A000000010020000000
          000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FCFCFCFF747474FFF9F9F9FFFFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFBFBFF7474
          74FFFAFAFAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00EFEFEFFF686868FF111111FFF6F6F6FFFFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFA
          FAFF252525FF616161FFEAEAEAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FEFEFEFFC5C5C5FF262626FF101010FF111111FF898989FFD9D9
          D9FFD0D0D0FFD0D0D0FFD0D0D0FFD0D0D0FFD1D1D1FFD0D0D0FFD1D1D1FFDADA
          DAFF9B9B9BFF282828FF2C2C2CFF313131FFBCBCBCFFFEFEFEFFFFFFFF00FFFF
          FF00FFFFFF00F8F8F8FF7C7C7CFF0E0E0EFF0F0F0FFF101010FF121212FF1313
          13FF141414FF171717FF181818FF191919FF1B1B1BFF1D1D1DFF1F1F1FFF2121
          21FF232323FF252525FF262626FF292929FF2D2D2DFF2D2D2DFF747474FFF4F4
          F4FFFFFFFF00D6D6D6FF313131FF0C0C0CFF0D0D0DFF0F0F0FFF101010FF1111
          11FF121212FF141414FF161616FF171717FF191919FF1B1B1BFF1C1C1CFF1F1F
          1FFF202020FF232323FF252525FF262626FF2A2A2AFF2C2C2CFF303030FF3434
          34FF444444FFCFCFCFFFD4D4D4FF2A2A2AFF0B0B0BFF0D0D0DFF0E0E0EFF0F0F
          0FFF111111FF131313FF141414FF151515FF171717FF191919FF1B1B1BFF1C1C
          1CFF1F1F1FFF202020FF232323FF252525FF272727FF2B2B2BFF2D2D2DFF3131
          31FF363636FF444444FFCDCDCDFFFFFFFF00F8F8F8FF7B7B7BFF0D0D0DFF0E0E
          0EFF0F0F0FFF111111FF121212FF141414FF161616FF171717FF191919FF1B1B
          1BFF1C1C1CFF1E1E1EFF202020FF232323FF252525FF272727FF2A2A2AFF2F2F
          2FFF2E2E2EFF797979FFF5F5F5FFFFFFFF00FFFFFF00FFFFFF00FEFEFEFFC9C9
          C9FF282828FF0F0F0FFF111111FF898989FFE1E1E1FFD9D9D9FFD9D9D9FFD9D9
          D9FFD9D9D9FFDADADAFFDADADAFFDADADAFFE1E1E1FF9D9D9DFF282828FF2C2C
          2CFF383838FFC2C2C2FFFEFEFEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00F1F1F1FF6E6E6EFF111111FFF4F4F4FFFFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFAFAFF2525
          25FF6D6D6DFFEEEEEEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FDFDFDFF7F7F7FFFF9F9F9FFFFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFB
          FBFF7D7D7DFFFCFCFCFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
        HeaderGlyphAlignmentHorz = taCenter
        HeaderGlyphAlignmentVert = vaBottom
        Styles.Header = cxStyle1
        Width = 50
      end
      object tvReportClosed_By_Mfg: TcxGridDBColumn
        Caption = 'Mfg Complete'
        DataBinding.FieldName = 'Closed_By_Mfg'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportDays_ClosedShipped: TcxGridDBColumn
        AlternateCaption = 'Between Mfg Complete / Comm. Delivery'
        Caption = 'Between'
        DataBinding.FieldName = 'DaysBetween_ClosedShipped'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderGlyph.SourceDPI = 96
        HeaderGlyph.Data = {
          424D1E040000000000003600000028000000190000000A000000010020000000
          000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FCFCFCFF747474FFF9F9F9FFFFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFBFBFF7474
          74FFFAFAFAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00EFEFEFFF686868FF111111FFF6F6F6FFFFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFA
          FAFF252525FF616161FFEAEAEAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FEFEFEFFC5C5C5FF262626FF101010FF111111FF898989FFD9D9
          D9FFD0D0D0FFD0D0D0FFD0D0D0FFD0D0D0FFD1D1D1FFD0D0D0FFD1D1D1FFDADA
          DAFF9B9B9BFF282828FF2C2C2CFF313131FFBCBCBCFFFEFEFEFFFFFFFF00FFFF
          FF00FFFFFF00F8F8F8FF7C7C7CFF0E0E0EFF0F0F0FFF101010FF121212FF1313
          13FF141414FF171717FF181818FF191919FF1B1B1BFF1D1D1DFF1F1F1FFF2121
          21FF232323FF252525FF262626FF292929FF2D2D2DFF2D2D2DFF747474FFF4F4
          F4FFFFFFFF00D6D6D6FF313131FF0C0C0CFF0D0D0DFF0F0F0FFF101010FF1111
          11FF121212FF141414FF161616FF171717FF191919FF1B1B1BFF1C1C1CFF1F1F
          1FFF202020FF232323FF252525FF262626FF2A2A2AFF2C2C2CFF303030FF3434
          34FF444444FFCFCFCFFFD4D4D4FF2A2A2AFF0B0B0BFF0D0D0DFF0E0E0EFF0F0F
          0FFF111111FF131313FF141414FF151515FF171717FF191919FF1B1B1BFF1C1C
          1CFF1F1F1FFF202020FF232323FF252525FF272727FF2B2B2BFF2D2D2DFF3131
          31FF363636FF444444FFCDCDCDFFFFFFFF00F8F8F8FF7B7B7BFF0D0D0DFF0E0E
          0EFF0F0F0FFF111111FF121212FF141414FF161616FF171717FF191919FF1B1B
          1BFF1C1C1CFF1E1E1EFF202020FF232323FF252525FF272727FF2A2A2AFF2F2F
          2FFF2E2E2EFF797979FFF5F5F5FFFFFFFF00FFFFFF00FFFFFF00FEFEFEFFC9C9
          C9FF282828FF0F0F0FFF111111FF898989FFE1E1E1FFD9D9D9FFD9D9D9FFD9D9
          D9FFD9D9D9FFDADADAFFDADADAFFDADADAFFE1E1E1FF9D9D9DFF282828FF2C2C
          2CFF383838FFC2C2C2FFFEFEFEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00F1F1F1FF6E6E6EFF111111FFF4F4F4FFFFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFAFAFF2525
          25FF6D6D6DFFEEEEEEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FDFDFDFF7F7F7FFFF9F9F9FFFFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFB
          FBFF7D7D7DFFFCFCFCFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
        HeaderGlyphAlignmentHorz = taCenter
        HeaderGlyphAlignmentVert = vaBottom
        Styles.Header = cxStyle1
        Width = 50
      end
      object tvReportDaysBetween_ShippedDelivery: TcxGridDBColumn
        AlternateCaption = 'Between Comm. Delivery / Delivery Complete'
        Caption = 'Days Past'
        DataBinding.FieldName = 'DaysBetween_ShippedDelivery'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderGlyph.SourceDPI = 96
        HeaderGlyph.Data = {
          424D1E040000000000003600000028000000190000000A000000010020000000
          000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FCFCFCFF747474FFF9F9F9FFFFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFBFBFF7474
          74FFFAFAFAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00EFEFEFFF686868FF111111FFF6F6F6FFFFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFA
          FAFF252525FF616161FFEAEAEAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FEFEFEFFC5C5C5FF262626FF101010FF111111FF898989FFD9D9
          D9FFD0D0D0FFD0D0D0FFD0D0D0FFD0D0D0FFD1D1D1FFD0D0D0FFD1D1D1FFDADA
          DAFF9B9B9BFF282828FF2C2C2CFF313131FFBCBCBCFFFEFEFEFFFFFFFF00FFFF
          FF00FFFFFF00F8F8F8FF7C7C7CFF0E0E0EFF0F0F0FFF101010FF121212FF1313
          13FF141414FF171717FF181818FF191919FF1B1B1BFF1D1D1DFF1F1F1FFF2121
          21FF232323FF252525FF262626FF292929FF2D2D2DFF2D2D2DFF747474FFF4F4
          F4FFFFFFFF00D6D6D6FF313131FF0C0C0CFF0D0D0DFF0F0F0FFF101010FF1111
          11FF121212FF141414FF161616FF171717FF191919FF1B1B1BFF1C1C1CFF1F1F
          1FFF202020FF232323FF252525FF262626FF2A2A2AFF2C2C2CFF303030FF3434
          34FF444444FFCFCFCFFFD4D4D4FF2A2A2AFF0B0B0BFF0D0D0DFF0E0E0EFF0F0F
          0FFF111111FF131313FF141414FF151515FF171717FF191919FF1B1B1BFF1C1C
          1CFF1F1F1FFF202020FF232323FF252525FF272727FF2B2B2BFF2D2D2DFF3131
          31FF363636FF444444FFCDCDCDFFFFFFFF00F8F8F8FF7B7B7BFF0D0D0DFF0E0E
          0EFF0F0F0FFF111111FF121212FF141414FF161616FF171717FF191919FF1B1B
          1BFF1C1C1CFF1E1E1EFF202020FF232323FF252525FF272727FF2A2A2AFF2F2F
          2FFF2E2E2EFF797979FFF5F5F5FFFFFFFF00FFFFFF00FFFFFF00FEFEFEFFC9C9
          C9FF282828FF0F0F0FFF111111FF898989FFE1E1E1FFD9D9D9FFD9D9D9FFD9D9
          D9FFD9D9D9FFDADADAFFDADADAFFDADADAFFE1E1E1FF9D9D9DFF282828FF2C2C
          2CFF383838FFC2C2C2FFFEFEFEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00F1F1F1FF6E6E6EFF111111FFF4F4F4FFFFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFAFAFF2525
          25FF6D6D6DFFEEEEEEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FDFDFDFF7F7F7FFFF9F9F9FFFFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFB
          FBFF7D7D7DFFFCFCFCFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
        HeaderGlyphAlignmentHorz = taCenter
        HeaderGlyphAlignmentVert = vaBottom
        Styles.Header = cxStyle1
        Width = 50
      end
      object tvReportshipped: TcxGridDBColumn
        Caption = 'Shipped Date'
        DataBinding.FieldName = 'shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.Kind = ckDateTime
        Properties.SaveTime = False
        Properties.ShowTime = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 75
      end
      object tvReportClosed_By_Delivery: TcxGridDBColumn
        Caption = 'Delivery Complete'
        DataBinding.FieldName = 'Closed_By_Delivery'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportCommitted_CabInstall: TcxGridDBColumn
        Caption = 'Committed Install Date'
        DataBinding.FieldName = 'Committed_CabInstall'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportDaysBetween_CommCabInstall: TcxGridDBColumn
        AlternateCaption = 'Between Comm. Install / Install Complete'
        Caption = 'Days Past'
        DataBinding.FieldName = 'DaysBetween_CommCabInstall'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderGlyph.SourceDPI = 96
        HeaderGlyph.Data = {
          424D1E040000000000003600000028000000190000000A000000010020000000
          000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FCFCFCFF747474FFF9F9F9FFFFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFBFBFF7474
          74FFFAFAFAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00EFEFEFFF686868FF111111FFF6F6F6FFFFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFA
          FAFF252525FF616161FFEAEAEAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FEFEFEFFC5C5C5FF262626FF101010FF111111FF898989FFD9D9
          D9FFD0D0D0FFD0D0D0FFD0D0D0FFD0D0D0FFD1D1D1FFD0D0D0FFD1D1D1FFDADA
          DAFF9B9B9BFF282828FF2C2C2CFF313131FFBCBCBCFFFEFEFEFFFFFFFF00FFFF
          FF00FFFFFF00F8F8F8FF7C7C7CFF0E0E0EFF0F0F0FFF101010FF121212FF1313
          13FF141414FF171717FF181818FF191919FF1B1B1BFF1D1D1DFF1F1F1FFF2121
          21FF232323FF252525FF262626FF292929FF2D2D2DFF2D2D2DFF747474FFF4F4
          F4FFFFFFFF00D6D6D6FF313131FF0C0C0CFF0D0D0DFF0F0F0FFF101010FF1111
          11FF121212FF141414FF161616FF171717FF191919FF1B1B1BFF1C1C1CFF1F1F
          1FFF202020FF232323FF252525FF262626FF2A2A2AFF2C2C2CFF303030FF3434
          34FF444444FFCFCFCFFFD4D4D4FF2A2A2AFF0B0B0BFF0D0D0DFF0E0E0EFF0F0F
          0FFF111111FF131313FF141414FF151515FF171717FF191919FF1B1B1BFF1C1C
          1CFF1F1F1FFF202020FF232323FF252525FF272727FF2B2B2BFF2D2D2DFF3131
          31FF363636FF444444FFCDCDCDFFFFFFFF00F8F8F8FF7B7B7BFF0D0D0DFF0E0E
          0EFF0F0F0FFF111111FF121212FF141414FF161616FF171717FF191919FF1B1B
          1BFF1C1C1CFF1E1E1EFF202020FF232323FF252525FF272727FF2A2A2AFF2F2F
          2FFF2E2E2EFF797979FFF5F5F5FFFFFFFF00FFFFFF00FFFFFF00FEFEFEFFC9C9
          C9FF282828FF0F0F0FFF111111FF898989FFE1E1E1FFD9D9D9FFD9D9D9FFD9D9
          D9FFD9D9D9FFDADADAFFDADADAFFDADADAFFE1E1E1FF9D9D9DFF282828FF2C2C
          2CFF383838FFC2C2C2FFFEFEFEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00F1F1F1FF6E6E6EFF111111FFF4F4F4FFFFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFAFAFF2525
          25FF6D6D6DFFEEEEEEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FDFDFDFF7F7F7FFFF9F9F9FFFFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFB
          FBFF7D7D7DFFFCFCFCFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
        HeaderGlyphAlignmentHorz = taCenter
        HeaderGlyphAlignmentVert = vaBottom
        Styles.Header = cxStyle1
        Width = 50
      end
      object tvReportInstallScorecardDate: TcxGridDBColumn
        Caption = 'Install Scorecard'
        DataBinding.FieldName = 'InstallScorecardDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportPunch_Inst_CommitDate: TcxGridDBColumn
        Caption = 'Install PL Commit Date'
        DataBinding.FieldName = 'Punch_Inst_CommitDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportPunch_Inst_CompleteDate: TcxGridDBColumn
        Caption = 'Install PL Complete Date'
        DataBinding.FieldName = 'Punch_Inst_CompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportPercent_Complete_Of_Job: TcxGridDBColumn
        Caption = '% Mfg Complete'
        DataBinding.FieldName = 'Percent_Complete_Of_Job'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportPercent_Complete_Delivery: TcxGridDBColumn
        Caption = '% Delivery Complete'
        DataBinding.FieldName = 'Percent_Complete_Delivery'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportPercent_Complete_CabInstall: TcxGridDBColumn
        Caption = '% Install Complete'
        DataBinding.FieldName = 'Percent_Complete_CabInstall'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportPercent_Complete_InstPL: TcxGridDBColumn
        Caption = '% Install PL'
        DataBinding.FieldName = 'Punch_Inst_Percent'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportShipped_Complete: TcxGridDBColumn
        Caption = 'Mfg 100% Complete'
        DataBinding.FieldName = 'Shipped_Complete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportDelivery_Complete: TcxGridDBColumn
        Caption = 'Delivery 100% Complete'
        DataBinding.FieldName = 'Delivery_Complete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportCabInstall_Complete: TcxGridDBColumn
        Caption = 'Company Install Complete %'
        DataBinding.FieldName = 'CabInstall_Complete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportPunch_Inst_Complete: TcxGridDBColumn
        Caption = 'Company Install PL Complete %'
        DataBinding.FieldName = 'Punch_Inst_Complete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportMissing_MainDept: TcxGridDBColumn
        Caption = 'Missing Dept'
        DataBinding.FieldName = 'Missing_MainDept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvReportMissing_Items: TcxGridDBColumn
        Caption = 'Mfg/Del # of Missing Items'
        DataBinding.FieldName = 'Missing_Items'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvReportMissing_Comments: TcxGridDBColumn
        Caption = 'Mfg/Del Missing Items Description'
        DataBinding.FieldName = 'Missing_Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvReportCabInstall_Missing_Items: TcxGridDBColumn
        Caption = 'Install # of Missing Items'
        DataBinding.FieldName = 'CabInstall_Missing_Items'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvReportCabInstall_Missing_Comments: TcxGridDBColumn
        Caption = 'Missing Items Description'
        DataBinding.FieldName = 'CabInstall_Missing_Comments'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvReportCabInstall_Missing_Reasons: TcxGridDBColumn
        Caption = 'Install Missing Items Reason'
        DataBinding.FieldName = 'CabInstall_Missing_Reasons'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvReportPunchMfg_SalesCheck: TcxGridDBColumn
        Caption = 'Sales'
        DataBinding.FieldName = 'PunchMfg_SalesCheck'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.NullStyle = nssUnchecked
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvReportPunchMfg_SalesCom: TcxGridDBColumn
        Caption = 'Sales Install Complete %'
        DataBinding.FieldName = 'PunchMfg_SalesCom'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvReportPunchMfg_SalesComStylesGetContentStyle
        Width = 65
      end
      object tvReportMissing_SubDept: TcxGridDBColumn
        Caption = 'Sub: Sales'
        DataBinding.FieldName = 'Missing_SubDept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvReportPunchMfg_MfgCheck: TcxGridDBColumn
        Caption = 'Mfg'
        DataBinding.FieldName = 'PunchMfg_MfgCheck'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.NullStyle = nssUnchecked
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvReportPunchMfg_MfgCom: TcxGridDBColumn
        Caption = 'Mfg Install Complete %'
        DataBinding.FieldName = 'PunchMfg_MfgCom'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvReportPunchMfg_MfgComStylesGetContentStyle
        Width = 65
      end
      object tvReportMissing_SubDept_Mfg: TcxGridDBColumn
        Caption = 'Sub: Mfg'
        DataBinding.FieldName = 'Missing_SubDept_Mfg'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvReportPunchMfg_OSCheck: TcxGridDBColumn
        Caption = 'OS'
        DataBinding.FieldName = 'PunchMfg_OSCheck'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.NullStyle = nssUnchecked
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvReportPunchMfg_OSCom: TcxGridDBColumn
        Caption = 'OS Install Complete %'
        DataBinding.FieldName = 'PunchMfg_OSCom'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvReportPunchMfg_OSComStylesGetContentStyle
        Width = 65
      end
      object tvReportMissing_SubDept_OS: TcxGridDBColumn
        Caption = 'Sub: OS'
        DataBinding.FieldName = 'Missing_SubDept_OS'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvReportPunch_Inst_MissingItems: TcxGridDBColumn
        Caption = 'Install PL # of Missing Items'
        DataBinding.FieldName = 'Punch_Inst_MissingItems'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvReportPunch_Inst_MissingComments: TcxGridDBColumn
        Caption = 'Install PL Missing Items Description'
        DataBinding.FieldName = 'Punch_Inst_MissingComments'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvReportPunch_Inst_MissingReasons: TcxGridDBColumn
        Caption = 'Install PL Missing Items Reason'
        DataBinding.FieldName = 'Punch_Inst_MissingReasons'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvReportMissing_LoggedInBy: TcxGridDBColumn
        Caption = 'Mfg Missing Logged In By'
        DataBinding.FieldName = 'Missing_LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportMissing_LoggedInDate: TcxGridDBColumn
        Caption = 'Mfg Missing Logged In Date'
        DataBinding.FieldName = 'Missing_LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.Kind = ckDateTime
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportDelivery_Missing_LoggedInBy: TcxGridDBColumn
        Caption = 'Del Missing Logged In By'
        DataBinding.FieldName = 'Delivery_Missing_LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportDelivery_Missing_LoggedInDate: TcxGridDBColumn
        Caption = 'Del Missing Logged In Date'
        DataBinding.FieldName = 'Delivery_Missing_LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.Kind = ckDateTime
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportCabInstall_Missing_LoggedInBy: TcxGridDBColumn
        Caption = 'Scorecard Logged In By'
        DataBinding.FieldName = 'CabInstall_Missing_LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportCabInstall_Missing_LoggedInDate: TcxGridDBColumn
        Caption = 'Scorecard Logged In Date'
        DataBinding.FieldName = 'CabInstall_Missing_LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvReportCabInstall_Missing_LoggedInDateStylesGetContentStyle
        Width = 75
      end
      object tvReportclosed_by_payment: TcxGridDBColumn
        Caption = 'Closed by Payment'
        DataBinding.FieldName = 'closed_by_payment'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportFinal_Invoice: TcxGridDBColumn
        Caption = 'Final Invoice'
        DataBinding.FieldName = 'Final_Invoice'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportPunchMfg_SalesPer: TcxGridDBColumn
        Caption = 'Missed Install - Sales'
        DataBinding.FieldName = 'PunchMfg_SalesPer'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        OnGetDisplayText = tvReportPunchMfg_SalesPerGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvReportPunchMfg_MfgPer: TcxGridDBColumn
        Caption = 'Missed Install - Mfg'
        DataBinding.FieldName = 'PunchMfg_MfgPer'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        OnGetDisplayText = tvReportPunchMfg_SalesPerGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvReportPunchMfg_OSPer: TcxGridDBColumn
        Caption = 'Missed Install - OS'
        DataBinding.FieldName = 'PunchMfg_OSPer'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        OnGetDisplayText = tvReportPunchMfg_SalesPerGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvReportPunch_Mfg_Complete: TcxGridDBColumn
        Caption = 'Mfg Punchlist Complete %'
        DataBinding.FieldName = 'Punch_Mfg_Complete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvReportPunch_Mfg_LoggedInBy: TcxGridDBColumn
        Caption = 'Mfg PL Logged In By'
        DataBinding.FieldName = 'Punch_Mfg_LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportPunch_Mfg_LoggedInDate: TcxGridDBColumn
        Caption = 'Mfg PL Logged In Date'
        DataBinding.FieldName = 'Punch_Mfg_LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportPunch_Del_Complete: TcxGridDBColumn
        Caption = 'Del Punchlist Complete %'
        DataBinding.FieldName = 'Punch_Del_Complete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvReportPunch_Del_LoggedInBy: TcxGridDBColumn
        Caption = 'Del PL Logged In By'
        DataBinding.FieldName = 'Punch_Del_LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportPunch_Del_LoggedInDate: TcxGridDBColumn
        Caption = 'Del PL Logged In Date'
        DataBinding.FieldName = 'Punch_Del_LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportPunch_Inst_Complete2: TcxGridDBColumn
        Caption = 'Inst Punchlist Complete %'
        DataBinding.FieldName = 'Punch_Inst_Complete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvReportPunch_Inst_LoggedInBy: TcxGridDBColumn
        Caption = 'Inst PL Logged In By'
        DataBinding.FieldName = 'Punch_Inst_LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportPunch_Inst_LoggedInDate: TcxGridDBColumn
        Caption = 'Inst PL Logged In Date'
        DataBinding.FieldName = 'Punch_Inst_LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportPunch_Main_Dept: TcxGridDBColumn
        Caption = 'Punchlist Main Dept'
        DataBinding.FieldName = 'Punch_Main_Dept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvReporttr_Shift: TcxGridDBColumn
        Caption = 'Shift'
        DataBinding.FieldName = 'tr_Shift'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvReporttr_Truck: TcxGridDBColumn
        Caption = 'Truck'
        DataBinding.FieldName = 'tr_Truck'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvReporttr_Stop: TcxGridDBColumn
        Caption = 'Stop'
        DataBinding.FieldName = 'tr_Stop'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvReporttr_DepartureTime: TcxGridDBColumn
        Caption = 'Departure Time'
        DataBinding.FieldName = 'tr_DepartureTime'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvReporttr_OnsiteTime: TcxGridDBColumn
        Caption = 'Onsite Time'
        DataBinding.FieldName = 'tr_OnsiteTime'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvReporttr_CKatDel: TcxGridDBColumn
        Caption = 'Check on Delivery'
        DataBinding.FieldName = 'tr_CKatDel'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvReporttr_Driver: TcxGridDBColumn
        Caption = 'Driver'
        DataBinding.FieldName = 'tr_Driver'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvReporttr_Helper1: TcxGridDBColumn
        Caption = 'Helper 1'
        DataBinding.FieldName = 'tr_Helper1'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvReporttr_Helper2: TcxGridDBColumn
        Caption = 'Helper 2'
        DataBinding.FieldName = 'tr_Helper2'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvReporttr_Helper3: TcxGridDBColumn
        Caption = 'Helper 3'
        DataBinding.FieldName = 'tr_Helper3'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvReporttr_Route: TcxGridDBColumn
        Caption = 'Route'
        DataBinding.FieldName = 'tr_Route'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
    end
    object lvReport: TcxGridLevel
      GridView = tvReport
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 98
    Top = 223
  end
  inherited tmrCheckUpdate: TTimer
    Left = 98
    Top = 168
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdReport
    PopupMenus = <>
    Left = 98
    Top = 334
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 98
    Top = 389
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdReport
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
        'Shipped Report')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.Caption = 'Bid Report'
      ReportDocument.CreationDate = 45481.462443020840000000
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
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 98
    Top = 444
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 98
    Top = 500
    PixelsPerInch = 96
    object styOddRow: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
    object cxStyle1: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'Tahoma'
      Font.Style = []
    end
  end
  object dsReport: TDataSource
    DataSet = qryReport
    Left = 306
    Top = 264
  end
  object qryReport: TADOQuery
    Connection = dmShippedReport.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT * '
      'FROM DataEntryView  '
      'WHERE (shipped > '#39'7/4/2021'#39') AND (shipped <= '#39'7/11/2021'#39') '
      'ORDER BY shipped')
    Left = 308
    Top = 212
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 448
    Top = 400
  end
  object cxGridPopupMenu2: TcxGridPopupMenu
    Grid = grdReport
    PopupMenus = <>
    Left = 416
    Top = 544
  end
  object pmPeriod: TPopupMenu
    Left = 58
    Top = 645
    object GroupThisColumnByDay1: TMenuItem
      Caption = 'Group By Day'
      Checked = True
      ImageIndex = 0
      OnClick = GroupThisColumnByDay1Click
    end
    object GroupThisColumnByWeek1: TMenuItem
      Caption = 'Group By Week'
      ImageIndex = 1
      OnClick = GroupThisColumnByWeek1Click
    end
    object GroupThisColumnByMonth1: TMenuItem
      Caption = 'Group By Month'
      ImageIndex = 2
      OnClick = GroupThisColumnByMonth1Click
    end
    object GroupByQuarter1: TMenuItem
      Caption = 'Group By Quarter'
      ImageIndex = 4
      OnClick = GroupByQuarter1Click
    end
    object GroupThisColumnByYear1: TMenuItem
      Caption = 'Group By Year'
      ImageIndex = 3
      OnClick = GroupThisColumnByYear1Click
    end
    object N3: TMenuItem
      Caption = '-'
    end
    object Clear1: TMenuItem
      Caption = 'Clear'
      OnClick = Clear1Click
    end
  end
  object imgLstSortGlyphs: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 14680472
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
end
