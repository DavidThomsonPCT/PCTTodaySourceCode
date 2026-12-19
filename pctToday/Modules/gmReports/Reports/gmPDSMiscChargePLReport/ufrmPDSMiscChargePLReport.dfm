inherited frmPDSMiscChargePLReport: TfrmPDSMiscChargePLReport
  Left = 1980
  Top = 25
  Caption = 'PDS Misc Charge P&L Report'
  Position = poMainFormCenter
  WindowState = wsMaximized
  TextHeight = 13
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
      'Date Range - By Month'
      'Date Range - By Quarter'
      'Date Range - By Year')
    OnChange = cxTabControl1Change
    ExplicitWidth = 1159
    ClientRectBottom = 24
    ClientRectLeft = 4
    ClientRectRight = 654
    ClientRectTop = 24
  end
  object grdPDSPL: TcxGrid [2]
    Left = 0
    Top = 65
    Width = 658
    Height = 274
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
    ExplicitWidth = 1159
    ExplicitHeight = 676
    object tvPDSPL: TcxGridDBTableView
      OnMouseDown = tvPDSPLMouseDown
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
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLFinalizedAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLProductAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLFinalizedAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLInstallAmount
        end
        item
          Format = '$,0;($,0)'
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
          Format = '$,0;($,0)'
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
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLInstallPOCost
        end
        item
          Format = '$,0;($,0)'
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
          Column = tvPDSPLMiscChargeTotal
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLOnSiteLaborCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLOnSiteMaterialCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLDeliveryCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLAdminCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLOffSiteLaborCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLOffSiteMaterial
        end
        item
          Format = '0.00%;(0.00%)'
          Kind = skAverage
          Position = spFooter
          Column = tvPDSPLMargin
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvPDSPLJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSPLFinalizedAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSPLProductAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSPLFinalizedAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSPLInstallAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSPLTotalCost
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = tvPDSPLProductPOCount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSPLProductPOCost
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = tvPDSPLInstallPOCount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSPLInstallPOCost
        end
        item
          Format = '$,0;($,0)'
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
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSPLMiscChargeTotal
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSPLOnSiteLaborCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSPLOnSiteMaterialCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSPLDeliveryCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSPLAdminCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSPLOffSiteLaborCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSPLOffSiteMaterial
        end
        item
          Format = '0.00%;(0.00%)'
          Kind = skAverage
          Column = tvPDSPLMargin
        end>
      DataController.Summary.OnAfterSummary = tvPDSPLDataControllerSummaryAfterSummary
      DataController.OnCompare = tvPDSPLDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmPDSMiscChargePLReport.styOddRow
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
        VisibleForCustomization = False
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
        Visible = False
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
      object tvPDSPLJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvPDSPLSSJobDescription: TcxGridDBColumn
        Caption = 'Work Order Description'
        DataBinding.FieldName = 'WODescription'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvPDSPLWOID: TcxGridDBColumn
        Caption = 'WO#'
        DataBinding.FieldName = 'WOID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
      end
      object tvPDSPLPCTJobRep: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'PCTJobRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 50
      end
      object tvPDSPLSSSalesRep: TcxGridDBColumn
        Caption = 'Product Sales Rep'
        DataBinding.FieldName = 'ProductSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvPDSPLAccruedDate: TcxGridDBColumn
        Caption = 'Accrued Month'
        DataBinding.FieldName = 'AccruedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/yyyy'
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 64
      end
      object tvPDSPLWOCompleteDate: TcxGridDBColumn
        Caption = 'WorkOrder Complete Date'
        DataBinding.FieldName = 'WOCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPDSPLMiscChargeTotal: TcxGridDBColumn
        Caption = 'Misc. Charge. Total'
        DataBinding.FieldName = 'MiscChargeTotal'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvPDSPLOnSiteLaborCost: TcxGridDBColumn
        Caption = 'On Site Labor Cost'
        DataBinding.FieldName = 'OnSiteLaborCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvPDSPLOnSiteMaterialCost: TcxGridDBColumn
        Caption = 'On Site Material Cost'
        DataBinding.FieldName = 'OnSiteMaterialCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvPDSPLDeliveryCost: TcxGridDBColumn
        Caption = 'Delivery Cost'
        DataBinding.FieldName = 'DeliveryCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvPDSPLAdminCost: TcxGridDBColumn
        Caption = 'Admin Cost'
        DataBinding.FieldName = 'AdminCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvPDSPLOffSiteLaborCost: TcxGridDBColumn
        Caption = 'Off Site Labor Cost'
        DataBinding.FieldName = 'OffSiteLaborCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvPDSPLOffSiteMaterial: TcxGridDBColumn
        Caption = 'Off Site Material'
        DataBinding.FieldName = 'OffSiteMaterial'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvPDSPLFinalizedAmount: TcxGridDBColumn
        Caption = 'Finalized Amount'
        DataBinding.FieldName = 'FinalizedAmount'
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
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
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
        Properties.DisplayFormat = '$,0;($,0)'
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
        Properties.DisplayFormat = '$,0;($,0)'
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
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPDSPLMargin: TcxGridDBColumn
        DataBinding.FieldName = 'Margin'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = ',0.00%;(,0.00%)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvPDSPLMarginStylesGetContentStyle
        Width = 60
      end
      object tvPDSPLMarginComments: TcxGridDBColumn
        Caption = 'Margin Comments'
        DataBinding.FieldName = 'MarginComments'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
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
    end
    object lvPDSPL: TcxGridLevel
      GridView = tvPDSPL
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
    ExplicitWidth = 1159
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
      Images = dmPDSMiscChargePLReport.imgList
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
      Left = 295
      Top = 1
      Width = 362
      Height = 39
      Align = alRight
      Caption = 'Products Misc Charge P&&L'
      Color = clActiveCaption
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -27
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 1
      ExplicitLeft = 796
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
      ReportDocument.CreationDate = 45139.286523136570000000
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
  object qryPDSPL: TADODataSet
    Connection = dmPDSMiscChargePLReport.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @REVCOST TABLE (JobID INT'#13#10#9',ID INT'#13#10'    ,FinalizedAmoun' +
      't MONEY'#13#10#9',ProductAmount MONEY'#13#10#9',SalesTax MONEY'#13#10'    ,InstallAm' +
      'ount MONEY'#13#10#9',DiscountAmount MONEY'#13#10#9',POCost MONEY '#13#10#9',POProduct' +
      'Cost MONEY'#13#10#9',POInstallCost MONEY'#13#10#9',POInstallCostIn MONEY'#13#10#9',PO' +
      'Product INT'#13#10#9',POInstall INT'#13#10#9',POInstallIn INT,CostDate DATETIM' +
      'E'#13#10#9',DateIssued DATETIME'#13#10#9',OrderCompleteDate DATETIME'#13#10#9',Shippe' +
      'dDate DATETIME'#13#10#9',WOCompleteDate DATETIME'#13#10#9',Description VARCHAR' +
      '(500)'#13#10#9',SalesRep VARCHAR(30)'#13#10#9',ProductLine VARCHAR(50)'#13#10#9',Prod' +
      'uctLineID INT'#13#10#9',AccruedDate DATETIME'#13#10#9',WOID INT'#13#10#9',OnSiteLabor' +
      'Cost MONEY'#13#10#9',OnSiteMaterialCost MONEY'#13#10#9',DeliveryCost MONEY'#13#10#9',' +
      'AdminCost MONEY'#13#10#9',OffSiteLaborCost MONEY'#13#10#9',OffSiteMaterial MON' +
      'EY'#13#10#9',MarkUp MONEY)'#13#10#13#10'/* --------------------------------------' +
      '-------------- */'#13#10'/* -----Sales--------------------------------' +
      '---------- */'#13#10'/* ----------------------------------------------' +
      '------ */'#13#10'INSERT INTO @REVCOST (JobID,ID,FinalizedAmount,Produc' +
      'tAmount,SalesTax,InstallAmount,DiscountAmount,OrderCompleteDate,' +
      'ShippedDate,WOCompleteDate,Description,SalesRep,ProductLine,Prod' +
      'uctLineID,AccruedDate,WOID)'#13#10'SELECT '#13#10#9' P.JobID'#13#10#9',P.ID AS Count' +
      'erTopID'#13#10'    ,P.Finalized_Amount'#13#10#9',P.ProductAmount'#13#10#9',P.SalesTa' +
      'xAmount'#13#10'    ,P.InstallAmount'#13#10#9',P.DiscountAmount'#13#10#9',P.OrderComp' +
      'lete_Date AS OrderCompleteDate'#13#10#9',P.DeliveryInstall_Complete AS ' +
      'ShippedDate'#13#10#9',WO.CompleteDate AS WOCompleteDate'#13#10#9',CAST(WO.Desc' +
      'ription AS VARCHAR(200)) AS Description'#13#10#9',P.SalesRep'#13#10#9','#39'1 - Ap' +
      'pliance'#39' AS ProductLine'#13#10#9',2 AS ProductLineID'#13#10#9',P.InstallInspec' +
      'ted_Complete AS AccruedDate'#13#10#9',WO.ID AS WOID'#13#10'FROM Appliance_Job' +
      's P'#13#10#9'INNER JOIN ProductWorkOrders WO ON WO.JobID = P.JobID AND ' +
      'WO.ProductLineID = 2 AND WO.ProductID = P.ID AND WO.TypeID = 3'#13#10 +
      #9'INNER JOIN ProductCosting PC ON PC.WOID = WO.ID'#13#10'WHERE InstallI' +
      'nspected_Complete IS NOT NULL'#13#10#13#10'INSERT INTO @REVCOST (JobID,ID,' +
      'FinalizedAmount,ProductAmount,SalesTax,InstallAmount,DiscountAmo' +
      'unt,OrderCompleteDate,ShippedDate,WOCompleteDate,Description,Sal' +
      'esRep,ProductLine,ProductLineID,AccruedDate,WOID)'#13#10'SELECT '#13#10#9' P.' +
      'JobID'#13#10#9',P.ID AS CounterTopID'#13#10'    ,P.Finalized_Amount'#13#10#9',P.Prod' +
      'uctAmount'#13#10#9',0'#13#10'    ,P.InstallAmount'#13#10#9',P.DiscountAmount'#13#10#9',P.Or' +
      'derComplete_Date AS OrderCompleteDate'#13#10#9',P.DeliveryInstall_Compl' +
      'ete AS ShippedDate'#13#10#9',WO.CompleteDate AS WOCompleteDate'#13#10#9',CAST(' +
      'WO.Description AS VARCHAR(200)) AS Description'#13#10#9',P.SalesRep'#13#10#9',' +
      #39'2 - Solid Surface'#39' AS ProductLine'#13#10#9',3 AS ProductLineID'#13#10#9',P.In' +
      'stallInspected_Complete AS AccruedDate'#13#10#9',WO.ID AS WOID'#13#10'FROM Co' +
      'unterTop_Jobs P'#13#10#9'INNER JOIN ProductWorkOrders WO ON WO.JobID = ' +
      'P.JobID AND WO.ProductLineID = 3 AND WO.ProductID = P.ID AND WO.' +
      'TypeID = 3'#13#10#9'INNER JOIN ProductCosting PC ON PC.WOID = WO.ID'#13#10'WH' +
      'ERE P.InstallInspected_Complete IS NOT NULL'#13#10#13#10'INSERT INTO @REVC' +
      'OST (JobID,ID,FinalizedAmount,ProductAmount,SalesTax,InstallAmou' +
      'nt,DiscountAmount,OrderCompleteDate,ShippedDate,WOCompleteDate,D' +
      'escription,SalesRep,ProductLine,ProductLineID,AccruedDate,WOID)'#13 +
      #10'SELECT '#13#10#9' P.JobID'#13#10#9',P.ID AS TileID'#13#10'    ,P.Finalized_Amount'#13#10 +
      #9',P.ProductAmount'#13#10#9',0'#13#10'    ,P.InstallAmount'#13#10#9',P.DiscountAmount' +
      #13#10#9',P.OrderComplete_Date AS OrderCompleteDate'#13#10#9',P.DeliveryInsta' +
      'll_Complete AS ShippedDate'#13#10#9',WO.CompleteDate AS WOCompleteDate'#13 +
      #10#9',CAST(WO.Description AS VARCHAR(200)) AS Description'#13#10#9',P.Sale' +
      'sRep'#13#10#9','#39'3 - Tile'#39' AS ProductLine'#13#10#9',5 AS ProductLineID'#13#10#9',P.Ins' +
      'tallInspected_Complete AS AccruedDate'#13#10#9',WO.ID AS WOID'#13#10'FROM Til' +
      'e_Jobs P'#13#10#9'INNER JOIN ProductWorkOrders WO ON WO.JobID = P.JobID' +
      ' AND WO.ProductLineID = 5 AND WO.ProductID = P.ID AND WO.TypeID ' +
      '= 3'#13#10#9'INNER JOIN ProductCosting PC ON PC.WOID = WO.ID'#13#10'WHERE P.I' +
      'nstallInspected_Complete IS NOT NULL'#13#10#13#10'INSERT INTO @REVCOST (Jo' +
      'bID,ID,FinalizedAmount,ProductAmount,SalesTax,InstallAmount,Disc' +
      'ountAmount,OrderCompleteDate,ShippedDate,WOCompleteDate,Descript' +
      'ion,SalesRep,ProductLine,ProductLineID,AccruedDate,WOID)'#13#10'SELECT' +
      ' '#13#10#9' P.JobID'#13#10#9',P.ID AS WoodID'#13#10'    ,P.Finalized_Amount'#13#10#9',P.Pro' +
      'ductAmount'#13#10#9',0'#13#10'    ,P.InstallAmount'#13#10#9',P.DiscountAmount'#13#10#9',P.O' +
      'rderComplete_Date AS OrderCompleteDate'#13#10#9',P.DeliveryInstall_Comp' +
      'lete AS ShippedDate'#13#10#9',WO.CompleteDate AS WOCompleteDate'#13#10#9',CAST' +
      '(WO.Description AS VARCHAR(200)) AS Description'#13#10#9',P.SalesRep'#13#10#9 +
      ','#39'4 - Wood'#39' AS ProductLine'#13#10#9',6 AS ProductLineID'#13#10#9',P.InstallIns' +
      'pected_Complete AS AccruedDate'#13#10#9',WO.ID AS WOID'#13#10'FROM Wood_Jobs ' +
      'P'#13#10#9'INNER JOIN ProductWorkOrders WO ON WO.JobID = P.JobID AND WO' +
      '.ProductLineID = 6 AND WO.ProductID = P.ID AND WO.TypeID = 3'#13#10#9'I' +
      'NNER JOIN ProductCosting PC ON PC.WOID = WO.ID'#13#10'WHERE P.InstallI' +
      'nspected_Complete IS NOT NULL'#13#10#13#10'INSERT INTO @REVCOST (JobID,ID,' +
      'FinalizedAmount,ProductAmount,SalesTax,InstallAmount,DiscountAmo' +
      'unt,OrderCompleteDate,ShippedDate,WOCompleteDate,Description,Sal' +
      'esRep,ProductLine,ProductLineID,AccruedDate,WOID)'#13#10'SELECT '#13#10#9' P.' +
      'JobID'#13#10#9',P.ID AS CarpetID'#13#10'    ,P.Finalized_Amount'#13#10#9',P.ProductA' +
      'mount'#13#10#9',0'#13#10'    ,P.InstallAmount'#13#10#9',P.DiscountAmount'#13#10#9',P.OrderC' +
      'omplete_Date AS OrderCompleteDate'#13#10#9',P.DeliveryInstall_Complete ' +
      'AS ShippedDate'#13#10#9',WO.CompleteDate AS WOCompleteDate'#13#10#9',CAST(WO.D' +
      'escription AS VARCHAR(200)) AS Description'#13#10#9',P.SalesRep'#13#10#9','#39'5 -' +
      ' Carpet'#39' AS ProductLine'#13#10#9',7 AS ProductLineID'#13#10#9',P.InstallInspec' +
      'ted_Complete AS AccruedDate'#13#10#9',WO.ID AS WOID'#13#10'FROM Carpet_Jobs P' +
      #13#10#9'INNER JOIN ProductWorkOrders WO ON WO.JobID = P.JobID AND WO.' +
      'ProductLineID = 7 AND WO.ProductID = P.ID AND WO.TypeID = 3'#13#10#9'IN' +
      'NER JOIN ProductCosting PC ON PC.WOID = WO.ID'#13#10'WHERE P.InstallIn' +
      'spected_Complete IS NOT NULL'#13#10#13#10'INSERT INTO @REVCOST (JobID,ID,F' +
      'inalizedAmount,ProductAmount,SalesTax,InstallAmount,DiscountAmou' +
      'nt,OrderCompleteDate,ShippedDate,WOCompleteDate,Description,Sale' +
      'sRep,ProductLine,ProductLineID,AccruedDate,WOID)'#13#10'SELECT '#13#10#9' P.J' +
      'obID'#13#10#9',P.ID AS DesignID'#13#10'    ,P.Finalized_Amount'#13#10#9',P.ProductAm' +
      'ount'#13#10#9',0'#13#10'    ,P.InstallAmount'#13#10#9',P.DiscountAmount'#13#10#9',P.OrderCo' +
      'mplete_Date AS OrderCompleteDate'#13#10#9',P.DeliveryInstall_Complete A' +
      'S ShippedDate'#13#10#9',WO.CompleteDate AS WOCompleteDate'#13#10#9',CAST(WO.De' +
      'scription AS VARCHAR(200)) AS Description'#13#10#9',P.SalesRep'#13#10#9','#39'6 - ' +
      'Design Services'#39' AS ProductLine'#13#10#9',9 AS ProductLineID'#13#10#9',P.Insta' +
      'llInspected_Complete AS AccruedDate'#13#10#9',WO.ID AS WOID'#13#10'FROM Desig' +
      'n_Jobs P'#13#10#9'INNER JOIN ProductWorkOrders WO ON WO.JobID = P.JobID' +
      ' AND WO.ProductLineID = 9 AND WO.ProductID = P.ID AND WO.TypeID ' +
      '= 3'#13#10#9'INNER JOIN ProductCosting PC ON PC.WOID = WO.ID'#13#10'WHERE P.I' +
      'nstallInspected_Complete IS NOT NULL'#13#10#13#10'INSERT INTO @REVCOST (Jo' +
      'bID,ID,FinalizedAmount,ProductAmount,SalesTax,InstallAmount,Disc' +
      'ountAmount,OrderCompleteDate,ShippedDate,WOCompleteDate,Descript' +
      'ion,SalesRep,ProductLine,ProductLineID,AccruedDate,WOID)'#13#10'SELECT' +
      ' '#13#10#9' P.JobID'#13#10#9',P.ID AS WindowID'#13#10'    ,P.Finalized_Amount'#13#10#9',P.P' +
      'roductAmount'#13#10#9',P.SalesTaxAmount'#13#10'    ,P.InstallAmount'#13#10#9',P.Disc' +
      'ountAmount'#13#10#9',P.OrderComplete_Date AS OrderCompleteDate'#13#10#9',P.Del' +
      'iveryInstall_Complete AS ShippedDate'#13#10#9',WO.CompleteDate AS WOCom' +
      'pleteDate'#13#10#9',CAST(WO.Description AS VARCHAR(200)) AS Description' +
      #13#10#9',P.SalesRep'#13#10#9','#39'7 - Window Covering'#39' AS ProductLine'#13#10#9',8 AS P' +
      'roductLineID'#13#10#9',P.InstallInspected_Complete AS AccruedDate'#13#10#9',WO' +
      '.ID AS WOID'#13#10'FROM Window_Jobs P'#13#10#9'INNER JOIN ProductWorkOrders W' +
      'O ON WO.JobID = P.JobID AND WO.ProductLineID = 8 AND WO.ProductI' +
      'D = P.ID AND WO.TypeID = 3'#13#10#9'INNER JOIN ProductCosting PC ON PC.' +
      'WOID = WO.ID'#13#10'WHERE P.InstallInspected_Complete IS NOT NULL'#13#10#13#10'/' +
      '* --------------------------------------------------- */'#13#10'/* ---' +
      '--Cost------------------------------------------ */'#13#10'/* --------' +
      '------------------------------------------- */'#13#10'INSERT INTO @REV' +
      'COST (JobID,ID,POCost,POProductCost,POInstallCost,POInstallCostI' +
      'n,POProduct,POInstall,POInstallIn,CostDate,DateIssued,OrderCompl' +
      'eteDate,ShippedDate,WOCompleteDate,Description,SalesRep,ProductL' +
      'ine,ProductLineID,AccruedDate,WOID)'#13#10'SELECT '#13#10#9'PO.JobID'#13#10#9',P.ID ' +
      'AS CounterTopID'#13#10#9',PO.Amount AS POCost '#13#10#9',CASE WHEN ISNULL(Inst' +
      'allPO,0) = 0 THEN PO.Amount END AS POProductCost'#13#10#9',CASE WHEN IS' +
      'NULL(InstallPO,0) = 1 AND ISNULL(VendorID, 0) <> 148  THEN PO.Am' +
      'ount END AS POInstallCost'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 A' +
      'ND ISNULL(VendorID, 0) = 148  THEN PO.Amount END AS POInstallCos' +
      'tIn'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0  END AS P' +
      'OProduct'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorI' +
      'D, 0) <> 148 THEN 1 ELSE 0 END AS POInstall'#13#10#9',CASE WHEN ISNULL(' +
      'InstallPO,0) = 1 AND ISNULL(VendorID, 0) = 148 THEN 1 ELSE 0 END' +
      ' AS POInstallIn'#13#10#9',PO.CostDate'#13#10#9',PO.Date_Issued'#13#10#9',P.OrderCompl' +
      'ete_Date AS OrderCompleteDate'#13#10#9',P.DeliveryInstall_Complete AS S' +
      'hippedDate'#13#10#9',WO.CompleteDate AS WOCompleteDate'#13#10#9',CAST(WO.Descr' +
      'iption AS VARCHAR(200))'#13#10#9',P.SalesRep'#13#10#9','#39'1 - Appliance'#39' AS Prod' +
      'uctLine'#13#10#9',2 AS ProductLineID'#13#10#9',WO.CompleteDate AS AccruedDate'#13 +
      #10#9',WO.ID AS WOID'#13#10'FROM ProductWorkOrders WO '#13#10#9'INNER JOIN Produc' +
      'tCosting PC ON PC.WOID = WO.ID'#13#10#9'INNER JOIN Appliance_Jobs P ON ' +
      'P.JobID = WO.JobID'#13#10#9'INNER JOIN ProductWOType WT ON WT.ID = WO.T' +
      'ypeID AND WO.TypeID = 3'#13#10#9'LEFT OUTER JOIN _MTO_PurchaseOrders PO' +
      ' ON PO.JobID = WO.JobID AND PO.ProductLineID = WO.ProductLineID ' +
      'AND PO.WOID = WO.ID AND PO.CancelledDate IS NULL'#13#10'WHERE WO.Produ' +
      'ctLineID = 2'#13#10#13#10'INSERT INTO @REVCOST (JobID,ID,POCost,POProductC' +
      'ost,POInstallCost,POInstallCostIn,POProduct,POInstall,POInstallI' +
      'n,CostDate,DateIssued,OrderCompleteDate,ShippedDate,WOCompleteDa' +
      'te,Description,SalesRep,ProductLine,ProductLineID,AccruedDate,WO' +
      'ID)'#13#10'SELECT '#13#10#9'PO.JobID'#13#10#9',P.ID AS CounterTopID'#13#10#9',PO.Amount AS ' +
      'POCost '#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN PO.Amount END ' +
      'AS POProductCost'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL' +
      '(VendorID, 0) <> 148  THEN PO.Amount END AS POInstallCost'#13#10#9',CAS' +
      'E WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID, 0) = 148  TH' +
      'EN PO.Amount END AS POInstallCostIn'#13#10#9',CASE WHEN ISNULL(InstallP' +
      'O,0) = 0 THEN 1 ELSE 0  END AS POProduct'#13#10#9',CASE WHEN ISNULL(Ins' +
      'tallPO,0) = 1 AND ISNULL(VendorID, 0) <> 148 THEN 1 ELSE 0 END A' +
      'S POInstall'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(Vend' +
      'orID, 0) = 148 THEN 1 ELSE 0 END AS POInstallIn'#13#10#9',PO.CostDate'#13#10 +
      #9',PO.Date_Issued'#13#10#9',P.OrderComplete_Date AS OrderCompleteDate'#13#10#9 +
      ',P.DeliveryInstall_Complete AS ShippedDate'#13#10#9',WO.CompleteDate AS' +
      ' WOCompleteDate'#13#10#9',CAST(WO.Description AS VARCHAR(200))'#13#10#9',Sales' +
      'Rep'#13#10#9','#39'2 - Solid Surface'#39' AS ProductLine'#13#10#9',3 AS ProductLineID'#13 +
      #10#9',PO.CompleteDate AS AccruedDate'#13#10#9',WO.ID AS WOID'#13#10'FROM _MTO_Pu' +
      'rchaseOrders PO'#13#10#9'INNER JOIN CounterTop_Jobs P ON P.JobID = PO.J' +
      'obID AND P.InstallInspected_Complete IS NOT NULL'#13#10#9'INNER JOIN Pr' +
      'oductWorkOrders WO ON WO.ID = PO.WOID'#13#10#9'INNER JOIN ProductWOType' +
      ' WT ON WT.ID = WO.TypeID AND WO.TypeID = 3'#13#10#9'INNER JOIN ProductC' +
      'osting PC ON PC.WOID = WO.ID'#13#10'WHERE PO.ProductLineID = 3 AND PO.' +
      'CancelledDate IS NULL'#13#10#13#10'INSERT INTO @REVCOST (JobID,ID,POCost,P' +
      'OProductCost,POInstallCost,POInstallCostIn,POProduct,POInstall,P' +
      'OInstallIn,CostDate,DateIssued,OrderCompleteDate,ShippedDate,WOC' +
      'ompleteDate,Description,SalesRep,ProductLine,ProductLineID,Accru' +
      'edDate,WOID)'#13#10'SELECT '#13#10#9'PO.JobID'#13#10#9',P.ID AS TileID'#13#10#9',PO.Amount ' +
      'AS POCost '#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN PO.Amount E' +
      'ND AS POProductCost'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISN' +
      'ULL(VendorID, 0) <> 148  THEN PO.Amount END AS POInstallCost'#13#10#9',' +
      'CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID, 0) = 148 ' +
      ' THEN PO.Amount END AS POInstallCostIn'#13#10#9',CASE WHEN ISNULL(Insta' +
      'llPO,0) = 0 THEN 1 ELSE 0  END AS POProduct'#13#10#9',CASE WHEN ISNULL(' +
      'InstallPO,0) = 1 AND ISNULL(VendorID, 0) <> 148 THEN 1 ELSE 0 EN' +
      'D AS POInstall'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(V' +
      'endorID, 0) = 148 THEN 1 ELSE 0 END AS POInstallIn'#13#10#9',PO.CostDat' +
      'e'#13#10#9',PO.Date_Issued'#13#10#9',P.OrderComplete_Date AS OrderCompleteDate' +
      #13#10#9',P.DeliveryInstall_Complete AS ShippedDate'#13#10#9',WO.CompleteDate' +
      ' AS WOCompleteDate'#13#10#9',CAST(WO.Description AS VARCHAR(200))'#13#10#9',P.' +
      'SalesRep'#13#10#9','#39'3 - Tile'#39' AS ProductLine'#13#10#9',5 AS ProductLineID'#13#10#9',W' +
      'O.CompleteDate AS AccruedDate'#13#10#9',WO.ID AS WOID'#13#10'FROM _MTO_Purcha' +
      'seOrders PO'#13#10#9'INNER JOIN Tile_Jobs P ON P.JobID = PO.JobID AND I' +
      'nstallInspected_Complete IS NOT NULL'#13#10#9'INNER JOIN ProductWorkOrd' +
      'ers WO ON WO.ID = PO.WOID'#13#10#9'INNER JOIN ProductWOType WT ON WT.ID' +
      ' = WO.TypeID AND WO.TypeID = 3'#13#10#9'INNER JOIN ProductCosting PC ON' +
      ' PC.WOID = WO.ID'#13#10'WHERE PO.ProductLineID = 5 AND PO.CancelledDat' +
      'e IS NULL'#13#10#13#10'INSERT INTO @REVCOST (JobID,ID,POCost,POProductCost' +
      ',POInstallCost,POInstallCostIn,POProduct,POInstall,POInstallIn,C' +
      'ostDate,DateIssued,OrderCompleteDate,ShippedDate,WOCompleteDate,' +
      'Description,SalesRep,ProductLine,ProductLineID,AccruedDate,WOID)' +
      #13#10'SELECT '#13#10#9'PO.JobID'#13#10#9',P.ID AS TileID'#13#10#9',PO.Amount AS POCost '#13#10 +
      #9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN PO.Amount END AS POProd' +
      'uctCost'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID' +
      ',0) <> 148  THEN PO.Amount END AS POInstallCost'#13#10#9',CASE WHEN ISN' +
      'ULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148  THEN PO.Amoun' +
      't END AS POInstallCostIn'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 0 TH' +
      'EN 1 ELSE 0  END AS POProduct'#13#10#9',CASE WHEN ISNULL(InstallPO,0) =' +
      ' 1 AND ISNULL(VendorID,0) <> 148 THEN 1 ELSE 0 END AS POInstall'#13 +
      #10#9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) = 14' +
      '8 THEN 1 ELSE 0 END AS POInstallIn'#13#10#9',PO.CostDate'#13#10#9',PO.Date_Iss' +
      'ued'#13#10#9',P.OrderComplete_Date AS OrderCompleteDate'#13#10#9',P.DeliveryIn' +
      'stall_Complete AS ShippedDate'#13#10#9',WO.CompleteDate AS WOCompleteDa' +
      'te'#13#10#9',CAST(WO.Description AS VARCHAR(200))'#13#10#9',P.SalesRep'#13#10#9','#39'4 -' +
      ' Wood'#39' AS ProductLine'#13#10#9',6 AS ProductLineID'#13#10#9',WO.CompleteDate A' +
      'S AccruedDate'#13#10#9',WO.ID AS WOID'#13#10'FROM _MTO_PurchaseOrders PO'#13#10#9'IN' +
      'NER JOIN Wood_Jobs P ON P.JobID = PO.JobID AND InstallInspected_' +
      'Complete IS NOT NULL'#13#10#9'INNER JOIN ProductWorkOrders WO ON WO.ID ' +
      '= PO.WOID'#13#10#9'INNER JOIN ProductWOType WT ON WT.ID = WO.TypeID AND' +
      ' WO.TypeID = 3'#13#10#9'INNER JOIN ProductCosting PC ON PC.WOID = WO.ID' +
      #13#10'WHERE PO.ProductLineID = 6 AND PO.CancelledDate IS NULL'#13#10#13#10'INS' +
      'ERT INTO @REVCOST (JobID,ID,POCost,POProductCost,POInstallCost,P' +
      'OInstallCostIn,POProduct,POInstall,POInstallIn,CostDate,DateIssu' +
      'ed,OrderCompleteDate,ShippedDate,WOCompleteDate,Description,Sale' +
      'sRep,ProductLine,ProductLineID,AccruedDate,WOID)'#13#10'SELECT '#13#10#9'PO.J' +
      'obID'#13#10#9',P.ID AS TileID'#13#10#9',PO.Amount AS POCost '#13#10#9',CASE WHEN ISNU' +
      'LL(InstallPO,0) = 0 THEN PO.Amount END AS POProductCost'#13#10#9',CASE ' +
      'WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) <> 148  THEN' +
      ' PO.Amount END AS POInstallCost'#13#10#9',CASE WHEN ISNULL(InstallPO,0)' +
      ' = 1 AND ISNULL(VendorID,0) = 148  THEN PO.Amount END AS POInsta' +
      'llCostIn'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0  END' +
      ' AS POProduct'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(Ve' +
      'ndorID,0) <> 148 THEN 1 ELSE 0 END AS POInstall'#13#10#9',CASE WHEN ISN' +
      'ULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148 THEN 1 ELSE 0 ' +
      'END AS POInstallIn'#13#10#9',PO.CostDate'#13#10#9',PO.Date_Issued'#13#10#9',P.OrderCo' +
      'mplete_Date AS OrderCompleteDate'#13#10#9',P.DeliveryInstall_Complete A' +
      'S ShippedDate'#13#10#9',WO.CompleteDate AS WOCompleteDate'#13#10#9',CAST(WO.De' +
      'scription AS VARCHAR(200))'#13#10#9',P.SalesRep'#13#10#9','#39'5 - Carpet'#39' AS Prod' +
      'uctLine'#13#10#9',7 AS ProductLineID'#13#10#9',WO.CompleteDate AS AccruedDate'#13 +
      #10#9',WO.ID AS WOID'#13#10'FROM _MTO_PurchaseOrders PO'#13#10#9'INNER JOIN Carpe' +
      't_Jobs P ON P.JobID = PO.JobID AND InstallInspected_Complete IS ' +
      'NOT NULL'#13#10#9'INNER JOIN ProductWorkOrders WO ON WO.ID = PO.WOID'#13#10#9 +
      'INNER JOIN ProductWOType WT ON WT.ID = WO.TypeID AND WO.TypeID =' +
      ' 3'#13#10#9'INNER JOIN ProductCosting PC ON PC.WOID = WO.ID'#13#10'WHERE PO.P' +
      'roductLineID = 7 AND PO.CancelledDate IS NULL'#13#10#13#10'INSERT INTO @RE' +
      'VCOST (JobID,ID,POCost,POProductCost,POInstallCost,POInstallCost' +
      'In,POProduct,POInstall,POInstallIn,CostDate,DateIssued,OrderComp' +
      'leteDate,ShippedDate,WOCompleteDate,Description,SalesRep,Product' +
      'Line,ProductLineID,AccruedDate,WOID)'#13#10'SELECT '#13#10#9'PO.JobID'#13#10#9',P.ID' +
      ' AS ProductID'#13#10#9',PO.Amount AS POCost '#13#10#9',CASE WHEN ISNULL(Instal' +
      'lPO,0) = 0 THEN PO.Amount END AS POProductCost'#13#10#9',CASE WHEN ISNU' +
      'LL(InstallPO,0) = 1 AND ISNULL(VendorID,0) <> 148  THEN PO.Amoun' +
      't END AS POInstallCost'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ' +
      'ISNULL(VendorID,0) = 148  THEN PO.Amount END AS POInstallCostIn'#13 +
      #10#9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0  END AS POPro' +
      'duct'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0)' +
      ' <> 148 THEN 1 ELSE 0 END AS POInstall'#13#10#9',CASE WHEN ISNULL(Insta' +
      'llPO,0) = 1 AND ISNULL(VendorID,0) = 148 THEN 1 ELSE 0 END AS PO' +
      'InstallIn'#13#10#9',PO.CostDate'#13#10#9',PO.Date_Issued'#13#10#9',P.OrderComplete_Da' +
      'te AS OrderCompleteDate'#13#10#9',P.DeliveryInstall_Complete AS Shipped' +
      'Date'#13#10#9',WO.CompleteDate AS WOCompleteDate'#13#10#9',CAST(WO.Description' +
      ' AS VARCHAR(200))'#13#10#9',P.SalesRep'#13#10#9','#39'7 - Window Covering'#39' AS Prod' +
      'uctLine'#13#10#9',8 AS ProductLineID'#13#10#9',WO.CompleteDate AS AccruedDate'#13 +
      #10#9',WO.ID AS WOID'#13#10'FROM _MTO_PurchaseOrders PO'#13#10#9'INNER JOIN Windo' +
      'w_Jobs P ON P.JobID = PO.JobID AND InstallInspected_Complete IS ' +
      'NOT NULL'#13#10#9'INNER JOIN ProductWorkOrders WO ON WO.ID = PO.WOID'#13#10#9 +
      'INNER JOIN ProductWOType WT ON WT.ID = WO.TypeID AND WO.TypeID =' +
      ' 3'#13#10#9'INNER JOIN ProductCosting PC ON PC.WOID = WO.ID'#13#10'WHERE PO.P' +
      'roductLineID = 8 AND PO.CancelledDate IS NULL'#13#10#13#10'INSERT INTO @RE' +
      'VCOST (JobID,ID,POCost,POProductCost,POInstallCost,POInstallCost' +
      'In,POProduct,POInstall,POInstallIn,CostDate,DateIssued,OrderComp' +
      'leteDate,ShippedDate,WOCompleteDate,Description,SalesRep,Product' +
      'Line,ProductLineID,AccruedDate,WOID)'#13#10'SELECT '#13#10#9'PO.JobID'#13#10#9',P.ID' +
      ' AS ProductID'#13#10#9',PO.Amount AS POCost '#13#10#9',CASE WHEN ISNULL(Instal' +
      'lPO,0) = 0 THEN PO.Amount END AS POProductCost'#13#10#9',CASE WHEN ISNU' +
      'LL(InstallPO,0) = 1 AND ISNULL(VendorID,0) <> 148  THEN PO.Amoun' +
      't END AS POInstallCost'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ' +
      'ISNULL(VendorID,0) = 148  THEN PO.Amount END AS POInstallCostIn'#13 +
      #10#9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0  END AS POPro' +
      'duct'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0)' +
      ' <> 148 THEN 1 ELSE 0 END AS POInstall'#13#10#9',CASE WHEN ISNULL(Insta' +
      'llPO,0) = 1 AND ISNULL(VendorID,0) = 148 THEN 1 ELSE 0 END AS PO' +
      'InstallIn'#13#10#9',PO.CostDate'#13#10#9',PO.Date_Issued'#13#10#9',P.OrderComplete_Da' +
      'te AS OrderCompleteDate'#13#10#9',P.DeliveryInstall_Complete AS Shipped' +
      'Date'#13#10#9',WO.CompleteDate AS WOCompleteDate'#13#10#9',CAST(WO.Description' +
      ' AS VARCHAR(200))'#13#10#9',P.SalesRep'#13#10#9','#39'6 - Design Services'#39' AS Prod' +
      'uctLine'#13#10#9',9 AS ProductLineID'#13#10#9',WO.CompleteDate AS AccruedDate'#13 +
      #10#9',WO.ID AS WOID'#13#10'FROM _MTO_PurchaseOrders PO'#13#10#9'INNER JOIN Desig' +
      'n_Jobs P ON P.JobID = PO.JobID AND InstallInspected_Complete IS ' +
      'NOT NULL'#13#10#9'INNER JOIN ProductWorkOrders WO ON WO.ID = PO.WOID'#13#10#9 +
      'INNER JOIN ProductWOType WT ON WT.ID = WO.TypeID AND WO.TypeID =' +
      ' 3'#13#10#9'INNER JOIN ProductCosting PC ON PC.WOID = WO.ID'#13#10'WHERE PO.P' +
      'roductLineID = 9 AND PO.CancelledDate IS NULL'#13#10#13#10'/* ------------' +
      '--------------------------------------- */'#13#10'/* -----Misc Charges' +
      '---------------------------------- */'#13#10'/* ----------------------' +
      '----------------------------- */'#13#10#13#10'INSERT INTO @REVCOST (WOID, ' +
      'JobID, ID, ProductLine, ProductLineID, AccruedDate, WOCompleteDa' +
      'te, Description, SalesRep, OnSiteLaborCost, OnSiteMaterialCost, ' +
      'DeliveryCost, AdminCost, OffSiteLaborCost, OffSiteMaterial,MarkU' +
      'p)'#13#10'SELECT '#13#10#9'WO.ID'#13#10#9',WO.JobID'#13#10#9',WO.ProductID'#13#10#9',P.ProductLine' +
      #13#10#9',WO.ProductLineID'#13#10#9',WO.PaidDate AS AccruedDate'#13#10#9',WO.Complet' +
      'eDate AS WOCompleteDate'#13#10#9',CAST(WO.Description AS varchar(500)) ' +
      'AS Description'#13#10#9',P.SalesRep'#13#10#9',SUM(PC.OnSiteLaborCost) AS OnSit' +
      'eLaborCost'#13#10#9',SUM(PC.OnSiteMaterialCost) AS OnSiteMaterialCost'#13#10 +
      #9',SUM(PC.DeliveryCost) AS DeliveryCost'#13#10#9',SUM(PC.AdminCost) AS A' +
      'dminCost'#13#10#9',SUM(PC.OffSiteLaborCost) AS OffSiteLaborCost'#13#10#9',SUM(' +
      'PC.OffSiteMaterial) AS OffSiteMaterial'#13#10#9',SUM(PC.Markup) AS Mark' +
      'up'#13#10'FROM ProductWorkOrders WO '#13#10#9'INNER JOIN ProductCosting PC ON' +
      ' PC.WOID = WO.ID'#13#10#9'INNER JOIN ProductWOType WT ON WT.ID = WO.Typ' +
      'eID AND WO.TypeID = 3'#13#10#9'INNER JOIN '#13#10#9'('#13#10#9'SELECT ID, JobID, Desc' +
      'ription, SalesRep, 2 AS ProductLineID, '#39'1 - Appliance'#39' AS Produc' +
      'tLine FROM Appliance_Jobs '#13#10#9'UNION ALL'#13#10#9'SELECT ID, JobID, Descr' +
      'iption, SalesRep, 3 AS ProductLineID, '#39'2 - Solid Surface'#39' AS Pro' +
      'ductLine FROM CounterTop_Jobs '#13#10#9'UNION ALL'#13#10#9'SELECT ID, JobID, D' +
      'escription, SalesRep, 5 AS ProductLineID, '#39'3 - Tile'#39' AS ProductL' +
      'ine FROM Tile_Jobs '#13#10#9'UNION ALL'#13#10#9'SELECT ID, JobID, Description,' +
      ' SalesRep, 6 AS ProductLineID, '#39'4 - Wood'#39' AS ProductLine FROM Wo' +
      'od_Jobs '#13#10#9'UNION ALL'#13#10#9'SELECT ID, JobID, Description, SalesRep, ' +
      '7 AS ProductLineID, '#39'5 - Carpet'#39' AS ProductLine FROM Carpet_Jobs' +
      ' '#13#10#9'UNION ALL'#13#10#9'SELECT ID, JobID, Description, SalesRep, 8 AS Pr' +
      'oductLineID, '#39'7 - Window Covering'#39' AS ProductLine FROM Window_Jo' +
      'bs '#13#10#9'UNION ALL'#13#10#9'SELECT ID, JobID, Description, SalesRep, 9 AS ' +
      'ProductLineID, '#39'6 - Design Services'#39' AS ProductLine FROM Design_' +
      'Jobs '#13#10#9') P ON P.JobID = WO.JobID AND P.ProductLineID = WO.Produ' +
      'ctLineID AND P.ID = WO.ProductID'#13#10'GROUP BY '#13#10#9'WO.ID'#13#10#9',WO.JobID'#13 +
      #10#9',WO.ProductID'#13#10#9',WO.ProductLineID'#13#10#9',WO.PaidDate'#13#10#9',WO.Complet' +
      'eDate'#13#10#9',P.ProductLine'#13#10#9',CAST(WO.Description AS varchar(500))'#13#10 +
      #9',P.SalesRep'#13#10#13#10'SELECT PRT.*'#13#10#9#9',CASE '#13#10#9#9#9'WHEN PRT.ProductLineI' +
      'D = 3 THEN CAST(SSMC.Comments AS VARCHAR(200)) '#13#10#9#9#9'WHEN PRT.Pro' +
      'ductLineID = 5 THEN CAST(TMC.Comments AS VARCHAR(200)) '#13#10#9#9#9'WHEN' +
      ' PRT.ProductLineID = 6 THEN CAST(WMC.Comments AS VARCHAR(200)) '#13 +
      #10#9#9#9'WHEN PRT.ProductLineID = 7 THEN CAST(CMC.Comments AS VARCHAR' +
      '(200)) '#13#10#9#9#9'WHEN PRT.ProductLineID = 8 THEN CAST(WCMC.Comments A' +
      'S VARCHAR(200)) '#13#10#9#9#9'WHEN PRT.ProductLineID = 9 THEN CAST(DMC.Co' +
      'mments AS VARCHAR(200)) '#13#10#9#9'END AS MarginComments '#13#10'FROM '#13#10#9'(SEL' +
      'ECT'#13#10#9#9'CAST(JD.ID AS VARCHAR(10)) + CAST(RC.ID AS VARCHAR(10)) A' +
      'S KeyField'#13#10#9#9',JD.ID AS JobID'#13#10#9#9',CASE WHEN LEN(JD.Part) = 0 THE' +
      'N CAST(JD.JobNum AS VARCHAR(10)) ELSE CAST(JD.JobNum AS VARCHAR(' +
      '10))+'#39'-'#39'+JD.Part END AS JobNumPart'#13#10#9#9',JD.JobNum'#13#10#9#9',JD.Part'#13#10#9#9 +
      ',JD.Contractor'#13#10#9#9',JD.Job_Name'#13#10#9#9',JD.Job_Location'#13#10#9#9',JD.Sales_' +
      'Initial AS PCTJobRep'#13#10#9#9',JD.PDSSalesRep AS PDSJobRep'#13#10#9#9',JD.JobF' +
      'olderLink'#13#10#9#9',RC.ID'#13#10#9#9',RC.Description AS WODescription'#13#10#9#9',RC.S' +
      'alesRep AS ProductSalesRep'#13#10#9#9',RC.ProductLine'#13#10#9#9',RC.ProductLine' +
      'ID'#13#10#9#9',RC.WOID'#13#10#9#9',RC.WOCompleteDate'#13#10#9#9',CASE '#13#10#9#9#9'WHEN RC.Produ' +
      'ctLineID = 3 THEN '#39'1 - '#39' + RC.ProductLine '#13#10#9#9#9'WHEN RC.ProductLi' +
      'neID = 5 THEN '#39'2 - '#39' + RC.ProductLine '#13#10#9#9#9'WHEN RC.ProductLineID' +
      ' = 6 THEN '#39'3 - '#39' + RC.ProductLine '#13#10#9#9#9'WHEN RC.ProductLineID = 7' +
      ' THEN '#39'4 - '#39' + RC.ProductLine '#13#10#9#9#9'WHEN RC.ProductLineID = 8 THE' +
      'N '#39'5 - '#39' + RC.ProductLine '#13#10#9#9#9'WHEN RC.ProductLineID = 9 THEN '#39'6' +
      ' - '#39' + RC.ProductLine '#13#10#9#9#9'END AS ProductLineSort'#13#10#9#9',CAST(RIGHT' +
      '('#39'00'#39'+CAST(MONTH(RC.AccruedDate) AS VARCHAR(2)),2) +'#39'/01/'#39'+ RIGH' +
      'T('#39'0000'#39'+CAST(YEAR(RC.AccruedDate) AS VARCHAR(4)),4) AS DATETIME' +
      ') AS AccruedDate'#13#10#9#9',SUM(RC.FinalizedAmount) AS FinalizedAmount'#13 +
      #10#9#9',SUM(RC.ProductAmount) AS ProductAmount'#13#10#9#9',SUM(RC.InstallAmo' +
      'unt) AS InstallAmout'#13#10#9#9',SUM(RC.SalesTax) AS SalesTaxAmount'#13#10#9#9',' +
      'SUM(RC.DiscountAmount) AS DiscountAmount'#13#10#9#9',SUM(ISNULL(RC.Final' +
      'izedAmount,0) - ISNULL(RC.DiscountAmount,0)) AS LessDiscount'#13#10#9#9 +
      ',SUM(RC.POCost) AS POTotalCost'#13#10#9#9',SUM(RC.POProductCost) AS POPr' +
      'oductCost'#13#10#9#9',SUM(RC.POInstallCost) AS POInstallCost'#13#10#9#9',SUM(RC.' +
      'POInstallCostIn) AS POInstallCostIn'#13#10#9#9',SUM((ISNULL(RC.POProduct' +
      'Cost,0) + ISNULL(RC.POInstallCost,0) + ISNULL(RC.DiscountAmount,' +
      '0))) AS TotalCost'#13#10'   '#9#9',SUM(RC.POProduct) AS POProductCount'#13#10#9#9 +
      ',SUM(RC.POInstall) AS POInstallCount'#13#10#9#9',SUM(RC.POInstallIn) AS ' +
      'POInstallCountIn'#13#10#9#9',SUM(RC.POProduct+RC.POInstall) AS TotalPOCo' +
      'unt'#13#10#9#9',(SUM((ISNULL(RC.POProductCost,0) + ISNULL(RC.POInstallCo' +
      'st,0) + ISNULL(RC.DiscountAmount,0)))+'#13#10#9#9#9'SUM(ISNULL(RC.OnSiteL' +
      'aborCost,0))+SUM(ISNULL(RC.OnSiteMaterialCost,0))+SUM(ISNULL(RC.' +
      'DeliveryCost,0))+'#13#10#9#9#9' SUM(ISNULL(RC.AdminCost,0))+SUM(ISNULL(RC' +
      '.OffSiteLaborCost,0))+SUM(ISNULL(RC.OffSiteMaterial,0))+ SUM(ISN' +
      'ULL(RC.MarkUp,0))) - '#13#10#9#9#9'(SUM((ISNULL(RC.POProductCost,0) + ISN' +
      'ULL(RC.POInstallCost,0) + ISNULL(RC.DiscountAmount,0)))) AS Gros' +
      'sProfit'#13#10#13#10#9#9',CASE WHEN '#13#10#9#9#9'(SUM((ISNULL(RC.POProductCost,0) + ' +
      'ISNULL(RC.POInstallCost,0) + ISNULL(RC.DiscountAmount,0)))+'#13#10#9#9#9 +
      #9'SUM(ISNULL(RC.OnSiteLaborCost,0))+SUM(ISNULL(RC.OnSiteMaterialC' +
      'ost,0))+SUM(ISNULL(RC.DeliveryCost,0))+'#13#10#9#9#9#9#9'SUM(ISNULL(RC.Admi' +
      'nCost,0))+SUM(ISNULL(RC.OffSiteLaborCost,0))+SUM(ISNULL(RC.OffSi' +
      'teMaterial,0))+ SUM(ISNULL(RC.MarkUp,0))) = 0 THEN 0'#13#10#9#9#9'ELSE'#13#10#9 +
      #9#9'(((SUM((ISNULL(RC.POProductCost,0) + ISNULL(RC.POInstallCost,0' +
      ') + ISNULL(RC.DiscountAmount,0)))+'#13#10#9#9#9#9'SUM(ISNULL(RC.OnSiteLabo' +
      'rCost,0))+SUM(ISNULL(RC.OnSiteMaterialCost,0))+SUM(ISNULL(RC.Del' +
      'iveryCost,0))+'#13#10#9#9#9#9#9'SUM(ISNULL(RC.AdminCost,0))+SUM(ISNULL(RC.O' +
      'ffSiteLaborCost,0))+SUM(ISNULL(RC.OffSiteMaterial,0))+ SUM(ISNUL' +
      'L(RC.MarkUp,0))) -'#13#10#9#9#9'(SUM((ISNULL(RC.POProductCost,0) + ISNULL' +
      '(RC.POInstallCost,0) + ISNULL(RC.DiscountAmount,0))))) / '#13#10#9#9#9#9'(' +
      'SUM((ISNULL(RC.POProductCost,0) + ISNULL(RC.POInstallCost,0) + I' +
      'SNULL(RC.DiscountAmount,0)))+'#13#10#9#9#9#9#9'SUM(ISNULL(RC.OnSiteLaborCos' +
      't,0))+SUM(ISNULL(RC.OnSiteMaterialCost,0))+SUM(ISNULL(RC.Deliver' +
      'yCost,0))+'#13#10#9#9#9#9#9'SUM(ISNULL(RC.AdminCost,0))+SUM(ISNULL(RC.OffSi' +
      'teLaborCost,0))+SUM(ISNULL(RC.OffSiteMaterial,0))+ SUM(ISNULL(RC' +
      '.MarkUp,0)))) * 100 END AS Margin'#13#10#13#10#9#9',SUM(RC.OnSiteLaborCost) ' +
      'AS OnSiteLaborCost'#13#10#9#9',SUM(RC.OnSiteMaterialCost) AS OnSiteMater' +
      'ialCost'#13#10#9#9',SUM(RC.DeliveryCost) AS DeliveryCost'#13#10#9#9',SUM(RC.Admi' +
      'nCost) AS AdminCost'#13#10#9#9',SUM(RC.OffSiteLaborCost) AS OffSiteLabor' +
      'Cost'#13#10#9#9',SUM(RC.OffSiteMaterial) AS OffSiteMaterial'#13#10#9#9',SUM((ISN' +
      'ULL(RC.POProductCost,0) + ISNULL(RC.POInstallCost,0) + ISNULL(RC' +
      '.DiscountAmount,0)))+'#13#10#9#9#9'SUM(ISNULL(RC.OnSiteLaborCost,0))+SUM(' +
      'ISNULL(RC.OnSiteMaterialCost,0))+SUM(ISNULL(RC.DeliveryCost,0))+' +
      #13#10#9#9#9' SUM(ISNULL(RC.AdminCost,0))+SUM(ISNULL(RC.OffSiteLaborCost' +
      ',0))+SUM(ISNULL(RC.OffSiteMaterial,0))+ SUM(ISNULL(RC.MarkUp,0))' +
      ' AS MiscChargeTotal'#13#10#9'FROM @REVCOST RC'#13#10#9#9'INNER JOIN PCJobData J' +
      'D On JD.ID = RC.JobID'#13#10#9'GROUP BY'#13#10#9#9#9'CAST(JD.ID AS VARCHAR(10)) ' +
      '+ CAST(RC.ID AS VARCHAR(10))'#13#10#9#9#9',JD.ID'#13#10#9#9#9',JD.JobNum'#13#10#9#9#9',JD.P' +
      'art'#13#10#9#9#9',JD.Contractor'#13#10#9#9#9',JD.Job_Name'#13#10#9#9#9',JD.Job_Location'#13#10#9#9 +
      #9',JD.Sales_Initial'#13#10#9#9#9',JD.PDSSalesRep'#13#10#9#9#9',JD.JobFolderLink'#13#10#9#9 +
      #9',RC.ID'#13#10#9#9#9',RC.Description'#13#10#9#9#9',RC.SalesRep'#13#10#9#9#9',RC.ProductLine' +
      #13#10#9#9#9',RC.ProductLineID'#13#10#9#9#9',RC.WOID'#13#10#9#9#9',RC.WOCompleteDate'#13#10#9#9#9',' +
      'CAST(RIGHT('#39'00'#39'+CAST(MONTH(RC.AccruedDate) AS VARCHAR(2)),2) +'#39'/' +
      '01/'#39'+ RIGHT('#39'0000'#39'+CAST(YEAR(RC.AccruedDate) AS VARCHAR(4)),4) A' +
      'S DATETIME)'#13#10#9') PRT'#13#10#9#9'LEFT OUTER JOIN CounterTopMarginComments ' +
      'SSMC ON SSMC.CounterTopID = PRT.ID AND PRT.ProductLineID = 3'#13#10#9#9 +
      'LEFT OUTER JOIN TileMarginComments TMC ON TMC.TileID = PRT.ID AN' +
      'D PRT.ProductLineID = 5'#13#10#9#9'LEFT OUTER JOIN WoodMarginComments WM' +
      'C ON WMC.WoodID = PRT.ID AND PRT.ProductLineID = 6'#13#10#9#9'LEFT OUTER' +
      ' JOIN CarpetMarginComments CMC ON CMC.CarpetID = PRT.ID AND PRT.' +
      'ProductLineID = 7'#13#10#9#9'LEFT OUTER JOIN WindowMarginComments WCMC O' +
      'N WCMC.WindowID = PRT.ID AND PRT.ProductLineID = 8'#13#10#9#9'LEFT OUTER' +
      ' JOIN DesignMarginComments DMC ON DMC.DesignID = PRT.ID AND PRT.' +
      'ProductLineID = 9'
    Parameters = <>
    Left = 536
    Top = 264
  end
  object dsPDSPL: TDataSource
    DataSet = qryPDSPL
    Left = 536
    Top = 328
  end
end
