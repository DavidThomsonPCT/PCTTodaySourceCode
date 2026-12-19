inherited frmPDSPLReport: TfrmPDSPLReport
  Left = 1980
  Top = 25
  Caption = 'PDS P&L Report'
  ClientHeight = 710
  ClientWidth = 1684
  Position = poMainFormCenter
  WindowState = wsMaximized
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 691
    Width = 1684
  end
  object cxTabControl1: TcxTabControl [1]
    Left = 0
    Top = 41
    Width = 1684
    Height = 24
    Align = alTop
    TabOrder = 1
    Properties.CustomButtons.Buttons = <>
    Properties.TabIndex = 0
    Properties.Tabs.Strings = (
      'Date Range - By Week'
      'Date Range - By Month'
      'Date Range - By Quarter'
      'Date Range - By Year')
    OnChange = cxTabControl1Change
    ExplicitWidth = 658
    ClientRectBottom = 24
    ClientRectLeft = 4
    ClientRectRight = 1680
    ClientRectTop = 24
  end
  object grdPDSPL: TcxGrid [2]
    Left = 0
    Top = 65
    Width = 1684
    Height = 626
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
    ExplicitWidth = 658
    ExplicitHeight = 274
    object tvPDSPL: TcxGridDBTableView
      OnMouseDown = tvPDSPLMouseDown
      OnMouseMove = tvPDSPLMouseMove
      FilterBox.Visible = fvAlways
      OnCellDblClick = tvPDSPLCellDblClick
      OnEditing = tvPDSPLEditing
      DataController.DataSource = dsPDSPL
      DataController.KeyFieldNames = 'KeyField'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvPDSPLJobNum
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLLessDiscount
        end
        item
          Format = ',0.00%;(,0.00%)'
          Kind = skAverage
          Position = spFooter
          Column = tvPDSPLMargin
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLProductAmount
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLLessDiscount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLInstallAmount
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLTotalCost
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLProductPOCount
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLProductPOCost
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLInstallPOCount
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLInstallPOCost
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLGrossProfit
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLFreightAmout
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLSalesTaxAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLSalesTaxCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLDiscountAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLPOInstallCostIn
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLPOInstallIn
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLFinalizedAmount
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLTotalPOCount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLPOTotalCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLCalcSalesTaxAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLSalesTaxCalcSalesTax
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvPDSPLJobNum
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Column = tvPDSPLLessDiscount
        end
        item
          Format = ',0.00%;(,0.00%)'
          Kind = skAverage
          Column = tvPDSPLMargin
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSPLProductAmount
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Column = tvPDSPLLessDiscount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSPLInstallAmount
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Column = tvPDSPLTotalCost
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = tvPDSPLProductPOCount
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Column = tvPDSPLProductPOCost
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = tvPDSPLInstallPOCount
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Column = tvPDSPLInstallPOCost
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Column = tvPDSPLGrossProfit
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSPLFreightAmout
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSPLSalesTaxAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSPLSalesTaxCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSPLDiscountAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSPLPOInstallCostIn
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvPDSPLPOInstallIn
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Column = tvPDSPLFinalizedAmount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvPDSPLTotalPOCount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSPLPOTotalCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSPLCalcSalesTaxAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSPLSalesTaxCalcSalesTax
        end>
      DataController.Summary.OnAfterSummary = tvPDSPLDataControllerSummaryAfterSummary
      DataController.OnCompare = tvPDSPLDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsBehavior.ColumnHeaderHints = False
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmPDSPLReport.styOddRow
      OnCustomDrawColumnHeader = tvPDSPLCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvPDSPLCustomDrawGroupCell
      object tvPDSPLKeyField: TcxGridDBColumn
        Caption = 'Key Field'
        DataBinding.FieldName = 'KeyField'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 45
      end
      object tvPDSPLProductID: TcxGridDBColumn
        Caption = 'Product ID'
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPDSPLJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvPDSPLProductLineID: TcxGridDBColumn
        Caption = 'Product LineID'
        DataBinding.FieldName = 'ProductLineID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPDSPLProductLineOrder: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLineOrder'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 85
      end
      object tvPDSPLProductLine: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLine'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Styles.OnGetContentStyle = tvPDSPLProductLineStylesGetContentStyle
        Width = 105
      end
      object tvPDSPLJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvPDSPLPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 30
      end
      object tvPDSPLContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvPDSPLJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvPDSPLStreetNum: TcxGridDBColumn
        Caption = 'Street #'
        DataBinding.FieldName = 'Street_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPDSPLStreetName: TcxGridDBColumn
        Caption = 'Street Name'
        DataBinding.FieldName = 'Street_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvPDSPLJob_Location: TcxGridDBColumn
        Caption = 'Job Location / City'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvPDSPLZip: TcxGridDBColumn
        DataBinding.FieldName = 'Zip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPDSPLSSJobDescription: TcxGridDBColumn
        Caption = 'Product Job Description'
        DataBinding.FieldName = 'ProductJobDescription'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvPDSPLPCTJobRep: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'PCTJobRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvPDSPLSSSalesRep: TcxGridDBColumn
        Caption = 'Product Sales Rep'
        DataBinding.FieldName = 'ProductSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPDSPLAccruedDate: TcxGridDBColumn
        Caption = 'Accrued Date'
        DataBinding.FieldName = 'AccruedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 70
      end
      object tvPDSPLFinalizedAmount: TcxGridDBColumn
        Caption = 'Finalized Amount'
        DataBinding.FieldName = 'FinalizedAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 90
      end
      object tvPDSPLAutoAccruedDate: TcxGridDBColumn
        Caption = 'Auto Accrued Month'
        DataBinding.FieldName = 'AutoAccruedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/yyyy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPDSPLInstalledDate: TcxGridDBColumn
        Caption = 'Install Complete Date'
        DataBinding.FieldName = 'InstalledDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPDSPLLessDiscount: TcxGridDBColumn
        Caption = 'Finalized Amount'
        DataBinding.FieldName = 'LessDiscount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '$,0.00;($,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvPDSPLProductAmount: TcxGridDBColumn
        Caption = 'Product Amount'
        DataBinding.FieldName = 'ProductAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPDSPLFreightAmout: TcxGridDBColumn
        Caption = 'Freight Amout'
        DataBinding.FieldName = 'FreightAmout'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvPDSPLSalesTaxAmount: TcxGridDBColumn
        Caption = 'Sales Tax Amount'
        DataBinding.FieldName = 'SalesTaxAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvPDSPLSalesTaxCalcSalesTax: TcxGridDBColumn
        Caption = 'Sales Tax - Calc Sales Tax'
        DataBinding.ValueType = 'Float'
        DataBinding.Expression = #1'[Sales Tax Amount]-[Calc Sales Tax Amount]'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvPDSPLInstallAmount: TcxGridDBColumn
        Caption = 'Sub Labor Cost'
        DataBinding.FieldName = 'InstallAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPDSPLTotalCost: TcxGridDBColumn
        Caption = 'Total Cost'
        DataBinding.FieldName = 'TotalCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '$,0.00;($,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvPDSPLPOTotalCost: TcxGridDBColumn
        Caption = 'Total PO Cost'
        DataBinding.FieldName = 'POTotalCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvPDSPLTotalPOCount: TcxGridDBColumn
        Caption = 'Total PO Count'
        DataBinding.FieldName = 'TotalPOCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPDSPLProductPOCount: TcxGridDBColumn
        Caption = 'Material PO Count'
        DataBinding.FieldName = 'POProductCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = ',0;(,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvPDSPLProductPOCost: TcxGridDBColumn
        Caption = 'Material PO Cost'
        DataBinding.FieldName = 'POProductCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '$,0.00;($,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPDSPLDiscountAmount: TcxGridDBColumn
        Caption = 'Discount Amount'
        DataBinding.FieldName = 'DiscountAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object tvPDSPLSalesTaxCost: TcxGridDBColumn
        Caption = 'Sales Tax Amount'
        DataBinding.FieldName = 'SalesTaxAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvPDSPLCalcSalesTaxAmount: TcxGridDBColumn
        Caption = 'Calc Sales Tax Amount'
        DataBinding.FieldName = 'CalcSalesTaxAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvPDSPLEstimatedCombinedRate: TcxGridDBColumn
        Caption = 'Tax Rate'
        DataBinding.FieldName = 'TaxRate'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 5
        Properties.DisplayFormat = ',0.00000;(,0.00000)'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvPDSPLInstallPOCount: TcxGridDBColumn
        Caption = 'Sub Labor PO Count'
        DataBinding.FieldName = 'POInstallCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvPDSPLInstallPOCost: TcxGridDBColumn
        Caption = 'Sub Labor PO Cost'
        DataBinding.FieldName = 'POInstallCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '$,0.00;($,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPDSPLGrossProfit: TcxGridDBColumn
        Caption = 'Gross Profit'
        DataBinding.FieldName = 'GrossProfit'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0.00;($,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvPDSPLMargin: TcxGridDBColumn
        DataBinding.FieldName = 'Margin'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = ',0.00%;(,0.00%)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvPDSPLMarginStylesGetContentStyle
        Width = 60
      end
      object tvPDSPLPOInstallIn: TcxGridDBColumn
        Caption = 'In House Labor PO Count'
        DataBinding.FieldName = 'POInstallCountIn'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvPDSPLPOInstallCostIn: TcxGridDBColumn
        Caption = 'In House Labor Cost'
        DataBinding.FieldName = 'POInstallCostIn'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPDSPLSummedCost: TcxGridDBColumn
        Caption = 'Summed Cost'
        DataBinding.FieldName = 'SummedCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',#;(,#)'
        Properties.ReadOnly = False
        Visible = False
        OnGetDisplayText = tvPDSPLSummedCostGetDisplayText
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvPDSPLSummedMargin: TcxGridDBColumn
        Caption = 'Summed Margin'
        DataBinding.FieldName = 'SummedMargin'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',#.#'
        Visible = False
        OnGetDisplayText = tvPDSPLSummedMarginGetDisplayText
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvPDSPLComments: TcxGridDBColumn
        Caption = 'Margin Comments'
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvPDSPLJobFolderLink: TcxGridDBColumn
        Caption = 'Job Folder Link'
        DataBinding.FieldName = 'JobFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
    end
    object lvPDSPL: TcxGridLevel
      GridView = tvPDSPL
    end
  end
  object pnlToolBar: TPanel [3]
    Left = 0
    Top = 0
    Width = 1684
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 3
    ExplicitWidth = 658
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 516
      Height = 38
      Align = alNone
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmPDSPLReport.imgList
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
        OnClick = PCTPrintPreview1Click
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
        GridLink = grdPDSPL
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPDSPL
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
        ImageIndex = 18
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
      object lblDateRange: TcxLabel
        Left = 391
        Top = 0
        AutoSize = False
        Caption = 'Start Date: 1/1/2007 '
        ParentColor = False
        Style.Color = clBtnFace
        Style.LookAndFeel.Kind = lfUltraFlat
        StyleDisabled.LookAndFeel.Kind = lfUltraFlat
        StyleFocused.LookAndFeel.Kind = lfUltraFlat
        StyleHot.LookAndFeel.Kind = lfUltraFlat
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        TabOrder = 0
        Height = 38
        Width = 117
        AnchorX = 450
        AnchorY = 19
      end
      object ToolButton7: TToolButton
        Left = 508
        Top = 0
        Width = 8
        Caption = 'ToolButton7'
        ImageIndex = 11
        Style = tbsSeparator
      end
    end
    object Panel1: TPanel
      Left = 1466
      Top = 1
      Width = 217
      Height = 39
      Align = alRight
      Caption = 'Products P&&L'
      Color = clActiveCaption
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -27
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 1
      ExplicitLeft = 440
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 682
    Top = 6
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 770
    Top = 6
  end
  inherited tmrCheckUpdate: TTimer
    Left = 594
    Top = 6
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdPDSPL
    PopupMenus = <>
    Left = 220
    Top = 172
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 220
    Top = 227
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdPDSPL
      PageNumberFormat = pnfNumeral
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
      ReportDocument.CreationDate = 45204.575266759260000000
      ShrinkToPageWidth = True
      TimeFormat = 0
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 856
    Top = 4
  end
  object popWindowShipped: TPopupMenu
    Images = imgLstSortGlyphs
    Left = 226
    Top = 294
    object GroupByDayMeet: TMenuItem
      Caption = 'Group By Day'
      Checked = True
      ImageIndex = 0
      OnClick = GroupByDayMeetClick
    end
    object GroupByWeekMeet: TMenuItem
      Caption = 'Group By Week'
      ImageIndex = 1
      OnClick = GroupByWeekMeetClick
    end
    object GroupByMonthMeet: TMenuItem
      Caption = 'Group By Month'
      ImageIndex = 2
      OnClick = GroupByMonthMeetClick
    end
    object GroupByQuarterMeet: TMenuItem
      Caption = 'Group By Quarter'
      ImageIndex = 4
      OnClick = GroupByQuarterMeetClick
    end
    object GroupYearMeet: TMenuItem
      Caption = 'Group By Year'
      ImageIndex = 3
      OnClick = GroupYearMeetClick
    end
  end
  object imgLstSortGlyphs: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 22544608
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
  object dsPDSPL: TDataSource
    DataSet = qryPDSPL
    Left = 536
    Top = 328
  end
  object cxHintStyleController1: TcxHintStyleController
    HintStyleClassName = 'TcxHintStyle'
    HintStyle.CaptionFont.Charset = DEFAULT_CHARSET
    HintStyle.CaptionFont.Color = clWindowText
    HintStyle.CaptionFont.Height = -12
    HintStyle.CaptionFont.Name = 'Segoe UI'
    HintStyle.CaptionFont.Style = []
    HintStyle.Font.Charset = DEFAULT_CHARSET
    HintStyle.Font.Color = clWindowText
    HintStyle.Font.Height = -12
    HintStyle.Font.Name = 'Segoe UI'
    HintStyle.Font.Style = []
    Left = 64
    Top = 424
  end
  object qryPDSPL: TFDQuery
    Connection = dmPDSPLReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @REVCOST TABLE (JobID INT'
      #9',ID INT'
      '    ,FinalizedAmount MONEY'
      #9',ProductAmount MONEY'
      #9',SalesTax MONEY'
      #9',CalcSalesTax MONEY'
      #9',TaxRate FLOAT'
      '    ,InstallAmount MONEY'
      #9',DiscountAmount MONEY'
      #9',POCost MONEY '
      #9',POProductCost MONEY'
      #9',POInstallCost MONEY'
      #9',POInstallCostIn MONEY'
      #9',POProduct INT'
      #9',POInstall INT'
      #9',POInstallIn INT'
      #9',CostDate DATETIME'
      #9',DateIssued DATETIME'
      #9',OrderCompleteDate DATETIME'
      #9',ShippedDate DATETIME'
      #9',InstalledDate DATETIME'
      #9',Description VARCHAR(200)'
      #9',SalesRep VARCHAR(30)'
      #9',ProductLine VARCHAR(50)'
      #9',ProductLineID INT'
      #9',AccruedDate DATETIME)'
      ''
      '/* ---------------------------------------------------- */'
      '/* -----Sales------------------------------------------ */'
      '/* ---------------------------------------------------- */'
      
        'INSERT INTO @REVCOST (JobID,ID,FinalizedAmount,ProductAmount,Sal' +
        'esTax,CalcSalesTax,TaxRate,InstallAmount,DiscountAmount,OrderCom' +
        'pleteDate,ShippedDate,InstalledDate,Description,SalesRep,Product' +
        'Line,ProductLineID,AccruedDate)'
      'SELECT '
      #9' AJ.JobID'
      #9',AJ.ID AS CounterTopID'
      '    ,AJ.Finalized_Amount'
      #9',AJ.ProductAmount'
      #9',AJ.SalesTaxAmount'
      
        #9',CASE WHEN TR.EstimatedCombinedRate IS NOT NULL THEN TR.Estimat' +
        'edCombinedRate * AJ.ProductAmount END AS CalcSalesTax'
      #9',TR.EstimatedCombinedRate'
      '    ,AJ.InstallAmount'
      #9',AJ.DiscountAmount'
      #9',AJ.OrderComplete_Date AS OrderCompleteDate'
      #9',AJ.DeliveryInstall_Complete AS ShippedDate'
      #9',AJ.InstallInspected_Complete AS InstalledDate'
      #9',CAST(AJ.Description AS VARCHAR(200)) AS Description'
      #9',AJ.SalesRep'
      #9','#39'1 - Appliance'#39' AS ProductLine'
      #9',2 AS ProductLineID'
      #9',AJ.InstallInspected_Complete AS AccruedDate'
      'FROM Appliance_Jobs AJ'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = AJ.JobID'
      #9'OUTER APPLY ('
      #9#9'SELECT TOP 1 EstimatedCombinedRate'
      #9#9'FROM TaxRates t'
      #9#9'WHERE t.ZipCode = LEFT(CTL.Zip,5)'
      
        #9#9'  AND CAST(t.ImportedDate AS DATE) <= CAST(AJ.DeliveryInstall_' +
        'Complete AS DATE)'
      #9#9'ORDER BY t.ImportedDate DESC'
      #9') TR'#9
      'WHERE AJ.InstallInspected_Complete IS NOT NULL'
      ''
      
        'INSERT INTO @REVCOST (JobID,ID,FinalizedAmount,ProductAmount,Sal' +
        'esTax,CalcSalesTax,TaxRate,InstallAmount,DiscountAmount,OrderCom' +
        'pleteDate,ShippedDate,InstalledDate,Description,SalesRep,Product' +
        'Line,ProductLineID,AccruedDate)'
      'SELECT '
      #9' JobID'
      #9',ID AS CounterTopID'
      '    ,Finalized_Amount'
      #9',ProductAmount'
      #9',0'
      #9',0'
      #9',0'
      '    ,InstallAmount'
      #9',DiscountAmount'
      #9',OrderComplete_Date AS OrderCompleteDate'
      #9',DeliveryInstall_Complete AS ShippedDate'
      #9',InstallInspected_Complete AS InstalledDate'
      #9',CAST(Description AS VARCHAR(200)) AS Description'
      #9',SalesRep'
      #9','#39'2 - Solid Surface'#39' AS ProductLine'
      #9',3 AS ProductLineID'
      #9',InstallInspected_Complete AS AccruedDate'
      'FROM CounterTop_Jobs'
      'WHERE InstallInspected_Complete IS NOT NULL'
      ''
      
        'INSERT INTO @REVCOST (JobID,ID,FinalizedAmount,ProductAmount,Sal' +
        'esTax,CalcSalesTax,TaxRate,InstallAmount,DiscountAmount,OrderCom' +
        'pleteDate,ShippedDate,InstalledDate,Description,SalesRep,Product' +
        'Line,ProductLineID,AccruedDate)'
      'SELECT '
      #9' JobID'
      #9',ID AS TileID'
      '    ,Finalized_Amount'
      #9',ProductAmount'
      #9',0'
      #9',0'
      #9',0'
      '    ,InstallAmount'
      #9',DiscountAmount'
      #9',OrderComplete_Date AS OrderCompleteDate'
      #9',DeliveryInstall_Complete AS ShippedDate'
      #9',InstallInspected_Complete AS InstalledDate'
      #9',CAST(Description AS VARCHAR(200)) AS Description'
      #9',SalesRep'
      #9','#39'3 - Tile'#39' AS ProductLine'
      #9',5 AS ProductLineID'
      #9',InstallInspected_Complete AS AccruedDate'
      'FROM Tile_Jobs'
      'WHERE InstallInspected_Complete IS NOT NULL'
      ''
      
        'INSERT INTO @REVCOST (JobID,ID,FinalizedAmount,ProductAmount,Sal' +
        'esTax,CalcSalesTax,TaxRate,InstallAmount,DiscountAmount,OrderCom' +
        'pleteDate,ShippedDate,InstalledDate,Description,SalesRep,Product' +
        'Line,ProductLineID,AccruedDate)'
      'SELECT '
      #9' JobID'
      #9',ID AS WoodID'
      '    ,Finalized_Amount'
      #9',ProductAmount'
      #9',0'
      #9',0'
      #9',0'
      '    ,InstallAmount'
      #9',DiscountAmount'
      #9',OrderComplete_Date AS OrderCompleteDate'
      #9',DeliveryInstall_Complete AS ShippedDate'
      #9',InstallInspected_Complete AS InstalledDate'
      #9',CAST(Description AS VARCHAR(200)) AS Description'
      #9',SalesRep'
      #9','#39'4 - Wood'#39' AS ProductLine'
      #9',6 AS ProductLineID'
      #9',InstallInspected_Complete AS AccruedDate'
      'FROM Wood_Jobs'
      'WHERE InstallInspected_Complete IS NOT NULL'
      ''
      
        'INSERT INTO @REVCOST (JobID,ID,FinalizedAmount,ProductAmount,Sal' +
        'esTax,CalcSalesTax,TaxRate,InstallAmount,DiscountAmount,OrderCom' +
        'pleteDate,ShippedDate,InstalledDate,Description,SalesRep,Product' +
        'Line,ProductLineID,AccruedDate)'
      'SELECT '
      #9' JobID'
      #9',ID AS CarpetID'
      '    ,Finalized_Amount'
      #9',ProductAmount'
      #9',0'
      #9',0'
      #9',0'
      '    ,InstallAmount'
      #9',DiscountAmount'
      #9',OrderComplete_Date AS OrderCompleteDate'
      #9',DeliveryInstall_Complete AS ShippedDate'
      #9',InstallInspected_Complete AS InstalledDate'
      #9',CAST(Description AS VARCHAR(200)) AS Description'
      #9',SalesRep'
      #9','#39'5 - Carpet'#39' AS ProductLine'
      #9',7 AS ProductLineID'
      #9',InstallInspected_Complete AS AccruedDate'
      'FROM Carpet_Jobs'
      'WHERE InstallInspected_Complete IS NOT NULL'
      ''
      
        'INSERT INTO @REVCOST (JobID,ID,FinalizedAmount,ProductAmount,Sal' +
        'esTax,CalcSalesTax,InstallAmount,TaxRate,DiscountAmount,OrderCom' +
        'pleteDate,ShippedDate,InstalledDate,Description,SalesRep,Product' +
        'Line,ProductLineID,AccruedDate)'
      'SELECT '
      #9' WJ.JobID'
      #9',WJ.ID AS WindowID'
      '    ,WJ.Finalized_Amount'
      #9',WJ.ProductAmount'
      #9',WJ.SalesTaxAmount'
      
        #9',CASE WHEN TR.EstimatedCombinedRate IS NOT NULL THEN TR.Estimat' +
        'edCombinedRate * WJ.ProductAmount END AS CalcSalesTax'
      #9',TR.EstimatedCombinedRate'
      '    ,WJ.InstallAmount'
      #9',WJ.DiscountAmount'
      #9',WJ.OrderComplete_Date AS OrderCompleteDate'
      #9',WJ.DeliveryInstall_Complete AS ShippedDate'
      #9',WJ.InstallInspected_Complete AS InstalledDate'
      #9',CAST(WJ.Description AS VARCHAR(200)) AS Description'
      #9',WJ.SalesRep'
      #9','#39'7 - Window Covering'#39' AS ProductLine'
      #9',8 AS ProductLineID'
      #9',WJ.InstallInspected_Complete AS AccruedDate'
      'FROM Window_Jobs WJ'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = WJ.JobID'
      #9'OUTER APPLY ('
      #9#9'SELECT TOP 1 EstimatedCombinedRate'
      #9#9'FROM TaxRates t'
      #9#9'WHERE t.ZipCode = LEFT(CTL.Zip,5)'
      
        #9#9'  AND CAST(t.ImportedDate AS DATE) <= CAST(WJ.DeliveryInstall_' +
        'Complete AS DATE)'
      #9#9'ORDER BY t.ImportedDate DESC'
      #9') TR'
      'WHERE WJ.InstallInspected_Complete IS NOT NULL'
      ''
      
        'INSERT INTO @REVCOST (JobID,ID,FinalizedAmount,ProductAmount,Sal' +
        'esTax,CalcSalesTax,TaxRate,InstallAmount,DiscountAmount,OrderCom' +
        'pleteDate,ShippedDate,InstalledDate,Description,SalesRep,Product' +
        'Line,ProductLineID,AccruedDate)'
      'SELECT '
      #9' JobID'
      #9',ID AS DesignID'
      '    ,Finalized_Amount'
      #9',ProductAmount'
      #9',0'
      #9',0'
      #9',0'
      '    ,InstallAmount'
      #9',DiscountAmount'
      #9',OrderComplete_Date AS OrderCompleteDate'
      #9',DeliveryInstall_Complete AS ShippedDate'
      #9',InstallInspected_Complete AS InstalledDate'
      #9',CAST(Description AS VARCHAR(200)) AS Description'
      #9',SalesRep'
      #9','#39'6 - Design Services'#39' AS ProductLine'
      #9',9 AS ProductLineID'
      #9',InstallInspected_Complete AS AccruedDate'
      'FROM Design_Jobs'
      'WHERE InstallInspected_Complete IS NOT NULL'
      ''
      '/* --------------------------------------------------- */'
      '/* -----Cost------------------------------------------ */'
      '/* --------------------------------------------------- */'
      
        'INSERT INTO @REVCOST (JobID,ID,POCost,POProductCost,POInstallCos' +
        't,POInstallCostIn,POProduct,POInstall,POInstallIn,CostDate,DateI' +
        'ssued,OrderCompleteDate,ShippedDate,InstalledDate,Description,Sa' +
        'lesRep,ProductLine,ProductLineID,AccruedDate,SalesTax,CalcSalesT' +
        'ax,TaxRate)'
      'SELECT '
      #9'PO.JobID'
      #9',AJ.ID AS CounterTopID'
      #9',PO.Amount AS POCost '
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN PO.Amount END AS POProd' +
        'uctCost'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) <> 14' +
        '8 THEN PO.Amount END AS POInstallCost'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148' +
        ' THEN PO.Amount END AS POInstallCostIn'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0  END AS POProd' +
        'uct'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) <> 14' +
        '8 THEN 1 ELSE 0 END AS POInstall'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148' +
        ' THEN 1 ELSE 0 END AS POInstallIn'
      #9',CostDate'
      #9',Date_Issued'
      #9',OrderComplete_Date AS OrderCompleteDate'
      #9',DeliveryInstall_Complete AS ShippedDate'
      #9',InstallInspected_Complete AS InstalledDate'
      #9',CAST(AJ.Description AS VARCHAR(200))'
      #9',SalesRep'
      #9','#39'1 - Appliance'#39' AS ProductLine'
      #9',2 AS ProductLineID'
      #9',CostDate AS AccruedDate'
      #9',0,0'
      #9',TR.EstimatedCombinedRate AS TaxRate'
      'FROM _MTO_PurchaseOrders PO'
      
        #9'INNER JOIN Appliance_Jobs AJ ON AJ.JobID = PO.JobID AND AJ.Inst' +
        'allInspected_Complete IS NOT NULL'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = AJ.JobID'
      #9'LEFT OUTER JOIN dbo.ProductWorkOrders WO ON WO.ID = PO.WOID'
      #9'OUTER APPLY ('
      #9#9'SELECT TOP 1 EstimatedCombinedRate'
      #9#9'FROM TaxRates t'
      #9#9'WHERE t.ZipCode = LEFT(CTL.Zip,5)'
      
        #9#9'  AND CAST(t.ImportedDate AS DATE) <= CAST(AJ.DeliveryInstall_' +
        'Complete AS DATE)'
      #9#9'ORDER BY t.ImportedDate DESC'
      #9') TR'
      
        'WHERE PO.ProductLineID = 2 AND PO.CancelledDate IS NULL AND ISNU' +
        'LL(WO.TypeID,0) <> 3'
      ''
      
        'INSERT INTO @REVCOST (JobID,ID,POCost,POProductCost,POInstallCos' +
        't,POInstallCostIn,POProduct,POInstall,POInstallIn,CostDate,DateI' +
        'ssued,OrderCompleteDate,ShippedDate,InstalledDate,Description,Sa' +
        'lesRep,ProductLine,ProductLineID,AccruedDate,SalesTax,CalcSalesT' +
        'ax,TaxRate)'
      'SELECT '
      #9'PO.JobID'
      #9',AJ.ID AS CounterTopID'
      #9',PO.Amount AS POCost '
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN PO.Amount END AS POProd' +
        'uctCost'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND VendorID <> 148  THEN PO' +
        '.Amount END AS POInstallCost'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND VendorID = 148  THEN PO.' +
        'Amount END AS POInstallCostIn'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0  END AS POProd' +
        'uct'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND VendorID <> 148 THEN 1 E' +
        'LSE 0 END AS POInstall'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND VendorID = 148 THEN 1 EL' +
        'SE 0 END AS POInstallIn'
      #9',CostDate'
      #9',Date_Issued'
      #9',OrderComplete_Date AS OrderCompleteDate'
      #9',DeliveryInstall_Complete AS ShippedDate'
      #9',InstallInspected_Complete AS InstalledDate'
      #9',CAST(AJ.Description AS VARCHAR(200))'
      #9',SalesRep'
      #9','#39'2 - Solid Surface'#39' AS ProductLine'
      #9',3 AS ProductLineID'
      #9',CostDate AS AccruedDate'
      #9',0,0,0'
      'FROM _MTO_PurchaseOrders PO'
      
        #9'INNER JOIN CounterTop_Jobs AJ ON AJ.JobID = PO.JobID AND AJ.Ins' +
        'tallInspected_Complete IS NOT NULL'
      #9'LEFT OUTER JOIN dbo.ProductWorkOrders WO ON WO.ID = PO.WOID'
      
        'WHERE PO.ProductLineID = 3 AND PO.CancelledDate IS NULL AND ISNU' +
        'LL(WO.TypeID,0) <> 3'
      ''
      
        'INSERT INTO @REVCOST (JobID,ID,POCost,POProductCost,POInstallCos' +
        't,POInstallCostIn,POProduct,POInstall,POInstallIn,CostDate,DateI' +
        'ssued,OrderCompleteDate,ShippedDate,InstalledDate,Description,Sa' +
        'lesRep,ProductLine,ProductLineID,AccruedDate,SalesTax,CalcSalesT' +
        'ax,TaxRate)'
      'SELECT '
      #9'PO.JobID'
      #9',AJ.ID AS TileID'
      #9',PO.Amount AS POCost '
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN PO.Amount END AS POProd' +
        'uctCost'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) <> 14' +
        '8 THEN PO.Amount END AS POInstallCost'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148' +
        ' THEN PO.Amount END AS POInstallCostIn'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0  END AS POProd' +
        'uct'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) <> 14' +
        '8 THEN 1 ELSE 0 END AS POInstall'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148' +
        ' THEN 1 ELSE 0 END AS POInstallIn'
      #9',CostDate'
      #9',Date_Issued'
      #9',OrderComplete_Date AS OrderCompleteDate'
      #9',DeliveryInstall_Complete AS ShippedDate'
      #9',InstallInspected_Complete AS InstalledDate'
      #9',CAST(AJ.Description AS VARCHAR(200))'
      #9',SalesRep'
      #9','#39'3 - Tile'#39' AS ProductLine'
      #9',5 AS ProductLineID'
      #9',CostDate AS AccruedDate'
      #9',0,0,0'
      'FROM _MTO_PurchaseOrders PO'
      
        #9'INNER JOIN Tile_Jobs AJ ON AJ.JobID = PO.JobID AND InstallInspe' +
        'cted_Complete IS NOT NULL'
      #9'LEFT OUTER JOIN dbo.ProductWorkOrders WO ON WO.ID = PO.WOID'
      
        'WHERE PO.ProductLineID = 5 AND PO.CancelledDate IS NULL AND ISNU' +
        'LL(WO.TypeID,0) <> 3'
      ''
      ''
      
        'INSERT INTO @REVCOST (JobID,ID,POCost,POProductCost,POInstallCos' +
        't,POInstallCostIn,POProduct,POInstall,POInstallIn,CostDate,DateI' +
        'ssued,OrderCompleteDate,ShippedDate,InstalledDate,Description,Sa' +
        'lesRep,ProductLine,ProductLineID,AccruedDate,SalesTax,CalcSalesT' +
        'ax,TaxRate)'
      'SELECT '
      #9'PO.JobID'
      #9',AJ.ID AS TileID'
      #9',PO.Amount AS POCost '
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN PO.Amount END AS POProd' +
        'uctCost'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) <> 14' +
        '8 THEN PO.Amount END AS POInstallCost'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148' +
        ' THEN PO.Amount END AS POInstallCostIn'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0  END AS POProd' +
        'uct'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) <> 14' +
        '8 THEN 1 ELSE 0 END AS POInstall'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148' +
        ' THEN 1 ELSE 0 END AS POInstallIn'
      #9',CostDate'
      #9',Date_Issued'
      #9',OrderComplete_Date AS OrderCompleteDate'
      #9',DeliveryInstall_Complete AS ShippedDate'
      #9',InstallInspected_Complete AS InstalledDate'
      #9',CAST(AJ.Description AS VARCHAR(200))'
      #9',SalesRep'
      #9','#39'4 - Wood'#39' AS ProductLine'
      #9',6 AS ProductLineID'
      #9',CostDate AS AccruedDate'
      #9',0,0,0'
      'FROM _MTO_PurchaseOrders PO'
      
        #9'INNER JOIN Wood_Jobs AJ ON AJ.JobID = PO.JobID AND InstallInspe' +
        'cted_Complete IS NOT NULL'
      #9'LEFT OUTER JOIN dbo.ProductWorkOrders WO ON WO.ID = PO.WOID'
      
        'WHERE PO.ProductLineID = 6 AND PO.CancelledDate IS NULL AND ISNU' +
        'LL(WO.TypeID,0) <> 3'
      ''
      
        'INSERT INTO @REVCOST (JobID,ID,POCost,POProductCost,POInstallCos' +
        't,POInstallCostIn,POProduct,POInstall,POInstallIn,CostDate,DateI' +
        'ssued,OrderCompleteDate,ShippedDate,InstalledDate,Description,Sa' +
        'lesRep,ProductLine,ProductLineID,AccruedDate,SalesTax,CalcSalesT' +
        'ax,TaxRate)'
      'SELECT '
      #9'PO.JobID'
      #9',AJ.ID AS TileID'
      #9',PO.Amount AS POCost '
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN PO.Amount END AS POProd' +
        'uctCost'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) <> 14' +
        '8 THEN PO.Amount END AS POInstallCost'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148' +
        ' THEN PO.Amount END AS POInstallCostIn'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0  END AS POProd' +
        'uct'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) <> 14' +
        '8 THEN 1 ELSE 0 END AS POInstall'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148' +
        ' THEN 1 ELSE 0 END AS POInstallIn'
      #9',CostDate'
      #9',Date_Issued'
      #9',OrderComplete_Date AS OrderCompleteDate'
      #9',DeliveryInstall_Complete AS ShippedDate'
      #9',InstallInspected_Complete AS InstalledDate'
      #9',CAST(AJ.Description AS VARCHAR(200))'
      #9',SalesRep'
      #9','#39'5 - Carpet'#39' AS ProductLine'
      #9',7 AS ProductLineID'
      #9',CostDate AS AccruedDate'
      #9',0,0,0'
      'FROM _MTO_PurchaseOrders PO'
      
        #9'INNER JOIN Carpet_Jobs AJ ON AJ.JobID = PO.JobID AND InstallIns' +
        'pected_Complete IS NOT NULL'
      #9'LEFT OUTER JOIN dbo.ProductWorkOrders WO ON WO.ID = PO.WOID'
      
        'WHERE PO.ProductLineID = 7 AND PO.CancelledDate IS NULL AND ISNU' +
        'LL(WO.TypeID,0) <> 3'
      ''
      
        'INSERT INTO @REVCOST (JobID,ID,POCost,POProductCost,POInstallCos' +
        't,POInstallCostIn,POProduct,POInstall,POInstallIn,CostDate,DateI' +
        'ssued,OrderCompleteDate,ShippedDate,InstalledDate,Description,Sa' +
        'lesRep,ProductLine,ProductLineID,AccruedDate,SalesTax,CalcSalesT' +
        'ax,TaxRate)'
      'SELECT '
      #9'PO.JobID'
      #9',AJ.ID AS ProductID'
      #9',PO.Amount AS POCost '
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN PO.Amount END AS POProd' +
        'uctCost'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) <> 14' +
        '8 THEN PO.Amount END AS POInstallCost'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148' +
        ' THEN PO.Amount END AS POInstallCostIn'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0  END AS POProd' +
        'uct'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) <> 14' +
        '8 THEN 1 ELSE 0 END AS POInstall'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148' +
        ' THEN 1 ELSE 0 END AS POInstallIn'
      #9',CostDate'
      #9',Date_Issued'
      #9',OrderComplete_Date AS OrderCompleteDate'
      #9',DeliveryInstall_Complete AS ShippedDate'
      #9',InstallInspected_Complete AS InstalledDate'
      #9',CAST(AJ.Description AS VARCHAR(200))'
      #9',SalesRep'
      #9','#39'7 - Window Covering'#39' AS ProductLine'
      #9',8 AS ProductLineID'
      #9',CostDate AS AccruedDate'
      #9',0,0,0'
      'FROM _MTO_PurchaseOrders PO'
      
        #9'INNER JOIN Window_Jobs AJ ON AJ.JobID = PO.JobID AND InstallIns' +
        'pected_Complete IS NOT NULL'
      #9'LEFT OUTER JOIN dbo.ProductWorkOrders WO ON WO.ID = PO.WOID'
      
        'WHERE PO.ProductLineID = 8 AND PO.CancelledDate IS NULL AND ISNU' +
        'LL(WO.TypeID,0) <> 3'
      ''
      
        'INSERT INTO @REVCOST (JobID,ID,POCost,POProductCost,POInstallCos' +
        't,POInstallCostIn,POProduct,POInstall,POInstallIn,CostDate,DateI' +
        'ssued,OrderCompleteDate,ShippedDate,InstalledDate,Description,Sa' +
        'lesRep,ProductLine,ProductLineID,AccruedDate,SalesTax,CalcSalesT' +
        'ax,TaxRate)'
      'SELECT '
      #9'PO.JobID'
      #9',AJ.ID AS ProductID'
      #9',PO.Amount AS POCost '
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN PO.Amount END AS POProd' +
        'uctCost'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) <> 14' +
        '8 THEN PO.Amount END AS POInstallCost'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148' +
        ' THEN PO.Amount END AS POInstallCostIn'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0  END AS POProd' +
        'uct'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) <> 14' +
        '8 THEN 1 ELSE 0 END AS POInstall'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148' +
        ' THEN 1 ELSE 0 END AS POInstallIn'
      #9',CostDate'
      #9',Date_Issued'
      #9',OrderComplete_Date AS OrderCompleteDate'
      #9',DeliveryInstall_Complete AS ShippedDate'
      #9',InstallInspected_Complete AS InstalledDate'
      #9',CAST(AJ.Description AS VARCHAR(200))'
      #9',SalesRep'
      #9','#39'6 - Design Services'#39' AS ProductLine'
      #9',9 AS ProductLineID'
      #9',CostDate AS AccruedDate'
      #9',0,0,0'
      'FROM _MTO_PurchaseOrders PO'
      
        #9'INNER JOIN Design_Jobs AJ ON AJ.JobID = PO.JobID AND InstallIns' +
        'pected_Complete IS NOT NULL'
      #9'LEFT OUTER JOIN dbo.ProductWorkOrders WO ON WO.ID = PO.WOID'
      
        'WHERE PO.ProductLineID = 9 AND PO.CancelledDate IS NULL AND ISNU' +
        'LL(WO.TypeID,0) <> 3'
      ''
      'SELECT *'
      
        #9',CASE WHEN PRT.FinalizedAmount <> 0 THEN RevSummedCost ELSE 0 E' +
        'ND AS SummedCost'
      
        #9',CASE WHEN PRT.FinalizedAmount <> 0 THEN ((PRT.FinalizedAmount ' +
        '- RevSummedCost)/PRT.FinalizedAmount) * 100 ELSE 0 END AS Summed' +
        'Margin'
      'FROM'
      #9'(SELECT'
      
        #9#9'CAST(JD.ID AS VARCHAR(10)) + CAST(RC.ID AS VARCHAR(10)) AS Key' +
        'Field'
      #9#9',JD.ID AS JobID'
      
        #9#9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10)' +
        ') ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumP' +
        'art'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',JD.Contractor'
      #9#9',JD.Job_Name'
      #9#9',JD.Job_Location'
      #9#9',CTL.Street_Num'
      #9#9',CTL.Street_Name'
      #9#9',JD.Sales_Initial AS PCTJobRep'
      #9#9',JD.PDSSalesRep AS PDSJobRep'
      #9#9',JD.JobFolderLink'
      #9#9',RC.ID'
      #9#9',RC.Description AS ProductJobDescription'
      #9#9',RC.SalesRep AS ProductSalesRep'
      #9#9',RC.ProductLine'
      #9#9',RC.ProductLineID'
      #9#9',RC.InstalledDate'
      #9#9'--,RC.CostDate'
      #9#9',CASE '
      #9#9#9'WHEN RC.ProductLineID = 3 THEN '#39'1 - '#39' + RC.ProductLine '
      #9#9#9'WHEN RC.ProductLineID = 5 THEN '#39'2 - '#39' + RC.ProductLine '
      #9#9#9'WHEN RC.ProductLineID = 6 THEN '#39'3 - '#39' + RC.ProductLine '
      #9#9#9'WHEN RC.ProductLineID = 7 THEN '#39'4 - '#39' + RC.ProductLine '
      #9#9#9'WHEN RC.ProductLineID = 8 THEN '#39'5 - '#39' + RC.ProductLine '
      #9#9#9'WHEN RC.ProductLineID = 9 THEN '#39'6 - '#39' + RC.ProductLine '
      #9#9' END AS ProdictLineSort'
      #9#9',CASE '
      
        #9#9#9'WHEN RC.ProductLineID = 3 THEN CAST(SSMC.Comments AS VARCHAR(' +
        '200)) '
      
        #9#9#9'WHEN RC.ProductLineID = 5 THEN CAST(TMC.Comments AS VARCHAR(2' +
        '00)) '
      
        #9#9#9'WHEN RC.ProductLineID = 6 THEN CAST(WMC.Comments AS VARCHAR(2' +
        '00)) '
      
        #9#9#9'WHEN RC.ProductLineID = 7 THEN CAST(CMC.Comments AS VARCHAR(2' +
        '00)) '
      
        #9#9#9'WHEN RC.ProductLineID = 8 THEN CAST(WCMC.Comments AS VARCHAR(' +
        '200)) '
      
        #9#9#9'WHEN RC.ProductLineID = 9 THEN CAST(DMC.Comments AS VARCHAR(2' +
        '00)) '
      #9#9'END AS Comments'
      #9#9',CTL.Zip'
      #9#9',ISNULL(RC.TaxRate,0) AS TaxRate'
      #9#9',SUM(RC.FinalizedAmount) AS FinalizedAmount'
      #9#9',SUM(RC.ProductAmount) AS ProductAmount'
      #9#9',SUM(RC.InstallAmount) AS InstallAmout'
      #9#9',SUM(RC.SalesTax) AS SalesTaxAmount'
      #9#9',SUM(RC.CalcSalesTax) AS CalcSalesTaxAmount'
      #9#9',SUM(RC.DiscountAmount) AS DiscountAmount'
      
        #9#9',SUM(ISNULL(RC.FinalizedAmount,0)-ISNULL(RC.DiscountAmount,0))' +
        ' AS LessDiscount'
      #9#9',SUM(RC.POCost) AS POTotalCost'
      #9#9',SUM(RC.POProductCost) AS POProductCost'
      #9#9',SUM(RC.POInstallCost) AS POInstallCost'
      #9#9',SUM(RC.POInstallCostIn) AS POInstallCostIn'
      
        #9#9',SUM(ISNULL(RC.POProductCost,0)+ISNULL(RC.POInstallCost,0)+ISN' +
        'ULL(RC.SalesTax,0)) AS TotalCost'
      '   '#9#9',SUM(RC.POProduct) AS POProductCount'
      #9#9',SUM(RC.POInstall) AS POInstallCount'
      #9#9',SUM(RC.POInstallIn) AS POInstallCountIn'
      #9#9',SUM(RC.POProduct+RC.POInstall) AS TotalPOCount'
      
        #9#9',SUM((ISNULL(RC.FinalizedAmount,0)-ISNULL(RC.DiscountAmount,0)' +
        ')-(ISNULL(RC.POProductCost,0)+ISNULL(RC.POInstallCost,0)+ISNULL(' +
        'RC.SalesTax,0))) AS GrossProfit'
      
        #9#9',(CASE WHEN SUM(RC.FinalizedAmount - ISNULL(RC.DiscountAmount,' +
        '0)) <> 0 THEN ((ISNULL(SUM(RC.FinalizedAmount),0) - (ISNULL(SUM(' +
        'RC.POProductCost),0) + ISNULL(SUM(RC.POInstallCost),0)+ISNULL(SU' +
        'M(SalesTax),0)))) / '
      
        #9#9#9'SUM(RC.FinalizedAmount - ISNULL(RC.DiscountAmount,0)) ELSE 0 ' +
        'END) * 100 AS Margin'
      ''
      #9#9',CAST(RIGHT('#39'00'#39'+CAST(MONTH('
      #9#9#9'CASE'
      #9#9#9#9'WHEN CostDate IS NOT NULL THEN CostDate'
      
        #9#9#9#9'WHEN CostDate IS NULL AND CAST(ISNULL(DateIssued,0) AS DATE)' +
        ' <= CAST(ISNULL(InstalledDate,0) AS DATE) THEN InstalledDate'
      #9#9#9'END) AS VARCHAR(2)),2) +'#39'/01/'#39'+ RIGHT('#39'0000'#39'+CAST(YEAR('
      #9#9#9'CASE'
      #9#9#9#9'WHEN CostDate IS NOT NULL THEN CostDate'
      
        #9#9#9#9'WHEN CostDate IS NULL AND CAST(ISNULL(DateIssued,0) AS DATE)' +
        ' <= CAST(ISNULL(InstalledDate,0) AS DATE) THEN InstalledDate'
      #9#9#9'END) AS VARCHAR(4)),4) AS DATETIME) AS AutoAccruedDate'
      ''
      #9#9',CASE'
      #9#9#9#9'WHEN CostDate IS NOT NULL THEN CostDate'
      
        #9#9#9#9'WHEN CostDate IS NULL AND CAST(ISNULL(DateIssued,0) AS DATE)' +
        ' <= CAST(ISNULL(InstalledDate,0) AS DATE) THEN InstalledDate '
      #9#9' END AS AccruedDate'
      ''
      
        #9#9',(SELECT SUM(ISNULL(R1.POProductCost,0))+SUM(ISNULL(R1.POInsta' +
        'llCost,0)) FROM @REVCOST R1 WHERE R1.JobID = JD.ID AND R1.Produc' +
        'tLineID = RC.ProductLineID) AS RevSummedCost'
      #9'FROM @REVCOST RC'
      #9#9'INNER JOIN PCJobData JD On JD.ID = RC.JobID'
      #9#9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      
        #9#9'LEFT OUTER JOIN CounterTopMarginComments SSMC ON SSMC.CounterT' +
        'opID = RC.ID AND RC.ProductLineID = 3'
      
        #9#9'LEFT OUTER JOIN TileMarginComments TMC ON TMC.TileID = RC.ID A' +
        'ND RC.ProductLineID = 5'
      
        #9#9'LEFT OUTER JOIN WoodMarginComments WMC ON WMC.WoodID = RC.ID A' +
        'ND RC.ProductLineID = 6'
      
        #9#9'LEFT OUTER JOIN CarpetMarginComments CMC ON CMC.CarpetID = RC.' +
        'ID AND RC.ProductLineID = 7'
      
        #9#9'LEFT OUTER JOIN WindowMarginComments WCMC ON WCMC.WindowID = R' +
        'C.ID AND RC.ProductLineID = 8'
      
        #9#9'LEFT OUTER JOIN DesignMarginComments DMC ON DMC.DesignID = RC.' +
        'ID AND RC.ProductLineID = 9'
      #9#9'--LEFT OUTER JOIN TaxRates TR ON TR.ZipCode = LEFT(CTL.Zip,5)'
      #9'WHERE CAST(RIGHT('#39'00'#39'+CAST(MONTH('
      #9#9#9'CASE'
      #9#9#9#9'WHEN CostDate IS NOT NULL THEN CostDate'
      
        #9#9#9#9'WHEN CostDate IS NULL AND CAST(ISNULL(DateIssued,0) AS DATE)' +
        ' <= CAST(ISNULL(InstalledDate,0) AS DATE) THEN InstalledDate'
      #9#9#9'END) AS VARCHAR(2)),2) +'#39'/01/'#39'+ RIGHT('#39'0000'#39'+CAST(YEAR('
      #9#9#9'CASE'
      #9#9#9#9'WHEN CostDate IS NOT NULL THEN CostDate'
      
        #9#9#9#9'WHEN CostDate IS NULL AND CAST(ISNULL(DateIssued,0) AS DATE)' +
        ' <= CAST(ISNULL(InstalledDate,0) AS DATE)  THEN InstalledDate'
      #9#9#9'END) AS VARCHAR(4)),4) AS DATETIME) IS NOT NULL'
      #9'GROUP BY'
      #9#9'CAST(JD.ID AS VARCHAR(10)) + CAST(RC.ID AS VARCHAR(10))'
      #9#9',JD.ID'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',JD.Contractor'
      #9#9',JD.Job_Name'
      #9#9',JD.Job_Location'
      #9#9',CTL.Street_Num'
      #9#9',CTL.Street_Name'
      #9#9',JD.Sales_Initial'
      #9#9',JD.PDSSalesRep'
      #9#9',JD.JobFolderLink'
      #9#9',RC.ID'
      #9#9',RC.Description'
      #9#9',RC.SalesRep'
      #9#9',RC.ProductLine'
      #9#9',RC.ProductLineID'
      #9#9',RC.InstalledDate'
      #9#9',CTL.Zip'
      #9#9',RC.TaxRate'
      #9#9',CASE '
      
        #9#9#9'WHEN RC.ProductLineID = 3 THEN CAST(SSMC.Comments AS VARCHAR(' +
        '200)) '
      
        #9#9#9'WHEN RC.ProductLineID = 5 THEN CAST(TMC.Comments AS VARCHAR(2' +
        '00)) '
      
        #9#9#9'WHEN RC.ProductLineID = 6 THEN CAST(WMC.Comments AS VARCHAR(2' +
        '00)) '
      
        #9#9#9'WHEN RC.ProductLineID = 7 THEN CAST(CMC.Comments AS VARCHAR(2' +
        '00)) '
      
        #9#9#9'WHEN RC.ProductLineID = 8 THEN CAST(WCMC.Comments AS VARCHAR(' +
        '200)) '
      
        #9#9#9'WHEN RC.ProductLineID = 9 THEN CAST(DMC.Comments AS VARCHAR(2' +
        '00)) '
      #9#9'END'
      #9#9',CAST(RIGHT('#39'00'#39'+CAST(MONTH('
      #9#9#9'CASE'
      #9#9#9#9'WHEN CostDate IS NOT NULL THEN CostDate'
      
        #9#9#9#9'WHEN CostDate IS NULL AND CAST(ISNULL(DateIssued,0) AS DATE)' +
        ' <= CAST(ISNULL(InstalledDate,0) AS DATE) THEN InstalledDate'
      #9#9#9'END) AS VARCHAR(2)),2) +'#39'/01/'#39'+ RIGHT('#39'0000'#39'+CAST(YEAR('
      #9#9#9'CASE'
      #9#9#9#9'WHEN CostDate IS NOT NULL THEN CostDate'
      
        #9#9#9#9'WHEN CostDate IS NULL AND CAST(ISNULL(DateIssued,0) AS DATE)' +
        ' <= CAST(ISNULL(InstalledDate,0) AS DATE) THEN InstalledDate'
      #9#9#9'END) AS VARCHAR(4)),4) AS DATETIME)'
      ''
      #9#9',CASE'
      #9#9#9#9'WHEN CostDate IS NOT NULL THEN CostDate'
      
        #9#9#9#9'WHEN CostDate IS NULL AND CAST(ISNULL(DateIssued,0) AS DATE)' +
        ' <= CAST(ISNULL(InstalledDate,0) AS DATE) THEN InstalledDate '
      #9#9' END'
      #9') AS PRT'
      ''
      #9)
    Left = 536
    Top = 272
  end
end
