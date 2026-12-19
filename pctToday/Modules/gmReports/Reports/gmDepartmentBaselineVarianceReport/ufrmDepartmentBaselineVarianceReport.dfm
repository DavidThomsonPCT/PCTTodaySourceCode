inherited frmDepartmentBaselineVarianceReport: TfrmDepartmentBaselineVarianceReport
  Left = 1980
  Top = 25
  Caption = 'Department Baseline Variance Report'
  ClientHeight = 785
  ClientWidth = 1081
  Position = poMainFormCenter
  WindowState = wsMaximized
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 766
    Width = 1081
  end
  object cxTabControl1: TcxTabControl [1]
    Left = 0
    Top = 41
    Width = 1081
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
    OnChange = cxTabControl1Change
    ClientRectBottom = 24
    ClientRectLeft = 4
    ClientRectRight = 1077
    ClientRectTop = 24
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 1081
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 2
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 400
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmDepartmentBaselineVarianceReport.imgList
      ParentColor = False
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
        Hint = 'Refresh Grid'
        Caption = 'btnRefresh'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        OnClick = btnRefreshClick
      end
      object btnResetFilters: TToolButton
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default Settings'
        Caption = 'btnResetFilters'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        OnClick = btnResetFiltersClick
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
        ImageIndex = 5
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
        GridLink = grdReport
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdReport
      end
      object ToolButton2: TToolButton
        Left = 297
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 9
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
        Hint = 'Select a specified date range'
        ImageIndex = 10
        ParentShowHint = False
        ShowHint = True
        OnClick = btnDateRangeClick
      end
      object ToolButton3: TToolButton
        Left = 383
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
    end
    object lblDateRange: TcxLabel
      Left = 401
      Top = 7
      Caption = 'Start Date: 1/1/2007 '
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      TabOrder = 1
      AnchorX = 455
      AnchorY = 16
    end
  end
  object grdReport: TcxGrid [3]
    Left = 0
    Top = 65
    Width = 1081
    Height = 701
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.NativeStyle = False
    LookAndFeel.ScrollbarMode = sbmClassic
    LookAndFeel.SkinName = ''
    object btvReport: TcxGridDBBandedTableView
      OnEditing = btvReportEditing
      DataController.DataSource = dsReport
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = btvReportJobID
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Position = spFooter
          Column = btvReportDBBandedColumn01EngineeringActual
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Position = spFooter
          Column = btvReportDBBandedColumn01EngineeringEstimate
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Position = spFooter
          Column = btvReportDBBandedColumn02MillingActual
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Position = spFooter
          Column = btvReportDBBandedColumn02MillingEstimate
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Position = spFooter
          Column = btvReportDBBandedColumn03FaceFrameActual
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Position = spFooter
          Column = btvReportDBBandedColumn03FaceFrameEstimate
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Position = spFooter
          Column = btvReportDBBandedColumn04NailingActual
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Position = spFooter
          Column = btvReportDBBandedColumn04NailingEstimate
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Position = spFooter
          Column = btvReportDBBandedColumn041SandingActual
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Position = spFooter
          Column = btvReportDBBandedColumn041SandingEstimate
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Position = spFooter
          Column = btvReportDBBandedColumn05DoorActual
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Position = spFooter
          Column = btvReportDBBandedColumn05DoorEstimate
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Position = spFooter
          Column = btvReportDBBandedColumn06CustomActual
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Position = spFooter
          Column = btvReportDBBandedColumn06CustomEstimate
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Position = spFooter
          Column = btvReportDBBandedColumn07FinishingActual
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Position = spFooter
          Column = btvReportDBBandedColumn07FinishingEstimate
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Position = spFooter
          Column = btvReportDBBandedColumn08FinalAssemblyActual
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Position = spFooter
          Column = btvReportDBBandedColumn08FinalAssemblyEstimate
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Position = spFooter
          Column = btvReportDBBandedColumn09MoldingActual
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Position = spFooter
          Column = btvReportDBBandedColumn09MoldingEstimate
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Position = spFooter
          Column = btvReportDBBandedColumn10StorageActual
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Position = spFooter
          Column = btvReportDBBandedColumn10StorageEstimate
        end
        item
          Format = ',0.0%;-0.0%'
          Kind = skAverage
          Position = spFooter
          Column = btvReportEngineeringVariance
        end
        item
          Format = ',0.0%;-0.0%'
          Kind = skAverage
          Position = spFooter
          Column = btvReportMillingVariance
        end
        item
          Format = ',0.0%;-0.0%'
          Kind = skAverage
          Position = spFooter
          Column = btvReportFaceFrameVariance
        end
        item
          Format = ',0.0%;-0.0%'
          Kind = skAverage
          Position = spFooter
          Column = btvReportNailingVariance
        end
        item
          Format = ',0.0%;-0.0%'
          Kind = skAverage
          Position = spFooter
          Column = btvReportSandingVariance
        end
        item
          Format = ',0.0%;-0.0%'
          Kind = skAverage
          Position = spFooter
          Column = btvReportDoorVariance
        end
        item
          Format = ',0.0%;-0.0%'
          Kind = skAverage
          Position = spFooter
          Column = btvReportCustomVariance
        end
        item
          Format = ',0.0%;-0.0%'
          Kind = skAverage
          Position = spFooter
          Column = btvReportFinishingVariance
        end
        item
          Format = ',0.0%;-0.0%'
          Kind = skAverage
          Position = spFooter
          Column = btvReportFinalVariance
        end
        item
          Format = ',0.0%;-0.0%'
          Kind = skAverage
          Position = spFooter
          Column = btvReportMoldingVariance
        end
        item
          Format = ',0.0%;-0.0%'
          Kind = skAverage
          Position = spFooter
          Column = btvReportStorageVariance
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Position = spFooter
          Column = btvReportTotalActual
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Position = spFooter
          Column = btvReportTotalEstimate
        end
        item
          Format = ',0.0%;-0.0%'
          Kind = skAverage
          Position = spFooter
          Column = btvReportTotalVariance
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = btvReportJobID
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Column = btvReportDBBandedColumn01EngineeringActual
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Column = btvReportDBBandedColumn01EngineeringEstimate
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Column = btvReportDBBandedColumn02MillingActual
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Column = btvReportDBBandedColumn02MillingEstimate
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Column = btvReportDBBandedColumn03FaceFrameActual
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Column = btvReportDBBandedColumn03FaceFrameEstimate
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Column = btvReportDBBandedColumn04NailingActual
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Column = btvReportDBBandedColumn04NailingEstimate
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Column = btvReportDBBandedColumn041SandingActual
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Column = btvReportDBBandedColumn041SandingEstimate
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Column = btvReportDBBandedColumn05DoorActual
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Column = btvReportDBBandedColumn05DoorEstimate
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Column = btvReportDBBandedColumn06CustomActual
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Column = btvReportDBBandedColumn06CustomEstimate
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Column = btvReportDBBandedColumn07FinishingActual
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Column = btvReportDBBandedColumn07FinishingEstimate
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Column = btvReportDBBandedColumn08FinalAssemblyActual
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Column = btvReportDBBandedColumn08FinalAssemblyEstimate
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Column = btvReportDBBandedColumn09MoldingActual
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Column = btvReportDBBandedColumn09MoldingEstimate
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Column = btvReportDBBandedColumn10StorageActual
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Column = btvReportDBBandedColumn10StorageEstimate
        end
        item
          Format = ',0.0%;-0.0%'
          Kind = skAverage
          Column = btvReportEngineeringVariance
        end
        item
          Format = ',0.0%;-0.0%'
          Kind = skAverage
          Column = btvReportMillingVariance
        end
        item
          Format = ',0.0%;-0.0%'
          Kind = skAverage
          Column = btvReportFaceFrameVariance
        end
        item
          Format = ',0.0%;-0.0%'
          Kind = skAverage
          Column = btvReportNailingVariance
        end
        item
          Format = ',0.0%;-0.0%'
          Kind = skAverage
          Column = btvReportSandingVariance
        end
        item
          Format = ',0.0%;-0.0%'
          Kind = skAverage
          Column = btvReportDoorVariance
        end
        item
          Format = ',0.0%;-0.0%'
          Kind = skAverage
          Column = btvReportCustomVariance
        end
        item
          Format = ',0.0%;-0.0%'
          Kind = skAverage
          Column = btvReportFinishingVariance
        end
        item
          Format = ',0.0%;-0.0%'
          Kind = skAverage
          Column = btvReportFinalVariance
        end
        item
          Format = ',0.0%;-0.0%'
          Kind = skAverage
          Column = btvReportMoldingVariance
        end
        item
          Format = ',0.0%;-0.0%'
          Kind = skAverage
          Column = btvReportStorageVariance
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Column = btvReportTotalActual
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          Column = btvReportTotalEstimate
        end
        item
          Format = ',0.0%;-0.0%'
          Kind = skAverage
          Column = btvReportTotalVariance
        end>
      DataController.Summary.OnAfterSummary = btvReportDataControllerSummaryAfterSummary
      DataController.OnCompare = btvReportDataControllerCompare
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.BandsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmDepartmentBaselineVarianceReport.styOddRow
      OnCustomDrawColumnHeader = btvReportCustomDrawColumnHeader
      OnCustomDrawGroupCell = btvReportCustomDrawGroupCell
      Bands = <
        item
          Caption = 'Job Info'
        end
        item
          Caption = 'Actual Total Baseline Hours'
        end
        item
          Caption = 'Estimated Total Baseline Hours'
        end
        item
          Caption = 'Variance from Estimate to Actual'
        end>
      object btvReportJobID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvReportJobNum: TcxGridDBBandedColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvReportPart: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvReportMfgStart: TcxGridDBBandedColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
        Position.BandIndex = 0
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object btvReportDBBandedColumn01EngineeringActual: TcxGridDBBandedColumn
        Caption = '01 - Engineering'
        DataBinding.FieldName = '01 - Engineering Actual'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvReportDBBandedColumn02MillingActual: TcxGridDBBandedColumn
        Caption = '02 - Milling'
        DataBinding.FieldName = '02 - Milling Actual'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvReportDBBandedColumn03FaceFrameActual: TcxGridDBBandedColumn
        Caption = '03 - Face Frame'
        DataBinding.FieldName = '03 - Face Frame Actual'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 1
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvReportDBBandedColumn04NailingActual: TcxGridDBBandedColumn
        Caption = '04 - Nailing'
        DataBinding.FieldName = '04 - Nailing Actual'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 1
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object btvReportDBBandedColumn041SandingActual: TcxGridDBBandedColumn
        Caption = '04.1 - Sanding'
        DataBinding.FieldName = '04.1 - Sanding Actual'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 1
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object btvReportDBBandedColumn05DoorActual: TcxGridDBBandedColumn
        Caption = '05 - Door'
        DataBinding.FieldName = '05 - Door Actual'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 1
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object btvReportDBBandedColumn06CustomActual: TcxGridDBBandedColumn
        Caption = '06 - Custom'
        DataBinding.FieldName = '06 - Custom Actual'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 1
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object btvReportDBBandedColumn07FinishingActual: TcxGridDBBandedColumn
        Caption = '07 - Finishing'
        DataBinding.FieldName = '07 - Finishing Actual'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 1
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
      object btvReportDBBandedColumn08FinalAssemblyActual: TcxGridDBBandedColumn
        Caption = '08 - Final Assembly'
        DataBinding.FieldName = '08 - Final Assembly Actual'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 1
        Position.ColIndex = 8
        Position.RowIndex = 0
      end
      object btvReportDBBandedColumn09MoldingActual: TcxGridDBBandedColumn
        Caption = '09 - Molding'
        DataBinding.FieldName = '09 - Molding Actual'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 1
        Position.ColIndex = 9
        Position.RowIndex = 0
      end
      object btvReportDBBandedColumn10StorageActual: TcxGridDBBandedColumn
        Caption = '10 - Storage'
        DataBinding.FieldName = '10 - Storage Actual'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 1
        Position.ColIndex = 10
        Position.RowIndex = 0
      end
      object btvReportTotalActual: TcxGridDBBandedColumn
        Caption = 'Total Actual'
        DataBinding.FieldName = 'TotalActual'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 1
        Position.ColIndex = 11
        Position.RowIndex = 0
      end
      object btvReportDBBandedColumn01EngineeringEstimate: TcxGridDBBandedColumn
        Caption = '01 - Engineering'
        DataBinding.FieldName = '01 - Engineering Estimate'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 2
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvReportDBBandedColumn02MillingEstimate: TcxGridDBBandedColumn
        Caption = '02 - Milling'
        DataBinding.FieldName = '02 - Milling Estimate'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 2
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvReportDBBandedColumn03FaceFrameEstimate: TcxGridDBBandedColumn
        Caption = '03 - Face Frame'
        DataBinding.FieldName = '03 - Face Frame Estimate'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 2
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvReportDBBandedColumn04NailingEstimate: TcxGridDBBandedColumn
        Caption = '04 - Nailing'
        DataBinding.FieldName = '04 - Nailing Estimate'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 2
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object btvReportDBBandedColumn041SandingEstimate: TcxGridDBBandedColumn
        Caption = '04.1 - Sanding'
        DataBinding.FieldName = '04.1 - Sanding Estimate'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 2
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object btvReportDBBandedColumn05DoorEstimate: TcxGridDBBandedColumn
        Caption = '05 - Door'
        DataBinding.FieldName = '05 - Door Estimate'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 2
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object btvReportDBBandedColumn06CustomEstimate: TcxGridDBBandedColumn
        Caption = '06 - Custom'
        DataBinding.FieldName = '06 - Custom Estimate'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 2
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object btvReportDBBandedColumn07FinishingEstimate: TcxGridDBBandedColumn
        Caption = '07 - Finishing'
        DataBinding.FieldName = '07 - Finishing Estimate'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 2
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
      object btvReportDBBandedColumn08FinalAssemblyEstimate: TcxGridDBBandedColumn
        Caption = '08 - Final Assembly'
        DataBinding.FieldName = '08 - Final Assembly Estimate'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 2
        Position.ColIndex = 8
        Position.RowIndex = 0
      end
      object btvReportDBBandedColumn09MoldingEstimate: TcxGridDBBandedColumn
        Caption = '09 - Molding'
        DataBinding.FieldName = '09 - Molding Estimate'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 2
        Position.ColIndex = 9
        Position.RowIndex = 0
      end
      object btvReportDBBandedColumn10StorageEstimate: TcxGridDBBandedColumn
        Caption = '10 - Storage'
        DataBinding.FieldName = '10 - Storage Estimate'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 2
        Position.ColIndex = 10
        Position.RowIndex = 0
      end
      object btvReportTotalEstimate: TcxGridDBBandedColumn
        Caption = 'Total Estimate'
        DataBinding.FieldName = 'TotalEstimate'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 2
        Position.ColIndex = 11
        Position.RowIndex = 0
      end
      object btvReportEngineeringVariance: TcxGridDBBandedColumn
        Caption = '01 - Engineering'
        DataBinding.FieldName = 'EngineeringVariance'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0%;-,0.0%'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 3
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvReportMillingVariance: TcxGridDBBandedColumn
        Caption = '02 - Milling'
        DataBinding.FieldName = 'MillingVariance'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0%;-,0.0%'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 3
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvReportFaceFrameVariance: TcxGridDBBandedColumn
        Caption = '03 - Face Frame'
        DataBinding.FieldName = 'FaceFrameVariance'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0%;-,0.0%'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 3
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvReportNailingVariance: TcxGridDBBandedColumn
        Caption = '04 - Nailing'
        DataBinding.FieldName = 'NailingVariance'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0%;-,0.0%'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 3
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object btvReportSandingVariance: TcxGridDBBandedColumn
        Caption = '04.1 - Sanding'
        DataBinding.FieldName = 'SandingVariance'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0%;-,0.0%'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 3
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object btvReportDoorVariance: TcxGridDBBandedColumn
        Caption = '05 - Door'
        DataBinding.FieldName = 'DoorVariance'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0%;-,0.0%'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 3
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object btvReportCustomVariance: TcxGridDBBandedColumn
        Caption = '06 - Custom'
        DataBinding.FieldName = 'CustomVariance'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0%;-,0.0%'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 3
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object btvReportFinishingVariance: TcxGridDBBandedColumn
        Caption = '07 - Finishing'
        DataBinding.FieldName = 'FinishingVariance'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0%;-,0.0%'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 3
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
      object btvReportFinalVariance: TcxGridDBBandedColumn
        Caption = '08 - Final Assembly'
        DataBinding.FieldName = 'FinalVariance'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0%;-,0.0%'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 3
        Position.ColIndex = 8
        Position.RowIndex = 0
      end
      object btvReportMoldingVariance: TcxGridDBBandedColumn
        Caption = '09 - Molding'
        DataBinding.FieldName = 'MoldingVariance'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0%;-,0.0%'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 3
        Position.ColIndex = 9
        Position.RowIndex = 0
      end
      object btvReportStorageVariance: TcxGridDBBandedColumn
        Caption = '10 - Storage'
        DataBinding.FieldName = 'StorageVariance'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0%;-,0.0%'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 3
        Position.ColIndex = 10
        Position.RowIndex = 0
      end
      object btvReportTotalVariance: TcxGridDBBandedColumn
        Caption = 'Total Variance'
        DataBinding.FieldName = 'TotalVariance'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0%;-,0.0%'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Position.BandIndex = 3
        Position.ColIndex = 11
        Position.RowIndex = 0
      end
    end
    object lvReport: TcxGridLevel
      GridView = btvReport
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 882
    Top = 6
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 914
    Top = 6
  end
  inherited tmrCheckUpdate: TTimer
    Left = 850
    Top = 6
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 84
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    PopupMenus = <>
    Left = 572
    Top = 36
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 660
    Top = 35
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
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
        '[Date & Time Printed]  [Page # of Pages #]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        '')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 992
    Top = 4
  end
  object JvCreateProcess: TJvCreateProcess
    WaitForTerminate = False
    Left = 1066
    Top = 4
  end
  object dsReport: TDataSource
    DataSet = qryReport
    Left = 66
    Top = 328
  end
  object qryReport: TFDQuery
    Connection = dmDepartmentBaselineVarianceReport.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'JobID'
      #9',JobNum'
      #9',Part'
      #9',Mfg_Start'
      #9',[01 - Engineering Estimate]'
      #9',[01 - Engineering Actual]'
      
        #9',CASE WHEN [01 - Engineering Actual] = 0 THEN 0 ELSE (([01 - En' +
        'gineering Estimate] / [01 - Engineering Actual]) - 1)*100 END AS' +
        ' EngineeringVariance'
      #9',[02 - Milling Estimate]'
      #9',[02 - Milling Actual]'
      
        #9',CASE WHEN [02 - Milling Actual] = 0 THEN 0 ELSE (([02 - Millin' +
        'g Estimate] / [02 - Milling Actual]) - 1)*100 END AS MillingVari' +
        'ance'
      #9',[03 - Face Frame Estimate]'
      #9',[03 - Face Frame Actual]'
      
        #9',CASE WHEN [03 - Face Frame Actual] = 0 THEN 0 ELSE (([03 - Fac' +
        'e Frame Estimate] / [03 - Face Frame Actual]) - 1)*100 END AS Fa' +
        'ceFrameVariance'
      #9',[04 - Nailing Estimate]'
      #9',[04 - Nailing Actual]'
      
        #9',CASE WHEN [04 - Nailing Actual] = 0 THEN 0 ELSE (([04 - Nailin' +
        'g Estimate] / [04 - Nailing Actual]) - 1)*100 END AS NailingVari' +
        'ance'
      #9',[04.1 - Sanding Estimate]'
      #9',[04.1 - Sanding Actual]'
      
        #9',CASE WHEN [04.1 - Sanding Actual] = 0 THEN 0 ELSE (([04.1 - Sa' +
        'nding Estimate] / [04.1 - Sanding Actual]) - 1)*100 END AS Sandi' +
        'ngVariance'
      #9',[05 - Door Estimate]'
      #9',[05 - Door Actual]'
      
        #9',CASE WHEN [05 - Door Actual] = 0 THEN 0 ELSE (([05 - Door Esti' +
        'mate] / [05 - Door Actual]) - 1)*100 END AS DoorVariance'
      #9',[06 - Custom Estimate]'
      #9',[06 - Custom Actual]'
      
        #9',CASE WHEN [06 - Custom Actual] = 0 THEN 0 ELSE (([06 - Custom ' +
        'Estimate] / [06 - Custom Actual]) - 1)*100 END AS CustomVariance'
      #9',[07 - Finishing Estimate]'
      #9',[07 - Finishing Actual]'
      
        #9',CASE WHEN [07 - Finishing Actual] = 0 THEN 0 ELSE (([07 - Fini' +
        'shing Estimate] / [07 - Finishing Actual]) - 1)*100 END AS Finis' +
        'hingVariance'
      #9',[08 - Final Assembly Estimate]'
      #9',[08 - Final Assembly Actual]'
      
        #9',CASE WHEN [08 - Final Assembly Actual] = 0 THEN 0 ELSE (([08 -' +
        ' Final Assembly Estimate] / [08 - Final Assembly Actual]) - 1)*1' +
        '00 END AS FinalVariance'
      #9',[09 - Molding Estimate]'
      #9',[09 - Molding Actual]'
      
        #9',CASE WHEN [09 - Molding Actual] = 0 THEN 0 ELSE (([09 - Moldin' +
        'g Estimate] / [09 - Molding Actual]) - 1)*100 END AS MoldingVari' +
        'ance'
      #9',[10 - Storage Estimate]'
      #9',[10 - Storage Actual]'
      
        #9',CASE WHEN [10 - Storage Actual] = 0 THEN 0 ELSE (([10 - Storag' +
        'e Estimate] / [10 - Storage Actual]) - 1)*100 END AS StorageVari' +
        'ance'
      #9',TotalActual'
      #9',TotalEstimate'
      
        #9',CASE WHEN TotalActual = 0 THEN 0 ELSE (TotalEstimate/TotalActu' +
        'al)-1 END AS TotalVariance '
      'FROM ('
      #9'SELECT JobID'
      #9#9'   ,JobNum'
      #9#9'   ,Part'
      #9#9'   ,Mfg_Start'
      
        #9#9'   ,'#39'01 - Engineering Actual'#39' = SUM(CASE Sort_Dept WHEN '#39'01 - ' +
        'Engineering'#39' THEN ActualTotalBaseline END)'
      
        #9#9'   ,'#39'01 - Engineering Estimate'#39' = SUM(CASE Sort_Dept WHEN '#39'01 ' +
        '- Engineering'#39' THEN EstimateTotalBaseline END)'
      
        #9#9'   ,'#39'02 - Milling Actual'#39' = SUM(CASE Sort_Dept WHEN '#39'02 - Mill' +
        'ing'#39' THEN ActualTotalBaseline END)'
      
        #9#9'   ,'#39'02 - Milling Estimate'#39' = SUM(CASE Sort_Dept WHEN '#39'02 - Mi' +
        'lling'#39' THEN EstimateTotalBaseline END)'
      
        #9#9'   ,'#39'03 - Face Frame Actual'#39' = SUM(CASE Sort_Dept WHEN '#39'03 - F' +
        'ace Frame'#39' THEN ActualTotalBaseline END)'
      
        #9#9'   ,'#39'03 - Face Frame Estimate'#39' = SUM(CASE Sort_Dept WHEN '#39'03 -' +
        ' Face Frame'#39' THEN EstimateTotalBaseline END)'
      
        #9#9'   ,'#39'04 - Nailing Actual'#39' = SUM(CASE Sort_Dept WHEN '#39'04 - Nail' +
        'ing'#39' THEN ActualTotalBaseline END)'
      
        #9#9'   ,'#39'04 - Nailing Estimate'#39' = SUM(CASE Sort_Dept WHEN '#39'04 - Na' +
        'iling'#39' THEN EstimateTotalBaseline END)'
      
        #9#9'   ,'#39'04.1 - Sanding Actual'#39' = SUM(CASE Sort_Dept WHEN '#39'04.1 - ' +
        'Sanding'#39' THEN ActualTotalBaseline END)'
      
        #9#9'   ,'#39'04.1 - Sanding Estimate'#39' = SUM(CASE Sort_Dept WHEN '#39'04.1 ' +
        '- Sanding'#39' THEN EstimateTotalBaseline END)'
      
        #9#9'   ,'#39'05 - Door Actual'#39' = SUM(CASE Sort_Dept WHEN '#39'05 - Door'#39' T' +
        'HEN ActualTotalBaseline END)'
      
        #9#9'   ,'#39'05 - Door Estimate'#39' = SUM(CASE Sort_Dept WHEN '#39'05 - Door'#39 +
        ' THEN EstimateTotalBaseline END)'
      
        #9#9'   ,'#39'06 - Custom Actual'#39' = SUM(CASE Sort_Dept WHEN '#39'06 - Custo' +
        'm'#39' THEN ActualTotalBaseline END)'
      
        #9#9'   ,'#39'06 - Custom Estimate'#39' = SUM(CASE Sort_Dept WHEN '#39'06 - Cus' +
        'tom'#39' THEN EstimateTotalBaseline END)'
      
        #9#9'   ,'#39'07 - Finishing Actual'#39' = SUM(CASE Sort_Dept WHEN '#39'07 - Fi' +
        'nishing'#39' THEN ActualTotalBaseline END)'
      
        #9#9'   ,'#39'07 - Finishing Estimate'#39' = SUM(CASE Sort_Dept WHEN '#39'07 - ' +
        'Finishing'#39' THEN EstimateTotalBaseline END)'
      
        #9#9'   ,'#39'08 - Final Assembly Actual'#39' = SUM(CASE Sort_Dept WHEN '#39'08' +
        ' - Final Assembly'#39' THEN ActualTotalBaseline END)'
      
        #9#9'   ,'#39'08 - Final Assembly Estimate'#39' = SUM(CASE Sort_Dept WHEN '#39 +
        '08 - Final Assembly'#39' THEN EstimateTotalBaseline END)'
      
        #9#9'   ,'#39'09 - Molding Actual'#39' = SUM(CASE Sort_Dept WHEN '#39'09 - Mold' +
        'ing'#39' THEN ActualTotalBaseline END)'
      
        #9#9'   ,'#39'09 - Molding Estimate'#39' = SUM(CASE Sort_Dept WHEN '#39'09 - Mo' +
        'lding'#39' THEN EstimateTotalBaseline END)'
      
        #9#9'   ,'#39'10 - Storage Actual'#39' = SUM(CASE Sort_Dept WHEN '#39'10 - Stor' +
        'age'#39' THEN ActualTotalBaseline END)'
      
        #9#9'   ,'#39'10 - Storage Estimate'#39' = SUM(CASE Sort_Dept WHEN '#39'10 - St' +
        'orage'#39' THEN EstimateTotalBaseline END)'
      #9#9'   ,SUM(ActualTotalBaseline) AS TotalActual'
      #9#9'   ,SUM(EstimateTotalBaseline) As TotalEstimate             '
      #9'FROM PCJobData JD'
      #9#9'   INNER JOIN ('
      #9#9#9#9'  SELECT MTQ.JobID'
      #9#9#9#9#9#9' ,Manuf_Reference_Labor.Sort_Dept'
      
        #9#9#9#9#9#9' ,SUM(MTQ.TotalQty / Manuf_Reference_Labor.Baseline_UnitsP' +
        'erHour) AS ActualTotalBaseline'
      
        #9#9#9#9#9#9' ,SUM(MTE.TotalQty / Manuf_Reference_Labor.Baseline_UnitsP' +
        'erHour) AS EstimateTotalBaseline'
      #9#9#9#9'  FROM Manuf_Task_Quantities AS MTQ'
      
        #9#9#9#9'  INNER JOIN _MfgTasksQty_Estimate AS MTE ON MTQ.ManufID = M' +
        'TE.ManufID'
      
        #9#9#9#9'  INNER JOIN Manuf_Reference_Labor ON MTQ.Task_ID = Manuf_Re' +
        'ference_Labor.LaborID'
      #9#9#9#9'  GROUP BY MTQ.JobID'
      #9#9#9#9#9#9' ,Manuf_Reference_Labor.Sort_Dept'
      #9#9#9#9'  ) AS Tasks ON JD.ID = Tasks.JobID'
      
        #9'WHERE (CONVERT(VARCHAR(10),JD.Mfg_Start,101) BETWEEN :StartDate' +
        ' AND :EndDate)'
      #9#9'   AND (JD.JobNum NOT LIKE '#39'999'#39')'
      #9#9'   AND (JD.Part <> '#39'S'#39' AND JD.Part NOT LIKE'#39'%R%'#39')'
      #9'GROUP BY '
      #9#9#9'JobID'
      #9#9'   ,JobNum'
      #9#9'   ,Part'
      #9#9'   ,Mfg_Start'
      #9') AS VarReport'
      'ORDER BY '
      '       Mfg_Start'
      '       ,JobID'
      '')
    Left = 64
    Top = 264
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 44562d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45291d
      end>
  end
end
