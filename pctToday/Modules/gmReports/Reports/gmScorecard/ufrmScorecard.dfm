inherited frmScorecard: TfrmScorecard
  Left = -27
  Top = 140
  Caption = 'Delivery Scorecard'
  ClientHeight = 1038
  ClientWidth = 1830
  ExplicitLeft = -747
  ExplicitTop = -226
  ExplicitWidth = 1848
  ExplicitHeight = 1079
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 1019
    Width = 1830
    ExplicitTop = 1019
    ExplicitWidth = 1830
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1830
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Color = clBtnFace
    Images = dmScorecard.imgLstButtonGlyphs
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
      GridLink = cxGrid
    end
    object PCTResetGrid1: TPCTResetGrid
      Left = 49
      Top = 0
      Hint = 'Reset Grid to Default View'
      Caption = 'PCTResetGrid1'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid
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
      GridLink = cxGrid
    end
    object PCTExpandAll1: TPCTExpandAll
      Left = 270
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'PCTExpandAll1'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid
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
      Height = 39
      Width = 117
    end
    object ToolButton8: TToolButton
      Left = 526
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
    Width = 1830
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
    ClientRectRight = 1830
    ClientRectTop = 24
  end
  object cxGrid: TcxGrid [3]
    Left = 0
    Top = 63
    Width = 1830
    Height = 956
    Align = alClient
    TabOrder = 3
    object gvYearToDate: TcxGridDBTableView
      Tag = 1
      OnDblClick = gvYearToDateDblClick
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dmScorecard.dsReport
      DataController.KeyFieldNames = 'ctJobID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skCount
          Position = spFooter
          Column = gvYearToDateJobNum
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = gvYearToDateLF_SIZE_Final
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = gvYearToDateFinalized_Sales_Amount
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          OnGetText = gvYearToDateTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems3GetText
          FieldName = 'Percent_Complete_Of_Job'
          Column = gvYearToDateteam
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          OnGetText = gvYearToDateTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems3GetText
          FieldName = 'Percent_Complete_Delivery'
          Column = gvYearToDateDelivery_Complete
        end
        item
          Format = '0.0'
          Kind = skAverage
          Position = spFooter
          Column = gvYearToDateDays_ClosedShipped
        end
        item
          Format = '0.0'
          Kind = skAverage
          Position = spFooter
          Column = gvYearToDateDays_StartClosed
        end
        item
          Format = '0.0'
          Kind = skAverage
          Position = spFooter
          Column = gvYearToDateDaysBetween_ShippedDelivery
        end
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvYearToDateMissing_Comments
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          OnGetText = gvYearToDateTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems3GetText
          FieldName = 'Percent_Complete_CabInstall'
          Column = gvYearToDateCabInstall_Complete
        end
        item
          Format = '0.0'
          Kind = skAverage
          Position = spFooter
          Column = gvYearToDateDaysBetween_CommCabInstall
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          OnGetText = gvYearToDateTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems3GetText
          FieldName = 'PunchMfg_SalesPer'
          Column = gvYearToDatePunchMfg_SalesCom
        end
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvYearToDateCabInstall_Missing_Comments
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          OnGetText = gvYearToDateTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems3GetText
          FieldName = 'Percent_Complete_Of_Job'
          Column = gvYearToDateShipped_Complete
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          OnGetText = gvYearToDateTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems3GetText
          FieldName = 'PunchMfg_MfgPer'
          Column = gvYearToDatePunchMfg_MfgCom
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          OnGetText = gvYearToDateTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems3GetText
          FieldName = 'PunchMfg_OSPer'
          Column = gvYearToDatePunchMfg_OSCom
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          OnGetText = gvYearToDateTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems3GetText
          FieldName = 'Punch_Inst_Percent'
          Column = gvYearToDatePunch_Inst_Complete
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skCount
          Column = gvYearToDateJobNum
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = gvYearToDateLF_SIZE_Final
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = gvYearToDateFinalized_Sales_Amount
        end
        item
          Format = '0.00'
          Kind = skAverage
          OnGetText = gvYearToDateTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems3GetText
          FieldName = 'Percent_Complete_Of_Job'
          Column = gvYearToDateShipped_Complete
        end
        item
          Format = '0.00'
          Kind = skAverage
          OnGetText = gvYearToDateTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems3GetText
          FieldName = 'Percent_Complete_Delivery'
          Column = gvYearToDateDelivery_Complete
        end
        item
          Format = '0.0'
          Kind = skAverage
          Column = gvYearToDateDays_ClosedShipped
        end
        item
          Format = '0.0'
          Kind = skAverage
          Column = gvYearToDateDays_StartClosed
        end
        item
          Format = '0.0'
          Kind = skAverage
          Column = gvYearToDateDaysBetween_ShippedDelivery
        end
        item
          Format = ',0'
          Kind = skCount
          Column = gvYearToDateMissing_Comments
        end
        item
          Format = '0.00'
          Kind = skAverage
          OnGetText = gvYearToDateTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems3GetText
          FieldName = 'Percent_Complete_CabInstall'
          Column = gvYearToDateCabInstall_Complete
        end
        item
          Format = '0.0'
          Kind = skAverage
          Column = gvYearToDateDaysBetween_CommCabInstall
        end
        item
          Format = '0.00'
          Kind = skAverage
          OnGetText = gvYearToDateTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems3GetText
          FieldName = 'Punch_Inst_Percent'
          Column = gvYearToDatePunch_Inst_Complete
        end
        item
          Format = ',0'
          Kind = skCount
          Column = gvYearToDateCabInstall_Missing_Comments
        end
        item
          Format = '0.00'
          Kind = skAverage
          OnGetText = gvYearToDateTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems3GetText
          FieldName = 'PunchMfg_SalesPer'
          Column = gvYearToDatePunchMfg_SalesCom
        end
        item
          Format = '0.00'
          Kind = skAverage
          OnGetText = gvYearToDateTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems3GetText
          FieldName = 'PunchMfg_MfgPer'
          Column = gvYearToDatePunchMfg_MfgCom
        end
        item
          Format = '0.00'
          Kind = skAverage
          OnGetText = gvYearToDateTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems3GetText
          FieldName = 'PunchMfg_OSPer'
          Column = gvYearToDatePunchMfg_OSCom
        end>
      DataController.Summary.SummaryGroups = <>
      DataController.Summary.Options = [soNullIgnore]
      DataController.Summary.OnAfterSummary = gvYearToDateDataControllerSummaryAfterSummary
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
      OnCustomDrawColumnHeader = gvYearToDateCustomDrawColumnHeader
      OnCustomDrawGroupCell = gvYearToDateCustomDrawGroupCell
      object gvYearToDatectJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'ctJobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 73
      end
      object gvYearToDateJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvYearToDatePart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvYearToDateSales_Class: TcxGridDBColumn
        Caption = 'Sales Class'
        DataBinding.FieldName = 'Sales_Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvYearToDatebidtype: TcxGridDBColumn
        Caption = 'Market'
        DataBinding.FieldName = 'bidtype'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvYearToDateContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvYearToDateBuyer: TcxGridDBColumn
        DataBinding.FieldName = 'Buyer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvYearToDateOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvYearToDateConstruction_Type: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvYearToDateJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvYearToDateJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvYearToDateInstallCrew: TcxGridDBColumn
        Caption = 'Install Crew'
        DataBinding.FieldName = 'InstallCrew'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvYearToDateMiles_From_Shop: TcxGridDBColumn
        Caption = 'Miles From Shop'
        DataBinding.FieldName = 'Miles_From_Shop'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0;(0)'
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvYearToDateSales_Initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvYearToDateDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvYearToDateteam: TcxGridDBColumn
        Caption = 'Team'
        DataBinding.FieldName = 'team'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvYearToDateFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvYearToDateFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object gvYearToDateLF_SIZE_Final: TcxGridDBColumn
        Caption = 'LF SIZE Final'
        DataBinding.FieldName = 'LF_SIZE_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvYearToDateNumber_Of_Units: TcxGridDBColumn
        Caption = 'Number Of Units'
        DataBinding.FieldName = 'Number_Of_Units'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvYearToDatesite_ready_date: TcxGridDBColumn
        Caption = 'Site Ready Date'
        DataBinding.FieldName = 'site_ready_date'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvYearToDatecommitted_delivery_date: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'committed_delivery_date'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvYearToDateinstalled: TcxGridDBColumn
        Caption = 'Install'
        DataBinding.FieldName = 'installed'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvYearToDateplanned_install_date: TcxGridDBColumn
        Caption = 'Planed Install Date'
        DataBinding.FieldName = 'planned_install_date'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvYearToDateplanned_shipped_date: TcxGridDBColumn
        Caption = 'Planned Ship Date'
        DataBinding.FieldName = 'planned_shipped_date'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvYearToDateWeekdays: TcxGridDBColumn
        DataBinding.FieldName = 'Weekdays'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvYearToDatepd_DaysStartCommit: TcxGridDBColumn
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
      object gvYearToDateMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvYearToDateorders: TcxGridDBColumn
        Caption = 'Orders'
        DataBinding.FieldName = 'orders'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvYearToDateDays_StartClosed: TcxGridDBColumn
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
      object gvYearToDateClosed_By_Mfg: TcxGridDBColumn
        Caption = 'Mfg Complete'
        DataBinding.FieldName = 'Closed_By_Mfg'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvYearToDateDays_ClosedShipped: TcxGridDBColumn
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
      object gvYearToDateDaysBetween_ShippedDelivery: TcxGridDBColumn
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
      object gvYearToDateshipped: TcxGridDBColumn
        Caption = 'Delivery Date'
        DataBinding.FieldName = 'shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Kind = ckDateTime
        Properties.SaveTime = False
        Properties.ShowTime = False
        OnGetDisplayText = Format2DigitYear
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 75
      end
      object gvYearToDateClosed_By_Delivery: TcxGridDBColumn
        Caption = 'Delivery Complete'
        DataBinding.FieldName = 'Closed_By_Delivery'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvYearToDateCommitted_CabInstall: TcxGridDBColumn
        Caption = 'Committed Install Date'
        DataBinding.FieldName = 'Committed_CabInstall'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvYearToDateDaysBetween_CommCabInstall: TcxGridDBColumn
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
      object gvYearToDateInstallScorecardDate: TcxGridDBColumn
        Caption = 'Install Complete'
        DataBinding.FieldName = 'InstallScorecardDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvYearToDatePunch_Inst_CommitDate: TcxGridDBColumn
        Caption = 'Install PL Commit Date'
        DataBinding.FieldName = 'Punch_Inst_CommitDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvYearToDatePunch_Inst_CompleteDate: TcxGridDBColumn
        Caption = 'Install PL Complete Date'
        DataBinding.FieldName = 'Punch_Inst_CompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvYearToDatePercent_Complete_Of_Job: TcxGridDBColumn
        Caption = '% Mfg Complete'
        DataBinding.FieldName = 'Percent_Complete_Of_Job'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvYearToDatePercent_Complete_Delivery: TcxGridDBColumn
        Caption = '% Delivery Complete'
        DataBinding.FieldName = 'Percent_Complete_Delivery'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvYearToDatePercent_Complete_CabInstall: TcxGridDBColumn
        Caption = '% Install Complete'
        DataBinding.FieldName = 'Percent_Complete_CabInstall'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvYearToDatePercent_Complete_InstPL: TcxGridDBColumn
        Caption = '% Install PL'
        DataBinding.FieldName = 'Punch_Inst_Percent'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvYearToDateShipped_Complete: TcxGridDBColumn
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
      object gvYearToDateDelivery_Complete: TcxGridDBColumn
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
      object gvYearToDateCabInstall_Complete: TcxGridDBColumn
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
      object gvYearToDatePunch_Inst_Complete: TcxGridDBColumn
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
      object gvYearToDateMissing_MainDept: TcxGridDBColumn
        Caption = 'Missing Dept'
        DataBinding.FieldName = 'Missing_MainDept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvYearToDateMissing_Items: TcxGridDBColumn
        Caption = 'Mfg/Del # of Missing Items'
        DataBinding.FieldName = 'Missing_Items'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object gvYearToDateMissing_Comments: TcxGridDBColumn
        Caption = 'Mfg/Del Missing Items Description'
        DataBinding.FieldName = 'Missing_Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object gvYearToDateCabInstall_Missing_Items: TcxGridDBColumn
        Caption = 'Install # of Missing Items'
        DataBinding.FieldName = 'CabInstall_Missing_Items'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object gvYearToDateCabInstall_Missing_Comments: TcxGridDBColumn
        Caption = 'Missing Items Description'
        DataBinding.FieldName = 'CabInstall_Missing_Comments'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object gvYearToDateCabInstall_Missing_Reasons: TcxGridDBColumn
        Caption = 'Install Missing Items Reason'
        DataBinding.FieldName = 'CabInstall_Missing_Reasons'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object gvYearToDatePunchMfg_SalesCheck: TcxGridDBColumn
        Caption = 'Sales'
        DataBinding.FieldName = 'PunchMfg_SalesCheck'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.NullStyle = nssUnchecked
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvYearToDatePunchMfg_SalesCom: TcxGridDBColumn
        Caption = 'Sales Install Complete %'
        DataBinding.FieldName = 'PunchMfg_SalesCom'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvYearToDateMissing_SubDept: TcxGridDBColumn
        Caption = 'Sub: Sales'
        DataBinding.FieldName = 'Missing_SubDept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvYearToDatePunchMfg_MfgCheck: TcxGridDBColumn
        Caption = 'Mfg'
        DataBinding.FieldName = 'PunchMfg_MfgCheck'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.NullStyle = nssUnchecked
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvYearToDatePunchMfg_MfgCom: TcxGridDBColumn
        Caption = 'Mfg Install Complete %'
        DataBinding.FieldName = 'PunchMfg_MfgCom'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvYearToDatePunchMfg_MfgComStylesGetContentStyle
        Width = 65
      end
      object gvYearToDateMissing_SubDept_Mfg: TcxGridDBColumn
        Caption = 'Sub: Mfg'
        DataBinding.FieldName = 'Missing_SubDept_Mfg'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvYearToDatePunchMfg_OSCheck: TcxGridDBColumn
        Caption = 'OS'
        DataBinding.FieldName = 'PunchMfg_OSCheck'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.NullStyle = nssUnchecked
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvYearToDatePunchMfg_OSCom: TcxGridDBColumn
        Caption = 'OS Install Complete %'
        DataBinding.FieldName = 'PunchMfg_OSCom'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvYearToDatePunchMfg_OSComStylesGetContentStyle
        Width = 65
      end
      object gvYearToDateMissing_SubDept_OS: TcxGridDBColumn
        Caption = 'Sub: OS'
        DataBinding.FieldName = 'Missing_SubDept_OS'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvYearToDatePunch_Inst_MissingItems: TcxGridDBColumn
        Caption = 'Install PL # of Missing Items'
        DataBinding.FieldName = 'Punch_Inst_MissingItems'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object gvYearToDatePunch_Inst_MissingComments: TcxGridDBColumn
        Caption = 'Install PL Missing Items Description'
        DataBinding.FieldName = 'Punch_Inst_MissingComments'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object gvYearToDatePunch_Inst_MissingReasons: TcxGridDBColumn
        Caption = 'Install PL Missing Items Reason'
        DataBinding.FieldName = 'Punch_Inst_MissingReasons'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object gvYearToDateMissing_LoggedInBy: TcxGridDBColumn
        Caption = 'Mfg Missing Logged In By'
        DataBinding.FieldName = 'Missing_LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvYearToDateMissing_LoggedInDate: TcxGridDBColumn
        Caption = 'Mfg Missing Logged In Date'
        DataBinding.FieldName = 'Missing_LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Kind = ckDateTime
        Visible = False
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvYearToDateDelivery_Missing_LoggedInBy: TcxGridDBColumn
        Caption = 'Del Missing Logged In By'
        DataBinding.FieldName = 'Delivery_Missing_LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvYearToDateDelivery_Missing_LoggedInDate: TcxGridDBColumn
        Caption = 'Del Missing Logged In Date'
        DataBinding.FieldName = 'Delivery_Missing_LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Kind = ckDateTime
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvYearToDateCabInstall_Missing_LoggedInBy: TcxGridDBColumn
        Caption = 'Scorecard Logged In By'
        DataBinding.FieldName = 'CabInstall_Missing_LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvYearToDateCabInstall_Missing_LoggedInDate: TcxGridDBColumn
        Caption = 'Scorecard Logged In Date'
        DataBinding.FieldName = 'CabInstall_Missing_LoggedInDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvYearToDateCabInstall_Missing_LoggedInDateStylesGetContentStyle
        Width = 75
      end
      object gvYearToDatePunch_Inst_LoggedInBy: TcxGridDBColumn
        Caption = 'Install PL Logged In By'
        DataBinding.FieldName = 'Punch_Inst_LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvYearToDatePunch_Inst_LoggedInDate: TcxGridDBColumn
        Caption = 'Install PL Logged In Date'
        DataBinding.FieldName = 'Punch_Inst_LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvYearToDateclosed_by_payment: TcxGridDBColumn
        Caption = 'Closed by Payment'
        DataBinding.FieldName = 'closed_by_payment'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvYearToDateFinal_Invoice: TcxGridDBColumn
        Caption = 'Final Invoice'
        DataBinding.FieldName = 'Final_Invoice'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvYearToDatePunchMfg_SalesPer: TcxGridDBColumn
        Caption = 'Missed Install Sales'
        DataBinding.FieldName = 'PunchMfg_SalesPer'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvYearToDatePunchMfg_MfgPer: TcxGridDBColumn
        Caption = 'Missed Install Mfg'
        DataBinding.FieldName = 'PunchMfg_MfgPer'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvYearToDatePunchMfg_OSPer: TcxGridDBColumn
        Caption = 'Missed Install OS'
        DataBinding.FieldName = 'PunchMfg_OSPer'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvYearToDatePunch_Main_Dept: TcxGridDBColumn
        Caption = 'Punchlist Main Dept'
        DataBinding.FieldName = 'Punch_Main_Dept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
    end
    object Level1: TcxGridLevel
      GridView = gvYearToDate
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 1016
    Top = 8
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 1050
    inherited mitmAbout: TMenuItem
      Caption = '&MenuItem'
      Visible = False
    end
    object About1: TMenuItem
      Caption = '&About'
      OnClick = About1Click
    end
  end
  inherited tmrCheckUpdate: TTimer
    Left = 986
    Top = 8
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxGrid
    PopupMenus = <>
    Left = 1126
    Top = 8
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 1184
    Top = 9
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = cxGrid
      DateFormat = 1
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
        'Shipped Report')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.Caption = 'Bid Report'
      ReportDocument.CreationDate = 44258.578172175930000000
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
    Left = 1240
    Top = 8
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 1308
    Top = 12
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
end
