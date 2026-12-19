object frmTeamCabinetPerformance: TfrmTeamCabinetPerformance
  Left = 0
  Top = 0
  Caption = 'Cabinet Performance'
  ClientHeight = 656
  ClientWidth = 1122
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 0
    Width = 1122
    Height = 656
    Align = alClient
    TabOrder = 0
    Properties.ActivePage = tsYTD
    Properties.CustomButtons.Buttons = <>
    ClientRectBottom = 656
    ClientRectRight = 1122
    ClientRectTop = 26
    object tsMonthly: TcxTabSheet
      Caption = 'Monthly'
      ImageIndex = 1
      object Panel102: TPanel
        Left = 0
        Top = 0
        Width = 1122
        Height = 41
        Align = alTop
        Color = clWhite
        ParentBackground = False
        TabOrder = 0
        object lbRepName2: TcxLabel
          Left = 19
          Top = 5
          Caption = 'Monthly KPI'#39's'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 0
        end
        object cxLabel1: TcxLabel
          Left = 340
          Top = 5
          Caption = '<month>'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 1
          AnchorX = 429
        end
        object lbMonth: TcxLabel
          Left = 435
          Top = 5
          Caption = '00/00/0000'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 2
        end
        object cxLabel2: TcxLabel
          Left = 723
          Top = 5
          Caption = '% of Month'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 3
        end
      end
      object grdCabMonthly: TcxGrid
        Left = 0
        Top = 41
        Width = 1122
        Height = 589
        Align = alClient
        TabOrder = 1
        object btvCabMonthly: TcxGridDBBandedTableView
          OnEditing = btvCabMonthlyEditing
          DataController.DataSource = dsMonthly
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.KeyFieldNames = 'EndOfMonth'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          OptionsBehavior.CellHints = True
          OptionsCustomize.ColumnFiltering = False
          OptionsCustomize.ColumnGrouping = False
          OptionsCustomize.ColumnSorting = False
          OptionsCustomize.BandMoving = False
          OptionsCustomize.BandSizing = False
          OptionsSelection.HideFocusRectOnExit = False
          OptionsSelection.HideSelection = True
          OptionsView.CellAutoHeight = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.OnGetContentStyle = btvTab2StylesGetContentStyle
          Styles.Header = dmSalesKPI.styBold
          Styles.BandHeader = dmSalesKPI.styBandHeader
          Bands = <
            item
              Width = 113
            end
            item
              Caption = 'Bids'
              Width = 300
            end
            item
              Caption = 'Sales'
              Width = 300
            end
            item
              Caption = 'Finalized'
              Width = 350
            end>
          object btvCabMonthlyEndOfMonth: TcxGridDBBandedColumn
            Caption = 'Date'
            DataBinding.FieldName = 'EndOfMonth'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 60
            Position.BandIndex = 0
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object btvCabMonthlySalesRep: TcxGridDBBandedColumn
            Caption = 'Sales Rep'
            DataBinding.FieldName = 'SalesRep'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 29
            Position.BandIndex = 0
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object btvCabMonthlyBidAmount: TcxGridDBBandedColumn
            Caption = 'Actual'
            DataBinding.FieldName = 'BidAmount'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '$,0;($,0)'
            HeaderAlignmentHorz = taCenter
            Width = 100
            Position.BandIndex = 1
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object btvCabMonthlyBidGoal: TcxGridDBBandedColumn
            Caption = 'Goal'
            DataBinding.FieldName = 'BidGoal'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '$,0;($,0)'
            HeaderAlignmentHorz = taCenter
            Width = 100
            Position.BandIndex = 1
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object btvCabMonthlyBidPerc: TcxGridDBBandedColumn
            Caption = '%'
            DataBinding.FieldName = 'BidPerc'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0%;(,0%)'
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = btvCabMonthlyBidPercStylesGetContentStyle
            Width = 75
            OnCustomDrawHeader = btvCabMonthlyBidPercCustomDrawHeader
            Position.BandIndex = 1
            Position.ColIndex = 2
            Position.RowIndex = 0
          end
          object btvCabMonthlySoldAmount: TcxGridDBBandedColumn
            Caption = 'Actual'
            DataBinding.FieldName = 'SoldAmount'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '$,0;($,0)'
            HeaderAlignmentHorz = taCenter
            Width = 100
            Position.BandIndex = 2
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object btvCabMonthlySoldGoal: TcxGridDBBandedColumn
            Caption = 'Goal'
            DataBinding.FieldName = 'SoldGoal'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '$,0;($,0)'
            HeaderAlignmentHorz = taCenter
            Width = 100
            Position.BandIndex = 2
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object btvCabMonthlySoldPerc: TcxGridDBBandedColumn
            Caption = '%'
            DataBinding.FieldName = 'SoldPerc'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0%;(,0%)'
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = btvCabMonthlyBidPercStylesGetContentStyle
            Width = 75
            Position.BandIndex = 2
            Position.ColIndex = 2
            Position.RowIndex = 0
          end
          object btvCabMonthlyFinalizedAmount: TcxGridDBBandedColumn
            Caption = 'Actual'
            DataBinding.FieldName = 'FinalizedAmount'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '$,0;($,0)'
            HeaderAlignmentHorz = taCenter
            Width = 74
            Position.BandIndex = 3
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object btvCabMonthlyFinalizedGoal: TcxGridDBBandedColumn
            Caption = 'Goal'
            DataBinding.FieldName = 'FinalizedGoal'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '$,0;($,0)'
            HeaderAlignmentHorz = taCenter
            Width = 74
            Position.BandIndex = 3
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object btvCabMonthlyFinalizedMargin: TcxGridDBBandedColumn
            Caption = 'Margin'
            DataBinding.FieldName = 'FinalizedMargin'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0.00;(,0.00)'
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = btvCabMonthlyFinalizedMarginStylesGetContentStyle
            Width = 64
            Position.BandIndex = 3
            Position.ColIndex = 4
            Position.RowIndex = 0
          end
          object btvCabMonthlyColumn1: TcxGridDBBandedColumn
            Options.Editing = False
            Options.Filtering = False
            Options.Sorting = False
            Options.VertSizing = False
            Width = 20
            Position.BandIndex = 3
            Position.ColIndex = 3
            Position.RowIndex = 0
            IsCaptionAssigned = True
          end
          object btvCabMonthlyFinalizedPerc: TcxGridDBBandedColumn
            Caption = '%'
            DataBinding.FieldName = 'FinalizedPerc'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0%;(,0%)'
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = btvCabMonthlyBidPercStylesGetContentStyle
            Width = 67
            Position.BandIndex = 3
            Position.ColIndex = 2
            Position.RowIndex = 0
          end
        end
        object lvCabMonthly: TcxGridLevel
          GridView = btvCabMonthly
        end
      end
    end
    object tsQuarter: TcxTabSheet
      Caption = 'Quarter'
      ImageIndex = 3
      object Panel104: TPanel
        Left = 0
        Top = 0
        Width = 1122
        Height = 41
        Align = alTop
        Color = clWhite
        ParentBackground = False
        TabOrder = 0
        object cxLabel37: TcxLabel
          Left = 19
          Top = 5
          Caption = 'Quarterly KPI'#39's'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 0
        end
        object cxLabel38: TcxLabel
          Left = 331
          Top = 5
          Caption = '<quarter>'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 1
          AnchorX = 429
        end
        object lbQuarter: TcxLabel
          Left = 435
          Top = 5
          Caption = '00/00/0000'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 2
        end
        object cxLabel40: TcxLabel
          Left = 723
          Top = 5
          Caption = '% of Quarter'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 3
        end
      end
      object grdCabQuarter: TcxGrid
        Left = 0
        Top = 41
        Width = 1122
        Height = 589
        Align = alClient
        TabOrder = 1
        object tvCabQuarter: TcxGridDBBandedTableView
          OnEditing = btvCabMonthlyEditing
          DataController.DataSource = dsQuarter
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.KeyFieldNames = 'EndOfMonth'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          OptionsBehavior.CellHints = True
          OptionsCustomize.ColumnFiltering = False
          OptionsCustomize.ColumnGrouping = False
          OptionsCustomize.ColumnSorting = False
          OptionsCustomize.BandMoving = False
          OptionsCustomize.BandSizing = False
          OptionsSelection.HideFocusRectOnExit = False
          OptionsSelection.HideSelection = True
          OptionsView.CellAutoHeight = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.OnGetContentStyle = btvTab2StylesGetContentStyle
          Styles.Header = dmSalesKPI.styBold
          Styles.BandHeader = dmSalesKPI.styBandHeader
          Bands = <
            item
              Width = 113
            end
            item
              Caption = 'Bids'
              Width = 300
            end
            item
              Caption = 'Sales'
              Width = 300
            end
            item
              Caption = 'Finalized'
              Width = 350
            end>
          object cxGridDBBandedColumn1: TcxGridDBBandedColumn
            Caption = 'Date'
            DataBinding.FieldName = 'QuarterDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 60
            Position.BandIndex = 0
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object cxGridDBBandedColumn2: TcxGridDBBandedColumn
            Caption = 'Sales Rep'
            DataBinding.FieldName = 'SalesRep'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 29
            Position.BandIndex = 0
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object cxGridDBBandedColumn3: TcxGridDBBandedColumn
            Caption = 'Actual'
            DataBinding.FieldName = 'BidAmount'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '$,0;($,0)'
            HeaderAlignmentHorz = taCenter
            Width = 100
            Position.BandIndex = 1
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object cxGridDBBandedColumn4: TcxGridDBBandedColumn
            Caption = 'Goal'
            DataBinding.FieldName = 'BidGoal'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '$,0;($,0)'
            HeaderAlignmentHorz = taCenter
            Width = 100
            Position.BandIndex = 1
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object cxGridDBBandedColumn5: TcxGridDBBandedColumn
            Caption = '%'
            DataBinding.FieldName = 'BidPerc'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0%;(,0%)'
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = btvCabMonthlyBidPercStylesGetContentStyle
            Width = 75
            OnCustomDrawHeader = btvCabMonthlyBidPercCustomDrawHeader
            Position.BandIndex = 1
            Position.ColIndex = 2
            Position.RowIndex = 0
          end
          object cxGridDBBandedColumn6: TcxGridDBBandedColumn
            Caption = 'Actual'
            DataBinding.FieldName = 'SoldAmount'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '$,0;($,0)'
            HeaderAlignmentHorz = taCenter
            Width = 100
            Position.BandIndex = 2
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object cxGridDBBandedColumn7: TcxGridDBBandedColumn
            Caption = 'Goal'
            DataBinding.FieldName = 'SoldGoal'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '$,0;($,0)'
            HeaderAlignmentHorz = taCenter
            Width = 100
            Position.BandIndex = 2
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object cxGridDBBandedColumn8: TcxGridDBBandedColumn
            Caption = '%'
            DataBinding.FieldName = 'SoldPerc'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0%;(,0%)'
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = btvCabMonthlyBidPercStylesGetContentStyle
            Width = 75
            Position.BandIndex = 2
            Position.ColIndex = 2
            Position.RowIndex = 0
          end
          object cxGridDBBandedColumn9: TcxGridDBBandedColumn
            Caption = 'Actual'
            DataBinding.FieldName = 'FinalizedAmount'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '$,0;($,0)'
            HeaderAlignmentHorz = taCenter
            Width = 74
            Position.BandIndex = 3
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object cxGridDBBandedColumn10: TcxGridDBBandedColumn
            Caption = 'Goal'
            DataBinding.FieldName = 'FinalizedGoal'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '$,0;($,0)'
            HeaderAlignmentHorz = taCenter
            Width = 74
            Position.BandIndex = 3
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object cxGridDBBandedColumn11: TcxGridDBBandedColumn
            Caption = 'Margin'
            DataBinding.FieldName = 'FinalizedMargin'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0.00;(,0.00)'
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = btvCabMonthlyFinalizedMarginStylesGetContentStyle
            Width = 64
            Position.BandIndex = 3
            Position.ColIndex = 4
            Position.RowIndex = 0
          end
          object cxGridDBBandedColumn12: TcxGridDBBandedColumn
            Options.Editing = False
            Options.Filtering = False
            Options.Sorting = False
            Options.VertSizing = False
            Width = 20
            Position.BandIndex = 3
            Position.ColIndex = 3
            Position.RowIndex = 0
            IsCaptionAssigned = True
          end
          object cxGridDBBandedColumn13: TcxGridDBBandedColumn
            Caption = '%'
            DataBinding.FieldName = 'FinalizedPerc'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0%;(,0%)'
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = btvCabMonthlyBidPercStylesGetContentStyle
            Width = 67
            Position.BandIndex = 3
            Position.ColIndex = 2
            Position.RowIndex = 0
          end
        end
        object lvCabQuarter: TcxGridLevel
          GridView = tvCabQuarter
        end
      end
    end
    object tsYTD: TcxTabSheet
      Caption = 'YTD'
      ImageIndex = 1
      object Panel1: TPanel
        Left = 0
        Top = 0
        Width = 1122
        Height = 41
        Align = alTop
        Color = clWhite
        ParentBackground = False
        TabOrder = 0
        object cxLabel3: TcxLabel
          Left = 19
          Top = 5
          Caption = 'Year to Date KPI'#39's'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 0
        end
        object cxLabel4: TcxLabel
          Left = 340
          Top = 5
          Caption = '<month>'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 1
          AnchorX = 429
        end
        object lbYear: TcxLabel
          Left = 435
          Top = 5
          Caption = '00/00/0000'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 2
        end
        object cxLabel6: TcxLabel
          Left = 723
          Top = 5
          Caption = '% of Month'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 3
        end
      end
      object grdCabYTD: TcxGrid
        Left = 0
        Top = 41
        Width = 1122
        Height = 589
        Align = alClient
        TabOrder = 1
        object btvCabYTD: TcxGridDBBandedTableView
          OnEditing = btvCabMonthlyEditing
          DataController.DataSource = dsYTD
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.KeyFieldNames = 'EndOfMonth'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          OptionsBehavior.CellHints = True
          OptionsCustomize.ColumnGrouping = False
          OptionsCustomize.ColumnSorting = False
          OptionsCustomize.BandMoving = False
          OptionsCustomize.BandSizing = False
          OptionsSelection.HideFocusRectOnExit = False
          OptionsSelection.HideSelection = True
          OptionsView.CellAutoHeight = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.OnGetContentStyle = btvTab2StylesGetContentStyle
          Styles.Header = dmSalesKPI.styBold
          Styles.BandHeader = dmSalesKPI.styBandHeader
          Bands = <
            item
              Width = 113
            end
            item
              Caption = 'Bids'
              Width = 300
            end
            item
              Caption = 'Sales'
              Width = 300
            end
            item
              Caption = 'Finalized'
              Width = 350
            end>
          object btvCabYTDEndOfMonth: TcxGridDBBandedColumn
            Caption = 'Date'
            DataBinding.FieldName = 'EndOfMonth'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 60
            Position.BandIndex = 0
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object btvCabYTDSalesRep: TcxGridDBBandedColumn
            Caption = 'Sales Rep'
            DataBinding.FieldName = 'SalesRep'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 29
            Position.BandIndex = 0
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object btvCabYTDBidAmount: TcxGridDBBandedColumn
            Caption = 'Actual'
            DataBinding.FieldName = 'BidAmount'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '$,0;($,0)'
            HeaderAlignmentHorz = taCenter
            Width = 100
            Position.BandIndex = 1
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object btvCabYTDBidGoal: TcxGridDBBandedColumn
            Caption = 'Goal'
            DataBinding.FieldName = 'BidGoal'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '$,0;($,0)'
            HeaderAlignmentHorz = taCenter
            Width = 100
            Position.BandIndex = 1
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object btvCabYTDBidPerc: TcxGridDBBandedColumn
            Caption = '%'
            DataBinding.FieldName = 'BidPerc'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0%;(,0%)'
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = btvCabMonthlyBidPercStylesGetContentStyle
            Width = 75
            OnCustomDrawHeader = btvCabMonthlyBidPercCustomDrawHeader
            Position.BandIndex = 1
            Position.ColIndex = 2
            Position.RowIndex = 0
          end
          object btvCabYTDSoldAmount: TcxGridDBBandedColumn
            Caption = 'Actual'
            DataBinding.FieldName = 'SoldAmount'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '$,0;($,0)'
            HeaderAlignmentHorz = taCenter
            Width = 100
            Position.BandIndex = 2
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object btvCabYTDSoldGoal: TcxGridDBBandedColumn
            Caption = 'Goal'
            DataBinding.FieldName = 'SoldGoal'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '$,0;($,0)'
            HeaderAlignmentHorz = taCenter
            Width = 100
            Position.BandIndex = 2
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object btvCabYTDSoldPerc: TcxGridDBBandedColumn
            Caption = '%'
            DataBinding.FieldName = 'SoldPerc'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0%;(,0%)'
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = btvCabMonthlyBidPercStylesGetContentStyle
            Width = 75
            Position.BandIndex = 2
            Position.ColIndex = 2
            Position.RowIndex = 0
          end
          object btvCabYTDFinalizedAmount: TcxGridDBBandedColumn
            Caption = 'Actual'
            DataBinding.FieldName = 'FinalizedAmount'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '$,0;($,0)'
            HeaderAlignmentHorz = taCenter
            Width = 74
            Position.BandIndex = 3
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object btvCabYTDFinalizedGoal: TcxGridDBBandedColumn
            Caption = 'Goal'
            DataBinding.FieldName = 'FinalizedGoal'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '$,0;($,0)'
            HeaderAlignmentHorz = taCenter
            Width = 74
            Position.BandIndex = 3
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object btvCabYTDFinalizedMargin: TcxGridDBBandedColumn
            Caption = 'Margin'
            DataBinding.FieldName = 'FinalizedMargin'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0.00;(,0.00)'
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = btvCabMonthlyFinalizedMarginStylesGetContentStyle
            Width = 64
            Position.BandIndex = 3
            Position.ColIndex = 4
            Position.RowIndex = 0
          end
          object btvCabYTDColumn1: TcxGridDBBandedColumn
            Options.Editing = False
            Options.Filtering = False
            Options.Sorting = False
            Options.VertSizing = False
            Width = 20
            Position.BandIndex = 3
            Position.ColIndex = 3
            Position.RowIndex = 0
            IsCaptionAssigned = True
          end
          object btvCabYTDFinalizedPerc: TcxGridDBBandedColumn
            Caption = '%'
            DataBinding.FieldName = 'FinalizedPerc'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0%;(,0%)'
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = btvCabMonthlyBidPercStylesGetContentStyle
            Width = 67
            Position.BandIndex = 3
            Position.ColIndex = 2
            Position.RowIndex = 0
          end
        end
        object lvCabYTD: TcxGridLevel
          GridView = btvCabYTD
        end
      end
    end
    object tsMonthlyBreakdown: TcxTabSheet
      Caption = 'Monthly Breakdown'
      ImageIndex = 2
      object Bevel1: TBevel
        Left = 0
        Top = 281
        Width = 1127
        Height = 11
      end
      object Bevel2: TBevel
        Left = 0
        Top = 469
        Width = 1127
        Height = 11
      end
      object Bevel3: TBevel
        Left = 0
        Top = 369
        Width = 1127
        Height = 11
      end
      object Panel103: TPanel
        Left = 733
        Top = 580
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 100
        object lbReworkCActualLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbReworkCYTDLY: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel2: TPanel
        Left = 0
        Top = 41
        Width = 185
        Height = 41
        Alignment = taLeftJustify
        Caption = '  Areas'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 0
        object cxLabel5: TcxLabel
          Left = 128
          Top = 0
          Caption = 'Date'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          TabOrder = 0
        end
        object cxLabel7: TcxLabel
          Left = 128
          Top = 16
          Caption = 'Range'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          TabOrder = 1
        end
      end
      object Panel10: TPanel
        Left = 185
        Top = 232
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 1
        object lbShippedGoalMonth: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbShippedGoalYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel100: TPanel
        Left = 886
        Top = 580
        Width = 156
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 2
        object lbReworkCDiffLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbReworkCDiffYTDLY: TcxLabel
          Left = 21
          Top = 28
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel101: TPanel
        Left = 1041
        Top = 580
        Width = 86
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 3
        object lbReworkCPercGoalLY: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = 'N/A'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
        object lbReworkCPercGoalYTDLY: TcxLabel
          Left = 11
          Top = 25
          AutoSize = False
          Caption = 'N/A'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel11: TPanel
        Left = 0
        Top = 0
        Width = 1122
        Height = 41
        Align = alTop
        Color = 14732472
        ParentBackground = False
        TabOrder = 4
        object lbRepName: TcxLabel
          Left = 19
          Top = 5
          Caption = 'Team'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 0
        end
        object cxLabel8: TcxLabel
          Left = 320
          Top = 8
          Caption = 'Work Days'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -16
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 1
        end
        object lbWorkDays: TcxLabel
          Left = 420
          Top = 8
          Caption = '0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -16
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 2
        end
        object cxLabel9: TcxLabel
          Left = 507
          Top = 8
          Caption = 'Current Days'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -16
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 3
        end
        object lbCurrentDays: TcxLabel
          Left = 615
          Top = 8
          Caption = '0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -16
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 4
        end
        object cxLabel11: TcxLabel
          Left = 820
          Top = 8
          Caption = '<month>'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -16
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 5
        end
        object lbReportDate: TcxLabel
          Left = 909
          Top = 8
          Caption = 'mm/dd/yy'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -16
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 6
        end
        object lbWorkCurrent: TcxLabel
          Left = 677
          Top = 8
          Caption = '00%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -16
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 7
        end
      end
      object Panel12: TPanel
        Left = 339
        Top = 41
        Width = 394
        Height = 41
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        TabOrder = 5
        object cxLabel12: TcxLabel
          Left = 43
          Top = 12
          AutoSize = False
          Caption = 'Actual'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 67
          AnchorX = 77
        end
        object cxLabel15: TcxLabel
          Left = 193
          Top = 12
          AutoSize = False
          Caption = 'Difference'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 67
          AnchorX = 227
        end
        object cxLabel16: TcxLabel
          Left = 327
          Top = 0
          AutoSize = False
          Caption = '% of Goal'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          Properties.WordWrap = True
          TabOrder = 2
          Height = 31
          Width = 50
          AnchorX = 352
        end
      end
      object Panel13: TPanel
        Left = 339
        Top = 82
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 6
        object lbBidActual: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbBidYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel14: TPanel
        Left = 492
        Top = 82
        Width = 156
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 7
        object lbBidDiff: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbBidDiffYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel15: TPanel
        Left = 647
        Top = 82
        Width = 86
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 8
        object lbBidPercGoal: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
        object lbBidPercGoalYTD: TcxLabel
          Left = 11
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel16: TPanel
        Left = 339
        Top = 132
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 9
        object lbSoldActual: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbSoldYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel17: TPanel
        Left = 339
        Top = 182
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 10
        object lbFinalizedActual: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbFinalizedYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel18: TPanel
        Left = 339
        Top = 232
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 11
        object lbShippedActual: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbShippedYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel19: TPanel
        Left = 492
        Top = 132
        Width = 156
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 12
        object lbSoldDiff: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbSoldDiffYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel3: TPanel
        Left = 185
        Top = 41
        Width = 154
        Height = 41
        Caption = '<year> Goal'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 13
      end
      object Panel20: TPanel
        Left = 492
        Top = 182
        Width = 156
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 14
        object lbFinalizedDiff: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbFinalizedDiffYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel21: TPanel
        Left = 492
        Top = 232
        Width = 156
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 15
        object lbShippedDiff: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbShippedDiffYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel22: TPanel
        Left = 647
        Top = 132
        Width = 86
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 16
        object lbSoldPercGoal: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
        object lbSoldPercGoalYTD: TcxLabel
          Left = 11
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel23: TPanel
        Left = 647
        Top = 182
        Width = 86
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 17
        object lbFinalizedPercGoal: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
        object lbFinalizedPercGoalYTD: TcxLabel
          Left = 11
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel24: TPanel
        Left = 647
        Top = 232
        Width = 86
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 18
        object lbShippedPercGoal: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
        object lbShippedPercGoalYTD: TcxLabel
          Left = 11
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel25: TPanel
        Left = 733
        Top = 41
        Width = 394
        Height = 41
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        TabOrder = 19
        object lbLastYear: TcxLabel
          Left = 43
          Top = 12
          AutoSize = False
          Caption = '2025'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 67
          AnchorX = 77
        end
        object cxLabel18: TcxLabel
          Left = 193
          Top = 12
          AutoSize = False
          Caption = 'Difference'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 67
          AnchorX = 227
        end
        object cxLabel19: TcxLabel
          Left = 345
          Top = 12
          AutoSize = False
          Caption = '%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 2
          Height = 19
          Width = 14
          AnchorX = 352
        end
      end
      object Panel26: TPanel
        Left = 733
        Top = 82
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 20
        object lbBidActualLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbBidYTDLY: TcxLabel
          Left = 21
          Top = 25
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel27: TPanel
        Left = 733
        Top = 132
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 21
        object lbSoldActualLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbSoldYTDLY: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel28: TPanel
        Left = 733
        Top = 182
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 22
        object lbFinalizedActualLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbFinalizedYTDLY: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel29: TPanel
        Left = 733
        Top = 232
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 23
        object lbShippedActualLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbShippedYTDLY: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel4: TPanel
        Left = 0
        Top = 82
        Width = 185
        Height = 50
        Alignment = taLeftJustify
        Caption = '  Bids'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 24
        object cxLabel10: TcxLabel
          Left = 112
          Top = 3
          AutoSize = False
          Caption = '<month>'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 67
          AnchorX = 146
        end
        object cxLabel13: TcxLabel
          Left = 112
          Top = 24
          AutoSize = False
          Caption = 'YTD'
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 67
          AnchorX = 146
        end
      end
      object Panel30: TPanel
        Left = 886
        Top = 182
        Width = 156
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 25
        object lbFinalizedDiffLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbFinalizedDiffYTDLY: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel31: TPanel
        Left = 886
        Top = 232
        Width = 156
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 26
        object lbShippedDiffLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbShippedDiffYTDLY: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel32: TPanel
        Left = 886
        Top = 132
        Width = 156
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 27
        object lbSoldDiffLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbSoldDiffYTDLY: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel33: TPanel
        Left = 886
        Top = 82
        Width = 156
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 28
        object lbBidDiffLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbBidDiffYTDLY: TcxLabel
          Left = 21
          Top = 25
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel34: TPanel
        Left = 1041
        Top = 82
        Width = 86
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 29
        object lbBidPercGoalLY: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
        object lbBidPercGoalYTDLY: TcxLabel
          Left = 11
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel35: TPanel
        Left = 1041
        Top = 132
        Width = 86
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 30
        object lbSoldPercGoalLY: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
        object lbSoldPercGoalYTDLY: TcxLabel
          Left = 11
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel36: TPanel
        Left = 1041
        Top = 182
        Width = 86
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 31
        object lbFinalizedPercGoalLY: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
        object lbFinalizedPercGoalYTDLY: TcxLabel
          Left = 11
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel37: TPanel
        Left = 1041
        Top = 232
        Width = 86
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 32
        object lbShippedPercGoalLY: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
        object lbShippedPercGoalYTDLY: TcxLabel
          Left = 11
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel38: TPanel
        Left = 0
        Top = 290
        Width = 185
        Height = 24
        Alignment = taLeftJustify
        Caption = '  Active Bids'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 33
        object cxLabel20: TcxLabel
          Left = 88
          Top = 3
          AutoSize = False
          Caption = 'Start of <year>'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 20
          Width = 91
          AnchorX = 134
        end
      end
      object Panel39: TPanel
        Left = 0
        Top = 314
        Width = 185
        Height = 24
        Alignment = taLeftJustify
        Caption = '  Active Sales'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 34
        object cxLabel17: TcxLabel
          Left = 88
          Top = 3
          AutoSize = False
          Caption = 'Start of <year>'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 20
          Width = 91
          AnchorX = 134
        end
      end
      object Panel5: TPanel
        Left = 185
        Top = 82
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 35
        object lbBidGoalMonth: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbBidGoalYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel40: TPanel
        Left = 0
        Top = 338
        Width = 185
        Height = 24
        Alignment = taLeftJustify
        Caption = '  Ready Ship'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 36
        object cxLabel21: TcxLabel
          Left = 88
          Top = 3
          AutoSize = False
          Caption = 'Start of <year>'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 20
          Width = 91
          AnchorX = 134
        end
      end
      object Panel41: TPanel
        Left = 185
        Top = 290
        Width = 154
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 37
        object lbActiveBidsGoal: TcxLabel
          Left = 21
          Top = 2
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel42: TPanel
        Left = 185
        Top = 314
        Width = 154
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 38
        object lbActiveSalesGoal: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel43: TPanel
        Left = 185
        Top = 338
        Width = 154
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 39
        object lbReadyShipGoal: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel44: TPanel
        Left = 339
        Top = 290
        Width = 154
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 40
        object lbActiveBidsActual: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel45: TPanel
        Left = 339
        Top = 314
        Width = 154
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 41
        object lbActiveSalesActual: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel46: TPanel
        Left = 339
        Top = 338
        Width = 154
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 42
        object lbReadyShipActual: TcxLabel
          Left = 21
          Top = 2
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel47: TPanel
        Left = 492
        Top = 290
        Width = 156
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 43
        object lbActiveBidsDiff: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel48: TPanel
        Left = 492
        Top = 314
        Width = 156
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 44
        object lbActiveSalesDiff: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel49: TPanel
        Left = 492
        Top = 338
        Width = 156
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 45
        object lbReadyShipDiff: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel6: TPanel
        Left = 0
        Top = 132
        Width = 185
        Height = 50
        Alignment = taLeftJustify
        Caption = '  Sales'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 46
        object cxLabel14: TcxLabel
          Left = 112
          Top = 3
          AutoSize = False
          Caption = '<month>'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 67
          AnchorX = 146
        end
        object cxLabel22: TcxLabel
          Left = 112
          Top = 24
          AutoSize = False
          Caption = 'YTD'
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 67
          AnchorX = 146
        end
      end
      object Panel50: TPanel
        Left = 647
        Top = 290
        Width = 86
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 47
        object lbActiveBidsPercGoal: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel51: TPanel
        Left = 647
        Top = 314
        Width = 86
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 48
        object lbActiveSalesPercGoal: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel52: TPanel
        Left = 647
        Top = 338
        Width = 86
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 49
        object lbReadyShipPercGoal: TcxLabel
          Left = 11
          Top = 4
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel53: TPanel
        Left = 733
        Top = 290
        Width = 154
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 50
        object lbActiveBidsActualLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel54: TPanel
        Left = 733
        Top = 314
        Width = 154
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 51
        object lbActiveSalesActualLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel55: TPanel
        Left = 733
        Top = 338
        Width = 154
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 52
        object lbReadyShipActualLY: TcxLabel
          Left = 21
          Top = 2
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel56: TPanel
        Left = 886
        Top = 338
        Width = 156
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 53
        object lbReadyShipDiffLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel57: TPanel
        Left = 886
        Top = 314
        Width = 156
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 54
        object lbActiveSalesDiffLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel58: TPanel
        Left = 886
        Top = 290
        Width = 156
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 55
        object lbActiveBidsDiffLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel59: TPanel
        Left = 1041
        Top = 290
        Width = 86
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 56
        object lbActiveBidsPercGoalLY: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel7: TPanel
        Left = 185
        Top = 132
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 57
        object lbSoldGoalMonth: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbSoldGoalYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel60: TPanel
        Left = 1041
        Top = 314
        Width = 86
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 58
        object lbActiveSalesPercGoalLY: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel61: TPanel
        Left = 1041
        Top = 338
        Width = 86
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 59
        object lbReadyShipPercGoalLY: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel62: TPanel
        Left = 0
        Top = 370
        Width = 185
        Height = 50
        Alignment = taLeftJustify
        Caption = '  Close Ratio'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 60
        object cxLabel23: TcxLabel
          Left = 112
          Top = 3
          AutoSize = False
          Caption = '<month>'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 67
          AnchorX = 146
        end
        object cxLabel24: TcxLabel
          Left = 112
          Top = 24
          AutoSize = False
          Caption = 'YTD'
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 67
          AnchorX = 146
        end
      end
      object Panel63: TPanel
        Left = 0
        Top = 420
        Width = 185
        Height = 50
        Alignment = taLeftJustify
        Caption = '  Lost Bids'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 61
        object cxLabel25: TcxLabel
          Left = 112
          Top = 3
          AutoSize = False
          Caption = '<month>'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 67
          AnchorX = 146
        end
        object cxLabel26: TcxLabel
          Left = 112
          Top = 24
          AutoSize = False
          Caption = 'YTD'
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 67
          AnchorX = 146
        end
      end
      object Panel64: TPanel
        Left = 185
        Top = 370
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 62
        object lbCloseRatioGoal: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbCloseRatioGoalYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel65: TPanel
        Left = 339
        Top = 420
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 63
        object lbLostBids: TcxLabel
          Left = 21
          Top = 1
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbLostBidsYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel66: TPanel
        Left = 185
        Top = 420
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 64
        object lbLostBidsGoalMonth: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbLostBidsGoalMonthYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel67: TPanel
        Left = 339
        Top = 370
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 65
        object lbCloseRatioPerc: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbCloseRatioPercYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel68: TPanel
        Left = 492
        Top = 370
        Width = 156
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 66
        object lbCloseRatioDiff: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbCloseRatioYTDDiff: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel69: TPanel
        Left = 492
        Top = 420
        Width = 156
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 67
        object lbLostBidsDiff: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbLostBidsYTDDiff: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel8: TPanel
        Left = 0
        Top = 182
        Width = 185
        Height = 50
        Alignment = taLeftJustify
        Caption = '  Finalize'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 68
        object cxLabel27: TcxLabel
          Left = 112
          Top = 3
          AutoSize = False
          Caption = '<month>'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 67
          AnchorX = 146
        end
        object cxLabel28: TcxLabel
          Left = 112
          Top = 24
          AutoSize = False
          Caption = 'YTD'
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 67
          AnchorX = 146
        end
      end
      object Panel70: TPanel
        Left = 647
        Top = 370
        Width = 86
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 69
        object lbCloseRatioPercGoal: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
        object lbCloseRatioPercGoalYTD: TcxLabel
          Left = 11
          Top = 25
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel71: TPanel
        Left = 647
        Top = 420
        Width = 86
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 70
        object lbLostBidsPercGoal: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
        object lbLostBidsPercGoalYTD: TcxLabel
          Left = 11
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel72: TPanel
        Left = 733
        Top = 370
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 71
        object lbCloseRatioPercLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbCloseRatioPercYTDLY: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel73: TPanel
        Left = 886
        Top = 370
        Width = 156
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 72
        object lbCloseRatioDiffLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbCloseRatioYTDDiffLY: TcxLabel
          Left = 21
          Top = 28
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel74: TPanel
        Left = 1041
        Top = 370
        Width = 86
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 73
        object lbCloseRatioPercGoalLY: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
        object lbCloseRatioPercGoalYTDLY: TcxLabel
          Left = 11
          Top = 25
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel75: TPanel
        Left = 733
        Top = 420
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 74
        object lbLostBidsLY: TcxLabel
          Left = 21
          Top = 1
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbLostBidsYTDLY: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel76: TPanel
        Left = 886
        Top = 420
        Width = 156
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 75
        object lbLostBidsDiffLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbLostBidsYTDDiffLY: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel77: TPanel
        Left = 1041
        Top = 420
        Width = 86
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 76
        object lbLostBidsPercGoalLY: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = 'N/A'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
        object lbLostBidsPercGoalYTDLY: TcxLabel
          Left = 11
          Top = 26
          AutoSize = False
          Caption = 'N/A'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel78: TPanel
        Left = 0
        Top = 480
        Width = 185
        Height = 50
        Alignment = taLeftJustify
        Caption = '  Margin'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 77
        object cxLabel29: TcxLabel
          Left = 112
          Top = 3
          AutoSize = False
          Caption = '<month>'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 67
          AnchorX = 146
        end
        object cxLabel30: TcxLabel
          Left = 112
          Top = 24
          AutoSize = False
          Caption = 'YTD'
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 67
          AnchorX = 146
        end
      end
      object Panel79: TPanel
        Left = 0
        Top = 530
        Width = 185
        Height = 50
        Alignment = taLeftJustify
        Caption = '  Rework %'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 78
        object cxLabel31: TcxLabel
          Left = 112
          Top = 3
          AutoSize = False
          Caption = '<month>'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 67
          AnchorX = 146
        end
        object cxLabel32: TcxLabel
          Left = 112
          Top = 24
          AutoSize = False
          Caption = 'YTD'
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 67
          AnchorX = 146
        end
      end
      object Panel9: TPanel
        Left = 185
        Top = 182
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 79
        object lbFinalizedGoalMonth: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbFinalizedGoalYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel80: TPanel
        Left = 0
        Top = 580
        Width = 185
        Height = 50
        Alignment = taLeftJustify
        Caption = '  Rework Cost'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 80
        object cxLabel33: TcxLabel
          Left = 112
          Top = 3
          AutoSize = False
          Caption = '<month>'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 67
          AnchorX = 146
        end
        object cxLabel34: TcxLabel
          Left = 112
          Top = 24
          AutoSize = False
          Caption = 'YTD'
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 67
          AnchorX = 146
        end
      end
      object Panel81: TPanel
        Left = 185
        Top = 480
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 81
        object lbMarginGoalMonth: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbMarginGoalYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel82: TPanel
        Left = 339
        Top = 480
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 82
        object lbMarginActual: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbMarginYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel83: TPanel
        Left = 492
        Top = 480
        Width = 156
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 83
        object lbMarginDiff: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbMarginDiffYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel84: TPanel
        Left = 647
        Top = 480
        Width = 86
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 84
        object lbMarginPercGoal: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
        object lbMarginPercGoalYTD: TcxLabel
          Left = 11
          Top = 25
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel85: TPanel
        Left = 733
        Top = 480
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 85
        object lbMarginActualLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbMarginYTDLY: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel86: TPanel
        Left = 886
        Top = 480
        Width = 156
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 86
        object lbMarginDiffLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbMarginDiffYTDLY: TcxLabel
          Left = 21
          Top = 28
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel87: TPanel
        Left = 1041
        Top = 480
        Width = 86
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 87
        object lbMarginPercGoalLY: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
        object lbMarginPercGoalYTDLY: TcxLabel
          Left = 11
          Top = 25
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel88: TPanel
        Left = 185
        Top = 530
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 88
        object lbReworkPGoalMonth: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbReworkPGoalYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel89: TPanel
        Left = 339
        Top = 530
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 89
        object lbReworkPActual: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbReworkPYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel90: TPanel
        Left = 0
        Top = 232
        Width = 185
        Height = 50
        Alignment = taLeftJustify
        Caption = '  Shipped'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 90
        object cxLabel35: TcxLabel
          Left = 112
          Top = 3
          AutoSize = False
          Caption = '<month>'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 67
          AnchorX = 146
        end
        object cxLabel36: TcxLabel
          Left = 112
          Top = 24
          AutoSize = False
          Caption = 'YTD'
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 67
          AnchorX = 146
        end
      end
      object Panel91: TPanel
        Left = 492
        Top = 530
        Width = 156
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 91
        object lbReworkPDiff: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbReworkPDiffYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel92: TPanel
        Left = 647
        Top = 530
        Width = 86
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 92
        object lbReworkPPercGoal: TcxLabel
          Left = 11
          Top = 0
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
        object lbReworkPPercGoalYTD: TcxLabel
          Left = 11
          Top = 25
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel93: TPanel
        Left = 733
        Top = 530
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 93
        object lbReworkPActualLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbReworkPYTDLY: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel94: TPanel
        Left = 886
        Top = 530
        Width = 156
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 94
        object lbReworkPDiffLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbReworkPDiffYTDLY: TcxLabel
          Left = 21
          Top = 28
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel95: TPanel
        Left = 1041
        Top = 530
        Width = 86
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 95
        object lbReworkPPercGoalLY: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
        object lbReworkPPercGoalYTDLY: TcxLabel
          Left = 11
          Top = 25
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel96: TPanel
        Left = 185
        Top = 580
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 96
        object lbReworkCGoalMonth: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbReworkCGoalYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel97: TPanel
        Left = 339
        Top = 580
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 97
        object lbReworkCActual: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbReworkCYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel98: TPanel
        Left = 492
        Top = 580
        Width = 156
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 98
        object lbReworkCDiff: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbReworkCDiffYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel99: TPanel
        Left = 647
        Top = 580
        Width = 86
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 99
        object lbReworkCPercGoal: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = 'N/A'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
        object lbReworkCPercGoalYTD: TcxLabel
          Left = 11
          Top = 25
          AutoSize = False
          Caption = 'N/A'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
    end
  end
  object qryMonthly: TFDQuery
    Connection = dmSalesKPI.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @REPORTDATE DATETIME = :ReportDate'
      ''
      'DECLARE @STARTYEAR DATETIME'
      'DECLARE @ENDYEAR DATETIME'
      ''
      
        'SET @STARTYEAR = CAST(MONTH(@REPORTDATE) AS CHAR(2)) +'#39'/01/'#39'+CAS' +
        'T(YEAR(@REPORTDATE) AS CHAR(4))'
      'SET @ENDYEAR = EOMONTH(@REPORTDATE)'
      ''
      'DECLARE @WORKDAYS INT'
      'DECLARE @CURRENTDAY INT '
      'DECLARE @YEAR INT  '
      'DECLARE @MONTH INT '
      'SET @YEAR = YEAR(@REPORTDATE)'
      'SET @MONTH = MONTH(@REPORTDATE)'
      ''
      'SELECT '
      #9' @WORKDAYS = COUNT(CalendarDays)'
      
        #9',@CURRENTDAY = SUM(CASE WHEN CAST(CalendarDays AS DATE) <= CAST' +
        '(@REPORTDATE AS DATE) THEN 1 END) --ELSE @WORKDAYS END'
      'FROM Calendar'#9
      
        'WHERE CAST(CalendarDays AS DATE) BETWEEN CAST(@STARTYEAR AS DATE' +
        ') AND CAST(@ENDYEAR AS DATE) AND PCTOfficeSchedule = '#39'Workday'#39
      ''
      'SELECT ISNULL(C.SalesRep, '#39'Total'#39') AS SalesRep'
      #9',C.EndOfMonth'
      #9',ISNULL(SUM(C.BidAmount),0) AS BidAmount'
      
        #9',ISNULL(SUM((C.BidGoal * @CURRENTDAY) / @WORKDAYS),0) AS BidGoa' +
        'l'
      
        #9',ISNULL(CASE WHEN SUM((C.BidGoal * @CURRENTDAY) / @WORKDAYS) = ' +
        '0 THEN NULL ELSE (SUM(C.BidAmount) / SUM((C.BidGoal * @CURRENTDA' +
        'Y) / @WORKDAYS)) * 100 END,0) AS BidPerc'
      ''
      #9',ISNULL(SUM(C.SoldAmount),0) AS SoldAmount'
      
        #9',ISNULL(SUM((C.SoldGoal * @CURRENTDAY) / @WORKDAYS),0) AS SoldG' +
        'oal'
      
        #9',ISNULL(CASE WHEN SUM((C.SoldGoal * @CURRENTDAY) / @WORKDAYS) =' +
        ' 0 THEN NULL ELSE (SUM(C.SoldAmount)/ SUM((C.SoldGoal * @CURRENT' +
        'DAY) / @WORKDAYS)) * 100 END,0) AS SoldPerc'
      ''
      #9',ISNULL(SUM(C.FinalizedAmount),0) AS FinalizedAmount'
      
        #9',ISNULL(SUM((C.FinalizedGoal * @CURRENTDAY) / @WORKDAYS),0) AS ' +
        'FinalizedGoal'
      
        #9',ISNULL(CASE WHEN SUM((C.FinalizedGoal * @CURRENTDAY) / @WORKDA' +
        'YS) = 0 THEN NULL ELSE (SUM(C.FinalizedAmount)/ SUM((C.Finalized' +
        'Goal * @CURRENTDAY) / @WORKDAYS)) * 100 END,0) AS FinalizedPerc'
      ''
      #9',ISNULL(ROUND(AVG(C.FinalizedMargin),2),0) AS FinalizedMargin'
      'FROM'
      #9'(SELECT S.SalesRep,S.EndOfMonth'
      #9#9',SUM(CASE WHEN Area = '#39'Bid'#39' THEN Amount END) AS BidAmount'
      #9#9',SUM(CASE WHEN Area = '#39'Sold'#39' THEN Amount END) AS SoldAmount'
      
        #9#9',SUM(CASE WHEN Area = '#39'Finalized'#39' THEN Amount END) AS Finalize' +
        'dAmount'
      
        #9#9',SUM(CASE WHEN Area = '#39'Finalized'#39' THEN Margin END) AS Finalize' +
        'dMargin'
      ''
      #9#9',(SELECT CASE '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 1 THEN M1Bid '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 2 THEN M2Bid '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 3 THEN M3Bid '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 4 THEN M4Bid '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 5 THEN M5Bid '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 6 THEN M6Bid '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 7 THEN M7Bid '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 8 THEN M8Bid '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 9 THEN M9Bid '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 10 THEN M10Bid '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 11 THEN M11Bid '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 12 THEN M12Bid '
      #9#9' END '
      #9#9'  FROM SalesRepsMonthlyKPI '
      
        #9#9'  WHERE [Year] = YEAR(S.EndOfMonth) AND ProductLineID = 1 AND ' +
        'SalesRep = S.SalesRep) AS BidGoal'
      ''
      #9#9',(SELECT CASE '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 1 THEN M1Sold '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 2 THEN M2Sold '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 3 THEN M3Sold '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 4 THEN M4Sold '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 5 THEN M5Sold '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 6 THEN M6Sold '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 7 THEN M7Sold '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 8 THEN M8Sold '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 9 THEN M9Sold '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 10 THEN M10Sold '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 11 THEN M11Sold '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 12 THEN M12Sold '
      #9#9' END AS MonthBid'
      
        #9#9'  FROM SalesRepsMonthlyKPI WHERE [Year] = YEAR(S.EndOfMonth) A' +
        'ND ProductLineID = 1 AND SalesRep = S.SalesRep) AS SoldGoal'
      #9#9',(SELECT CASE '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 1 THEN M1Finalized '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 2 THEN M2Finalized '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 3 THEN M3Finalized '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 4 THEN M4Finalized '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 5 THEN M5Finalized '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 6 THEN M6Finalized '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 7 THEN M7Finalized '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 8 THEN M8Finalized '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 9 THEN M9Finalized '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 10 THEN M10Finalized '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 11 THEN M11Finalized '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 12 THEN M12Finalized '
      #9#9' END'
      
        #9#9'  FROM SalesRepsMonthlyKPI WHERE [Year] = YEAR(S.EndOfMonth) A' +
        'ND ProductLineID = 1 AND SalesRep = S.SalesRep) AS FinalizedGoal'
      #9'FROM'
      
        #9#9'(SELECT JD.Sales_Initial AS SalesRep, '#39'Bid'#39' AS Area, SUM(CTL.b' +
        'idamount) AS Amount, '
      
        #9#9#9'EOMONTH(CTL.bidsubmitted) AS EndOfMonth, CASE WHEN SUM(JC.Com' +
        'puterCost) = 0 THEN 0 ELSE ROUND(SUM(JC.CabinetCost) / SUM(JC.Co' +
        'mputerCost),2) END AS Margin'
      #9#9'FROM customteamlog CTL'
      #9#9#9'INNER JOIN PCJobData JD ON JD.ID = CTL.jobnum'
      #9#9#9'LEFT OUTER JOIN dbo.JobCosting AS JC ON JD.ID = JC.ExternalID'
      
        #9#9'WHERE CAST(CTL.bidsubmitted AS DATE) BETWEEN CAST(@STARTYEAR A' +
        'S DATE) AND CAST(@ENDYEAR AS DATE)'
      #9#9#9'AND (JD.JobNum <> 888)'
      #9#9#9'AND (JD.Qualifying_Close_Date IS NULL)'
      #9#9#9'AND JD.Sales_Initial <> '#39'PD'#39
      
        #9#9#9'--AND JD.Sales_Initial IN (SELECT SalesRep FROM SalesReps WHE' +
        'RE Active = 1 AND IsSalesPerson = 1 AND LastJob > 0)'
      #9#9'GROUP BY JD.Sales_Initial, EOMONTH(CTL.bidsubmitted) '
      ''
      #9#9'UNION ALL'
      
        #9#9'SELECT JD.Sales_Initial AS SalesRep,'#39'Finalized'#39' AS Area, SUM(J' +
        'D.Finalized_Sales_Amount) AS Finalized,EOMONTH(JD.Finalized_Sale' +
        's) AS EndOfMonth, CASE WHEN SUM(ComputerCost) = 0 THEN 0 ELSE RO' +
        'UND(SUM(CabinetCost) / SUM(ComputerCost),2) END AS Margin  '
      #9#9'FROM dbo.PCJobData AS JD'
      #9#9#9'LEFT OUTER JOIN dbo.JobCosting AS JC ON JD.ID = JC.ExternalID'
      #9#9'WHERE  (JD.JobNum <> 888)'
      
        #9#9#9'AND CAST(JD.Finalized_Sales AS DATE) BETWEEN CAST(@STARTYEAR ' +
        'AS DATE) AND CAST(@ENDYEAR AS DATE) '
      #9#9#9'AND JD.Sales_Initial <> '#39'PD'#39
      
        #9#9#9'--AND JD.Sales_Initial IN (SELECT SalesRep FROM SalesReps WHE' +
        'RE Active = 1 AND IsSalesPerson = 1 AND LastJob > 0)'
      #9#9'GROUP BY JD.Sales_Initial, EOMONTH(JD.Finalized_Sales) '
      #9#9'UNION ALL'
      
        #9#9'SELECT JD.Sales_Initial AS SalesRep,'#39'Shipped'#39' AS Area,SUM(JD.F' +
        'inalized_Sales_Amount) AS Shipped, EOMONTH(JD.Shipped) AS EndOfM' +
        'onth, CASE WHEN SUM(ComputerCost) = 0 THEN 0 ELSE ROUND(SUM(Cabi' +
        'netCost) / SUM(ComputerCost),2) END AS Margin  '
      #9#9'FROM dbo.PCJobData AS JD'
      #9#9#9'LEFT OUTER JOIN dbo.JobCosting AS JC ON JD.ID = JC.ExternalID'
      #9#9'WHERE (JD.JobNum <> 888)'
      
        #9#9#9'AND CAST(JD.Shipped AS DATE) BETWEEN CAST(@STARTYEAR AS DATE)' +
        ' AND CAST(@ENDYEAR AS DATE) '
      #9#9#9'AND JD.Sales_Initial <> '#39'PD'#39
      
        #9#9#9'--AND JD.Sales_Initial IN (SELECT SalesRep FROM SalesReps WHE' +
        'RE Active = 1 AND IsSalesPerson = 1 AND LastJob > 0)'
      #9#9'GROUP BY JD.Sales_Initial, EOMONTH(JD.Shipped)'
      #9#9'UNION ALL'
      ''
      
        #9#9'SELECT SalesRep, '#39'Sold'#39' AS Area, SUM(R.Sales_Amount) AS Sold, ' +
        'EndOfMonth, CASE WHEN SUM(ComputerCost) = 0 THEN 0 ELSE ROUND(SU' +
        'M(CabinetCost) / SUM(ComputerCost),2) END AS Margin '
      #9#9'FROM'
      
        #9#9#9'(SELECT JD.Sales_Initial AS SalesRep, JD.Sales_Amount, EOMONT' +
        'H(JD.Approved_Sales) AS EndOfMonth, JC.CabinetCost, JC.ComputerC' +
        'ost'
      #9#9#9'FROM dbo.PCJobData AS JD'
      #9#9#9#9'INNER JOIN dbo.customteamlog AS CTL ON JD.ID = CTL.jobnum'
      
        #9#9#9#9'LEFT OUTER JOIN dbo.JobCosting AS JC ON JD.ID = JC.ExternalI' +
        'D'
      
        #9#9#9'WHERE CAST(JD.Approved_Sales AS DATE) BETWEEN CAST(@STARTYEAR' +
        ' AS DATE) AND CAST(@ENDYEAR AS DATE) '
      #9#9#9#9'AND CAST(JD.Qualifying_Close_Date AS DATE) IS NULL'
      #9#9#9#9'AND JD.Sales_Initial <> '#39'PD'#39
      
        #9#9#9#9'--AND JD.Sales_Initial IN (SELECT SalesRep FROM SalesReps WH' +
        'ERE Active = 1 AND IsSalesPerson = 1 AND LastJob > 0)'
      ''
      #9#9#9'UNION ALL '
      ''
      
        #9#9#9'SELECT JD.Sales_Initial AS SalesRep, - JD.Sales_Amount, EOMON' +
        'TH(CTL.Lost_Sales_Date) AS EndOfMonth, JC.CabinetCost, JC.Comput' +
        'erCost'
      #9#9#9'FROM dbo.PCJobData AS JD'
      #9#9#9#9'INNER JOIN dbo.customteamlog AS CTL ON JD.ID = CTL.jobnum'
      
        #9#9#9#9'LEFT OUTER JOIN dbo.JobCosting AS JC ON JD.ID = JC.ExternalI' +
        'D'
      
        #9#9#9'WHERE CAST(CTL.Lost_Sales_Date AS DATE) BETWEEN CAST(@STARTYE' +
        'AR AS DATE) AND CAST(@ENDYEAR AS DATE) '
      #9#9#9#9'AND CAST(JD.Qualifying_Close_Date AS DATE) IS NULL'
      #9#9#9#9'AND JD.Sales_Initial <> '#39'PD'#39
      
        #9#9#9'--AND JD.Sales_Initial IN (SELECT SalesRep FROM SalesReps WHE' +
        'RE Active = 1 AND IsSalesPerson = 1 AND LastJob > 0)'
      #9#9#9') R'
      #9#9'GROUP BY R.SalesRep, R.EndOfMonth) S'
      #9'GROUP BY S.SalesRep, S.EndOfMonth) C'
      'GROUP BY C.EndOfMonth, C.SalesRep WITH ROLLUP'
      'HAVING NOT(C.EndOfMonth IS NULL)'
      'ORDER BY'
      #9'CASE WHEN SalesRep IS NULL THEN 1 ELSE 0 END,'
      #9'SUM(FinalizedAmount) DESC;'
      '')
    Left = 144
    Top = 226
    ParamData = <
      item
        Name = 'REPORTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 46131d
      end>
  end
  object dsMonthly: TDataSource
    DataSet = qryMonthly
    Left = 144
    Top = 282
  end
  object qryYTD: TFDQuery
    Connection = dmSalesKPI.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @REPORTDATE DATETIME = :ReportDate'
      ''
      'DECLARE @STARTYEAR DATETIME'
      'DECLARE @ENDYEAR DATETIME'
      ''
      'DECLARE @WORKDAYS INT'
      'DECLARE @CURRENTDAY INT '
      'DECLARE @YEAR INT  '
      'DECLARE @MONTH INT '
      ''
      
        'DECLARE @TABLE TABLE (TheMonth INT, WorkDays INT, CurrentDays IN' +
        'T, SalesRep VARCHAR(10), Bid MONEY, Sold MONEY, Finalized MONEY,' +
        ' Shipped MONEY)'
      'DECLARE @MONTHS INT = 1'
      'DECLARE @STARTDATE DATE = DATEFROMPARTS(@YEAR, @MONTH, 1);'
      'DECLARE @ENDDATE   DATE = EOMONTH(@STARTDATE);'
      ''
      'SET @YEAR = YEAR(@REPORTDATE)'
      'SET @MONTH = MONTH(@REPORTDATE)'
      ''
      '--DECLARE @WORKDAYS INT'
      '--DECLARE @CURRENTDAY INT '
      ''
      'WHILE @MONTHS <= @MONTH'
      'BEGIN'
      #9'SET @STARTDATE = DATEFROMPARTS(@YEAR, @MONTHS, 1);'
      #9'SET @ENDDATE   = EOMONTH(@STARTDATE);'
      ''
      #9'SELECT @WORKDAYS = COUNT(CalendarDays)'
      
        #9#9',@CURRENTDAY = CASE WHEN @MONTHS = @MONTH THEN SUM(CASE WHEN C' +
        'AST(CalendarDays AS DATE) <= CAST(@REPORTDATE AS DATE) THEN 1 EN' +
        'D) ELSE @WORKDAYS END'
      #9'FROM Calendar'#9
      
        #9'WHERE CAST(CalendarDays AS DATE) BETWEEN CAST(@STARTDATE AS DAT' +
        'E) AND CAST(@ENDDATE AS DATE) AND PCTOfficeSchedule = '#39'Workday'#39
      ''
      #9'INSERT INTO @TABLE '
      #9'SELECT @MONTHS AS Month'
      #9#9',@WORKDAYS AS DaysInMonth'
      #9#9',@CURRENTDAY AS CurrentDays'
      #9#9',SalesRep'
      #9#9',(CASE '
      #9#9#9'WHEN @MONTHS = 1 THEN M1Bid '
      #9#9#9'WHEN @MONTHS = 2 THEN M2Bid '
      #9#9#9'WHEN @MONTHS = 3 THEN M3Bid '
      #9#9#9'WHEN @MONTHS = 4 THEN M4Bid '
      #9#9#9'WHEN @MONTHS = 5 THEN M5Bid '
      #9#9#9'WHEN @MONTHS = 6 THEN M6Bid '
      #9#9#9'WHEN @MONTHS = 7 THEN M7Bid '
      #9#9#9'WHEN @MONTHS = 8 THEN M8Bid '
      #9#9#9'WHEN @MONTHS = 9 THEN M9Bid '
      #9#9#9'WHEN @MONTHS = 10 THEN M10Bid '
      #9#9#9'WHEN @MONTHS = 11 THEN M11Bid '
      #9#9#9'WHEN @MONTHS = 12 THEN M12Bid '
      #9#9'END * @CURRENTDAY) / @WORKDAYS AS MonthBid'
      #9#9',(CASE '
      #9#9#9'WHEN @MONTHS = 1 THEN M1Sold '
      #9#9#9'WHEN @MONTHS = 2 THEN M2Sold '
      #9#9#9'WHEN @MONTHS = 3 THEN M3Sold '
      #9#9#9'WHEN @MONTHS = 4 THEN M4Sold '
      #9#9#9'WHEN @MONTHS = 5 THEN M5Sold '
      #9#9#9'WHEN @MONTHS = 6 THEN M6Sold '
      #9#9#9'WHEN @MONTHS = 7 THEN M7Sold '
      #9#9#9'WHEN @MONTHS = 8 THEN M8Sold '
      #9#9#9'WHEN @MONTHS = 9 THEN M9Sold '
      #9#9#9'WHEN @MONTHS = 10 THEN M10Sold '
      #9#9#9'WHEN @MONTHS = 11 THEN M11Sold '
      #9#9#9'WHEN @MONTHS = 12 THEN M12Sold '
      #9#9'END * @CURRENTDAY) / @WORKDAYS AS MonthSold'
      #9#9',(CASE '
      #9#9#9'WHEN @MONTHS = 1 THEN M1Finalized '
      #9#9#9'WHEN @MONTHS = 2 THEN M2Finalized '
      #9#9#9'WHEN @MONTHS = 3 THEN M3Finalized '
      #9#9#9'WHEN @MONTHS = 4 THEN M4Finalized '
      #9#9#9'WHEN @MONTHS = 5 THEN M5Finalized '
      #9#9#9'WHEN @MONTHS = 6 THEN M6Finalized '
      #9#9#9'WHEN @MONTHS = 7 THEN M7Finalized '
      #9#9#9'WHEN @MONTHS = 8 THEN M8Finalized '
      #9#9#9'WHEN @MONTHS = 9 THEN M9Finalized '
      #9#9#9'WHEN @MONTHS = 10 THEN M10Finalized '
      #9#9#9'WHEN @MONTHS = 11 THEN M11Finalized '
      #9#9#9'WHEN @MONTHS = 12 THEN M12Finalized '
      #9#9'END * @CURRENTDAY) / @WORKDAYS AS MonthFinalized'
      #9#9',(CASE '
      #9#9#9'WHEN @MONTHS = 1 THEN M1Shipped '
      #9#9#9'WHEN @MONTHS = 2 THEN M2Shipped '
      #9#9#9'WHEN @MONTHS = 3 THEN M3Shipped '
      #9#9#9'WHEN @MONTHS = 4 THEN M4Shipped '
      #9#9#9'WHEN @MONTHS = 5 THEN M5Shipped '
      #9#9#9'WHEN @MONTHS = 6 THEN M6Shipped '
      #9#9#9'WHEN @MONTHS = 7 THEN M7Shipped '
      #9#9#9'WHEN @MONTHS = 8 THEN M8Shipped '
      #9#9#9'WHEN @MONTHS = 9 THEN M9Shipped '
      #9#9#9'WHEN @MONTHS = 10 THEN M10Shipped '
      #9#9#9'WHEN @MONTHS = 11 THEN M11Shipped '
      #9#9#9'WHEN @MONTHS = 12 THEN M12Shipped '
      #9#9'END * @CURRENTDAY) / @WORKDAYS AS MonthShipped'
      #9'FROM SalesRepsMonthlyKPI'
      #9'WHERE Year = @YEAR AND ProductLineID = 1'
      ''
      #9'SET @MONTHS = @MONTHS + 1'
      'END'
      ''
      
        'SET @STARTYEAR = CAST('#39'01/01/'#39'+CAST(YEAR(@REPORTDATE) AS VARCHAR' +
        '(4)) AS DATE)'
      
        'SET @ENDYEAR = @REPORTDATE -- CASE WHEN CAST(EOMONTH(@REPORTDATE' +
        ') AS DATE) > CAST(GETDATE() AS DATE) THEN GETDATE() ELSE EOMONTH' +
        '(@REPORTDATE) END'
      ''
      'SELECT *'
      'FROM'
      #9'(SELECT ISNULL(C.SalesRep, '#39'Total'#39') AS SalesRep'
      #9#9',@ENDYEAR AS EndofMonth'
      #9#9',ISNULL(SUM(C.BidAmount),0) AS BidAmount'
      #9#9',ISNULL(SUM(T.Bid),0) AS BidGoal'
      
        #9#9',ISNULL(CASE WHEN SUM(T.Bid) = 0 THEN 0 ELSE (SUM(C.BidAmount)' +
        ' / SUM(T.Bid)) * 100 END,0) AS BidPerc'
      ''
      #9#9',ISNULL(SUM(C.SoldAmount),0) AS SoldAmount'
      #9#9',ISNULL(SUM(T.Sold),0) AS SoldGoal'
      
        #9#9',ISNULL(CASE WHEN SUM(T.Sold) = 0 THEN 0 ELSE (SUM(C.SoldAmoun' +
        't) / SUM(T.Sold)) * 100 END,0) AS SoldPerc'
      ''
      #9#9',ISNULL(SUM(C.FinalizedAmount),0) AS FinalizedAmount'
      #9#9',ISNULL(SUM(T.Finalized),0) AS FinalizedGoal'
      
        #9#9',ISNULL(CASE WHEN SUM(T.Finalized) = 0 THEN 0 ELSE (SUM(C.Fina' +
        'lizedAmount) / SUM(T.Finalized)) * 100 END,0) AS FinalizedPerc'
      ''
      #9#9',ISNULL(ROUND(AVG(C.FinalizedMargin),2),0) AS FinalizedMargin'
      
        #9#9',(SELECT SalesRep FROM SalesReps WHERE Active = 1 AND IsSalesP' +
        'erson = 1 AND LastJob > 0 AND SalesRep = C.SalesRep) AS Active'
      #9'FROM'
      #9#9'(SELECT S.SalesRep'
      #9#9#9',SUM(CASE WHEN Area = '#39'Bid'#39' THEN Amount END) AS BidAmount'
      #9#9#9',SUM(CASE WHEN Area = '#39'Sold'#39' THEN Amount END) AS SoldAmount'
      
        #9#9#9',SUM(CASE WHEN Area = '#39'Finalized'#39' THEN Amount END) AS Finaliz' +
        'edAmount'
      
        #9#9#9',SUM(CASE WHEN Area = '#39'Finalized'#39' THEN Margin END) AS Finaliz' +
        'edMargin'
      #9#9'FROM'
      
        #9#9#9'(SELECT JD.Sales_Initial AS SalesRep, '#39'Bid'#39' AS Area, SUM(CTL.' +
        'bidamount) AS Amount, '
      
        #9#9#9#9'CASE WHEN SUM(JC.ComputerCost) = 0 THEN 0 ELSE ROUND(SUM(JC.' +
        'CabinetCost) / SUM(JC.ComputerCost),2) END AS Margin'
      #9#9#9'FROM customteamlog CTL'
      #9#9#9#9'INNER JOIN PCJobData JD ON JD.ID = CTL.jobnum'
      
        #9#9#9#9'LEFT OUTER JOIN dbo.JobCosting AS JC ON JD.ID = JC.ExternalI' +
        'D'
      
        #9#9#9'WHERE CAST(CTL.bidsubmitted AS DATE) BETWEEN CAST(@STARTYEAR ' +
        'AS DATE) AND CAST(@ENDYEAR AS DATE)'
      #9#9#9#9'AND (JD.JobNum <> 888)'
      #9#9#9#9'AND (JD.Qualifying_Close_Date IS NULL)'
      #9#9#9#9'AND (JD.Sales_Initial <> '#39'PD'#39')'
      
        #9#9#9#9'--AND JD.Sales_Initial IN (SELECT SalesRep FROM SalesReps WH' +
        'ERE Active = 1 AND IsSalesPerson = 1 AND LastJob > 0)'
      #9#9#9'GROUP BY JD.Sales_Initial'
      ''
      #9#9#9'UNION ALL'
      #9#9
      
        #9#9#9'SELECT JD.Sales_Initial AS SalesRep,'#39'Finalized'#39' AS Area, SUM(' +
        'JD.Finalized_Sales_Amount) AS Finalized, CASE WHEN SUM(ComputerC' +
        'ost) = 0 THEN 0 ELSE ROUND(SUM(CabinetCost) / SUM(ComputerCost),' +
        '2) END AS Margin  '
      #9#9#9'FROM dbo.PCJobData AS JD'
      
        #9#9#9#9'LEFT OUTER JOIN dbo.JobCosting AS JC ON JD.ID = JC.ExternalI' +
        'D'
      #9#9#9'WHERE  (JD.JobNum <> 888)'
      
        #9#9#9#9'AND CAST(JD.Finalized_Sales AS DATE) BETWEEN CAST(@STARTYEAR' +
        ' AS DATE) AND CAST(@ENDYEAR AS DATE) '
      #9#9#9#9'AND (JD.Sales_Initial <> '#39'PD'#39')'
      
        #9#9#9#9'--AND JD.Sales_Initial IN (SELECT SalesRep FROM SalesReps WH' +
        'ERE Active = 1 AND IsSalesPerson = 1 AND LastJob > 0)'
      #9#9#9'GROUP BY JD.Sales_Initial '
      #9#9
      #9#9#9'UNION ALL'
      #9#9
      
        #9#9#9'SELECT JD.Sales_Initial AS SalesRep,'#39'Shipped'#39' AS Area,SUM(JD.' +
        'Finalized_Sales_Amount) AS Shipped, CASE WHEN SUM(ComputerCost) ' +
        '= 0 THEN 0 ELSE ROUND(SUM(CabinetCost) / SUM(ComputerCost),2) EN' +
        'D AS Margin  '
      #9#9#9'FROM dbo.PCJobData AS JD'
      
        #9#9#9#9'LEFT OUTER JOIN dbo.JobCosting AS JC ON JD.ID = JC.ExternalI' +
        'D'
      #9#9#9'WHERE (JD.JobNum <> 888)'
      
        #9#9#9#9'AND CAST(JD.Shipped AS DATE) BETWEEN CAST(@STARTYEAR AS DATE' +
        ') AND CAST(@ENDYEAR AS DATE) '
      #9#9#9#9'AND (JD.Sales_Initial <> '#39'PD'#39')'
      
        #9#9#9#9'--AND JD.Sales_Initial IN (SELECT SalesRep FROM SalesReps WH' +
        'ERE Active = 1 AND IsSalesPerson = 1 AND LastJob > 0)'
      #9#9#9'GROUP BY JD.Sales_Initial'
      #9#9#9'UNION ALL'
      ''
      
        #9#9#9'SELECT SalesRep, '#39'Sold'#39' AS Area, SUM(R.Sales_Amount) AS Sold,' +
        ' CASE WHEN SUM(ComputerCost) = 0 THEN 0 ELSE ROUND(SUM(CabinetCo' +
        'st) / SUM(ComputerCost),2) END AS Margin '
      #9#9#9'FROM'
      
        #9#9#9#9'(SELECT JD.Sales_Initial AS SalesRep, JD.Sales_Amount, JC.Ca' +
        'binetCost, JC.ComputerCost'
      #9#9#9#9'FROM dbo.PCJobData AS JD'
      #9#9#9#9#9'INNER JOIN dbo.customteamlog AS CTL ON JD.ID = CTL.jobnum'
      
        #9#9#9#9#9'LEFT OUTER JOIN dbo.JobCosting AS JC ON JD.ID = JC.External' +
        'ID'
      
        #9#9#9#9'WHERE CAST(JD.Approved_Sales AS DATE) BETWEEN CAST(@STARTYEA' +
        'R AS DATE) AND CAST(@ENDYEAR AS DATE) '
      #9#9#9#9#9'AND CAST(JD.Qualifying_Close_Date AS DATE) IS NULL'
      #9#9#9#9#9'AND (JD.Sales_Initial <> '#39'PD'#39')'
      
        #9#9#9#9#9'--AND JD.Sales_Initial IN (SELECT SalesRep FROM SalesReps W' +
        'HERE Active = 1 AND IsSalesPerson = 1 AND LastJob > 0)'
      ''
      #9#9#9#9'UNION ALL '
      ''
      
        #9#9#9#9'SELECT JD.Sales_Initial AS SalesRep, - JD.Sales_Amount, JC.C' +
        'abinetCost, JC.ComputerCost'
      #9#9#9#9'FROM dbo.PCJobData AS JD'
      #9#9#9#9#9'INNER JOIN dbo.customteamlog AS CTL ON JD.ID = CTL.jobnum'
      
        #9#9#9#9#9'LEFT OUTER JOIN dbo.JobCosting AS JC ON JD.ID = JC.External' +
        'ID'
      
        #9#9#9#9'WHERE CAST(CTL.Lost_Sales_Date AS DATE) BETWEEN CAST(@STARTY' +
        'EAR AS DATE) AND CAST(@ENDYEAR AS DATE) '
      #9#9#9#9#9'AND CAST(JD.Qualifying_Close_Date AS DATE) IS NULL'
      #9#9#9#9#9'AND (JD.Sales_Initial <> '#39'PD'#39')'
      
        #9#9#9#9#9'--AND JD.Sales_Initial IN (SELECT SalesRep FROM SalesReps W' +
        'HERE Active = 1 AND IsSalesPerson = 1 AND LastJob > 0)'
      #9#9#9#9') R'
      #9#9#9'GROUP BY R.SalesRep) S'
      #9#9'GROUP BY S.SalesRep) C'
      ''
      
        #9'LEFT OUTER JOIN (SELECT SalesRep, SUM(Bid) AS Bid, SUM(Sold) AS' +
        ' Sold, SUM(Finalized) AS Finalized FROM @TABLE GROUP BY SalesRep' +
        ') T ON T.SalesRep = C.SalesRep'
      #9'GROUP BY C.SalesRep WITH ROLLUP'
      #9'--HAVING NOT(C.EndOfMonth IS NULL)'
      #9') R'
      'WHERE R.Active IS NOT NULL OR R.SalesRep = '#39'Total'#39#9
      'ORDER BY'
      
        'CASE WHEN (R.SalesRep IS NULL OR R.SalesRep = '#39'Total'#39') THEN 1 EL' +
        'SE 0 END,'
      #9#9'R.FinalizedAmount DESC')
    Left = 336
    Top = 226
    ParamData = <
      item
        Name = 'REPORTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 46243d
      end>
  end
  object dsYTD: TDataSource
    DataSet = qryYTD
    Left = 336
    Top = 282
  end
  object qryPercOfMonth: TFDQuery
    Connection = dmSalesKPI.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @REPORTDATE DATETIME = :ReportDate'
      ''
      'DECLARE @YEAR INT  '
      'DECLARE @MONTH INT '
      ''
      'SET @YEAR = YEAR(@REPORTDATE)'
      'SET @MONTH = MONTH(@REPORTDATE)'
      ''
      ''
      'DECLARE @STARTDATE DATETIME'
      
        'SET @STARTDATE = CAST(@MONTH AS VARCHAR(2))+'#39'/01/'#39'+ CAST(@YEAR A' +
        'S VARCHAR(4))'
      ''
      'DECLARE @ENDDATE DATETIME'
      'SET @ENDDATE = @REPORTDATE'
      ''
      'DECLARE @WORKDAYS FLOAT'
      'DECLARE @CURRENTDAY FLOAT '
      'DECLARE @EOM DATETIME'
      ''
      'SET @EOM = EOMONTH(@REPORTDATE)'
      ''
      'SELECT @CURRENTDAY = COUNT(CalendarDays)'
      'FROM Calendar'#9
      
        'WHERE CalendarDays BETWEEN @STARTDATE AND @ENDDATE AND PCTOffice' +
        'Schedule = '#39'Workday'#39
      ''
      'SELECT @WORKDAYS = COUNT(CalendarDays)'
      'FROM Calendar'#9
      
        'WHERE CalendarDays BETWEEN @STARTDATE AND @EOM AND PCTOfficeSche' +
        'dule = '#39'Workday'#39
      ''
      
        'SELECT CAST( ROUND((@CURRENTDAY / @WORKDAYS ) * 100,0) AS VARCHA' +
        'R(10) ) AS PercOfMonth')
    Left = 72
    Top = 162
    ParamData = <
      item
        Name = 'REPORTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryGoals: TFDQuery
    Connection = dmSalesKPI.conMPCS
    SQL.Strings = (
      'DECLARE @REPORTDATE DATETIME = :ReportDate'
      'DECLARE @YEAR INT  '
      'DECLARE @MONTH INT '
      ''
      'SET @YEAR = YEAR(@REPORTDATE)'
      'SET @MONTH = MONTH(@REPORTDATE)'
      ''
      '-- Calculate start and end dates'
      'DECLARE @STARTDATE DATE = DATEFROMPARTS(@YEAR, @MONTH, 1);'
      'DECLARE @ENDDATE   DATE = EOMONTH(@STARTDATE);'
      'DECLARE @WORKDAYS INT'
      'DECLARE @CURRENTDAY INT '
      
        'DECLARE @TABLE TABLE (TheMonth INT, WorkDays INT, CurrentDays IN' +
        'T, Bid MONEY, Sold MONEY, Finalized MONEY, Shipped MONEY)'
      'DECLARE @MONTHS INT = 1'
      ''
      'WHILE @MONTHS <= @MONTH'
      'BEGIN'
      #9'SET @STARTDATE = DATEFROMPARTS(@YEAR, @MONTHS, 1);'
      #9'SET @ENDDATE   = EOMONTH(@STARTDATE);'
      ''
      #9'SELECT @WORKDAYS = COUNT(CalendarDays)'
      
        #9#9',@CURRENTDAY = CASE WHEN @MONTHS = @MONTH THEN SUM(CASE WHEN C' +
        'alendarDays <= @REPORTDATE THEN 1 END) ELSE @WORKDAYS END'
      #9'FROM Calendar'#9
      
        #9'WHERE CalendarDays BETWEEN @STARTDATE AND @ENDDATE AND PCTOffic' +
        'eSchedule = '#39'Workday'#39
      ''
      #9'INSERT INTO @TABLE '
      #9'SELECT @MONTHS AS Month'
      #9#9',@WORKDAYS AS DaysInMonth'
      #9#9',@CURRENTDAY AS CurrentDays'
      #9#9',(CASE '
      #9#9#9'WHEN @MONTHS = 1 THEN M1Bid '
      #9#9#9'WHEN @MONTHS = 2 THEN M2Bid '
      #9#9#9'WHEN @MONTHS = 3 THEN M3Bid '
      #9#9#9'WHEN @MONTHS = 4 THEN M4Bid '
      #9#9#9'WHEN @MONTHS = 5 THEN M5Bid '
      #9#9#9'WHEN @MONTHS = 6 THEN M6Bid '
      #9#9#9'WHEN @MONTHS = 7 THEN M7Bid '
      #9#9#9'WHEN @MONTHS = 8 THEN M8Bid '
      #9#9#9'WHEN @MONTHS = 9 THEN M9Bid '
      #9#9#9'WHEN @MONTHS = 10 THEN M10Bid '
      #9#9#9'WHEN @MONTHS = 11 THEN M11Bid '
      #9#9#9'WHEN @MONTHS = 12 THEN M12Bid '
      #9#9'END * @CURRENTDAY) / @WORKDAYS AS MonthBid'
      #9#9',(CASE '
      #9#9#9'WHEN @MONTHS = 1 THEN M1Sold '
      #9#9#9'WHEN @MONTHS = 2 THEN M2Sold '
      #9#9#9'WHEN @MONTHS = 3 THEN M3Sold '
      #9#9#9'WHEN @MONTHS = 4 THEN M4Sold '
      #9#9#9'WHEN @MONTHS = 5 THEN M5Sold '
      #9#9#9'WHEN @MONTHS = 6 THEN M6Sold '
      #9#9#9'WHEN @MONTHS = 7 THEN M7Sold '
      #9#9#9'WHEN @MONTHS = 8 THEN M8Sold '
      #9#9#9'WHEN @MONTHS = 9 THEN M9Sold '
      #9#9#9'WHEN @MONTHS = 10 THEN M10Sold '
      #9#9#9'WHEN @MONTHS = 11 THEN M11Sold '
      #9#9#9'WHEN @MONTHS = 12 THEN M12Sold '
      #9#9'END * @CURRENTDAY) / @WORKDAYS AS MonthSold'
      #9#9',(CASE '
      #9#9#9'WHEN @MONTHS = 1 THEN M1Finalized '
      #9#9#9'WHEN @MONTHS = 2 THEN M2Finalized '
      #9#9#9'WHEN @MONTHS = 3 THEN M3Finalized '
      #9#9#9'WHEN @MONTHS = 4 THEN M4Finalized '
      #9#9#9'WHEN @MONTHS = 5 THEN M5Finalized '
      #9#9#9'WHEN @MONTHS = 6 THEN M6Finalized '
      #9#9#9'WHEN @MONTHS = 7 THEN M7Finalized '
      #9#9#9'WHEN @MONTHS = 8 THEN M8Finalized '
      #9#9#9'WHEN @MONTHS = 9 THEN M9Finalized '
      #9#9#9'WHEN @MONTHS = 10 THEN M10Finalized '
      #9#9#9'WHEN @MONTHS = 11 THEN M11Finalized '
      #9#9#9'WHEN @MONTHS = 12 THEN M12Finalized '
      #9#9'END * @CURRENTDAY) / @WORKDAYS AS MonthFinalized'
      #9#9',(CASE '
      #9#9#9'WHEN @MONTHS = 1 THEN M1Shipped '
      #9#9#9'WHEN @MONTHS = 2 THEN M2Shipped '
      #9#9#9'WHEN @MONTHS = 3 THEN M3Shipped '
      #9#9#9'WHEN @MONTHS = 4 THEN M4Shipped '
      #9#9#9'WHEN @MONTHS = 5 THEN M5Shipped '
      #9#9#9'WHEN @MONTHS = 6 THEN M6Shipped '
      #9#9#9'WHEN @MONTHS = 7 THEN M7Shipped '
      #9#9#9'WHEN @MONTHS = 8 THEN M8Shipped '
      #9#9#9'WHEN @MONTHS = 9 THEN M9Shipped '
      #9#9#9'WHEN @MONTHS = 10 THEN M10Shipped '
      #9#9#9'WHEN @MONTHS = 11 THEN M11Shipped '
      #9#9#9'WHEN @MONTHS = 12 THEN M12Shipped '
      #9#9'END * @CURRENTDAY) / @WORKDAYS AS MonthShipped'
      #9'FROM ProductLinesMonthlyKPI'
      #9'WHERE Year = @YEAR AND ProductLineID = 1'
      ''
      #9'SET @MONTHS = @MONTHS + 1'
      'END'
      ''
      '--SELECT * FROM @TABLE'
      ''
      'SELECT '#39'YTD'#39' AS Period'
      #9',0 AS WorkDays'
      #9',0 AS CurrentDays'
      #9',SUM(Bid) AS Bid '
      #9',SUM(Sold) AS Sold'
      #9',SUM(Finalized) AS Finalized'
      #9',SUM(Shipped) AS Shipped'
      'FROM @TABLE'
      'UNION '
      'SELECT '#39'Month'#39
      #9',ISNULL(WorkDays,0) AS WorkDays'
      #9',ISNULL(CurrentDays,0) AS CurrentDays'
      #9',Bid'
      #9',Sold'
      #9',Finalized'
      #9',Shipped'
      'FROM @TABLE'
      'WHERE TheMonth = @MONTH'
      '')
    Left = 680
    Top = 176
    ParamData = <
      item
        Name = 'REPORTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 46131d
      end>
  end
  object qryGoalsLastYear: TFDQuery
    Connection = dmSalesKPI.conMPCS
    SQL.Strings = (
      'DECLARE @REPORTDATE DATETIME = :ReportDate'
      ''
      'DECLARE @YEAR INT  '
      'DECLARE @MONTH INT '
      ''
      'SET @YEAR = YEAR(@REPORTDATE)'
      'SET @MONTH = MONTH(@REPORTDATE)'
      ''
      '-- Calculate start and end dates'
      'DECLARE @STARTDATE DATE = DATEFROMPARTS(@YEAR, @MONTH, 1);'
      'DECLARE @ENDDATE   DATE = EOMONTH(@STARTDATE);'
      'DECLARE @WORKDAYS INT'
      'DECLARE @CURRENTDAY INT '
      
        'DECLARE @TABLE TABLE (TheMonth INT, WorkDays INT, CurrentDays IN' +
        'T, Bid MONEY, Sold MONEY, Finalized MONEY, Shipped MONEY)'
      'DECLARE @MONTHS INT = 1'
      ''
      'WHILE @MONTHS <= @MONTH'
      'BEGIN'
      #9'SET @STARTDATE = DATEFROMPARTS(@YEAR, @MONTHS, 1);'
      #9'SET @ENDDATE   = EOMONTH(@STARTDATE);'
      ''
      #9'SELECT @WORKDAYS = COUNT(CalendarDays)'
      
        #9#9',@CURRENTDAY = CASE WHEN @MONTHS = @MONTH THEN SUM(CASE WHEN C' +
        'alendarDays <= @REPORTDATE THEN 1 END) ELSE @WORKDAYS END'
      #9'FROM Calendar'#9
      
        #9'WHERE CalendarDays BETWEEN @STARTDATE AND @ENDDATE AND PCTOffic' +
        'eSchedule = '#39'Workday'#39
      ''
      #9'INSERT INTO @TABLE '
      #9'SELECT @MONTHS AS Month'
      #9#9',@WORKDAYS AS DaysInMonth'
      #9#9',@CURRENTDAY AS CurrentDays'
      #9#9',(CASE '
      #9#9#9'WHEN @MONTHS = 1 THEN M1Bid '
      #9#9#9'WHEN @MONTHS = 2 THEN M2Bid '
      #9#9#9'WHEN @MONTHS = 3 THEN M3Bid '
      #9#9#9'WHEN @MONTHS = 4 THEN M4Bid '
      #9#9#9'WHEN @MONTHS = 5 THEN M5Bid '
      #9#9#9'WHEN @MONTHS = 6 THEN M6Bid '
      #9#9#9'WHEN @MONTHS = 7 THEN M7Bid '
      #9#9#9'WHEN @MONTHS = 8 THEN M8Bid '
      #9#9#9'WHEN @MONTHS = 9 THEN M9Bid '
      #9#9#9'WHEN @MONTHS = 10 THEN M10Bid '
      #9#9#9'WHEN @MONTHS = 11 THEN M11Bid '
      #9#9#9'WHEN @MONTHS = 12 THEN M12Bid '
      #9#9'END * @CURRENTDAY) / @WORKDAYS AS MonthBid'
      #9#9',CASE '
      #9#9#9'WHEN @MONTHS = 1 THEN M1Sold '
      #9#9#9'WHEN @MONTHS = 2 THEN M2Sold '
      #9#9#9'WHEN @MONTHS = 3 THEN M3Sold '
      #9#9#9'WHEN @MONTHS = 4 THEN M4Sold '
      #9#9#9'WHEN @MONTHS = 5 THEN M5Sold '
      #9#9#9'WHEN @MONTHS = 6 THEN M6Sold '
      #9#9#9'WHEN @MONTHS = 7 THEN M7Sold '
      #9#9#9'WHEN @MONTHS = 8 THEN M8Sold '
      #9#9#9'WHEN @MONTHS = 9 THEN M9Sold '
      #9#9#9'WHEN @MONTHS = 10 THEN M10Sold '
      #9#9#9'WHEN @MONTHS = 11 THEN M11Sold '
      #9#9#9'WHEN @MONTHS = 12 THEN M12Sold '
      #9#9'END AS MonthSold'
      #9#9',CASE '
      #9#9#9'WHEN @MONTHS = 1 THEN M1Finalized '
      #9#9#9'WHEN @MONTHS = 2 THEN M2Finalized '
      #9#9#9'WHEN @MONTHS = 3 THEN M3Finalized '
      #9#9#9'WHEN @MONTHS = 4 THEN M4Finalized '
      #9#9#9'WHEN @MONTHS = 5 THEN M5Finalized '
      #9#9#9'WHEN @MONTHS = 6 THEN M6Finalized '
      #9#9#9'WHEN @MONTHS = 7 THEN M7Finalized '
      #9#9#9'WHEN @MONTHS = 8 THEN M8Finalized '
      #9#9#9'WHEN @MONTHS = 9 THEN M9Finalized '
      #9#9#9'WHEN @MONTHS = 10 THEN M10Finalized '
      #9#9#9'WHEN @MONTHS = 11 THEN M11Finalized '
      #9#9#9'WHEN @MONTHS = 12 THEN M12Finalized '
      #9#9'END AS MonthFinalized'
      #9#9',CASE '
      #9#9#9'WHEN @MONTHS = 1 THEN M1Shipped '
      #9#9#9'WHEN @MONTHS = 2 THEN M2Shipped '
      #9#9#9'WHEN @MONTHS = 3 THEN M3Shipped '
      #9#9#9'WHEN @MONTHS = 4 THEN M4Shipped '
      #9#9#9'WHEN @MONTHS = 5 THEN M5Shipped '
      #9#9#9'WHEN @MONTHS = 6 THEN M6Shipped '
      #9#9#9'WHEN @MONTHS = 7 THEN M7Shipped '
      #9#9#9'WHEN @MONTHS = 8 THEN M8Shipped '
      #9#9#9'WHEN @MONTHS = 9 THEN M9Shipped '
      #9#9#9'WHEN @MONTHS = 10 THEN M10Shipped '
      #9#9#9'WHEN @MONTHS = 11 THEN M11Shipped '
      #9#9#9'WHEN @MONTHS = 12 THEN M12Shipped '
      #9#9'END AS MonthShipped'
      #9'FROM ProductLinesMonthlyKPI'
      #9'WHERE Year = @YEAR AND ProductLineID = 1'
      ''
      #9'SET @MONTHS = @MONTHS + 1'
      'END'
      ''
      '--SELECT * FROM @TABLE'
      ''
      'SELECT '#39'YTD'#39' AS Period'
      #9',NULL AS WorkDays'
      #9',NULL AS CurrentDays'
      #9',SUM(Bid) AS Bid '
      #9',SUM(Sold) AS Sold'
      #9',SUM(Finalized) AS Finalized'
      #9',SUM(Shipped) AS Shipped'
      'FROM @TABLE'
      'UNION '
      'SELECT '#39'Month'#39
      #9',WorkDays'
      #9',CurrentDays'
      #9',Bid'
      #9',Sold'
      #9',Finalized'
      #9',Shipped'
      'FROM @TABLE'
      'WHERE TheMonth = @MONTH'
      '')
    Left = 784
    Top = 176
    ParamData = <
      item
        Name = 'REPORTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 46131d
      end>
  end
  object qryActual: TFDQuery
    Connection = dmSalesKPI.conMPCS
    SQL.Strings = (
      'DECLARE @REPORTDATE DATETIME = :ReportDate'
      'DECLARE @STARTDATE DATETIME'
      'DECLARE @STARTYEAR DATETIME'
      'DECLARE @ENDDATE DATETIME'
      ''
      
        'SET @STARTDATE = CAST(MONTH(@REPORTDATE) AS VARCHAR(2))+'#39'/01/'#39'+C' +
        'AST(YEAR(@REPORTDATE) AS CHAR(4))'
      'SET @ENDDATE = @REPORTDATE'
      'SET @STARTYEAR = '#39'01/01/'#39'+CAST(YEAR(@REPORTDATE) AS CHAR(4))'
      ''
      'SELECT '#39'Bid'#39' AS Area , SUM(CTL.bidamount) AS YTD'
      
        #9',SUM(CASE WHEN CAST(CTL.bidsubmitted AS DATE) BETWEEN CAST(@STA' +
        'RTDATE AS DATE) AND CAST(@ENDDATE AS DATE) THEN CTL.bidamount EN' +
        'D) AS Amount'
      'FROM customteamlog CTL'
      #9'INNER JOIN PCJobData JD ON JD.ID = CTL.jobnum'
      
        'WHERE CAST(CTL.bidsubmitted AS DATE) BETWEEN CAST(@STARTYEAR AS ' +
        'DATE) AND CAST(@ENDDATE AS DATE)'
      #9'AND (COALESCE(JD.Sales_Initial, N'#39#39') NOT LIKE '#39'IT'#39')'
      #9'AND (JD.JobNum <> 888)'
      #9'AND (JD.Qualifying_Close_Date IS NULL)'
      #9'AND JD.Sales_Initial <> '#39'PD'#39
      ''
      'UNION ALL '
      'SELECT '#39'Sold'#39' ,SUM(R.Sales_Amount) AS SoldAmountYTD'
      
        #9',SUM(CASE WHEN CAST(R.ReportDate AS DATE) BETWEEN CAST(@STARTDA' +
        'TE AS DATE) AND CAST(@ENDDATE AS DATE) THEN R.Sales_Amount END) ' +
        'AS SoldAmount'
      'FROM'
      #9'(SELECT '
      #9#9' JD.Sales_Amount'
      #9#9' ,JD.Approved_Sales AS ReportDate'
      #9'FROM dbo.PCJobData AS JD'
      #9#9'INNER JOIN dbo.customteamlog AS CTL ON JD.ID = CTL.jobnum'
      
        #9'WHERE CAST(JD.Approved_Sales AS DATE) BETWEEN CAST(@STARTYEAR A' +
        'S DATE) AND CAST(@ENDDATE AS DATE) '
      #9#9'AND CAST(JD.Qualifying_Close_Date AS DATE) IS NULL'
      #9#9'AND JD.Sales_Initial <> '#39'PD'#39
      ''
      #9'UNION ALL '
      ''
      #9'SELECT '
      #9#9'- JD.Sales_Amount'
      #9#9',CTL.Lost_Sales_Date'
      #9'FROM dbo.PCJobData AS JD'
      #9#9'INNER JOIN dbo.customteamlog AS CTL ON JD.ID = CTL.jobnum'
      
        #9'WHERE CAST(CTL.Lost_Sales_Date AS DATE) BETWEEN CAST(@STARTYEAR' +
        ' AS DATE) AND CAST(@ENDDATE AS DATE) '
      #9#9'AND CAST(JD.Qualifying_Close_Date AS DATE) IS NULL'
      #9#9'AND JD.Sales_Initial <> '#39'PD'#39
      #9') R'
      ''
      'UNION ALL '
      ''
      
        'SELECT '#39'Finalized'#39' AS Area , SUM(JD.Finalized_Sales_Amount) AS Y' +
        'TD'
      
        #9',SUM(CASE WHEN CAST(JD.Finalized_Sales AS DATE) BETWEEN CAST(@S' +
        'TARTDATE AS DATE) AND CAST(@ENDDATE AS DATE) THEN JD.Finalized_S' +
        'ales_Amount END) AS Amount'
      'FROM dbo.PCJobData AS JD'
      'WHERE (JD.JobNum <> 888)'
      
        #9'AND CAST(JD.Finalized_Sales AS DATE) BETWEEN CAST(@STARTYEAR AS' +
        ' DATE) AND CAST(@ENDDATE AS DATE) '
      #9'AND JD.Sales_Initial <> '#39'PD'#39
      ''
      ''
      'UNION ALL'
      ''
      'SELECT '#39'Shipped'#39' AS Area , SUM(JD.Finalized_Sales_Amount) AS YTD'
      
        #9',SUM(CASE WHEN CAST(JD.Shipped AS DATE)  BETWEEN CAST(@STARTDAT' +
        'E AS DATE) AND CAST(@ENDDATE AS DATE)  THEN JD.Finalized_Sales_A' +
        'mount END) AS Amount'
      'FROM dbo.PCJobData AS JD'
      'WHERE (JD.JobNum <> 888)'
      
        #9'AND CAST(JD.Shipped AS DATE)  BETWEEN CAST(@STARTYEAR AS DATE) ' +
        ' AND CAST(@ENDDATE AS DATE)  '
      #9'AND JD.Sales_Initial <> '#39'PD'#39
      '')
    Left = 680
    Top = 234
    ParamData = <
      item
        Name = 'REPORTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryActualLastYear: TFDQuery
    Connection = dmSalesKPI.conMPCS
    SQL.Strings = (
      'DECLARE @REPORTDATE DATETIME = :ReportDate'
      ''
      'DECLARE @STARTDATE DATETIME'
      'DECLARE @STARTYEAR DATETIME'
      'DECLARE @ENDDATE DATETIME'
      ''
      
        'SET @STARTDATE = CAST(MONTH(@REPORTDATE) AS VARCHAR(2))+'#39'/01/'#39'+C' +
        'AST(YEAR(@REPORTDATE) AS CHAR(4))'
      'SET @ENDDATE = @REPORTDATE'
      'SET @STARTYEAR = '#39'01/01/'#39'+CAST(YEAR(@REPORTDATE) AS CHAR(4))'
      ''
      'SELECT '#39'Bid'#39' AS Area , SUM(CTL.bidamount) AS YTD'
      
        #9',SUM(CASE WHEN CTL.bidsubmitted BETWEEN @STARTDATE AND @ENDDATE' +
        ' THEN CTL.bidamount END) AS Amount'
      'FROM customteamlog CTL'
      #9'INNER JOIN PCJobData JD ON JD.ID = CTL.jobnum'
      'WHERE CTL.bidsubmitted BETWEEN @STARTYEAR AND @ENDDATE'
      #9'AND (COALESCE(JD.Sales_Initial, N'#39#39') NOT LIKE '#39'IT'#39')'
      #9'AND (JD.JobNum <> 888)'
      #9'AND (JD.Qualifying_Close_Date IS NULL)'
      #9'AND (JD.Sales_Initial <> '#39'PD'#39')'
      ''
      'UNION ALL '
      'SELECT '#39'Sold'#39' ,SUM(R.Sales_Amount) AS SoldAmountYTD'
      
        #9',SUM(CASE WHEN R.ReportDate BETWEEN @STARTDATE AND @ENDDATE THE' +
        'N R.Sales_Amount END) AS SoldAmount'
      'FROM'
      #9'(SELECT '
      #9#9' JD.Sales_Amount'
      #9#9' ,JD.Approved_Sales AS ReportDate'
      #9'FROM dbo.PCJobData AS JD'
      #9#9'INNER JOIN dbo.customteamlog AS CTL ON JD.ID = CTL.jobnum'
      
        #9'WHERE CONVERT(VARCHAR(10),JD.Approved_Sales,120) BETWEEN CONVER' +
        'T(VARCHAR(10),@STARTYEAR,120) AND CONVERT(VARCHAR(10),@ENDDATE,1' +
        '20) '
      #9#9'AND CONVERT(VARCHAR(10),JD.Qualifying_Close_Date,120) IS NULL'
      #9#9'AND JD.Sales_Initial <> '#39'PD'#39
      ''
      #9'UNION ALL '
      ''
      #9'SELECT '
      #9#9'- JD.Sales_Amount'
      #9#9',CTL.Lost_Sales_Date'
      #9'FROM dbo.PCJobData AS JD'
      #9#9'INNER JOIN dbo.customteamlog AS CTL ON JD.ID = CTL.jobnum'
      
        #9'WHERE CONVERT(VARCHAR(10),CTL.Lost_Sales_Date,120) BETWEEN CONV' +
        'ERT(VARCHAR(10),@STARTYEAR,120) AND CONVERT(VARCHAR(10),@ENDDATE' +
        ',120) '
      #9#9'AND CONVERT(VARCHAR(10),JD.Qualifying_Close_Date,120) IS NULL'
      #9#9'AND JD.Sales_Initial <> '#39'PD'#39
      #9') R'
      ''
      'UNION ALL '
      ''
      
        'SELECT '#39'Finalized'#39' AS Area , SUM(JD.Finalized_Sales_Amount) AS Y' +
        'TD'
      
        #9',SUM(CASE WHEN JD.Finalized_Sales BETWEEN @STARTDATE AND @ENDDA' +
        'TE THEN JD.Finalized_Sales_Amount END) AS Amount'
      'FROM dbo.PCJobData AS JD'
      'WHERE JD.Sales_Initial <> '#39'PD'#39
      #9'AND (JD.JobNum <> 888)'
      
        #9'AND CONVERT(VARCHAR(10),JD.Finalized_Sales,120) BETWEEN CONVERT' +
        '(VARCHAR(10),@STARTYEAR,120) AND CONVERT(VARCHAR(10),@ENDDATE,12' +
        '0) '
      ''
      'UNION ALL'
      ''
      'SELECT '#39'Shipped'#39' AS Area , SUM(JD.Finalized_Sales_Amount) AS YTD'
      
        #9',SUM(CASE WHEN JD.Shipped BETWEEN @STARTDATE AND @ENDDATE THEN ' +
        'JD.Finalized_Sales_Amount END) AS Amount'
      'FROM dbo.PCJobData AS JD'
      'WHERE JD.Sales_Initial <> '#39'PD'#39
      #9'AND (JD.JobNum <> 888)'
      
        #9'AND CONVERT(VARCHAR(10),JD.Shipped,120) BETWEEN CONVERT(VARCHAR' +
        '(10),@STARTYEAR,120) AND CONVERT(VARCHAR(10),@ENDDATE,120) ')
    Left = 784
    Top = 234
    ParamData = <
      item
        Name = 'REPORTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryActive: TFDQuery
    Connection = dmSalesKPI.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @REPORTDATE DATETIME = :ReportDate'
      'DECLARE @YEAR INT  '
      'DECLARE @MONTH INT '
      ''
      'SET @YEAR = YEAR(@REPORTDATE) - 1 '
      'SET @MONTH = MONTH(@REPORTDATE)'
      ''
      '-- Calculate start and end dates'
      'DECLARE @STARTDATE DATE = DATEFROMPARTS(@YEAR, @MONTH, 1);'
      'DECLARE @ENDDATE   DATE = EOMONTH(@STARTDATE);'
      'DECLARE @WORKDAYS INT'
      'DECLARE @CURRENTDAY INT '
      
        'DECLARE @TABLE TABLE (TheMonth INT, WorkDays INT, CurrentDays IN' +
        'T, Bid MONEY, Sold MONEY, Finalized MONEY, Shipped MONEY)'
      'DECLARE @MONTHS INT = 1'
      ''
      'WHILE @MONTHS <= @MONTH'
      'BEGIN'
      #9'SET @STARTDATE = DATEFROMPARTS(@YEAR, @MONTHS, 1);'
      #9'SET @ENDDATE   = EOMONTH(@STARTDATE);'
      ''
      #9'SELECT @WORKDAYS = COUNT(CalendarDays)'
      
        #9#9',@CURRENTDAY = CASE WHEN @MONTHS = @MONTH THEN SUM(CASE WHEN C' +
        'alendarDays <= @REPORTDATE THEN 1 END) ELSE @WORKDAYS END'
      #9'FROM Calendar'#9
      
        #9'WHERE CalendarDays BETWEEN @STARTDATE AND @ENDDATE AND PCTOffic' +
        'eSchedule = '#39'Workday'#39
      ''
      #9'INSERT INTO @TABLE '
      #9'SELECT @MONTHS AS Month'
      #9#9',@WORKDAYS AS DaysInMonth'
      #9#9',@CURRENTDAY AS CurrentDays'
      #9#9',(CASE '
      #9#9#9'WHEN @MONTHS = 1 THEN M1Bid '
      #9#9#9'WHEN @MONTHS = 2 THEN M2Bid '
      #9#9#9'WHEN @MONTHS = 3 THEN M3Bid '
      #9#9#9'WHEN @MONTHS = 4 THEN M4Bid '
      #9#9#9'WHEN @MONTHS = 5 THEN M5Bid '
      #9#9#9'WHEN @MONTHS = 6 THEN M6Bid '
      #9#9#9'WHEN @MONTHS = 7 THEN M7Bid '
      #9#9#9'WHEN @MONTHS = 8 THEN M8Bid '
      #9#9#9'WHEN @MONTHS = 9 THEN M9Bid '
      #9#9#9'WHEN @MONTHS = 10 THEN M10Bid '
      #9#9#9'WHEN @MONTHS = 11 THEN M11Bid '
      #9#9#9'WHEN @MONTHS = 12 THEN M12Bid '
      #9#9'END * @CURRENTDAY) / @WORKDAYS AS MonthBid'
      #9#9',(CASE '
      #9#9#9'WHEN @MONTHS = 1 THEN M1Sold '
      #9#9#9'WHEN @MONTHS = 2 THEN M2Sold '
      #9#9#9'WHEN @MONTHS = 3 THEN M3Sold '
      #9#9#9'WHEN @MONTHS = 4 THEN M4Sold '
      #9#9#9'WHEN @MONTHS = 5 THEN M5Sold '
      #9#9#9'WHEN @MONTHS = 6 THEN M6Sold '
      #9#9#9'WHEN @MONTHS = 7 THEN M7Sold '
      #9#9#9'WHEN @MONTHS = 8 THEN M8Sold '
      #9#9#9'WHEN @MONTHS = 9 THEN M9Sold '
      #9#9#9'WHEN @MONTHS = 10 THEN M10Sold '
      #9#9#9'WHEN @MONTHS = 11 THEN M11Sold '
      #9#9#9'WHEN @MONTHS = 12 THEN M12Sold '
      #9#9'END * @CURRENTDAY) / @WORKDAYS AS MonthSold'
      #9#9',(CASE '
      #9#9#9'WHEN @MONTHS = 1 THEN M1Finalized '
      #9#9#9'WHEN @MONTHS = 2 THEN M2Finalized '
      #9#9#9'WHEN @MONTHS = 3 THEN M3Finalized '
      #9#9#9'WHEN @MONTHS = 4 THEN M4Finalized '
      #9#9#9'WHEN @MONTHS = 5 THEN M5Finalized '
      #9#9#9'WHEN @MONTHS = 6 THEN M6Finalized '
      #9#9#9'WHEN @MONTHS = 7 THEN M7Finalized '
      #9#9#9'WHEN @MONTHS = 8 THEN M8Finalized '
      #9#9#9'WHEN @MONTHS = 9 THEN M9Finalized '
      #9#9#9'WHEN @MONTHS = 10 THEN M10Finalized '
      #9#9#9'WHEN @MONTHS = 11 THEN M11Finalized '
      #9#9#9'WHEN @MONTHS = 12 THEN M12Finalized '
      #9#9'END * @CURRENTDAY) / @WORKDAYS AS MonthFinalized'
      #9#9',(CASE '
      #9#9#9'WHEN @MONTHS = 1 THEN M1Shipped '
      #9#9#9'WHEN @MONTHS = 2 THEN M2Shipped '
      #9#9#9'WHEN @MONTHS = 3 THEN M3Shipped '
      #9#9#9'WHEN @MONTHS = 4 THEN M4Shipped '
      #9#9#9'WHEN @MONTHS = 5 THEN M5Shipped '
      #9#9#9'WHEN @MONTHS = 6 THEN M6Shipped '
      #9#9#9'WHEN @MONTHS = 7 THEN M7Shipped '
      #9#9#9'WHEN @MONTHS = 8 THEN M8Shipped '
      #9#9#9'WHEN @MONTHS = 9 THEN M9Shipped '
      #9#9#9'WHEN @MONTHS = 10 THEN M10Shipped '
      #9#9#9'WHEN @MONTHS = 11 THEN M11Shipped '
      #9#9#9'WHEN @MONTHS = 12 THEN M12Shipped '
      #9#9'END * @CURRENTDAY) / @WORKDAYS AS MonthShipped'
      #9'FROM ProductLinesMonthlyKPI'
      #9'WHERE Year = @YEAR AND ProductLineID = 2'
      ''
      #9'SET @MONTHS = @MONTHS + 1'
      'END'
      ''
      ''
      'DECLARE @TOMORROW DATETIME'
      ''
      'SET @TOMORROW = DATEADD(dd, 1, @REPORTDATE)'
      ''
      'SELECT'
      #9#39'ActiveBids'#39' AS ReportStage'
      #9',SUM(CTL.bidamount) AS ActiveAmount'
      
        #9',(SELECT ActiveBids FROM ProductLinesMonthlyKPI WHERE ProductLi' +
        'neID = 1 AND [Year] = YEAR(@REPORTDATE)) AS ActiveGoal'
      
        #9'--,(SELECT Bid FROM @TABLE WHERE TheMonth = @MONTH) AS ActiveGo' +
        'al  '
      'FROM PCJobData JD'
      #9'INNER JOIN vCabinetStage CS ON CS.ID = JD.ID'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      'WHERE JD.Sales_initial <> '#39'PD'#39
      
        #9'AND (CONVERT(VARCHAR(10),bidsubmitted,120) <= CONVERT(VARCHAR(1' +
        '0),@REPORTDATE,120) AND bidsubmitted IS NOT NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),Approved_Sales,120) > CONVERT(VARCHAR(' +
        '10),@REPORTDATE,120) OR Approved_Sales IS NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),Finalized_Sales,120) > CONVERT(VARCHAR' +
        '(10),@REPORTDATE,120)  OR Finalized_Sales IS NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),bidresultdate,120) >= CONVERT(VARCHAR(' +
        '10),@TOMORROW,120) OR bidresultdate IS NULL)'
      'UNION ALL'
      ''
      'SELECT'
      #9#39'ActiveSales'#39' AS ReportStage'
      #9',SUM(JD.Sales_Amount) AS ActiveSoldAmount'
      
        #9',(SELECT ActiveSales FROM ProductLinesMonthlyKPI WHERE ProductL' +
        'ineID = 1  AND [Year] = YEAR(@REPORTDATE)) AS ActiveGoal'
      
        #9'--,(SELECT Sold FROM @TABLE WHERE TheMonth = @MONTH) AS ActiveG' +
        'oal  '
      'FROM PCJobData JD'
      #9'INNER JOIN vCabinetStage CS ON CS.ID = JD.ID'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      'WHERE JD.Sales_initial <> '#39'PD'#39
      
        #9'AND (CONVERT(VARCHAR(10),Approved_Sales,120) <= CONVERT(VARCHAR' +
        '(10),@REPORTDATE,120) AND Approved_Sales IS NOT NULL)'
      
        '    AND (CONVERT(VARCHAR(10),Finalized_Sales,120) > CONVERT(VARC' +
        'HAR(10),@REPORTDATE,120) OR Finalized_Sales IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),Lost_Sales_Date,120) <= CONVER' +
        'T(VARCHAR(10),@REPORTDATE,120)) OR Lost_Sales_Date IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),BidResultDate,120) <= CONVERT(' +
        'VARCHAR(10),@REPORTDATE,120)) OR BidResultDate IS NULL)'
      '    AND (Qualifying_Close_Date IS NULL)'
      ''
      'UNION ALL'
      ''
      'SELECT'
      #9#39'ReadyShip'#39' AS ReportStage'
      #9',SUM(Finalized_Sales_Amount) AS ReadyShipAmount'
      
        #9',(SELECT ReadyShip FROM ProductLinesMonthlyKPI WHERE ProductLin' +
        'eID = 1  AND [Year] = YEAR(@REPORTDATE)) AS ActiveGoal'
      
        #9'--,(SELECT Shipped FROM @TABLE WHERE TheMonth = @MONTH) AS Acti' +
        'veGoal  '
      'FROM PCJobData JD'
      #9'INNER JOIN vCabinetStage CS ON CS.ID = JD.ID'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      'WHERE JD.Sales_initial <> '#39'PD'#39
      
        #9'AND (CONVERT(VARCHAR(10),Finalized_Sales,120) <= CONVERT(VARCHA' +
        'R(10),@REPORTDATE,120) AND Finalized_Sales IS NOT NULL)'
      
        '    AND (CONVERT(VARCHAR(10),Shipped,120) > CONVERT(VARCHAR(10),' +
        '@REPORTDATE,120) OR Shipped IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),Lost_Sales_Date,120) <= CONVER' +
        'T(VARCHAR(10),@REPORTDATE,120)) OR Lost_Sales_Date IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),BidResultDate,120) <= CONVERT(' +
        'VARCHAR(10),@REPORTDATE,120)) OR BidResultDate IS NULL)'
      '    AND (Qualifying_Close_Date IS NULL)')
    Left = 680
    Top = 292
    ParamData = <
      item
        Name = 'REPORTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryActiveLastYear: TFDQuery
    Connection = dmSalesKPI.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @REPORTDATE DATETIME = :ReportDate'
      ''
      'DECLARE @YEAR INT  '
      'DECLARE @MONTH INT '
      ''
      'SET @YEAR = YEAR(@REPORTDATE) - 1 '
      'SET @MONTH = MONTH(@REPORTDATE)'
      ''
      '-- Calculate start and end dates'
      'DECLARE @STARTDATE DATE = DATEFROMPARTS(@YEAR, @MONTH, 1);'
      'DECLARE @ENDDATE   DATE = EOMONTH(@STARTDATE);'
      'DECLARE @WORKDAYS INT'
      'DECLARE @CURRENTDAY INT '
      
        'DECLARE @TABLE TABLE (TheMonth INT, WorkDays INT, CurrentDays IN' +
        'T, Bid MONEY, Sold MONEY, Finalized MONEY, Shipped MONEY)'
      'DECLARE @MONTHS INT = 1'
      ''
      'WHILE @MONTHS <= @MONTH'
      'BEGIN'
      #9'SET @STARTDATE = DATEFROMPARTS(@YEAR, @MONTHS, 1);'
      #9'SET @ENDDATE   = EOMONTH(@STARTDATE);'
      ''
      #9'SELECT @WORKDAYS = COUNT(CalendarDays)'
      
        #9#9',@CURRENTDAY = CASE WHEN @MONTHS = @MONTH THEN SUM(CASE WHEN C' +
        'alendarDays <= @REPORTDATE THEN 1 END) ELSE @WORKDAYS END'
      #9'FROM Calendar'#9
      
        #9'WHERE CalendarDays BETWEEN @STARTDATE AND @ENDDATE AND PCTOffic' +
        'eSchedule = '#39'Workday'#39
      ''
      #9'INSERT INTO @TABLE '
      #9'SELECT @MONTHS AS Month'
      #9#9',@WORKDAYS AS DaysInMonth'
      #9#9',@CURRENTDAY AS CurrentDays'
      #9#9',(CASE '
      #9#9#9'WHEN @MONTHS = 1 THEN M1Bid '
      #9#9#9'WHEN @MONTHS = 2 THEN M2Bid '
      #9#9#9'WHEN @MONTHS = 3 THEN M3Bid '
      #9#9#9'WHEN @MONTHS = 4 THEN M4Bid '
      #9#9#9'WHEN @MONTHS = 5 THEN M5Bid '
      #9#9#9'WHEN @MONTHS = 6 THEN M6Bid '
      #9#9#9'WHEN @MONTHS = 7 THEN M7Bid '
      #9#9#9'WHEN @MONTHS = 8 THEN M8Bid '
      #9#9#9'WHEN @MONTHS = 9 THEN M9Bid '
      #9#9#9'WHEN @MONTHS = 10 THEN M10Bid '
      #9#9#9'WHEN @MONTHS = 11 THEN M11Bid '
      #9#9#9'WHEN @MONTHS = 12 THEN M12Bid '
      #9#9'END * @CURRENTDAY) / @WORKDAYS AS MonthBid'
      #9#9',(CASE '
      #9#9#9'WHEN @MONTHS = 1 THEN M1Sold '
      #9#9#9'WHEN @MONTHS = 2 THEN M2Sold '
      #9#9#9'WHEN @MONTHS = 3 THEN M3Sold '
      #9#9#9'WHEN @MONTHS = 4 THEN M4Sold '
      #9#9#9'WHEN @MONTHS = 5 THEN M5Sold '
      #9#9#9'WHEN @MONTHS = 6 THEN M6Sold '
      #9#9#9'WHEN @MONTHS = 7 THEN M7Sold '
      #9#9#9'WHEN @MONTHS = 8 THEN M8Sold '
      #9#9#9'WHEN @MONTHS = 9 THEN M9Sold '
      #9#9#9'WHEN @MONTHS = 10 THEN M10Sold '
      #9#9#9'WHEN @MONTHS = 11 THEN M11Sold '
      #9#9#9'WHEN @MONTHS = 12 THEN M12Sold '
      #9#9'END * @CURRENTDAY) / @WORKDAYS AS MonthSold'
      #9#9',(CASE '
      #9#9#9'WHEN @MONTHS = 1 THEN M1Finalized '
      #9#9#9'WHEN @MONTHS = 2 THEN M2Finalized '
      #9#9#9'WHEN @MONTHS = 3 THEN M3Finalized '
      #9#9#9'WHEN @MONTHS = 4 THEN M4Finalized '
      #9#9#9'WHEN @MONTHS = 5 THEN M5Finalized '
      #9#9#9'WHEN @MONTHS = 6 THEN M6Finalized '
      #9#9#9'WHEN @MONTHS = 7 THEN M7Finalized '
      #9#9#9'WHEN @MONTHS = 8 THEN M8Finalized '
      #9#9#9'WHEN @MONTHS = 9 THEN M9Finalized '
      #9#9#9'WHEN @MONTHS = 10 THEN M10Finalized '
      #9#9#9'WHEN @MONTHS = 11 THEN M11Finalized '
      #9#9#9'WHEN @MONTHS = 12 THEN M12Finalized '
      #9#9'END * @CURRENTDAY) / @WORKDAYS AS MonthFinalized'
      #9#9',(CASE '
      #9#9#9'WHEN @MONTHS = 1 THEN M1Shipped '
      #9#9#9'WHEN @MONTHS = 2 THEN M2Shipped '
      #9#9#9'WHEN @MONTHS = 3 THEN M3Shipped '
      #9#9#9'WHEN @MONTHS = 4 THEN M4Shipped '
      #9#9#9'WHEN @MONTHS = 5 THEN M5Shipped '
      #9#9#9'WHEN @MONTHS = 6 THEN M6Shipped '
      #9#9#9'WHEN @MONTHS = 7 THEN M7Shipped '
      #9#9#9'WHEN @MONTHS = 8 THEN M8Shipped '
      #9#9#9'WHEN @MONTHS = 9 THEN M9Shipped '
      #9#9#9'WHEN @MONTHS = 10 THEN M10Shipped '
      #9#9#9'WHEN @MONTHS = 11 THEN M11Shipped '
      #9#9#9'WHEN @MONTHS = 12 THEN M12Shipped '
      #9#9'END * @CURRENTDAY) / @WORKDAYS AS MonthShipped'
      #9'FROM ProductLinesMonthlyKPI'
      #9'WHERE Year = @YEAR AND ProductLineID = 2'
      ''
      #9'SET @MONTHS = @MONTHS + 1'
      'END'
      ''
      ''
      'DECLARE @TOMORROW DATETIME'
      ''
      'SET @TOMORROW = DATEADD(dd, 1, @REPORTDATE)'
      ''
      'SELECT'
      #9#39'ActiveBids'#39' AS ReportStage'
      #9',SUM(CTL.bidamount) AS ActiveAmount'
      
        #9'--,(SELECT ActiveBids FROM SalesRepsMonthlyKPI WHERE ProductLin' +
        'eID = 1 AND [Year] = YEAR(@REPORTDATE) AND ProductLineID = 1) AS' +
        ' ActiveGoal'
      #9',(SELECT Bid FROM @TABLE WHERE TheMonth = @MONTH) AS ActiveGoal'
      'FROM PCJobData JD'
      #9'INNER JOIN vCabinetStage CS ON CS.ID = JD.ID'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      'WHERE JD.Sales_Initial <> '#39'PD'#39
      
        #9'AND (CONVERT(VARCHAR(10),bidsubmitted,120) <= CONVERT(VARCHAR(1' +
        '0),@REPORTDATE,120) AND bidsubmitted IS NOT NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),Approved_Sales,120) > CONVERT(VARCHAR(' +
        '10),@REPORTDATE,120) OR Approved_Sales IS NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),Finalized_Sales,120) > CONVERT(VARCHAR' +
        '(10),@REPORTDATE,120)  OR Finalized_Sales IS NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),bidresultdate,120) >= CONVERT(VARCHAR(' +
        '10),@TOMORROW,120) OR bidresultdate IS NULL)'
      'UNION ALL'
      ''
      'SELECT'
      #9#39'ActiveSales'#39' AS ReportStage'
      #9',SUM(JD.Sales_Amount) AS ActiveSoldAmount'
      
        #9'--,(SELECT ActiveSales FROM SalesRepsMonthlyKPI WHERE ProductLi' +
        'neID = 1 AND [Year] = YEAR(@REPORTDATE) AND ProductLineID = 1) A' +
        'S ActiveGoal'
      
        #9',(SELECT Sold FROM @TABLE WHERE TheMonth = @MONTH) AS ActiveGoa' +
        'l'
      'FROM PCJobData JD'
      #9'INNER JOIN vCabinetStage CS ON CS.ID = JD.ID'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      'WHERE JD.Sales_Initial <> '#39'PD'#39'  '
      
        '    AND (CONVERT(VARCHAR(10),Approved_Sales,120) <= CONVERT(VARC' +
        'HAR(10),@REPORTDATE,120) AND Approved_Sales IS NOT NULL)'
      
        '    AND (CONVERT(VARCHAR(10),Finalized_Sales,120) > CONVERT(VARC' +
        'HAR(10),@REPORTDATE,120) OR Finalized_Sales IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),Lost_Sales_Date,120) <= CONVER' +
        'T(VARCHAR(10),@REPORTDATE,120)) OR Lost_Sales_Date IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),BidResultDate,120) <= CONVERT(' +
        'VARCHAR(10),@REPORTDATE,120)) OR BidResultDate IS NULL)'
      '    AND (Qualifying_Close_Date IS NULL)'
      ''
      'UNION ALL'
      ''
      'SELECT'
      #9#39'ReadyShip'#39' AS ReportStage'
      #9',SUM(Finalized_Sales_Amount) AS ReadyShipAmount'
      
        #9'--,(SELECT ReadyShip FROM SalesRepsMonthlyKPI WHERE ProductLine' +
        'ID = 1 AND [Year] = YEAR(@REPORTDATE) AND ProductLineID = 1) AS ' +
        'ActiveGoal'
      
        #9',(SELECT Shipped FROM @TABLE WHERE TheMonth = @MONTH) AS Active' +
        'Goal'
      'FROM PCJobData JD'
      #9'INNER JOIN vCabinetStage CS ON CS.ID = JD.ID'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      'WHERE JD.Sales_Initial <> '#39'PD'#39'     '
      
        '    AND (CONVERT(VARCHAR(10),Finalized_Sales,120) <= CONVERT(VAR' +
        'CHAR(10),@REPORTDATE,120) AND Finalized_Sales IS NOT NULL)'
      
        '    AND (CONVERT(VARCHAR(10),Shipped,120) > CONVERT(VARCHAR(10),' +
        '@REPORTDATE,120) OR Shipped IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),Lost_Sales_Date,120) <= CONVER' +
        'T(VARCHAR(10),@REPORTDATE,120)) OR Lost_Sales_Date IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),BidResultDate,120) <= CONVERT(' +
        'VARCHAR(10),@REPORTDATE,120)) OR BidResultDate IS NULL)'
      '    AND (Qualifying_Close_Date IS NULL)')
    Left = 784
    Top = 292
    ParamData = <
      item
        Name = 'REPORTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryLostBids: TFDQuery
    Connection = dmSalesKPI.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @REPORTDATE DATETIME = :ReportDate'
      ''
      'DECLARE @STARTDATE DATETIME'
      'DECLARE @STARTYEAR DATETIME'
      'DECLARE @ENDDATE DATETIME'
      ''
      
        'SET @STARTDATE = CAST(MONTH(@REPORTDATE) AS VARCHAR(2))+'#39'/01/'#39'+C' +
        'AST(YEAR(@REPORTDATE) AS CHAR(4))'
      'SET @ENDDATE = @REPORTDATE'
      'SET @STARTYEAR = '#39'01/01/'#39'+CAST(YEAR(@REPORTDATE) AS CHAR(4))'
      ''
      'SELECT '
      #9' SUM(CTL.bidamount) AS YTD'
      
        #9' ,SUM(CASE WHEN CAST(CTL.bidresultdate AS DATE) BETWEEN CAST(@S' +
        'TARTDATE AS DATE) AND CAST(@ENDDATE AS DATE) THEN CTL.bidamount ' +
        'END) AS Amount'
      
        '   '#9' ,(SELECT CloseRatioGoal FROM ProductLinesMonthlyKPI WHERE [' +
        'Year] = YEAR(@REPORTDATE) AND ProductLineID = 1) AS CloseRatioGo' +
        'al'
      'FROM dbo.PCJobData AS JD'
      #9'INNER JOIN dbo.customteamlog AS CTL ON JD.ID = CTL.jobnum'
      
        'WHERE CAST(CTL.bidresultdate AS DATE) BETWEEN CAST(@STARTYEAR AS' +
        ' DATE) AND CAST(@ENDDATE AS DATE)'
      #9'AND JD.Sales_Initial <> '#39'PD'#39)
    Left = 680
    Top = 350
    ParamData = <
      item
        Name = 'REPORTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryLostBidsLastYear: TFDQuery
    Connection = dmSalesKPI.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @REPORTDATE DATETIME = :ReportDate'
      ''
      'DECLARE @STARTDATE DATETIME'
      'DECLARE @STARTYEAR DATETIME'
      'DECLARE @ENDDATE DATETIME'
      ''
      
        'SET @STARTDATE = CAST(MONTH(@REPORTDATE) AS VARCHAR(2))+'#39'/01/'#39'+C' +
        'AST(YEAR(@REPORTDATE) AS CHAR(4))'
      'SET @ENDDATE = @REPORTDATE'
      'SET @STARTYEAR = '#39'01/01/'#39'+CAST(YEAR(@REPORTDATE) AS CHAR(4))'
      ''
      'SELECT '
      #9' SUM(CTL.bidamount) AS YTD'
      
        #9' ,SUM(CASE WHEN CTL.bidresultdate BETWEEN @STARTDATE AND @ENDDA' +
        'TE THEN CTL.bidamount END) AS Amount'
      
        #9' ,(SELECT CloseRatioGoal FROM ProductLinesMonthlyKPI WHERE [Yea' +
        'r] = YEAR(@REPORTDATE) AND ProductLineID = 1) AS CloseRatioGoal'
      'FROM dbo.PCJobData AS JD'
      #9'INNER JOIN dbo.customteamlog AS CTL ON JD.ID = CTL.jobnum'
      'WHERE JD.Sales_Initial <> '#39'PD'#39
      
        #9'AND CONVERT(VARCHAR(10),CTL.bidresultdate,120) BETWEEN CONVERT(' +
        'VARCHAR(10),@STARTYEAR,120) AND CONVERT(VARCHAR(10),@ENDDATE,120' +
        ')')
    Left = 784
    Top = 350
    ParamData = <
      item
        Name = 'REPORTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryMargin: TFDQuery
    Connection = dmSalesKPI.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @REPORTDATE DATETIME = :ReportDate'
      ''
      'DECLARE @STARTDATE DATETIME'
      'DECLARE @STARTYEAR DATETIME'
      'DECLARE @ENDDATE DATETIME'
      ''
      
        'SET @STARTDATE = CAST(MONTH(@REPORTDATE) AS VARCHAR(2))+'#39'/01/'#39'+C' +
        'AST(YEAR(@REPORTDATE) AS CHAR(4))'
      'SET @ENDDATE = @REPORTDATE'
      'SET @STARTYEAR = '#39'01/01/'#39'+CAST(YEAR(@REPORTDATE) AS CHAR(4))'
      ''
      ''
      'SELECT SUM(JC.CabinetCost)/SUM(JC.ComputerCost) AS YTD'
      
        #9' ,SUM(CASE WHEN JD.Finalized_Sales BETWEEN @STARTDATE AND @ENDD' +
        'ATE THEN JC.CabinetCost END) /'
      
        #9#9' SUM(CASE WHEN JD.Finalized_Sales BETWEEN @STARTDATE AND @ENDD' +
        'ATE THEN JC.ComputerCost END) AS Amount'
      
        #9' ,(SELECT MarginGoal FROM ProductLinesMonthlyKPI WHERE [Year] =' +
        ' YEAR(@REPORTDATE) AND ProductLineID = 1) AS MarginGoal'
      'FROM dbo.PCJobData AS JD'
      #9'INNER JOIN dbo.JobCosting AS JC ON JD.ID = JC.ExternalID'
      'WHERE (JD.JobNum <> 888)'
      
        #9'AND CONVERT(VARCHAR(10),JD.Finalized_Sales,120) BETWEEN CONVERT' +
        '(VARCHAR(10),@STARTYEAR,120) AND CONVERT(VARCHAR(10),@ENDDATE,12' +
        '0) '
      #9'AND JD.Sales_Initial <> '#39'PD'#39
      '')
    Left = 680
    Top = 408
    ParamData = <
      item
        Name = 'REPORTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryMarginLastYear: TFDQuery
    Connection = dmSalesKPI.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @REPORTDATE DATETIME = :ReportDate'
      ''
      'DECLARE @STARTDATE DATETIME'
      'DECLARE @STARTYEAR DATETIME'
      'DECLARE @ENDDATE DATETIME'
      ''
      
        'SET @STARTDATE = CAST(MONTH(@REPORTDATE) AS VARCHAR(2))+'#39'/01/'#39'+C' +
        'AST(YEAR(@REPORTDATE) AS CHAR(4))'
      'SET @ENDDATE = @REPORTDATE'
      'SET @STARTYEAR = '#39'01/01/'#39'+CAST(YEAR(@REPORTDATE) AS CHAR(4))'
      ''
      ''
      'SELECT SUM(JC.CabinetCost)/SUM(JC.ComputerCost) AS YTD'
      
        #9' ,SUM(CASE WHEN JD.Finalized_Sales BETWEEN @STARTDATE AND @ENDD' +
        'ATE THEN JC.CabinetCost END) /'
      
        #9#9' SUM(CASE WHEN JD.Finalized_Sales BETWEEN @STARTDATE AND @ENDD' +
        'ATE THEN JC.ComputerCost END) AS Amount'
      
        #9' ,(SELECT MarginGoal FROM ProductLinesMonthlyKPI WHERE [Year] =' +
        ' YEAR(@REPORTDATE) AND ProductLineID = 1) AS MarginGoal'
      'FROM dbo.PCJobData AS JD'
      #9'INNER JOIN dbo.JobCosting AS JC ON JD.ID = JC.ExternalID'
      'WHERE JD.Sales_Initial <> '#39'PD'#39
      #9'AND (JD.JobNum <> 888)'
      
        #9'AND CONVERT(VARCHAR(10),JD.Finalized_Sales,120) BETWEEN CONVERT' +
        '(VARCHAR(10),@STARTYEAR,120) AND CONVERT(VARCHAR(10),@ENDDATE,12' +
        '0) '
      ''
      '')
    Left = 784
    Top = 408
    ParamData = <
      item
        Name = 'REPORTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryReworkP: TFDQuery
    Connection = dmSalesKPI.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @REPORTDATE DATETIME = :ReportDate'
      ''
      'DECLARE @STARTDATE DATETIME'
      'DECLARE @STARTYEAR DATETIME'
      'DECLARE @ENDDATE DATETIME'
      ''
      
        'SET @STARTDATE = CAST(MONTH(@REPORTDATE) AS VARCHAR(2))+'#39'/01/'#39'+C' +
        'AST(YEAR(@REPORTDATE) AS CHAR(4))'
      'SET @ENDDATE = @REPORTDATE'
      'SET @STARTYEAR = '#39'01/01/'#39'+CAST(YEAR(@REPORTDATE) AS CHAR(4))'
      ''
      'SELECT SUM(CE.ErrorCost) AS YTD'
      
        #9' ,SUM(CASE WHEN CE.ErrorEntryCompleteDate BETWEEN @STARTDATE AN' +
        'D @ENDDATE THEN CE.ErrorCost END) AS Amount'
      
        #9' ,(SELECT ReworkGoal FROM ProductLinesMonthlyKPI WHERE [Year] =' +
        ' YEAR(@REPORTDATE) AND ProductLineID = 1) AS ReworkGoal'
      'FROM dbo.CompanyErrors AS CE'
      #9'INNER JOIN dbo.PCJobData AS JD ON CE.pcJobDataID = JD.ID'
      'WHERE (CE.CloseDate IS NULL)'
      #9'AND (CE.DeleteDate IS NULL)'
      
        #9'AND CONVERT(VARCHAR(10),CE.ErrorEntryCompleteDate,120) BETWEEN ' +
        'CONVERT(VARCHAR(10),@STARTYEAR,120) AND CONVERT(VARCHAR(10),@END' +
        'DATE,120)'
      #9'--AND CE.MainDept = 1 '
      #9'AND JD.Sales_Initial <> '#39'PD'#39)
    Left = 680
    Top = 466
    ParamData = <
      item
        Name = 'REPORTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryReworkPLastYear: TFDQuery
    Connection = dmSalesKPI.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @REPORTDATE DATETIME = :ReportDate'
      ''
      'DECLARE @STARTDATE DATETIME'
      'DECLARE @STARTYEAR DATETIME'
      'DECLARE @ENDDATE DATETIME'
      ''
      
        'SET @STARTDATE = CAST(MONTH(@REPORTDATE) AS VARCHAR(2))+'#39'/01/'#39'+C' +
        'AST(YEAR(@REPORTDATE) AS CHAR(4))'
      'SET @ENDDATE = @REPORTDATE'
      'SET @STARTYEAR = '#39'01/01/'#39'+CAST(YEAR(@REPORTDATE) AS CHAR(4))'
      ''
      'SELECT SUM(CE.ErrorCost) AS YTD'
      
        #9' ,SUM(CASE WHEN CE.ErrorEntryCompleteDate BETWEEN @STARTDATE AN' +
        'D @ENDDATE THEN CE.ErrorCost END) AS Amount'
      
        #9' ,(SELECT ReworkGoal FROM ProductLinesMonthlyKPI WHERE [Year] =' +
        ' YEAR(@REPORTDATE) AND ProductLineID = 1) AS ReworkGoal'
      'FROM dbo.CompanyErrors AS CE'
      #9'INNER JOIN dbo.PCJobData AS JD ON CE.pcJobDataID = JD.ID'
      'WHERE (CE.CloseDate IS NULL)'
      #9'AND (CE.DeleteDate IS NULL)'
      #9'AND JD.Sales_Initial <> '#39'PD'#39
      
        #9'AND CONVERT(VARCHAR(10),CE.ErrorEntryCompleteDate,120) BETWEEN ' +
        'CONVERT(VARCHAR(10),@STARTYEAR,120) AND CONVERT(VARCHAR(10),@END' +
        'DATE,120)'
      #9'AND CE.MainDept = 1 AND CE.SubDept = 1 '
      '')
    Left = 784
    Top = 466
    ParamData = <
      item
        Name = 'REPORTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryQuarter: TFDQuery
    Connection = dmSalesKPI.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @REPORTDATE DATETIME = :ReportDate'
      ''
      'DECLARE @STARTYEAR DATETIME'
      'DECLARE @ENDYEAR DATETIME'
      'DECLARE @QUARTERNUMBER INT'
      ''
      
        '--SET @STARTYEAR = CAST(MONTH(@REPORTDATE) AS CHAR(2)) +'#39'/01/'#39'+C' +
        'AST(YEAR(@REPORTDATE) AS CHAR(4))'
      'SET @STARTYEAR =  (SELECT DATETRUNC(QUARTER, @REPORTDATE))'
      'SET @QUARTERNUMBER = (SELECT DATEPART(QUARTER, @REPORTDATE))'
      ''
      'SET @ENDYEAR = EOMONTH(@REPORTDATE)'
      ''
      'DECLARE @WORKDAYS INT'
      'DECLARE @CURRENTDAY INT '
      'DECLARE @YEAR INT  '
      'DECLARE @MONTH INT '
      'SET @YEAR = YEAR(@REPORTDATE)'
      'SET @MONTH = MONTH(@REPORTDATE)'
      ''
      'SELECT '
      #9' @WORKDAYS = COUNT(CalendarDays)'
      
        #9',@CURRENTDAY = SUM(CASE WHEN CAST(CalendarDays AS DATE) <= CAST' +
        '(@REPORTDATE AS DATE) THEN 1 END) --ELSE @WORKDAYS END'
      'FROM Calendar'#9
      
        'WHERE CAST(CalendarDays AS DATE) BETWEEN CAST(@STARTYEAR AS DATE' +
        ') AND CAST(@ENDYEAR AS DATE) AND PCTOfficeSchedule = '#39'Workday'#39
      ''
      'SELECT ISNULL(C.SalesRep, '#39'Total'#39') AS SalesRep'
      #9',@REPORTDATE AS QuarterDate'
      #9',ISNULL(SUM(C.BidAmount),0) AS BidAmount'
      
        #9',ISNULL(SUM((C.BidGoal * @CURRENTDAY) / @WORKDAYS),0) AS BidGoa' +
        'l'
      
        #9',ISNULL(CASE WHEN SUM((C.BidGoal * @CURRENTDAY) / @WORKDAYS) = ' +
        '0 THEN NULL ELSE (SUM(C.BidAmount) / SUM((C.BidGoal * @CURRENTDA' +
        'Y) / @WORKDAYS)) * 100 END,0) AS BidPerc'
      ''
      #9',ISNULL(SUM(C.SoldAmount),0) AS SoldAmount'
      
        #9',ISNULL(SUM((C.SoldGoal * @CURRENTDAY) / @WORKDAYS),0) AS SoldG' +
        'oal'
      
        #9',ISNULL(CASE WHEN SUM((C.SoldGoal * @CURRENTDAY) / @WORKDAYS) =' +
        ' 0 THEN NULL ELSE (SUM(C.SoldAmount)/ SUM((C.SoldGoal * @CURRENT' +
        'DAY) / @WORKDAYS)) * 100 END,0) AS SoldPerc'
      ''
      #9',ISNULL(SUM(C.FinalizedAmount),0) AS FinalizedAmount'
      
        #9',ISNULL(SUM((C.FinalizedGoal * @CURRENTDAY) / @WORKDAYS),0) AS ' +
        'FinalizedGoal'
      
        #9',ISNULL(CASE WHEN SUM((C.FinalizedGoal * @CURRENTDAY) / @WORKDA' +
        'YS) = 0 THEN NULL ELSE (SUM(C.FinalizedAmount)/ SUM((C.Finalized' +
        'Goal * @CURRENTDAY) / @WORKDAYS)) * 100 END,0) AS FinalizedPerc'
      ''
      #9',ISNULL(ROUND(AVG(C.FinalizedMargin),2),0) AS FinalizedMargin'
      'FROM'
      #9'(SELECT S.SalesRep,S.EndOfQuarter'
      #9#9',SUM(CASE WHEN Area = '#39'Bid'#39' THEN Amount END) AS BidAmount'
      #9#9',SUM(CASE WHEN Area = '#39'Sold'#39' THEN Amount END) AS SoldAmount'
      
        #9#9',SUM(CASE WHEN Area = '#39'Finalized'#39' THEN Amount END) AS Finalize' +
        'dAmount'
      
        #9#9',SUM(CASE WHEN Area = '#39'Finalized'#39' THEN Margin END) AS Finalize' +
        'dMargin'
      ''
      #9#9',(SELECT CASE'
      
        #9#9#9'WHEN @QUARTERNUMBER = 1 THEN ISNULL(M1Bid,0) + ISNULL(M2Bid,0' +
        ') + ISNULL(M3Bid,0)'
      
        #9#9#9'WHEN @QUARTERNUMBER = 2 THEN ISNULL(M4Bid,0) + ISNULL(M5Bid,0' +
        ') + ISNULL(M6Bid,0)'
      
        #9#9#9'WHEN @QUARTERNUMBER = 3 THEN ISNULL(M7Bid,0) + ISNULL(M8Bid,0' +
        ') + ISNULL(M9Bid,0)'
      
        #9#9#9'WHEN @QUARTERNUMBER = 4 THEN ISNULL(M10Bid,0) + ISNULL(M11Bid' +
        ',0) + ISNULL(M12Bid,0)'
      #9#9' END '
      #9#9'  FROM SalesRepsMonthlyKPI '
      
        #9#9'  WHERE [Year] = YEAR(S.EndOfQuarter) AND ProductLineID = 1 AN' +
        'D SalesRep = S.SalesRep) AS BidGoal'
      ''
      #9#9',(SELECT CASE '
      
        #9#9#9'WHEN @QUARTERNUMBER = 1 THEN ISNULL(M1Sold,0) + ISNULL(M2Sold' +
        ',0) + ISNULL(M3Sold,0)'
      
        #9#9#9'WHEN @QUARTERNUMBER = 2 THEN ISNULL(M4Sold,0) + ISNULL(M5Sold' +
        ',0) + ISNULL(M6Sold,0)'
      
        #9#9#9'WHEN @QUARTERNUMBER = 3 THEN ISNULL(M7Sold,0) + ISNULL(M8Sold' +
        ',0) + ISNULL(M9Sold,0)'
      
        #9#9#9'WHEN @QUARTERNUMBER = 4 THEN ISNULL(M10Sold,0) + ISNULL(M11So' +
        'ld,0) + ISNULL(M12Sold,0)'
      #9#9' END AS MonthBid'
      
        #9#9'  FROM SalesRepsMonthlyKPI WHERE [Year] = YEAR(S.EndOfQuarter)' +
        ' AND ProductLineID = 1 AND SalesRep = S.SalesRep) AS SoldGoal'
      #9#9',(SELECT CASE '
      
        #9#9#9'WHEN @QUARTERNUMBER = 1 THEN ISNULL(M1Finalized,0) + ISNULL(M' +
        '2Finalized,0) + ISNULL(M3Finalized,0)'
      
        #9#9#9'WHEN @QUARTERNUMBER = 2 THEN ISNULL(M4Finalized,0) + ISNULL(M' +
        '5Finalized,0) + ISNULL(M6Finalized,0)'
      
        #9#9#9'WHEN @QUARTERNUMBER = 3 THEN ISNULL(M7Finalized,0) + ISNULL(M' +
        '8Finalized,0) + ISNULL(M9Finalized,0)'
      
        #9#9#9'WHEN @QUARTERNUMBER = 4 THEN ISNULL(M10Finalized,0) + ISNULL(' +
        'M11Finalized,0) + ISNULL(M12Finalized,0)'
      #9#9' END'
      
        #9#9'  FROM SalesRepsMonthlyKPI WHERE [Year] = YEAR(S.EndOfQuarter)' +
        ' AND ProductLineID = 1 AND SalesRep = S.SalesRep) AS FinalizedGo' +
        'al'
      #9'FROM'
      
        #9#9'(SELECT JD.Sales_Initial AS SalesRep, '#39'Bid'#39' AS Area, SUM(CTL.b' +
        'idamount) AS Amount, '
      
        #9#9#9'DATETRUNC(QUARTER, CTL.bidsubmitted) AS EndOfQuarter, CASE WH' +
        'EN SUM(JC.ComputerCost) = 0 THEN 0 ELSE ROUND(SUM(JC.CabinetCost' +
        ') / SUM(JC.ComputerCost),2) END AS Margin'
      #9#9'FROM customteamlog CTL'
      #9#9#9'INNER JOIN PCJobData JD ON JD.ID = CTL.jobnum'
      #9#9#9'LEFT OUTER JOIN dbo.JobCosting AS JC ON JD.ID = JC.ExternalID'
      
        #9#9'WHERE CAST(CTL.bidsubmitted AS DATE) BETWEEN CAST(@STARTYEAR A' +
        'S DATE) AND CAST(@ENDYEAR AS DATE)'
      #9#9#9'AND (JD.JobNum <> 888)'
      #9#9#9'AND (JD.Qualifying_Close_Date IS NULL)'
      #9#9#9'AND JD.Sales_Initial <> '#39'PD'#39
      
        #9#9#9'--AND JD.Sales_Initial IN (SELECT SalesRep FROM SalesReps WHE' +
        'RE Active = 1 AND IsSalesPerson = 1 AND LastJob > 0)'
      
        #9#9'GROUP BY JD.Sales_Initial, DATETRUNC(QUARTER, CTL.bidsubmitted' +
        ') '
      ''
      #9#9'UNION ALL'
      
        #9#9'SELECT JD.Sales_Initial AS SalesRep,'#39'Finalized'#39' AS Area, SUM(J' +
        'D.Finalized_Sales_Amount) AS Finalized,DATETRUNC(QUARTER, JD.Fin' +
        'alized_Sales) AS EndOfQuarter, CASE WHEN SUM(ComputerCost) = 0 T' +
        'HEN 0 ELSE ROUND(SUM(CabinetCost) / SUM(ComputerCost),2) END AS ' +
        'Margin  '
      #9#9'FROM dbo.PCJobData AS JD'
      #9#9#9'LEFT OUTER JOIN dbo.JobCosting AS JC ON JD.ID = JC.ExternalID'
      #9#9'WHERE  (JD.JobNum <> 888)'
      
        #9#9#9'AND CAST(JD.Finalized_Sales AS DATE) BETWEEN CAST(@STARTYEAR ' +
        'AS DATE) AND CAST(@ENDYEAR AS DATE) '
      #9#9#9'AND JD.Sales_Initial <> '#39'PD'#39
      
        #9#9#9'--AND JD.Sales_Initial IN (SELECT SalesRep FROM SalesReps WHE' +
        'RE Active = 1 AND IsSalesPerson = 1 AND LastJob > 0)'
      
        #9#9'GROUP BY JD.Sales_Initial, DATETRUNC(QUARTER, JD.Finalized_Sal' +
        'es) '
      #9#9'UNION ALL'
      
        #9#9'SELECT JD.Sales_Initial AS SalesRep,'#39'Shipped'#39' AS Area,SUM(JD.F' +
        'inalized_Sales_Amount) AS Shipped, DATETRUNC(QUARTER, JD.Shipped' +
        ') AS EndOfQuarter, CASE WHEN SUM(ComputerCost) = 0 THEN 0 ELSE R' +
        'OUND(SUM(CabinetCost) / SUM(ComputerCost),2) END AS Margin  '
      #9#9'FROM dbo.PCJobData AS JD'
      #9#9#9'LEFT OUTER JOIN dbo.JobCosting AS JC ON JD.ID = JC.ExternalID'
      #9#9'WHERE (JD.JobNum <> 888)'
      
        #9#9#9'AND CAST(JD.Shipped AS DATE) BETWEEN CAST(@STARTYEAR AS DATE)' +
        ' AND CAST(@ENDYEAR AS DATE) '
      #9#9#9'AND JD.Sales_Initial <> '#39'PD'#39
      
        #9#9#9'--AND JD.Sales_Initial IN (SELECT SalesRep FROM SalesReps WHE' +
        'RE Active = 1 AND IsSalesPerson = 1 AND LastJob > 0)'
      #9#9'GROUP BY JD.Sales_Initial, DATETRUNC(QUARTER, JD.Shipped)'
      #9#9'UNION ALL'
      ''
      
        #9#9'SELECT SalesRep, '#39'Sold'#39' AS Area, SUM(R.Sales_Amount) AS Sold, ' +
        'EndOfQuarter, CASE WHEN SUM(ComputerCost) = 0 THEN 0 ELSE ROUND(' +
        'SUM(CabinetCost) / SUM(ComputerCost),2) END AS Margin '
      #9#9'FROM'
      
        #9#9#9'(SELECT JD.Sales_Initial AS SalesRep, JD.Sales_Amount, DATETR' +
        'UNC(QUARTER, JD.Approved_Sales) AS EndOfQuarter, JC.CabinetCost,' +
        ' JC.ComputerCost'
      #9#9#9'FROM dbo.PCJobData AS JD'
      #9#9#9#9'INNER JOIN dbo.customteamlog AS CTL ON JD.ID = CTL.jobnum'
      
        #9#9#9#9'LEFT OUTER JOIN dbo.JobCosting AS JC ON JD.ID = JC.ExternalI' +
        'D'
      
        #9#9#9'WHERE CAST(JD.Approved_Sales AS DATE) BETWEEN CAST(@STARTYEAR' +
        ' AS DATE) AND CAST(@ENDYEAR AS DATE) '
      #9#9#9#9'AND CAST(JD.Qualifying_Close_Date AS DATE) IS NULL'
      #9#9#9#9'AND JD.Sales_Initial <> '#39'PD'#39
      
        #9#9#9#9'--AND JD.Sales_Initial IN (SELECT SalesRep FROM SalesReps WH' +
        'ERE Active = 1 AND IsSalesPerson = 1 AND LastJob > 0)'
      ''
      #9#9#9'UNION ALL '
      ''
      
        #9#9#9'SELECT JD.Sales_Initial AS SalesRep, - JD.Sales_Amount, DATET' +
        'RUNC(QUARTER, CTL.Lost_Sales_Date) AS EndOfQuarter, JC.CabinetCo' +
        'st, JC.ComputerCost'
      #9#9#9'FROM dbo.PCJobData AS JD'
      #9#9#9#9'INNER JOIN dbo.customteamlog AS CTL ON JD.ID = CTL.jobnum'
      
        #9#9#9#9'LEFT OUTER JOIN dbo.JobCosting AS JC ON JD.ID = JC.ExternalI' +
        'D'
      
        #9#9#9'WHERE CAST(CTL.Lost_Sales_Date AS DATE) BETWEEN CAST(@STARTYE' +
        'AR AS DATE) AND CAST(@ENDYEAR AS DATE) '
      #9#9#9#9'AND CAST(JD.Qualifying_Close_Date AS DATE) IS NULL'
      #9#9#9#9'AND JD.Sales_Initial <> '#39'PD'#39
      
        #9#9#9'--AND JD.Sales_Initial IN (SELECT SalesRep FROM SalesReps WHE' +
        'RE Active = 1 AND IsSalesPerson = 1 AND LastJob > 0)'
      #9#9#9') R'
      #9#9'GROUP BY R.SalesRep, R.EndOfQuarter) S'
      #9'GROUP BY S.SalesRep, S.EndOfQuarter) C'
      'GROUP BY C.EndOfQuarter, C.SalesRep WITH ROLLUP'
      'HAVING NOT(C.EndOfQuarter IS NULL)'
      'ORDER BY'
      #9'CASE WHEN SalesRep IS NULL THEN 1 ELSE 0 END,'
      #9'SUM(FinalizedAmount) DESC;'
      '')
    Left = 144
    Top = 346
    ParamData = <
      item
        Name = 'REPORTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 46131d
      end>
  end
  object dsQuarter: TDataSource
    DataSet = qryQuarter
    Left = 144
    Top = 402
  end
  object qryPercOfQuarter: TFDQuery
    Connection = dmSalesKPI.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @REPORTDATE DATETIME = :ReportDate'
      ''
      'DECLARE @YEAR INT  '
      'DECLARE @MONTH INT '
      ''
      'SET @YEAR = YEAR(@REPORTDATE)'
      'SET @MONTH = MONTH(@REPORTDATE)'
      ''
      'DECLARE @STARTDATE DATETIME'
      
        'SET @STARTDATE = CAST(@MONTH AS VARCHAR(2))+'#39'/01/'#39'+ CAST(@YEAR A' +
        'S VARCHAR(4))'
      ''
      'DECLARE @ENDDATE DATETIME'
      'SET @ENDDATE = @REPORTDATE'
      ''
      'DECLARE @WORKDAYS FLOAT'
      'DECLARE @CURRENTDAY FLOAT '
      'DECLARE @EOM DATETIME'
      ''
      
        'SET @EOM = DATEADD(DAY, -1,DATEADD(QUARTER, 1, DATETRUNC(QUARTER' +
        ', @REPORTDATE)))'
      ''
      'SELECT @CURRENTDAY = COUNT(CalendarDays)'
      'FROM Calendar'#9
      
        'WHERE CalendarDays BETWEEN @STARTDATE AND @ENDDATE AND PCTOffice' +
        'Schedule = '#39'Workday'#39
      ''
      'SELECT @WORKDAYS = COUNT(CalendarDays)'
      'FROM Calendar'#9
      
        'WHERE CalendarDays BETWEEN @STARTDATE AND @EOM AND PCTOfficeSche' +
        'dule = '#39'Workday'#39
      ''
      
        'SELECT CAST( ROUND((@CURRENTDAY / @WORKDAYS ) * 100,0) AS VARCHA' +
        'R(10) ) AS PercOfQuarter')
    Left = 232
    Top = 162
    ParamData = <
      item
        Name = 'REPORTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
end
