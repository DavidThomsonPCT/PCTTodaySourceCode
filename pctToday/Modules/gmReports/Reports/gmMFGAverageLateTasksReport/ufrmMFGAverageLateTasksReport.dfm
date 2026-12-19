inherited frmMFGAverageLateTasksReport: TfrmMFGAverageLateTasksReport
  Caption = 'MFG Average Late Task Report'
  ClientHeight = 772
  ClientWidth = 1795
  WindowState = wsMaximized
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 753
    Width = 1795
  end
  object cxTabControl1: TcxTabControl [1]
    Left = 0
    Top = 41
    Width = 1795
    Height = 24
    Align = alTop
    TabOrder = 1
    Properties.CustomButtons.Buttons = <>
    Properties.TabIndex = 2
    Properties.Tabs.Strings = (
      'Current Week'
      'Last Week'
      'Date Range - By Day'
      'Date Range - By Week'
      'Date Range - By Month'
      'Date Range - By Quarter'
      'Date Range - By Year'
      'Late Tasks Graph'
      'Late Hours Graph')
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.SkinName = ''
    OnChange = cxTabControl1Change
    ExplicitWidth = 658
    ClientRectBottom = 24
    ClientRectLeft = 4
    ClientRectRight = 1791
    ClientRectTop = 24
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 1795
    Height = 41
    Align = alTop
    TabOrder = 2
    ExplicitWidth = 658
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 391
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmMFGAverageLateTasksReport.ButtonImageList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnRefreshGrid: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'btnRefreshGrid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdReport
      end
      object btnResetGrid: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'btnResetGrid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdReport
      end
      object ToolButton2: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnPrintGrid: TPCTPrint
        Left = 94
        Top = 0
        Hint = 'Print'
        Caption = 'btnPrintGrid'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPrintPreview: TPCTPrintPreview
        Left = 133
        Top = 0
        Hint = 'Print Preview'
        Caption = 'btnPrintPreview'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPageSetup: TPCTPageSetup
        Left = 172
        Top = 0
        Hint = 'Page Setup'
        Caption = 'btnPageSetup'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 219
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'btnCollapseAll'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdReport
      end
      object btnExpandAll: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'btnExpandAll'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdReport
      end
      object ToolButton4: TToolButton
        Left = 297
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 9
        Style = tbsSeparator
      end
      object btnExport: TToolButton
        Left = 305
        Top = 0
        Caption = 'btnExport'
        ImageIndex = 11
        OnClick = btnExportClick
      end
      object btnDateRange: TToolButton
        Left = 344
        Top = 0
        Caption = 'btnDateRange'
        ImageIndex = 10
        OnClick = btnDateRangeClick
      end
      object ToolButton5: TToolButton
        Left = 383
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 11
        Style = tbsSeparator
      end
    end
    object lblDateRange: TcxLabel
      Left = 405
      Top = 8
      Caption = 'Start Date: 1/1/2007 '
      ParentColor = False
      Style.Color = clBtnFace
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      AnchorX = 459
    end
    object btnShop: TButton
      Left = 568
      Top = 9
      Width = 75
      Height = 25
      Caption = 'Show Shop'
      TabOrder = 2
      Visible = False
    end
  end
  object cxPageControl1: TcxPageControl [3]
    Left = 0
    Top = 65
    Width = 1795
    Height = 688
    Align = alClient
    TabOrder = 3
    Properties.ActivePage = tsGrid
    Properties.CustomButtons.Buttons = <>
    ExplicitWidth = 658
    ExplicitHeight = 274
    ClientRectBottom = 684
    ClientRectLeft = 4
    ClientRectRight = 1791
    ClientRectTop = 24
    object tsGrid: TcxTabSheet
      Caption = 'Grid'
      ImageIndex = 0
      ExplicitWidth = 650
      ExplicitHeight = 246
      object grdReport: TcxGrid
        Left = 0
        Top = 0
        Width = 1787
        Height = 660
        Align = alClient
        TabOrder = 0
        ExplicitWidth = 650
        ExplicitHeight = 246
        object tvReport: TcxGridDBBandedTableView
          OnEditing = tvReportEditing
          DataController.DataSource = dsReport
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.KeyFieldNames = 'TodayWas'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.DefaultGroupSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Position = spFooter
              Column = tvReportTodayWas
            end
            item
              Format = ',0'
              Kind = skAverage
              Position = spFooter
              Column = tvReportCusLateCount
            end
            item
              Format = ',0'
              Kind = skAverage
              Position = spFooter
              Column = tvReportCusLateHours
            end
            item
              Format = ',0'
              Kind = skAverage
              Position = spFooter
              Column = tvReportDorLateCount
            end
            item
              Format = ',0'
              Kind = skAverage
              Position = spFooter
              Column = tvReportDorLateHours
            end
            item
              Format = ',0'
              Kind = skAverage
              Position = spFooter
              Column = tvReportEngLateCount
            end
            item
              Format = ',0'
              Kind = skAverage
              Position = spFooter
              Column = tvReportEngLateHours
            end
            item
              Format = ',0'
              Kind = skAverage
              Position = spFooter
              Column = tvReportFacLateCount
            end
            item
              Format = ',0'
              Kind = skAverage
              Position = spFooter
              Column = tvReportFacLateHours
            end
            item
              Format = ',0'
              Kind = skAverage
              Position = spFooter
              Column = tvReportFasLateCount
            end
            item
              Format = ',0'
              Kind = skAverage
              Position = spFooter
              Column = tvReportFasLateHours
            end
            item
              Format = ',0'
              Kind = skAverage
              Position = spFooter
              Column = tvReportFinLateCount
            end
            item
              Format = ',0'
              Kind = skAverage
              Position = spFooter
              Column = tvReportFinLateHours
            end
            item
              Format = ',0'
              Kind = skAverage
              Position = spFooter
              Column = tvReportMilLateCount
            end
            item
              Format = ',0'
              Kind = skAverage
              Position = spFooter
              Column = tvReportMilLateHours
            end
            item
              Format = ',0'
              Kind = skAverage
              Position = spFooter
              Column = tvReportMolLateCount
            end
            item
              Format = ',0'
              Kind = skAverage
              Position = spFooter
              Column = tvReportMolLateHours
            end
            item
              Format = ',0'
              Kind = skAverage
              Position = spFooter
              Column = tvReportNalLateCount
            end
            item
              Format = ',0'
              Kind = skAverage
              Position = spFooter
              Column = tvReportNalLateHours
            end
            item
              Format = ',0'
              Kind = skAverage
              Position = spFooter
              Column = tvReportSanLateCount
            end
            item
              Format = ',0'
              Kind = skAverage
              Position = spFooter
              Column = tvReportSanLateHours
            end
            item
              Format = ',0'
              Kind = skAverage
              Position = spFooter
              Column = tvReportStoLateCount
            end
            item
              Format = ',0'
              Kind = skAverage
              Position = spFooter
              Column = tvReportStoLateHours
            end
            item
              Format = ',0'
              Kind = skAverage
              Position = spFooter
              Column = tvReportShpLateCount
            end
            item
              Format = ',0'
              Kind = skAverage
              Position = spFooter
              Column = tvReportShpLateHours
            end>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvReportTodayWas
            end
            item
              Format = ',0'
              Kind = skAverage
              Column = tvReportCusLateCount
            end
            item
              Format = ',0'
              Kind = skAverage
              Column = tvReportCusLateHours
            end
            item
              Format = ',0'
              Kind = skAverage
              Column = tvReportDorLateCount
            end
            item
              Format = ',0'
              Kind = skAverage
              Column = tvReportDorLateHours
            end
            item
              Format = ',0'
              Kind = skAverage
              Column = tvReportEngLateCount
            end
            item
              Format = ',0'
              Kind = skAverage
              Column = tvReportEngLateHours
            end
            item
              Format = ',0'
              Kind = skAverage
              Column = tvReportFacLateCount
            end
            item
              Format = ',0'
              Kind = skAverage
              Column = tvReportFacLateHours
            end
            item
              Format = ',0'
              Kind = skAverage
              Column = tvReportFasLateCount
            end
            item
              Format = ',0'
              Kind = skAverage
              Column = tvReportFasLateHours
            end
            item
              Format = ',0'
              Kind = skAverage
              Column = tvReportFinLateCount
            end
            item
              Format = ',0'
              Kind = skAverage
              Column = tvReportFinLateHours
            end
            item
              Format = ',0'
              Kind = skAverage
              Column = tvReportMilLateCount
            end
            item
              Format = ',0'
              Kind = skAverage
              Column = tvReportMilLateHours
            end
            item
              Format = ',0'
              Kind = skAverage
              Column = tvReportMolLateCount
            end
            item
              Format = ',0'
              Kind = skAverage
              Column = tvReportMolLateHours
            end
            item
              Format = ',0'
              Kind = skAverage
              Column = tvReportNalLateCount
            end
            item
              Format = ',0'
              Kind = skAverage
              Column = tvReportNalLateHours
            end
            item
              Format = ',0'
              Kind = skAverage
              Column = tvReportSanLateCount
            end
            item
              Format = ',0'
              Kind = skAverage
              Column = tvReportSanLateHours
            end
            item
              Format = ',0'
              Kind = skAverage
              Column = tvReportShpLateCount
            end
            item
              Format = ',0'
              Kind = skAverage
              Column = tvReportShpLateHours
            end
            item
              Format = ',0'
              Kind = skAverage
              Column = tvReportStoLateCount
            end
            item
              Column = tvReportStoLateHours
            end>
          DataController.OnCompare = tvReportDataControllerCompare
          Filtering.ColumnFilteredItemsList = True
          OptionsBehavior.AlwaysShowEditor = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsCustomize.BandsQuickCustomization = True
          OptionsView.CellAutoHeight = True
          OptionsView.GroupFooters = gfAlwaysVisible
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmMFGAverageLateTasksReport.styOddRow
          OnCustomDrawColumnHeader = tvReportCustomDrawColumnHeader
          OnCustomDrawGroupCell = tvReportCustomDrawGroupCell
          Bands = <
            item
            end
            item
              Caption = 'Engineering'
            end
            item
              Caption = 'Shop'
            end
            item
              Caption = 'Milling'
            end
            item
              Caption = 'Face Frame'
            end
            item
              Caption = 'Nailing'
            end
            item
              Caption = 'Sanding'
            end
            item
              Caption = 'Door'
            end
            item
              Caption = 'Custom'
            end
            item
              Caption = 'Finish'
            end
            item
              Caption = 'Final Assembly'
            end
            item
              Caption = 'Molding'
            end
            item
              Caption = 'Storage'
            end>
          object tvReportTodayWas: TcxGridDBBandedColumn
            Caption = 'Report Date'
            DataBinding.FieldName = 'TodayWas'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 70
            Position.BandIndex = 0
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object tvReportShopStaffLevel: TcxGridDBBandedColumn
            Caption = 'Shop Staff Level'
            DataBinding.FieldName = 'ShopStaffLevel'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0'
            HeaderAlignmentHorz = taCenter
            Position.BandIndex = 0
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object tvReportMfgWorkHours: TcxGridDBBandedColumn
            Caption = 'Mfg Work Hours'
            DataBinding.FieldName = 'MfgWorkHours'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 1
            Properties.DisplayFormat = ',0;(,0)'
            HeaderAlignmentHorz = taCenter
            Position.BandIndex = 0
            Position.ColIndex = 2
            Position.RowIndex = 0
          end
          object tvReportEngLateCount: TcxGridDBBandedColumn
            Caption = 'Late Count'
            DataBinding.FieldName = 'EngLateCount'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 1
            Properties.DisplayFormat = ',0;(,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 1
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object tvReportEngLateHours: TcxGridDBBandedColumn
            Caption = 'Late Hours'
            DataBinding.FieldName = 'EngLateHours'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 1
            Properties.DisplayFormat = ',0;(,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 1
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object tvReportShpLateCount: TcxGridDBBandedColumn
            Caption = 'Late Count'
            DataBinding.FieldName = 'ShpLateCount'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 1
            Properties.DisplayFormat = ',0;(,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 2
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object tvReportShpLateHours: TcxGridDBBandedColumn
            Caption = 'Late Hours'
            DataBinding.FieldName = 'ShpLateHours'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 1
            Properties.DisplayFormat = ',0;(,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 2
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object tvReportMilLateCount: TcxGridDBBandedColumn
            Caption = 'Late Count'
            DataBinding.FieldName = 'MilLateCount'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 1
            Properties.DisplayFormat = ',0;(,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 3
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object tvReportMilLateHours: TcxGridDBBandedColumn
            Caption = 'Late Hours'
            DataBinding.FieldName = 'MilLateHours'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 1
            Properties.DisplayFormat = ',0;(,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 3
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object tvReportFacLateCount: TcxGridDBBandedColumn
            Caption = 'Late Count'
            DataBinding.FieldName = 'FacLateCount'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 1
            Properties.DisplayFormat = ',0;(,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 4
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object tvReportFacLateHours: TcxGridDBBandedColumn
            Caption = 'Late Hours'
            DataBinding.FieldName = 'FacLateHours'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 1
            Properties.DisplayFormat = ',0;(,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 4
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object tvReportNalLateCount: TcxGridDBBandedColumn
            Caption = 'Late Count'
            DataBinding.FieldName = 'NalLateCount'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 1
            Properties.DisplayFormat = ',0;(,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 5
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object tvReportNalLateHours: TcxGridDBBandedColumn
            Caption = 'Late Hours'
            DataBinding.FieldName = 'NalLateHours'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 1
            Properties.DisplayFormat = ',0;(,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 5
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object tvReportSanLateCount: TcxGridDBBandedColumn
            Caption = 'Late Count'
            DataBinding.FieldName = 'SanLateCount'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 1
            Properties.DisplayFormat = ',0;(,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 6
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object tvReportSanLateHours: TcxGridDBBandedColumn
            Caption = 'Late Hours'
            DataBinding.FieldName = 'SanLateHours'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 1
            Properties.DisplayFormat = ',0;(,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 6
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object tvReportDorLateCount: TcxGridDBBandedColumn
            Caption = 'Late Count'
            DataBinding.FieldName = 'DorLateCount'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 1
            Properties.DisplayFormat = ',0;(,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 7
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object tvReportDorLateHours: TcxGridDBBandedColumn
            Caption = 'Late Hours'
            DataBinding.FieldName = 'DorLateHours'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 1
            Properties.DisplayFormat = ',0;(,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 7
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object tvReportCusLateCount: TcxGridDBBandedColumn
            Caption = 'Late Count'
            DataBinding.FieldName = 'CusLateCount'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 1
            Properties.DisplayFormat = ',0;(,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 8
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object tvReportCusLateHours: TcxGridDBBandedColumn
            Caption = 'Late Hours'
            DataBinding.FieldName = 'CusLateHours'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 1
            Properties.DisplayFormat = ',0;(,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 8
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object tvReportFinLateCount: TcxGridDBBandedColumn
            Caption = 'Late Count'
            DataBinding.FieldName = 'FinLateCount'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 1
            Properties.DisplayFormat = ',0;(,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 9
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object tvReportFinLateHours: TcxGridDBBandedColumn
            Caption = 'Late Hours'
            DataBinding.FieldName = 'FinLateHours'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 1
            Properties.DisplayFormat = ',0;(,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 9
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object tvReportFasLateCount: TcxGridDBBandedColumn
            Caption = 'Late Count'
            DataBinding.FieldName = 'FasLateCount'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 1
            Properties.DisplayFormat = ',0;(,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 10
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object tvReportFasLateHours: TcxGridDBBandedColumn
            Caption = 'Late Hours'
            DataBinding.FieldName = 'FasLateHours'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 1
            Properties.DisplayFormat = ',0;(,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 10
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object tvReportMolLateCount: TcxGridDBBandedColumn
            Caption = 'Late Count'
            DataBinding.FieldName = 'MolLateCount'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 1
            Properties.DisplayFormat = ',0;(,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 11
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object tvReportMolLateHours: TcxGridDBBandedColumn
            Caption = 'Late Hours'
            DataBinding.FieldName = 'MolLateHours'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 1
            Properties.DisplayFormat = ',0;(,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 11
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object tvReportStoLateCount: TcxGridDBBandedColumn
            Caption = 'Late Count'
            DataBinding.FieldName = 'StoLateCount'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 1
            Properties.DisplayFormat = ',0;(,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 12
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object tvReportStoLateHours: TcxGridDBBandedColumn
            Caption = 'Late Hours'
            DataBinding.FieldName = 'StoLateHours'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 1
            Properties.DisplayFormat = ',0;(,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 12
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
        end
        object lvReport: TcxGridLevel
          GridView = tvReport
        end
      end
    end
    object tsGraphTaskCount: TcxTabSheet
      Caption = 'Graph Task Count'
      ImageIndex = 1
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object ccTaskCount: TdxChartControl
        Left = 0
        Top = 0
        Width = 1053
        Height = 715
        Align = alClient
        Titles = <
          item
            Text = 'Late Task Graph'
          end>
        ToolTips.DefaultMode = Crosshair
        object chartXYTaskCount: TdxChartXYDiagram
          Legend.Title.Visible = False
          Axes.AxisX.Title.Appearance.FontOptions.Bold = False
          Axes.AxisX.Title.Text = 'Day'
          Axes.AxisX.ValueLabels.Angle = 90.000000000000000000
          Axes.AxisY.Title.Visible = False
          Axes.AxisY.Title.Text = 'Count'
          object xyEngineeringTC: TdxChartXYSeries
            Caption = 'Engineering'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsEngineeringTC
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'LateCount'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Markers.Visible = True
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 0
          end
          object xyEngineeringAverageTC: TdxChartXYSeries
            Caption = 'Engineering Average'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsEngineeringAverageTC
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'AverageLateCount'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Appearance.StrokeOptions.Width = 3.000000000000000000
            View.ValueLabels.Appearance.LineOptions.Width = 2.000000000000000000
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 0
          end
          object xyShopTC: TdxChartXYSeries
            Caption = 'Shop'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsShopTC
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'LateCount'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Markers.Visible = True
            SortOrder = soAscending
            ColorSchemeIndex = 11
          end
          object xyShopAverageTC: TdxChartXYSeries
            Caption = 'Shop Average'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsShopAverageTC
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'AverageLateCount'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Appearance.StrokeOptions.Width = 3.000000000000000000
            View.ValueLabels.Appearance.LineOptions.Width = 2.000000000000000000
            SortOrder = soAscending
            ColorSchemeIndex = 11
          end
          object xyMillingTC: TdxChartXYSeries
            Caption = 'Milling'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsMillingTC
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'LateCount'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Markers.Visible = True
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 1
          end
          object xyMillingAverageTC: TdxChartXYSeries
            Caption = 'Milling Average'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsMillingAverageTC
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'AverageLateCount'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Appearance.StrokeOptions.Width = 3.000000000000000000
            View.ValueLabels.Appearance.LineOptions.Width = 2.000000000000000000
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 1
          end
          object xyFaceFrameTC: TdxChartXYSeries
            Caption = 'FaceFrame'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsFaceFrameTC
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'LateCount'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Markers.Visible = True
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 2
          end
          object xyFaceFrameAverageTC: TdxChartXYSeries
            Caption = 'FaceFrame Average'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsFaceFrameAverageTC
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'AverageLateCount'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Appearance.StrokeOptions.Width = 3.000000000000000000
            View.ValueLabels.Appearance.LineOptions.Width = 2.000000000000000000
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 2
          end
          object xyNailingTC: TdxChartXYSeries
            Caption = 'Nailing'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsNailingTC
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'LateCount'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Markers.Visible = True
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 3
          end
          object xyNailingAverageTC: TdxChartXYSeries
            Caption = 'Nailing Average'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsNailingAverageTC
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'AverageLateCount'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Appearance.StrokeOptions.Width = 3.000000000000000000
            View.ValueLabels.Appearance.LineOptions.Width = 2.000000000000000000
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 3
          end
          object xySandingTC: TdxChartXYSeries
            Caption = 'Sanding'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsSandingTC
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'LateCount'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Markers.Visible = True
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 4
          end
          object xySandingAverageTC: TdxChartXYSeries
            Caption = 'Sanding Average'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsSandingAverageTC
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'AverageLateCount'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Appearance.StrokeOptions.Width = 3.000000000000000000
            View.ValueLabels.Appearance.LineOptions.Width = 2.000000000000000000
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 4
          end
          object xyDoorTC: TdxChartXYSeries
            Caption = 'Door'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsDoorTC
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'LateCount'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Markers.Visible = True
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 5
          end
          object xyDoorAverageTC: TdxChartXYSeries
            Caption = 'Door Average'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsDoorAverageTC
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'AverageLateCount'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Appearance.StrokeOptions.Width = 3.000000000000000000
            View.ValueLabels.Appearance.LineOptions.Width = 2.000000000000000000
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 5
          end
          object xyCustomTC: TdxChartXYSeries
            Caption = 'Custom'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsCustomTC
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'LateCount'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Markers.Visible = True
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 6
          end
          object xyCustomAverageTC: TdxChartXYSeries
            Caption = 'Custom Average'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsCustomAverageTC
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'AverageLateCount'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Appearance.StrokeOptions.Width = 3.000000000000000000
            View.ValueLabels.Appearance.LineOptions.Width = 2.000000000000000000
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 6
          end
          object xyFinishingTC: TdxChartXYSeries
            Caption = 'Finishing'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsFinishingTC
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'LateCount'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Markers.Visible = True
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 7
          end
          object xyFinishingAverageTC: TdxChartXYSeries
            Caption = 'Finishing Average'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsFinishingAverageTC
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'AverageLateCount'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Appearance.StrokeOptions.Width = 3.000000000000000000
            View.ValueLabels.Appearance.LineOptions.Width = 2.000000000000000000
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 7
          end
          object xyFinalAssemblyTC: TdxChartXYSeries
            Caption = 'FinalAssembly'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsFinalAssemblyTC
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'LateCount'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Markers.Visible = True
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 8
          end
          object xyFinalAssemblyAverageTC: TdxChartXYSeries
            Caption = 'FinalAssembly Average'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsFinalAssemblyAverageTC
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'AverageLateCount'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Appearance.StrokeOptions.Width = 3.000000000000000000
            View.ValueLabels.Appearance.LineOptions.Width = 2.000000000000000000
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 8
          end
          object xyMoldingTC: TdxChartXYSeries
            Caption = 'Molding'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsMoldingTC
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'LateCount'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Markers.Visible = True
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 9
          end
          object xyMoldingAverageTC: TdxChartXYSeries
            Caption = 'Molding Average'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsMoldingAverageTC
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'AverageLateCount'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Appearance.StrokeOptions.Width = 3.000000000000000000
            View.ValueLabels.Appearance.LineOptions.Width = 2.000000000000000000
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 9
          end
          object xyStorageTC: TdxChartXYSeries
            Caption = 'Storage'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsStorageTC
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'LateCount'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Markers.Visible = True
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 10
          end
          object xyStorageAverageTC: TdxChartXYSeries
            Caption = 'Storage Average'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsStorageAverageTC
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'AverageLateCount'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Appearance.StrokeOptions.Width = 3.000000000000000000
            View.ValueLabels.Appearance.LineOptions.Width = 2.000000000000000000
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 10
          end
        end
      end
    end
    object tsGraphTaskHours: TcxTabSheet
      Caption = 'Graph Task Hours'
      ImageIndex = 2
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object ccTaskHours: TdxChartControl
        Left = 0
        Top = 0
        Width = 1410
        Height = 679
        Align = alClient
        Titles = <
          item
            Text = 'Late Hours Graph'
          end>
        ToolTips.DefaultMode = Crosshair
        ExplicitWidth = 650
        ExplicitHeight = 246
        object chartXYTaskHours: TdxChartXYDiagram
          Legend.Title.Visible = False
          Axes.AxisX.Title.Appearance.FontOptions.Bold = False
          Axes.AxisX.Title.Text = 'Day'
          Axes.AxisX.ValueLabels.Angle = 90.000000000000000000
          Axes.AxisY.Title.Visible = False
          Axes.AxisY.Title.Text = 'Hours'
          object xyEngineeringTH: TdxChartXYSeries
            Caption = 'Engineering'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsEngineeringTH
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'LateHours'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Markers.Visible = True
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 0
          end
          object xyEngineeringAverageTH: TdxChartXYSeries
            Caption = 'Engineering Average'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsEngineeringAverageTH
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'AverageLateHours'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Appearance.StrokeOptions.Width = 3.000000000000000000
            View.ValueLabels.Appearance.LineOptions.Width = 2.000000000000000000
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 0
          end
          object xyShopTH: TdxChartXYSeries
            Caption = 'Shop'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsShopTH
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'LateHours'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Markers.Visible = True
            SortOrder = soAscending
            ColorSchemeIndex = 11
          end
          object xyShopAverageTH: TdxChartXYSeries
            Caption = 'Shop Average'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsShopAverageTH
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'AverageLateHours'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Appearance.StrokeOptions.Width = 3.000000000000000000
            View.ValueLabels.Appearance.LineOptions.Width = 2.000000000000000000
            SortOrder = soAscending
            ColorSchemeIndex = 11
          end
          object xyMillingTH: TdxChartXYSeries
            Caption = 'Milling'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsMillingTH
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'LateHours'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Markers.Visible = True
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 1
          end
          object xyMillingAverageTH: TdxChartXYSeries
            Caption = 'Milling Average'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsMillingAverageTH
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'AverageLateHours'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Appearance.StrokeOptions.Width = 3.000000000000000000
            View.ValueLabels.Appearance.LineOptions.Width = 2.000000000000000000
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 1
          end
          object xyFaceFrameTH: TdxChartXYSeries
            Caption = 'FaceFrame'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsFaceFrameTH
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'LateHours'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Markers.Visible = True
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 2
          end
          object xyFaceFrameAverageTH: TdxChartXYSeries
            Caption = 'FaceFrame Average'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsFaceFrameAverageTH
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'AverageLateHours'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Appearance.StrokeOptions.Width = 3.000000000000000000
            View.ValueLabels.Appearance.LineOptions.Width = 2.000000000000000000
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 2
          end
          object xyNailingTH: TdxChartXYSeries
            Caption = 'Nailing'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsNailingTH
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'LateHours'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Markers.Visible = True
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 3
          end
          object xyNailingAverageTH: TdxChartXYSeries
            Caption = 'Nailing Average'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsNailingAverageTH
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'AverageLateHours'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Appearance.StrokeOptions.Width = 3.000000000000000000
            View.ValueLabels.Appearance.LineOptions.Width = 2.000000000000000000
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 3
          end
          object xySandingTH: TdxChartXYSeries
            Caption = 'Sanding'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsSandingTH
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'LateHours'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Markers.Visible = True
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 4
          end
          object xySandingAverageTH: TdxChartXYSeries
            Caption = 'Sanding Average'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsSandingAverageTH
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'AverageLateHours'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Appearance.StrokeOptions.Width = 3.000000000000000000
            View.ValueLabels.Appearance.LineOptions.Width = 2.000000000000000000
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 4
          end
          object xyDoorTH: TdxChartXYSeries
            Caption = 'Door'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsDoorTH
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'LateHours'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Markers.Visible = True
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 5
          end
          object xyDoorAverageTH: TdxChartXYSeries
            Caption = 'Door Average'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsDoorAverageTH
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'AverageLateHours'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Appearance.StrokeOptions.Width = 3.000000000000000000
            View.ValueLabels.Appearance.LineOptions.Width = 2.000000000000000000
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 5
          end
          object xyCustomTH: TdxChartXYSeries
            Caption = 'Custom'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsCustomTH
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'LateHours'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Markers.Visible = True
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 6
          end
          object xyCustomAverageTH: TdxChartXYSeries
            Caption = 'Custom Average'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsCustomAverageTH
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'AverageLateHours'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Appearance.StrokeOptions.Width = 3.000000000000000000
            View.ValueLabels.Appearance.LineOptions.Width = 2.000000000000000000
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 6
          end
          object xyFinishingTH: TdxChartXYSeries
            Caption = 'Finishing'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsFinishingTH
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'LateHours'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Markers.Visible = True
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 7
          end
          object xyFinishingAverageTH: TdxChartXYSeries
            Caption = 'Finishing Average'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsFinishingAverageTH
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'AverageLateHours'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Appearance.StrokeOptions.Width = 3.000000000000000000
            View.ValueLabels.Appearance.LineOptions.Width = 2.000000000000000000
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 7
          end
          object xyFinalAssemblyTH: TdxChartXYSeries
            Caption = 'FinalAssembly'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsFinalAssemblyTH
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'LateHours'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Markers.Visible = True
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 8
          end
          object xyFinalAssemblyAverageTH: TdxChartXYSeries
            Caption = 'FinalAssembly Average'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsFinalAssemblyAverageTH
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'AverageLateHours'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Appearance.StrokeOptions.Width = 3.000000000000000000
            View.ValueLabels.Appearance.LineOptions.Width = 2.000000000000000000
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 8
          end
          object xyMoldingTH: TdxChartXYSeries
            Caption = 'Molding'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsMoldingTH
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'LateHours'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Markers.Visible = True
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 9
          end
          object xyMoldingAverageTH: TdxChartXYSeries
            Caption = 'Molding Average'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsMoldingAverageTH
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'AverageLateHours'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Appearance.StrokeOptions.Width = 3.000000000000000000
            View.ValueLabels.Appearance.LineOptions.Width = 2.000000000000000000
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 9
          end
          object xyStorageTH: TdxChartXYSeries
            Caption = 'Storage'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsStorageTH
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'LateHours'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Markers.Visible = True
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 10
          end
          object xyStorageAverageTH: TdxChartXYSeries
            Caption = 'Storage Average'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsStorageAverageTH
            DataBinding.ArgumentField.FieldName = 'TodayWas'
            DataBinding.ValueField.FieldName = 'AverageLateHours'
            EmptyPointsDisplayMode = Zero
            ViewType = 'Line'
            View.Appearance.StrokeOptions.Width = 3.000000000000000000
            View.ValueLabels.Appearance.LineOptions.Width = 2.000000000000000000
            Visible = False
            SortOrder = soAscending
            ColorSchemeIndex = 10
          end
        end
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 484
    Top = 72
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 678
    Top = 72
  end
  inherited tmrCheckUpdate: TTimer
    Left = 533
    Top = 72
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 436
    Top = 72
  end
  object dsReport: TDataSource
    DataSet = qryReport
    Left = 340
    Top = 264
  end
  object JvCreateProcess: TJvCreateProcess
    WaitForTerminate = False
    Left = 776
    Top = 72
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 727
    Top = 72
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 630
    Top = 72
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 292
      PrinterPage.GrayShading = True
      PrinterPage.Header = 292
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed][Page # of Pages #]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Finish Quantities Report')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45204.558405000000000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object qryReport_Old: TFDQuery
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      ''
      'SELECT '
      #9'LT.TodayWas'
      #9',MRL.Sort_Dept'
      #9',DATENAME(WEEKDAY,LT.TodayWas) AS [WeekDay]'
      #9',COUNT(ManufLateTasksID) AS LateCount'
      #9',SUM(LT.RemainingQty / LT.Baseline_UnitsPerHour) LateHours'
      'FROM Manuf_Late_Tasks LT'
      
        #9'INNER JOIN Manuf_Reference_Labor MRL ON MRL.LaborID = LT.Task_I' +
        'D'
      
        'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(VARCH' +
        'AR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      'GROUP BY '
      #9'LT.TodayWas'
      #9',MRL.Sort_Dept'
      ''
      'UNION ALL'
      ''
      'SELECT '
      #9'LT.TodayWas'
      #9','#39'Shop'#39' AS Sort_Dept'
      #9',DATENAME(WEEKDAY,LT.TodayWas) AS [WeekDay]'
      #9',COUNT(ManufLateTasksID) AS LateCount'
      #9',SUM(LT.RemainingQty / LT.Baseline_UnitsPerHour) LateHours'
      'FROM Manuf_Late_Tasks LT'
      
        #9'INNER JOIN Manuf_Reference_Labor MRL ON MRL.LaborID = LT.Task_I' +
        'D'
      
        'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(VARCH' +
        'AR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      #9'AND MRL.Sort_Dept NOT IN ('#39'09 - Molding'#39','#39'01 - Engineering'#39')'
      'GROUP BY '
      #9'LT.TodayWas'
      'ORDER BY '
      #9'LT.TodayWas'
      #9',MRL.Sort_Dept')
    Left = 312
    Top = 208
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45809d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45839d
      end>
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdReport
    PopupMenus = <>
    Left = 581
    Top = 72
  end
  object dsEngineeringTC: TDataSource
    DataSet = dmLateTasks.qryEngineeringTC
    Left = 52
    Top = 181
  end
  object dsEngineeringAverageTC: TDataSource
    DataSet = dmLateTasks.qryEngineeringAverageTC
    Left = 180
    Top = 181
  end
  object dsMillingTC: TDataSource
    DataSet = dmLateTasks.qryMillingTC
    Left = 52
    Top = 231
  end
  object dsMillingAverageTC: TDataSource
    DataSet = dmLateTasks.qryMillingAverageTC
    Left = 180
    Top = 231
  end
  object dsFaceFrameTC: TDataSource
    DataSet = dmLateTasks.qryFaceFrameTC
    Left = 52
    Top = 281
  end
  object dsFaceFrameAverageTC: TDataSource
    DataSet = dmLateTasks.qryFaceFrameAverageTC
    Left = 180
    Top = 281
  end
  object dsNailingTC: TDataSource
    DataSet = dmLateTasks.qryNailingTC
    Left = 52
    Top = 331
  end
  object dsNailingAverageTC: TDataSource
    DataSet = dmLateTasks.qryNailingAverageTC
    Left = 180
    Top = 331
  end
  object dsSandingTC: TDataSource
    DataSet = dmLateTasks.qrySandingTC
    Left = 52
    Top = 381
  end
  object dsSandingAverageTC: TDataSource
    DataSet = dmLateTasks.qrySandingAverageTC
    Left = 180
    Top = 381
  end
  object dsDoorTC: TDataSource
    DataSet = dmLateTasks.qryDoorTC
    Left = 52
    Top = 431
  end
  object dsDoorAverageTC: TDataSource
    DataSet = dmLateTasks.qryDoorAverageTC
    Left = 180
    Top = 431
  end
  object dsCustomTC: TDataSource
    DataSet = dmLateTasks.qryCustomTC
    Left = 52
    Top = 582
  end
  object dsCustomAverageTC: TDataSource
    DataSet = dmLateTasks.qryCustomAverageTC
    Left = 180
    Top = 582
  end
  object dsFinishingTC: TDataSource
    DataSet = dmLateTasks.qryFinishingTC
    Left = 52
    Top = 632
  end
  object dsFinishingAverageTC: TDataSource
    DataSet = dmLateTasks.qryFinishingAverageTC
    Left = 180
    Top = 632
  end
  object dsFinalAssemblyTC: TDataSource
    DataSet = dmLateTasks.qryFinalAssemblyTC
    Left = 52
    Top = 482
  end
  object dsFinalAssemblyAverageTC: TDataSource
    DataSet = dmLateTasks.qryFinalAssemblyAverageTC
    Left = 180
    Top = 482
  end
  object dsMoldingTC: TDataSource
    DataSet = dmLateTasks.qryMoldingTC
    Left = 52
    Top = 532
  end
  object dsMoldingAverageTC: TDataSource
    DataSet = dmLateTasks.qryMoldingAverageTC
    Left = 180
    Top = 532
  end
  object dsStorageTC: TDataSource
    DataSet = dmLateTasks.qryStorageTC
    Left = 52
    Top = 682
  end
  object dsStorageAverageTC: TDataSource
    DataSet = dmLateTasks.qryStorageAverageTC
    Left = 180
    Top = 682
  end
  object dsShopTC: TDataSource
    DataSet = dmLateTasks.qryShopTC
    Left = 52
    Top = 733
  end
  object dsShopAverageTC: TDataSource
    DataSet = dmLateTasks.qryShopAverageTC
    Left = 180
    Top = 733
  end
  object dsEngineeringTH: TDataSource
    DataSet = dmLateTasks.qryEngineeringTH
    Left = 396
    Top = 181
  end
  object dsEngineeringAverageTH: TDataSource
    DataSet = dmLateTasks.qryEngineeringAverageTH
    Left = 508
    Top = 181
  end
  object dsMillingTH: TDataSource
    DataSet = dmLateTasks.qryMillingTH
    Left = 396
    Top = 231
  end
  object dsMillingAverageTH: TDataSource
    DataSet = dmLateTasks.qryMillingAverageTH
    Left = 508
    Top = 231
  end
  object dsFaceFrameTH: TDataSource
    DataSet = dmLateTasks.qryFaceFrameTH
    Left = 396
    Top = 281
  end
  object dsFaceFrameAverageTH: TDataSource
    DataSet = dmLateTasks.qryFaceFrameAverageTH
    Left = 508
    Top = 281
  end
  object dsNailingTH: TDataSource
    DataSet = dmLateTasks.qryNailingTH
    Left = 396
    Top = 331
  end
  object dsNailingAverageTH: TDataSource
    DataSet = dmLateTasks.qryNailingAverageTH
    Left = 508
    Top = 331
  end
  object dsSandingTH: TDataSource
    DataSet = dmLateTasks.qrySandingTH
    Left = 396
    Top = 381
  end
  object dsSandingAverageTH: TDataSource
    DataSet = dmLateTasks.qrySandingAverageTH
    Left = 508
    Top = 381
  end
  object dsDoorTH: TDataSource
    DataSet = dmLateTasks.qryDoorTH
    Left = 396
    Top = 431
  end
  object dsDoorAverageTH: TDataSource
    DataSet = dmLateTasks.qryDoorAverageTH
    Left = 508
    Top = 431
  end
  object dsCustomTH: TDataSource
    DataSet = dmLateTasks.qryCustomTH
    Left = 396
    Top = 582
  end
  object dsCustomAverageTH: TDataSource
    DataSet = dmLateTasks.qryCustomAverageTH
    Left = 508
    Top = 582
  end
  object dsFinishingTH: TDataSource
    DataSet = dmLateTasks.qryFinishingTH
    Left = 396
    Top = 632
  end
  object dsFinishingAverageTH: TDataSource
    DataSet = dmLateTasks.qryFinishingAverageTH
    Left = 508
    Top = 632
  end
  object dsFinalAssemblyTH: TDataSource
    DataSet = dmLateTasks.qryFinalAssemblyTH
    Left = 396
    Top = 482
  end
  object dsFinalAssemblyAverageTH: TDataSource
    DataSet = dmLateTasks.qryFinalAssemblyAverageTH
    Left = 508
    Top = 482
  end
  object dsMoldingTH: TDataSource
    DataSet = dmLateTasks.qryMoldingTH
    Left = 396
    Top = 532
  end
  object dsMoldingAverageTH: TDataSource
    DataSet = dmLateTasks.qryMoldingAverageTH
    Left = 508
    Top = 532
  end
  object dsStorageTH: TDataSource
    DataSet = dmLateTasks.qryStorageTH
    Left = 396
    Top = 682
  end
  object dsStorageAverageTH: TDataSource
    DataSet = dmLateTasks.qryStorageAverageTH
    Left = 508
    Top = 682
  end
  object dsShopTH: TDataSource
    DataSet = dmLateTasks.qryShopTH
    Left = 396
    Top = 733
  end
  object dsShopAverageTH: TDataSource
    DataSet = dmLateTasks.qryShopAverageTH
    Left = 508
    Top = 733
  end
  object qryReport: TFDQuery
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      ''
      'SELECT T.TodayWas'
      
        #9',(SELECT TotalTeamMembers FROM Calendar WHERE CONVERT(VARCHAR(1' +
        '0),CalendarDays,120) = CONVERT(VARCHAR(10),T.TodayWas,120)) AS S' +
        'hopStaffLevel'
      
        #9',(SELECT MfgShopHours FROM _MfgShopHours WHERE CONVERT(VARCHAR(' +
        '10),Mfg_Start,120) = CONVERT(VARCHAR(10),T.TodayWas,120)) AS Mfg' +
        'WorkHours'
      
        #9',SUM(CASE WHEN T.Department = '#39'Engineering'#39' THEN T.LateCount EN' +
        'D) AS EngLateCount'
      
        #9',SUM(CASE WHEN T.Department = '#39'Milling'#39' THEN T.LateCount END) A' +
        'S MilLateCount'
      
        #9',SUM(CASE WHEN T.Department = '#39'Face Frame'#39' THEN T.LateCount END' +
        ') AS FacLateCount'
      
        #9',SUM(CASE WHEN T.Department = '#39'Nailing'#39' THEN T.LateCount END) A' +
        'S NalLateCount'
      
        #9',SUM(CASE WHEN T.Department = '#39'Sanding'#39' THEN T.LateCount END) A' +
        'S SanLateCount'
      
        #9',SUM(CASE WHEN T.Department = '#39'Door'#39' THEN T.LateCount END) AS D' +
        'orLateCount'
      
        #9',SUM(CASE WHEN T.Department = '#39'Custom'#39' THEN T.LateCount END) AS' +
        ' CusLateCount'
      
        #9',SUM(CASE WHEN T.Department = '#39'Finishing'#39' THEN T.LateCount END)' +
        ' AS FinLateCount'
      
        #9',SUM(CASE WHEN T.Department = '#39'Final Assembly'#39' THEN T.LateCount' +
        ' END) AS FasLateCount'
      
        #9',SUM(CASE WHEN T.Department = '#39'Molding'#39' THEN T.LateCount END) A' +
        'S MolLateCount'
      
        #9',SUM(CASE WHEN T.Department = '#39'Storage'#39' THEN T.LateCount END) A' +
        'S StoLateCount'
      
        #9',SUM(CASE WHEN T.Department = '#39'Shop'#39' THEN T.LateCount END) AS S' +
        'hpLateCount'
      ''
      
        #9',SUM(CASE WHEN T.Department = '#39'Engineering'#39' THEN T.LateHours EN' +
        'D) AS EngLateHours'
      
        #9',SUM(CASE WHEN T.Department = '#39'Milling'#39' THEN T.LateHours END) A' +
        'S MilLateHours'
      
        #9',SUM(CASE WHEN T.Department = '#39'Face Frame'#39' THEN T.LateHours END' +
        ') AS FacLateHours'
      
        #9',SUM(CASE WHEN T.Department = '#39'Nailing'#39' THEN T.LateHours END) A' +
        'S NalLateHours'
      
        #9',SUM(CASE WHEN T.Department = '#39'Sanding'#39' THEN T.LateHours END) A' +
        'S SanLateHours'
      
        #9',SUM(CASE WHEN T.Department = '#39'Door'#39' THEN T.LateHours END) AS D' +
        'orLateHours'
      
        #9',SUM(CASE WHEN T.Department = '#39'Custom'#39' THEN T.LateHours END) AS' +
        ' CusLateHours'
      
        #9',SUM(CASE WHEN T.Department = '#39'Finishing'#39' THEN T.LateHours END)' +
        ' AS FinLateHours'
      
        #9',SUM(CASE WHEN T.Department = '#39'Final Assembly'#39' THEN T.LateHours' +
        ' END) AS FasLateHours'
      
        #9',SUM(CASE WHEN T.Department = '#39'Molding'#39' THEN T.LateHours END) A' +
        'S MolLateHours'
      
        #9',SUM(CASE WHEN T.Department = '#39'Storage'#39' THEN T.LateHours END) A' +
        'S StoLateHours'
      
        #9',SUM(CASE WHEN T.Department = '#39'Shop'#39' THEN T.LateHours END) AS S' +
        'hpLateHours'
      ''
      'FROM'
      #9'(SELECT '
      #9#9'LT.TodayWas'
      #9#9',MRL.Department'
      #9#9',MRL.Sort_Dept'
      #9#9',DATENAME(WEEKDAY,LT.TodayWas) AS [WeekDay]'
      #9#9',COUNT(ManufLateTasksID) AS LateCount'
      #9#9',SUM(LT.RemainingQty / LT.Baseline_UnitsPerHour) LateHours'
      #9'FROM Manuf_Late_Tasks LT'
      
        #9#9'INNER JOIN Manuf_Reference_Labor MRL ON MRL.LaborID = LT.Task_' +
        'ID'
      
        #9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.I' +
        'D = LT.JobID'
      
        #9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(VARC' +
        'HAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      #9#9'AND JD.JobNum <> 999 AND JD.Part NOT LIKE '#39'%R%'#39
      #9'GROUP BY '
      #9#9'LT.TodayWas'
      #9#9',MRL.Department'
      #9#9',MRL.Sort_Dept'
      ''
      #9'UNION ALL'
      ''
      #9'SELECT '
      #9#9'LT.TodayWas'
      #9#9','#39'Shop'#39' AS Department'
      #9#9','#39'Shop'#39' AS Sort_Dept'
      #9#9',DATENAME(WEEKDAY,LT.TodayWas) AS [WeekDay]'
      #9#9',COUNT(ManufLateTasksID) AS LateCount'
      #9#9',SUM(LT.RemainingQty / LT.Baseline_UnitsPerHour) LateHours'
      #9'FROM Manuf_Late_Tasks LT'
      
        #9#9'INNER JOIN Manuf_Reference_Labor MRL ON MRL.LaborID = LT.Task_' +
        'ID'
      
        #9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.I' +
        'D = LT.JobID'
      
        #9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(VARC' +
        'HAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      #9#9'AND MRL.Sort_Dept NOT IN ('#39'09 - Molding'#39','#39'01 - Engineering'#39')'
      #9#9'AND JD.JobNum <> 999 AND JD.Part NOT LIKE '#39'%R%'#39
      #9'GROUP BY '
      #9#9'LT.TodayWas) T'
      ''
      'GROUP BY '
      #9'T.TodayWas'
      ''
      'ORDER BY '
      #9'T.TodayWas'
      '')
    Left = 312
    Top = 264
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45809d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45839d
      end>
  end
end
