inherited frmProductLinesKPI: TfrmProductLinesKPI
  Left = 2104
  Top = 53
  Caption = 'Product Lines KPI'
  ClientHeight = 835
  ClientWidth = 1541
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1559
  ExplicitHeight = 876
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 816
    Width = 1541
    ExplicitTop = 816
    ExplicitWidth = 1541
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 1541
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 297
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmProductLinesKPi.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdKPI
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdKPI
      end
      object ToolButton1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 86
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPreview: TPCTPrintPreview
        Left = 125
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPageSetup: TPCTPageSetup
        Left = 164
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 203
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnNew: TToolButton
        Left = 211
        Top = 0
        Hint = 'Create a New Sales Reps KPI'
        Caption = 'New Reason'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnNewClick
      end
      object ToolButton2: TToolButton
        Left = 250
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 3
        Style = tbsSeparator
      end
    end
  end
  object grdKPI: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 1541
    Height = 775
    Align = alClient
    TabOrder = 2
    object btvKPI: TcxGridDBBandedTableView
      OnDblClick = btvKPIDblClick
      OnEditing = btvKPIEditing
      DataController.DataSource = dsSalesKPI
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'UniqueKey'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = btvKPIProductLine
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = btvKPIProductLine
        end>
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProductLinesKPi.styOddRow
      OnCustomDrawColumnHeader = btvKPICustomDrawColumnHeader
      Bands = <
        item
        end
        item
          Caption = 'January'
        end
        item
          Caption = 'February'
        end
        item
          Caption = 'March'
        end
        item
          Caption = 'April'
        end
        item
          Caption = 'May'
        end
        item
          Caption = 'June'
        end
        item
          Caption = 'July'
        end
        item
          Caption = 'August'
        end
        item
          Caption = 'September'
        end
        item
          Caption = 'October'
        end
        item
          Caption = 'November'
        end
        item
          Caption = 'December'
        end
        item
          Caption = 'Totals'
        end
        item
          Caption = 'Rework'
        end>
      object btvKPIUniqueKey: TcxGridDBBandedColumn
        Caption = 'Unique Key'
        DataBinding.FieldName = 'UniqueKey'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvKPIProductLineID: TcxGridDBBandedColumn
        Caption = 'Product Line ID'
        DataBinding.FieldName = 'ProductLineID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 0
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object btvKPIProductLine: TcxGridDBBandedColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLine'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvKPIName: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
        Position.BandIndex = 0
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object btvKPIYear: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Year'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvKPIActive: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Active'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = True
          end
          item
            Description = 'No'
            Value = False
          end
          item
          end>
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object btvKPIM1Bid: TcxGridDBBandedColumn
        Caption = 'Bid'
        DataBinding.FieldName = 'M1Bid'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvKPIM1Sold: TcxGridDBBandedColumn
        Caption = 'Sold'
        DataBinding.FieldName = 'M1Sold'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvKPIM1Finalized: TcxGridDBBandedColumn
        Caption = 'Finalized'
        DataBinding.FieldName = 'M1Finalized'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 1
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvKPIM1Shipped: TcxGridDBBandedColumn
        Caption = 'Shipped'
        DataBinding.FieldName = 'M1Shipped'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 1
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object btvKPIM2Bid: TcxGridDBBandedColumn
        Caption = 'Bid'
        DataBinding.FieldName = 'M2Bid'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 2
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvKPIM2Sold: TcxGridDBBandedColumn
        Caption = 'Sold'
        DataBinding.FieldName = 'M2Sold'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 2
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvKPIM2Finalized: TcxGridDBBandedColumn
        Caption = 'Finalized'
        DataBinding.FieldName = 'M2Finalized'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 2
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvKPIM2Shipped: TcxGridDBBandedColumn
        Caption = 'Shipped'
        DataBinding.FieldName = 'M2Shipped'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 2
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object btvKPIM3Bid: TcxGridDBBandedColumn
        Caption = 'Bid'
        DataBinding.FieldName = 'M3Bid'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 3
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvKPIM3Sold: TcxGridDBBandedColumn
        Caption = 'Sold'
        DataBinding.FieldName = 'M3Sold'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 3
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvKPIM3Finalized: TcxGridDBBandedColumn
        Caption = 'Finalized'
        DataBinding.FieldName = 'M3Finalized'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 3
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvKPIM3Shipped: TcxGridDBBandedColumn
        Caption = 'Shipped'
        DataBinding.FieldName = 'M3Shipped'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 3
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object btvKPIM4Bid: TcxGridDBBandedColumn
        Caption = 'Bid'
        DataBinding.FieldName = 'M4Bid'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 4
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvKPIM4Sold: TcxGridDBBandedColumn
        Caption = 'Sold'
        DataBinding.FieldName = 'M4Sold'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 4
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvKPIM4Finalized: TcxGridDBBandedColumn
        Caption = 'Finalized'
        DataBinding.FieldName = 'M4Finalized'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 4
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvKPIM4Shipped: TcxGridDBBandedColumn
        Caption = 'Shipped'
        DataBinding.FieldName = 'M4Shipped'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 4
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object btvKPIM5Bid: TcxGridDBBandedColumn
        Caption = 'Bid'
        DataBinding.FieldName = 'M5Bid'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 5
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvKPIM5Sold: TcxGridDBBandedColumn
        Caption = 'Sold'
        DataBinding.FieldName = 'M5Sold'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 5
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvKPIM5Finalized: TcxGridDBBandedColumn
        Caption = 'Finalized'
        DataBinding.FieldName = 'M5Finalized'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 5
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvKPIM5Shipped: TcxGridDBBandedColumn
        Caption = 'Shipped'
        DataBinding.FieldName = 'M5Shipped'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 5
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object btvKPIM6Bid: TcxGridDBBandedColumn
        Caption = 'Bid'
        DataBinding.FieldName = 'M6Bid'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 6
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvKPIM6Sold: TcxGridDBBandedColumn
        Caption = 'Sold'
        DataBinding.FieldName = 'M6Sold'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 6
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvKPIM6Finalized: TcxGridDBBandedColumn
        Caption = 'Finalized'
        DataBinding.FieldName = 'M6Finalized'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 6
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvKPIM6Shipped: TcxGridDBBandedColumn
        Caption = 'Shipped'
        DataBinding.FieldName = 'M6Shipped'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 6
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object btvKPIM7Bid: TcxGridDBBandedColumn
        Caption = 'Bid'
        DataBinding.FieldName = 'M7Bid'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 7
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvKPIM7Sold: TcxGridDBBandedColumn
        Caption = 'Sold'
        DataBinding.FieldName = 'M7Sold'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 7
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvKPIM7Finalized: TcxGridDBBandedColumn
        Caption = 'Finalized'
        DataBinding.FieldName = 'M7Finalized'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 7
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvKPIM7Shipped: TcxGridDBBandedColumn
        Caption = 'Shipped'
        DataBinding.FieldName = 'M7Shipped'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 7
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object btvKPIM8Bid: TcxGridDBBandedColumn
        Caption = 'Bid'
        DataBinding.FieldName = 'M8Bid'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 8
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvKPIM8Sold: TcxGridDBBandedColumn
        Caption = 'Sold'
        DataBinding.FieldName = 'M8Sold'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 8
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvKPIM8Finalized: TcxGridDBBandedColumn
        Caption = 'Finalized'
        DataBinding.FieldName = 'M8Finalized'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 8
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvKPIM8Shipped: TcxGridDBBandedColumn
        Caption = 'Shipped'
        DataBinding.FieldName = 'M8Shipped'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 8
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object btvKPIM9Bid: TcxGridDBBandedColumn
        Caption = 'Bid'
        DataBinding.FieldName = 'M9Bid'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 9
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvKPIM9Sold: TcxGridDBBandedColumn
        Caption = 'Sold'
        DataBinding.FieldName = 'M9Sold'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 9
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvKPIM9Finalized: TcxGridDBBandedColumn
        Caption = 'Finalized'
        DataBinding.FieldName = 'M9Finalized'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 9
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvKPIM9Shipped: TcxGridDBBandedColumn
        Caption = 'Shipped'
        DataBinding.FieldName = 'M9Shipped'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 9
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object btvKPIM10Bid: TcxGridDBBandedColumn
        Caption = 'Bid'
        DataBinding.FieldName = 'M10Bid'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 10
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvKPIM10Sold: TcxGridDBBandedColumn
        Caption = 'Sold'
        DataBinding.FieldName = 'M10Sold'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 10
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvKPIM10Finalized: TcxGridDBBandedColumn
        Caption = 'Finalized'
        DataBinding.FieldName = 'M10Finalized'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 10
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvKPIM10Shipped: TcxGridDBBandedColumn
        Caption = 'Shipped'
        DataBinding.FieldName = 'M10Shipped'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 10
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object btvKPIM11Bid: TcxGridDBBandedColumn
        Caption = 'Bid'
        DataBinding.FieldName = 'M11Bid'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 11
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvKPIM11Sold: TcxGridDBBandedColumn
        Caption = 'Sold'
        DataBinding.FieldName = 'M11Sold'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 11
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvKPIM11Finalized: TcxGridDBBandedColumn
        Caption = 'Finalized'
        DataBinding.FieldName = 'M11Finalized'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 11
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvKPIM11Shipped: TcxGridDBBandedColumn
        Caption = 'Shipped'
        DataBinding.FieldName = 'M11Shipped'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 11
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object btvKPIM12Bid: TcxGridDBBandedColumn
        Caption = 'Bid'
        DataBinding.FieldName = 'M12Bid'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 12
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvKPIM12Sold: TcxGridDBBandedColumn
        Caption = 'Sold'
        DataBinding.FieldName = 'M12Sold'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 12
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvKPIM12Finalized: TcxGridDBBandedColumn
        Caption = 'Finalized'
        DataBinding.FieldName = 'M12Finalized'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 12
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvKPIM12Shipped: TcxGridDBBandedColumn
        Caption = 'Shipped'
        DataBinding.FieldName = 'M12Shipped'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 12
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object btvKPIYearBid: TcxGridDBBandedColumn
        DataBinding.FieldName = 'YearBid'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 85
        Position.BandIndex = 13
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvKPIYearSold: TcxGridDBBandedColumn
        DataBinding.FieldName = 'YearSold'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 85
        Position.BandIndex = 13
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvKPIYearFinalized: TcxGridDBBandedColumn
        DataBinding.FieldName = 'YearFinalized'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 85
        Position.BandIndex = 13
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvKPIYearShipped: TcxGridDBBandedColumn
        DataBinding.FieldName = 'YearShipped'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 85
        Position.BandIndex = 13
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object btvKPIDesignEngineeringRework: TcxGridDBBandedColumn
        Caption = 'Design Eng. Rework'
        DataBinding.FieldName = 'DesignEngineeringRework'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00%;(,0.00%)'
        HeaderAlignmentHorz = taCenter
        Width = 75
        Position.BandIndex = 14
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvKPISalesRework: TcxGridDBBandedColumn
        Caption = 'Sales Rework'
        DataBinding.FieldName = 'SalesRework'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00%;(,0.00%)'
        HeaderAlignmentHorz = taCenter
        Width = 75
        Position.BandIndex = 14
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvKPISalesEngineeringRework: TcxGridDBBandedColumn
        Caption = 'Sales Eng. Rework'
        DataBinding.FieldName = 'SalesEngineeringRework'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00%;(,0.00%)'
        HeaderAlignmentHorz = taCenter
        Width = 75
        Position.BandIndex = 14
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
    end
    object lvKPI: TcxGridLevel
      GridView = btvKPI
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 566
    Top = 8
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 534
    Top = 6
  end
  inherited tmrCheckUpdate: TTimer
    Left = 502
    Top = 4
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 596
    Top = 8
  end
  object dsSalesKPI: TDataSource
    DataSet = qrySalesKPI
    Left = 232
    Top = 304
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 320
    Top = 192
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 320
    Top = 160
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdKPI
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
        'Perint P F Ls')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45239.364074594910000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object qrySalesKPI: TFDQuery
    Connection = dmProductLinesKPi.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      
        'SELECT CAST(ISNULL(K.Year,0) AS VARCHAR(10)) + PL.ID AS UniqueKe' +
        'y'
      #9',K.*'
      #9',PL.ProductLine'
      #9',PL.ID AS ProductLineID'
      #9',PL.Active'
      
        #9',K.M1Bid+K.M2Bid+K.M3Bid+K.M4Bid+K.M5Bid+K.M6Bid+K.M7Bid+K.M8Bi' +
        'd+K.M9Bid+K.M10Bid+K.M11Bid+K.M12Bid  AS YearBid'
      
        #9',K.M1Sold+K.M2Sold+K.M3Sold+K.M4Sold+K.M5Sold+K.M6Sold+K.M7Sold' +
        '+K.M8Sold+K.M9Sold+K.M10Sold+K.M11Sold+K.M12Sold  AS YearSold'
      
        #9',K.M1Finalized+K.M2Finalized+K.M3Finalized+K.M4Finalized+K.M5Fi' +
        'nalized+K.M6Finalized+K.M7Finalized+K.M8Finalized+K.M9Finalized+' +
        'K.M10Finalized+K.M11Finalized+K.M12Finalized  AS YearFinalized'
      
        #9',K.M1Shipped+K.M2Shipped+K.M3Shipped+K.M4Shipped+K.M5Shipped+K.' +
        'M6Shipped+K.M7Shipped+K.M8Shipped+K.M9Shipped+K.M10Shipped+K.M11' +
        'Shipped+K.M12Shipped  AS YearShipped'
      'FROM ProductLinesMonthlyKPI K'
      #9'LEFT OUTER JOIN ProductLine PL ON PL.ID = K.ProductLineID')
    Left = 232
    Top = 248
  end
end
