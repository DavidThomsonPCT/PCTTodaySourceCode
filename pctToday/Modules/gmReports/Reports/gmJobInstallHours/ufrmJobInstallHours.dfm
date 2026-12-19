inherited frmJobInstallHours: TfrmJobInstallHours
  Left = 2032
  Top = 11
  Caption = 'Install Estimate vs Actual Hours'
  ClientHeight = 710
  ClientWidth = 1100
  Position = poMainFormCenter
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 691
    Width = 1100
    ExplicitTop = 684
    ExplicitWidth = 1076
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1100
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmJobInstallHours.imgList
    TabOrder = 1
    ExplicitWidth = 1076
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
      Caption = 'btnRefresh'
      ImageIndex = 1
      OnClick = btnRefreshClick
    end
    object btnReset: TToolButton
      Left = 47
      Top = 0
      Caption = 'btnReset'
      ImageIndex = 0
      OnClick = btnResetClick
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
      dxPrinter = dxComponentPrinter1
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
    object ToolButton6: TToolButton
      Left = 297
      Top = 0
      Width = 8
      Caption = 'ToolButton6'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object btnExport: TToolButton
      Left = 305
      Top = 0
      Caption = 'btnExport'
      ImageIndex = 15
      OnClick = btnExportClick
    end
    object btnDateRange: TToolButton
      Left = 344
      Top = 0
      Caption = 'btnDateRange'
      ImageIndex = 10
      OnClick = btnDateRangeClick
    end
    object ToolButton9: TToolButton
      Left = 383
      Top = 0
      Width = 8
      Caption = 'ToolButton9'
      ImageIndex = 2
      Style = tbsSeparator
    end
    object lblDateRange: TcxLabel
      Left = 391
      Top = 10
      Caption = 'Start Date: 1/1/2007 '
      ParentColor = False
      Style.Color = clBtnFace
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      TabOrder = 0
    end
    object ToolButton2: TToolButton
      Left = 499
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 3
      Style = tbsSeparator
    end
  end
  object cxTabControl1: TcxTabControl [2]
    Left = 0
    Top = 39
    Width = 1100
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
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.SkinName = ''
    OnChange = cxTabControl1Change
    ExplicitWidth = 1076
    ClientRectBottom = 24
    ClientRectLeft = 4
    ClientRectRight = 1096
    ClientRectTop = 24
  end
  object cxGrid1: TcxGrid [3]
    Left = 0
    Top = 63
    Width = 1100
    Height = 628
    Align = alClient
    TabOrder = 3
    LookAndFeel.ScrollbarMode = sbmClassic
    ExplicitWidth = 1076
    ExplicitHeight = 621
    object gvJobInstallHours: TcxGridDBTableView
      OnDblClick = gvJobInstallHoursDblClick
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
      DataController.DataSource = dmJobInstallHours.dsTaskHours
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvJobInstallHoursJobNum
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = gvJobInstallHoursLF_Size_Final
        end
        item
          Format = '0.00'
          Kind = skSum
          Position = spFooter
          Column = gvJobInstallHoursTotalHours
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = gvJobInstallHoursJobNum
        end
        item
          Format = ',0'
          Kind = skSum
          Column = gvJobInstallHoursLF_Size_Final
        end
        item
          Format = '0.00'
          Kind = skSum
          Column = gvJobInstallHoursTotalHours
        end>
      DataController.OnCompare = gvMfgTaskHoursDataControllerCompare
      DateTimeHandling.IgnoreTimeForFiltering = True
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
      Styles.ContentOdd = dmInstallHours.styOddRow
      OnCustomDrawColumnHeader = gvJobInstallHoursCustomDrawColumnHeader
      OnCustomDrawGroupCell = gvJobInstallHoursCustomDrawGroupCell
      object gvJobInstallHoursJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvJobInstallHoursJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvJobInstallHoursPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object gvJobInstallHoursSales_Class: TcxGridDBColumn
        Caption = 'Sales Class'
        DataBinding.FieldName = 'Sales_Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object gvJobInstallHoursContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvJobInstallHoursOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvJobInstallHoursJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvJobInstallHoursSales_Initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object gvJobInstallHoursJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvJobInstallHoursFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvJobInstallHoursFinalized_Sales_Amount_Gross: TcxGridDBColumn
        Caption = 'Finalized Sales Amount (Gross)'
        DataBinding.FieldName = 'Finalized_Sales_Amount_Gross'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvJobInstallHoursConstruction_Type: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvJobInstallHoursLF_Size_Final: TcxGridDBColumn
        Caption = 'LF Size Total'
        DataBinding.FieldName = 'LF_Size_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvJobInstallHoursCommitted_CabInstall: TcxGridDBColumn
        Caption = 'Committed Install Date'
        DataBinding.FieldName = 'Committed_CabInstall'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvJobInstallHoursInstallScorecardDate: TcxGridDBColumn
        Caption = 'Install Scorecard Date'
        DataBinding.FieldName = 'InstallScorecardDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvJobInstallHoursTotal_Install_Hours: TcxGridDBColumn
        Caption = 'Total Estimate Hours'
        DataBinding.FieldName = 'Total_Estimate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvJobInstallHoursTotal_Hours: TcxGridDBColumn
        Caption = 'Total Hours (All)'
        DataBinding.FieldName = 'Total_Hours'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvJobInstallHoursTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvJobInstallHoursTotalHours: TcxGridDBColumn
        Caption = 'Total Hours (Install)'
        DataBinding.FieldName = 'Total_Install'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvJobInstallHoursTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvJobInstallHoursLfHour: TcxGridDBColumn
        Caption = 'LF / Hour'
        DataBinding.FieldName = 'LfHour'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        OnGetDisplayText = gvJobInstallHoursLfHourGetDisplayText
        HeaderAlignmentHorz = taCenter
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = gvJobInstallHours
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 626
    Top = 8
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 680
    Top = 8
  end
  inherited tmrCheckUpdate: TTimer
    Left = 734
    Top = 8
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 572
    Top = 8
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <>
    Left = 842
    Top = 8
  end
  object JvCreateProcess: TJvCreateProcess
    WaitForTerminate = False
    Left = 788
    Top = 8
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 292
    Top = 201
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 896
    Top = 8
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
        '')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Employee Follow-up Log')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45103.512096562500000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
end
