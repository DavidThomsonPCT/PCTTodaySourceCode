inherited frmProductLineAudit: TfrmProductLineAudit
  Left = 1980
  Top = 25
  Caption = 'Product Line Audit'
  ClientHeight = 338
  Menu = MainMenu1
  Position = poMainFormCenter
  WindowState = wsMaximized
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 319
    ExplicitTop = 683
  end
  object cxTabControl1: TcxTabControl [1]
    Left = 0
    Top = 41
    Width = 658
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
    ExplicitWidth = 1084
    ClientRectBottom = 24
    ClientRectRight = 658
    ClientRectTop = 24
  end
  object grdOverview: TcxGrid [2]
    Left = 0
    Top = 65
    Width = 658
    Height = 254
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.NativeStyle = False
    LookAndFeel.ScrollbarMode = sbmClassic
    LookAndFeel.SkinName = ''
    ExplicitWidth = 1084
    ExplicitHeight = 618
    object tvOverview: TcxGridDBTableView
      OnDblClick = tvOverviewDblClick
      FilterBox.Visible = fvAlways
      DataController.DataSource = dsOverview
      DataController.KeyFieldNames = 'ProductLineID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvOverviewJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvOverviewReportAmount
        end
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvOverviewReportDate
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvOverviewUOM
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvOverviewNumber_Of_Units
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvOverviewComputerCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvOverviewResultingCabinetPrice
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvOverviewJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvOverviewReportAmount
        end
        item
          Format = ',0'
          Kind = skCount
          Column = tvOverviewReportDate
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvOverviewUOM
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvOverviewNumber_Of_Units
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvOverviewComputerCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvOverviewResultingCabinetPrice
        end>
      DataController.OnCompare = tvOverviewDataControllerCompare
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
      Styles.ContentOdd = dmProductLineAudit.styOddRow
      OnCustomDrawColumnHeader = tvOverviewCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvOverviewCustomDrawGroupCell
      object tvOverviewProductLineID: TcxGridDBColumn
        Caption = 'Product ID'
        DataBinding.FieldName = 'ProductLineID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvOverviewProductLine: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLine'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvOverviewProductLineStylesGetContentStyle
        Width = 90
      end
      object tvOverviewJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvOverviewJobNum: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        VisibleForRowLayout = bFalse
        Width = 50
      end
      object tvOverviewSales_Class: TcxGridDBColumn
        Caption = 'Sales Class'
        DataBinding.FieldName = 'Sales_Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewMarkets: TcxGridDBColumn
        DataBinding.FieldName = 'Markets'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOverviewLead_Provider: TcxGridDBColumn
        Caption = 'Lead Provider'
        DataBinding.FieldName = 'Lead_Provider'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvOverviewLead_Type: TcxGridDBColumn
        Caption = 'Lead Type'
        DataBinding.FieldName = 'Lead_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvOverviewLead_Category: TcxGridDBColumn
        Caption = 'Lead Category'
        DataBinding.FieldName = 'Lead_Category'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvOverviewLead_Source: TcxGridDBColumn
        Caption = 'Lead Source'
        DataBinding.FieldName = 'Lead_Source'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvOverviewContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 135
      end
      object tvOverviewBuyer: TcxGridDBColumn
        DataBinding.FieldName = 'Buyer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvOverviewOwner: TcxGridDBColumn
        Caption = 'Owner '
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvOverviewJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvOverviewStreet_Num: TcxGridDBColumn
        Caption = 'Street#'
        DataBinding.FieldName = 'Street_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOverviewStreet_Name: TcxGridDBColumn
        Caption = 'Street Name'
        DataBinding.FieldName = 'Street_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvOverviewJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvOverviewCabRep: TcxGridDBColumn
        Caption = 'Cab. Rep'
        DataBinding.FieldName = 'CabRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvOverviewProductRep: TcxGridDBColumn
        Caption = 'Product Rep'
        DataBinding.FieldName = 'ProductRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvOverviewDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvOverviewteam: TcxGridDBColumn
        Caption = 'Team'
        DataBinding.FieldName = 'team'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvOverviewDesign_Deposit_Received: TcxGridDBColumn
        Caption = 'Design Deposit Received'
        DataBinding.FieldName = 'Design_Deposit_Received'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvOverviewReportDate: TcxGridDBColumn
        Caption = 'Date'
        DataBinding.FieldName = 'ReportDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvOverviewReportDate2: TcxGridDBColumn
        Caption = 'Date'
        DataBinding.FieldName = 'ReportDate2'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 70
      end
      object tvOverviewShipped: TcxGridDBColumn
        DataBinding.FieldName = 'Shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvOverviewReportAmount: TcxGridDBColumn
        Caption = 'Amount'
        DataBinding.FieldName = 'ReportAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOverviewUOM: TcxGridDBColumn
        DataBinding.FieldName = 'UOM'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvOverviewNumber_Of_Units: TcxGridDBColumn
        Caption = '# Of Units'
        DataBinding.FieldName = 'Number_Of_Units'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvOverviewStage: TcxGridDBColumn
        Caption = 'Type'
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvOverviewMargin: TcxGridDBColumn
        DataBinding.FieldName = 'Margin'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-0.00'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvOverviewClosedBidDate: TcxGridDBColumn
        Caption = 'Closed Bid Date'
        DataBinding.FieldName = 'ClosedBidDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvOverviewClosedBidComment: TcxGridDBColumn
        Caption = 'Closed Bid Comment'
        DataBinding.FieldName = 'ClosedBidComment'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvOverviewComputerCost: TcxGridDBColumn
        Caption = 'Computer Cost'
        DataBinding.FieldName = 'ComputerCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOverviewResultingCabinetPrice: TcxGridDBColumn
        Caption = 'Resulting Cabinet Price'
        DataBinding.FieldName = 'ResultingCabinetPrice'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOverviewBidScore: TcxGridDBColumn
        Caption = 'Bid Score'
        DataBinding.FieldName = 'BidScore'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvOverviewBidScoreStylesGetContentStyle
        Width = 60
      end
      object tvOverviewSoldScore: TcxGridDBColumn
        Caption = 'Sold Score'
        DataBinding.FieldName = 'SoldScore'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvOverviewBidScoreStylesGetContentStyle
        Width = 60
      end
      object tvOverviewFinalizedScore: TcxGridDBColumn
        Caption = 'Finalized Score'
        DataBinding.FieldName = 'FinalizedScore'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvOverviewBidScoreStylesGetContentStyle
        Width = 60
      end
      object tvOverviewHasTemplate: TcxGridDBColumn
        Caption = 'Has Templates'
        DataBinding.FieldName = 'HasTemplates'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'No'
            ImageIndex = 0
            Value = 0
          end
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = 1
          end>
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvOverviewExempt: TcxGridDBColumn
        DataBinding.FieldName = 'Exempt'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = 1
          end
          item
            Description = 'No'
            Value = 0
          end
          item
          end>
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewExemptBy: TcxGridDBColumn
        Caption = 'Exempt By'
        DataBinding.FieldName = 'ExemptBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewExemptDate: TcxGridDBColumn
        Caption = 'Exempt Date'
        DataBinding.FieldName = 'ExemptDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
    end
    object lvOverview: TcxGridLevel
      GridView = tvOverview
    end
  end
  object pnlToolBar: TPanel [3]
    Left = 0
    Top = 0
    Width = 658
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 3
    ExplicitWidth = 1084
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 480
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmProductLineAudit.imgList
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
        GridLink = grdOverview
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdOverview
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
        ImageIndex = 19
        OnClick = btnExportClick
      end
      object ToolButton3: TToolButton
        Left = 344
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnDateRange: TToolButton
        Left = 352
        Top = 0
        Hint = 'Select a specified date range'
        ImageIndex = 10
        ParentShowHint = False
        ShowHint = True
        OnClick = btnDateRangeClick
      end
      object ToolButton7: TToolButton
        Left = 391
        Top = 0
        Width = 4
        Caption = 'ToolButton7'
        ImageIndex = 11
        Style = tbsSeparator
      end
    end
    object lblDateRange: TcxLabel
      Left = 405
      Top = 12
      Caption = 'Start Date: 1/1/2007 '
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      TabOrder = 1
      AnchorX = 459
      AnchorY = 21
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 578
    Top = 214
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 578
    Top = 270
  end
  inherited tmrCheckUpdate: TTimer
    Left = 578
    Top = 166
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 68
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdOverview
    PopupMenus = <>
    Left = 276
    Top = 164
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 276
    Top = 219
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Component = grdOverview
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
    Left = 760
    Top = 228
  end
  object JvCreateProcess: TJvCreateProcess
    WaitForTerminate = False
    Left = 762
    Top = 284
  end
  object dsOverview: TDataSource
    DataSet = qryOverview
    Left = 66
    Top = 272
  end
  object MainMenu1: TMainMenu
    Left = 272
    Top = 280
    object Modules1: TMenuItem
      Caption = 'Modules'
      object AuditTemplate1: TMenuItem
        Caption = 'Audit Template'
        OnClick = AuditTemplate1Click
      end
    end
    object Reports1: TMenuItem
      Caption = 'Reports'
      object FailedCorrectedReport1: TMenuItem
        Caption = 'Failed/Corrected Audit Report'
        OnClick = FailedCorrectedReport1Click
      end
    end
  end
  object qryOverview: TFDQuery
    Connection = dmProductLineAudit.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      '--vProductLineAudit'
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      ''
      'SELECT ProductLineID'
      #9',HasTemplates'
      #9',R.JobID'
      #9',ProductLine'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Sales_Class'
      #9',JD.bidtype AS Markets'
      #9',LS.Lead_Provider'
      #9',LS.Lead_Type'
      #9',LS.Lead_Category'
      #9',LS.Lead_Source'
      #9',JD.Contractor'
      #9',JD.Buyer'
      #9',JD.OWNER'
      #9',JD.Job_Name'
      #9',JD.Street_Num'
      #9',JD.Street_Name'
      #9',JD.Job_Location'
      #9',JD.Sales_Initial AS CabRep'
      #9',ProductRep'
      #9',JD.Department'
      #9',JD.team'
      #9',JD.Design_Deposit_Received'
      #9',ReportDate'
      #9',ReportDate As ReportDate2'
      #9',JD.Shipped'
      #9',ReportAmount'
      #9',UOM'
      #9',JD.Number_Of_Units'
      #9',Stage'
      #9',Margin'
      #9',ClosedBidDate'
      #9',ClosedBidComment'
      #9',JC.ComputerCost'
      #9',JC.CabinetCost AS ResultingCabinetPrice'
      #9',BidScore'
      #9',SoldScore'
      #9',FinalizedScore'
      #9',ExemptDate'
      #9',ExemptBy'
      #9',Exempt'
      'FROM ('
      
        #9'SELECT * FROM dbo.vCabinetPLScore WHERE CONVERT(VARCHAR(10),Rep' +
        'ortDate,120) BETWEEN CONVERT(VARCHAR(10),@STARTDATE,120) AND CON' +
        'VERT(VARCHAR(10),@ENDDATE,120)'
      #9'UNION ALL'
      
        #9'SELECT * FROM dbo.vAppliancePLScore WHERE CONVERT(VARCHAR(10),R' +
        'eportDate,120) BETWEEN CONVERT(VARCHAR(10),@STARTDATE,120) AND C' +
        'ONVERT(VARCHAR(10),@ENDDATE,120)'
      #9'UNION ALL'
      
        #9'SELECT * FROM dbo.vCounterTopPLScore WHERE CONVERT(VARCHAR(10),' +
        'ReportDate,120) BETWEEN CONVERT(VARCHAR(10),@STARTDATE,120) AND ' +
        'CONVERT(VARCHAR(10),@ENDDATE,120)'
      #9'UNION ALL'
      
        #9'SELECT * FROM dbo.vFloorPLScore WHERE CONVERT(VARCHAR(10),Repor' +
        'tDate,120) BETWEEN CONVERT(VARCHAR(10),@STARTDATE,120) AND CONVE' +
        'RT(VARCHAR(10),@ENDDATE,120)'
      #9'UNION ALL'
      
        #9'SELECT * FROM dbo.vTilePLScore WHERE CONVERT(VARCHAR(10),Report' +
        'Date,120) BETWEEN CONVERT(VARCHAR(10),@STARTDATE,120) AND CONVER' +
        'T(VARCHAR(10),@ENDDATE,120)'
      #9'UNION ALL'
      
        #9'SELECT * FROM dbo.vWoodPLScore WHERE CONVERT(VARCHAR(10),Report' +
        'Date,120) BETWEEN CONVERT(VARCHAR(10),@STARTDATE,120) AND CONVER' +
        'T(VARCHAR(10),@ENDDATE,120)'
      #9'UNION ALL'
      
        #9'SELECT * FROM dbo.vCarpetPLScore WHERE CONVERT(VARCHAR(10),Repo' +
        'rtDate,120) BETWEEN CONVERT(VARCHAR(10),@STARTDATE,120) AND CONV' +
        'ERT(VARCHAR(10),@ENDDATE,120)'
      #9'UNION ALL'
      
        #9'SELECT * FROM dbo.vDesignPLScore WHERE CONVERT(VARCHAR(10),Repo' +
        'rtDate,120) BETWEEN CONVERT(VARCHAR(10),@STARTDATE,120) AND CONV' +
        'ERT(VARCHAR(10),@ENDDATE,120)'
      #9'UNION ALL'
      
        #9'SELECT * FROM dbo.vWindowPLScore WHERE CONVERT(VARCHAR(10),Repo' +
        'rtDate,120) BETWEEN CONVERT(VARCHAR(10),@STARTDATE,120) AND CONV' +
        'ERT(VARCHAR(10),@ENDDATE,120)'
      #9') AS R'
      #9'LEFT OUTER JOIN vPLAJobData JD ON JD.ID = R.JobID'
      #9'LEFT OUTER JOIN dbo.vLeadsStuff AS LS ON LS.JobID = R.JobID'
      #9'LEFT OUTER JOIN dbo.JobCosting AS JC ON JC.ExternalID = R.JobID'
      'WHERE (JD.JobNum <> '#39'888'#39')'
      #9'AND ((ISNUMERIC(JD.Part) = 1)'
      #9#9'OR (JD.Part IN ('#39#39','#39'A'#39'))'
      #9#9'OR (JD.Part LIKE '#39'%A'#39')'
      #9#9'AND (ISNUMERIC(LEFT(JD.Part, 1)) = 1))'
      '')
    Left = 64
    Top = 216
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
end
