inherited frmBuilderMarginAmountsReport: TfrmBuilderMarginAmountsReport
  Left = 2104
  Top = 53
  Caption = 'Builder Margin Amounts Report'
  ClientHeight = 689
  ClientWidth = 1525
  Position = poOwnerFormCenter
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 670
    Width = 1525
  end
  object grdReport: TcxGrid [1]
    Left = 0
    Top = 65
    Width = 1525
    Height = 605
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 658
    ExplicitHeight = 274
    object tvReport: TcxGridDBTableView
      OnDblClick = tvReportDblClick
      OnMouseDown = tvReportMouseDown
      OnEditing = tvReportEditing
      DataController.DataSource = dsReport
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvReportJobNum
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvReportSalesLF
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportSalesAmount
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportGrossFinalLF
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportGrossFinalizedSalesAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportTotalCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportGrossProfit
        end
        item
          Format = ',0%;(,0%)'
          Kind = skAverage
          Position = spFooter
          Column = tvReportJobMargin
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skAverage
          Position = spFooter
          Column = tvReportCabinetMarkup
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Position = spFooter
          Column = tvReportSalesPricePerLF
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Position = spFooter
          Column = tvReportFinalizedLiftPerLF
        end
        item
          Format = ' $,0;($,0)'
          Kind = skAverage
          Position = spFooter
          Column = tvReportGrossFinalPricePerLF
        end
        item
          Format = ' $,0;($,0)'
          Kind = skAverage
          Position = spFooter
          Column = tvReportLFCost
        end
        item
          Format = ' $,0;($,0)'
          Kind = skAverage
          Position = spFooter
          Column = tvReportLFGrossProfit
        end
        item
          Format = ' $,0;($,0)'
          Kind = skAverage
          Position = spFooter
          Column = tvReportComputerLFCost
        end
        item
          Format = ' $,0;($,0)'
          Kind = skAverage
          Position = spFooter
          Column = tvReportOptionsLFCost
        end
        item
          Format = ' $,0;($,0)'
          Kind = skAverage
          Position = spFooter
          Column = tvReportFinishLFCost
        end
        item
          Format = ' $,0;($,0)'
          Kind = skAverage
          Position = spFooter
          Column = tvReportOutsideServicesLFCost
        end
        item
          Format = ' $,0;($,0)'
          Kind = skAverage
          Position = spFooter
          Column = tvReportDeliveryLFCost
        end
        item
          Format = ' $,0;($,0)'
          Kind = skAverage
          Position = spFooter
          Column = tvReportInstallLFCost
        end
        item
          Format = ' $,0;($,0)'
          Kind = skAverage
          Position = spFooter
          Column = tvReportOutsideServicesLFCost
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvReportMfgShopHours
        end
        item
          Format = ' $,0;($,0)'
          Kind = skAverage
          Position = spFooter
          Column = tvReportGrossProfitMfgShopHours
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvReportNumberOfUnits
        end
        item
          Format = ' $,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportCabinetCost
        end
        item
          Format = ' $,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportComputerCost
        end
        item
          Format = ' $,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportOptionsCost
        end
        item
          Format = ' $,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportFinishCost
        end
        item
          Format = ' $,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportOutsideServicesCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportDeliveryCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportFinalizedLiftAmount
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvReportDiffFinalizedLFSalesLF
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportPCOBaseHouseAmount
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvReportPCOBaseHouseLF
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportBaseHouseAmount
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvReportBaseHouseLF
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Position = spFooter
          Column = tvReportFinalizedLiftAmountAvg
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Position = spFooter
          Column = tvReportGrossFinalizedSalesAmountAvg
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Position = spFooter
          Column = tvReportPCOBaseHouseAmountAvg
        end
        item
          Format = '$,0;(,$0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportStructuralOptions
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportDesignerPackages
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportAdditionalCabinets
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportBuiltins
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportAdditionalCabinetFeatures
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportAppliances
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportPlumbing
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportCountertops
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportCabinetFinishDoorOptions
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportHardwareOptions
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportGeneralConstruction
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportSpecialPricing
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Position = spFooter
          Column = tvReportBaseHouseAmountPerLF
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Position = spFooter
          Column = tvReportBaseHouseAmountAvg
        end
        item
          Format = ',0'
          Kind = skAverage
          Position = spFooter
          Column = tvReportBaseHouseLFAvg
        end
        item
          Format = ',0'
          Kind = skAverage
          Position = spFooter
          Column = tvReportDiffFinalizedLFSalesLFAvg
        end
        item
          Format = ',0'
          Kind = skAverage
          Position = spFooter
          Column = tvReportGrossFinalLFAvg
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Position = spFooter
          Column = tvReportTotalCostAvg
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvReportJobNum
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvReportSalesLF
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReportSalesAmount
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = tvReportGrossFinalLF
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReportGrossFinalizedSalesAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReportTotalCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReportGrossProfit
        end
        item
          Format = ',0%;(,0%)'
          Kind = skAverage
          Column = tvReportJobMargin
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skAverage
          Column = tvReportCabinetMarkup
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Column = tvReportSalesPricePerLF
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Column = tvReportFinalizedLiftPerLF
        end
        item
          Format = ' $,0;($,0)'
          Kind = skAverage
          Column = tvReportGrossFinalPricePerLF
        end
        item
          Format = ' $,0;($,0)'
          Kind = skAverage
          Column = tvReportLFCost
        end
        item
          Format = ' $,0;($,0)'
          Kind = skAverage
          Column = tvReportLFGrossProfit
        end
        item
          Format = ' $,0;($,0)'
          Kind = skAverage
          Column = tvReportComputerLFCost
        end
        item
          Format = ' $,0;($,0)'
          Kind = skAverage
          Column = tvReportOptionsLFCost
        end
        item
          Format = ' $,0;($,0)'
          Kind = skAverage
          Column = tvReportFinishLFCost
        end
        item
          Format = ' $,0;($,0)'
          Kind = skAverage
          Column = tvReportOutsideServicesLFCost
        end
        item
          Format = ' $,0;($,0)'
          Kind = skAverage
          Column = tvReportDeliveryLFCost
        end
        item
          Format = ' $,0;($,0)'
          Kind = skAverage
          Column = tvReportInstallLFCost
        end
        item
          Format = ' $,0;($,0)'
          Kind = skAverage
          Column = tvReportOutsideServicesLFCost
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvReportMfgShopHours
        end
        item
          Format = ' $,0;($,0)'
          Kind = skAverage
          Column = tvReportGrossProfitMfgShopHours
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvReportNumberOfUnits
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReportCabinetCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReportComputerCost
        end
        item
          Format = ' $,0;($,0)'
          Kind = skSum
          Column = tvReportOptionsCost
        end
        item
          Format = ' $,0;($,0)'
          Kind = skSum
          Column = tvReportFinishCost
        end
        item
          Format = ' $,0;($,0)'
          Kind = skSum
          Column = tvReportOutsideServicesCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReportDeliveryCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReportFinalizedLiftAmount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvReportDiffFinalizedLFSalesLF
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReportPCOBaseHouseAmount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvReportPCOBaseHouseLF
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReportBaseHouseAmount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvReportBaseHouseLF
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Column = tvReportFinalizedLiftAmountAvg
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Column = tvReportGrossFinalizedSalesAmountAvg
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Column = tvReportPCOBaseHouseAmountAvg
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReportStructuralOptions
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReportDesignerPackages
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReportAdditionalCabinets
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReportBuiltins
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReportAdditionalCabinetFeatures
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReportAppliances
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReportPlumbing
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReportCountertops
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReportCabinetFinishDoorOptions
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReportHardwareOptions
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReportGeneralConstruction
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReportSpecialPricing
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Column = tvReportBaseHouseAmountPerLF
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Column = tvReportBaseHouseAmountAvg
        end
        item
          Format = ',0'
          Kind = skAverage
          Column = tvReportBaseHouseLFAvg
        end
        item
          Format = ',0'
          Kind = skAverage
          Column = tvReportDiffFinalizedLFSalesLFAvg
        end
        item
          Format = ',0'
          Kind = skAverage
          Column = tvReportGrossFinalLFAvg
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Column = tvReportTotalCostAvg
        end>
      DataController.Summary.OnAfterSummary = tvReportDataControllerSummaryAfterSummary
      DataController.OnCompare = tvReportDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmBuilderMarginAmountsReport.styOddRow
      OnCustomDrawColumnHeader = tvReportCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvReportCustomDrawGroupCell
      object tvReportJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReportJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReportPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvReportContractor: TcxGridDBColumn
        Caption = 'Builder'
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 150
      end
      object tvReportProjectType: TcxGridDBColumn
        Caption = 'Project Type'
        DataBinding.FieldName = 'ProjectType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvReportProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvReportSelectionsStage: TcxGridDBColumn
        Caption = 'Selections Stage'
        DataBinding.FieldName = 'SelectionsStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvReportManagedSelfManaged: TcxGridDBColumn
        Caption = 'Managed / Self Managed'
        DataBinding.FieldName = 'ManagedSelfManaged'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvReportMarkets: TcxGridDBColumn
        DataBinding.FieldName = 'Markets'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvReportJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvReportRegion: TcxGridDBColumn
        DataBinding.FieldName = 'Region'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvReportSub_Region: TcxGridDBColumn
        Caption = 'Sub Region'
        DataBinding.FieldName = 'Sub_Region'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvReportCounty: TcxGridDBColumn
        DataBinding.FieldName = 'County'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvReportSalesClass: TcxGridDBColumn
        Caption = 'Sales Class'
        DataBinding.FieldName = 'SalesClass'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReportPCTDesigner: TcxGridDBColumn
        Caption = 'PCT Designer'
        DataBinding.FieldName = 'PCTDesigner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportBuyer: TcxGridDBColumn
        DataBinding.FieldName = 'Buyer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvReportOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvReportSalesRep: TcxGridDBColumn
        Caption = 'Sales Rep'
        DataBinding.FieldName = 'SalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvReportDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 77
      end
      object tvReportSpecHome: TcxGridDBColumn
        Caption = 'Lot Status'
        DataBinding.FieldName = 'SpecHome'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 53
      end
      object tvReportNumberOfUnits: TcxGridDBColumn
        Caption = '# of Units'
        DataBinding.FieldName = 'NumberOfUnits'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvReportLotNum: TcxGridDBColumn
        Caption = 'Lot #'
        DataBinding.FieldName = 'Lot_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportPlan: TcxGridDBColumn
        DataBinding.FieldName = 'Plan'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportPCONumber: TcxGridDBColumn
        Caption = 'PCO #'
        DataBinding.FieldName = 'PCONumber'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReportSalesDate: TcxGridDBColumn
        Caption = 'Sold Date'
        DataBinding.FieldName = 'SalesDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReportFinalizedDate: TcxGridDBColumn
        Caption = 'Finalized Date'
        DataBinding.FieldName = 'FinalizedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReportSalesLF: TcxGridDBColumn
        Caption = 'Sold LF'
        DataBinding.FieldName = 'SalesLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportPCOBaseHouseAmount: TcxGridDBColumn
        Caption = 'PCO Base House Amount'
        DataBinding.FieldName = 'PCOBaseHouseAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvReportPCOBaseHouseAmountAvg: TcxGridDBColumn
        Caption = 'PCO Base House Amount.'
        DataBinding.FieldName = 'PCOBaseHouseAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 95
      end
      object tvReportPCOBaseHouseLF: TcxGridDBColumn
        Caption = 'PCO Base House LF'
        DataBinding.FieldName = 'PCOBaseHouseLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportBaseHouseLF: TcxGridDBColumn
        Caption = 'Base House LF'
        DataBinding.FieldName = 'BaseHouseLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportBaseHouseLFAvg: TcxGridDBColumn
        Caption = 'Base House LF.'
        DataBinding.FieldName = 'BaseHouseLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvReportBaseHouseAmount: TcxGridDBColumn
        Caption = 'Base House Amount'
        DataBinding.FieldName = 'BaseHouseAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportBaseHouseAmountPerLF: TcxGridDBColumn
        Caption = 'Base House / LF'
        DataBinding.FieldName = 'BaseHouseAmountPerLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportBaseHouseAmountAvg: TcxGridDBColumn
        Caption = 'Base House Amount.'
        DataBinding.FieldName = 'BaseHouseAmount'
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
      object tvReportSalesAmount: TcxGridDBColumn
        Caption = 'Sold Amount'
        DataBinding.FieldName = 'SalesAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportDiffFinalizedLFSalesLF: TcxGridDBColumn
        Caption = 'Finalized Lift LF'
        DataBinding.FieldName = 'DiffFinalizedLFSalesLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReportDiffFinalizedLFSalesLFAvg: TcxGridDBColumn
        Caption = 'Finalized Lift LF.'
        DataBinding.FieldName = 'DiffFinalizedLFSalesLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvReportFinalizedLiftAmount: TcxGridDBColumn
        Caption = 'Finalized Lift Amount '
        DataBinding.FieldName = 'FinalizedLiftAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvReportFinalizedLiftPerLF: TcxGridDBColumn
        Caption = 'Gross Finalized Lift / LF'
        DataBinding.FieldName = 'FinalizedLiftPerLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 54
      end
      object tvReportFinalizedLiftAmountAvg: TcxGridDBColumn
        Caption = 'Finalized Lift Amount.'
        DataBinding.FieldName = 'FinalizedLiftAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 95
      end
      object tvReportGreenFolderCompleteDate: TcxGridDBColumn
        Caption = 'Green Folder Complete Date'
        DataBinding.FieldName = 'GreenFolderCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReportFinalizedLF: TcxGridDBColumn
        Caption = 'Finalized LF'
        DataBinding.FieldName = 'FinalizedLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportFinalizedAmount: TcxGridDBColumn
        Caption = 'Finalized Amount'
        DataBinding.FieldName = 'FinalizedAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportFinalPerLF: TcxGridDBColumn
        Caption = 'Final / LF'
        DataBinding.FieldName = 'FinalPerLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportFinalizedSalesComments: TcxGridDBColumn
        Caption = 'Finalized Sales Comments'
        DataBinding.FieldName = 'FinalizedSalesComments'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 300
      end
      object tvReportGrossFinalLF: TcxGridDBColumn
        Caption = 'Gross Final LF'
        DataBinding.FieldName = 'GrossFinalLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvReportGrossFinalLFAvg: TcxGridDBColumn
        Caption = 'Gross Final LF.'
        DataBinding.FieldName = 'GrossFinalLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvReportGrossFinalizedSalesAmount: TcxGridDBColumn
        Caption = 'Gross Finalized Sales Amount'
        DataBinding.FieldName = 'GrossFinalizedSalesAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvReportGrossFinalPricePerLF: TcxGridDBColumn
        Caption = 'Gross Final Price / LF'
        DataBinding.FieldName = 'GrossFinalPricePerLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportGrossFinalizedSalesAmountAvg: TcxGridDBColumn
        Caption = 'Gross Finalized Sales Amount.'
        DataBinding.FieldName = 'GrossFinalizedSalesAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 95
      end
      object tvReportTotalCost: TcxGridDBColumn
        Caption = 'Total Cost'
        DataBinding.FieldName = 'TotalCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 79
      end
      object tvReportTotalCostAvg: TcxGridDBColumn
        Caption = 'Total Cost.'
        DataBinding.FieldName = 'TotalCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 79
      end
      object tvReportGrossProfit: TcxGridDBColumn
        Caption = 'Gross Profit'
        DataBinding.FieldName = 'GrossProfit'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 83
      end
      object tvReportJobMargin: TcxGridDBColumn
        Caption = 'Job Margin'
        DataBinding.FieldName = 'JobMargin'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0%;(,0%)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 2
        SortOrder = soDescending
        Width = 55
      end
      object tvReportCabinetMarkup: TcxGridDBColumn
        Caption = 'Cabinet Markup'
        DataBinding.FieldName = 'CabinetMarkup'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportSalesPricePerLF: TcxGridDBColumn
        Caption = 'Sold Price / LF'
        DataBinding.FieldName = 'SalesPricePerLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportLFCost: TcxGridDBColumn
        Caption = 'LF Cost'
        DataBinding.FieldName = 'LFCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvReportLFGrossProfit: TcxGridDBColumn
        Caption = 'LF Gross Profit'
        DataBinding.FieldName = 'LFGrossProfit'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvReportCabinetCost: TcxGridDBColumn
        Caption = 'Cabinet Cost'
        DataBinding.FieldName = 'CabinetCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvReportComputerCost: TcxGridDBColumn
        Caption = 'Computer Cost'
        DataBinding.FieldName = 'ComputerCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvReportComputerLFCost: TcxGridDBColumn
        Caption = 'Computer LF Cost'
        DataBinding.FieldName = 'ComputerLFCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvReportOptionsLFCost: TcxGridDBColumn
        Caption = 'Options LF Cost'
        DataBinding.FieldName = 'OptionsLFCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 76
      end
      object tvReportFinishLFCost: TcxGridDBColumn
        Caption = 'Finish LF Cost'
        DataBinding.FieldName = 'FinishLFCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvReportOutsideServicesLFCost: TcxGridDBColumn
        Caption = 'Outside Services LF Cost'
        DataBinding.FieldName = 'OutsideServicesLFCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 76
      end
      object tvReportInstallLFCost: TcxGridDBColumn
        Caption = 'Install LF Cost'
        DataBinding.FieldName = 'InstallLFCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvReportDeliveryLFCost: TcxGridDBColumn
        Caption = 'Delivery LF Cost'
        DataBinding.FieldName = 'DeliveryLFCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvReportTouchUpLFCost: TcxGridDBColumn
        Caption = 'TouchUp LF Cost'
        DataBinding.FieldName = 'TouchUpLFCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvReportResultingCabinetPrice: TcxGridDBColumn
        Caption = 'Resulting Cabinet Price'
        DataBinding.FieldName = 'ResultingCabinetPrice'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportOutsideServicesTotalCost: TcxGridDBColumn
        Caption = 'Outside Services Total Cost'
        DataBinding.FieldName = 'OutsideServicesTotalCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportInstallCost: TcxGridDBColumn
        Caption = 'Install Cost'
        DataBinding.FieldName = 'InstallCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportTouchUpCost: TcxGridDBColumn
        Caption = 'Touch Up Cost'
        DataBinding.FieldName = 'TouchUpCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportReferralCost: TcxGridDBColumn
        Caption = 'Referral Cost'
        DataBinding.FieldName = 'ReferralCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportMfgStartDate: TcxGridDBColumn
        Caption = 'Mfg Start Date'
        DataBinding.FieldName = 'MfgStartDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReportShippedDate: TcxGridDBColumn
        Caption = 'Shipped Date'
        DataBinding.FieldName = 'ShippedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReportCommittedDeliveryDate: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'CommittedDeliveryDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReportCustomerExpectedDeliveryDate: TcxGridDBColumn
        Caption = 'Customer Expected Delivery Date'
        DataBinding.FieldName = 'CustomerExpectedDeliveryDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReportWood_Type_Final: TcxGridDBColumn
        Caption = 'Wood Type Final'
        DataBinding.FieldName = 'WoodTypeFinal'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvReportConstructionType: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'ConstructionType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 190
      end
      object tvReportMfgShopHours: TcxGridDBColumn
        Caption = 'Mfg Shop Hours'
        DataBinding.FieldName = 'MfgShopHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 3
        Properties.DisplayFormat = ',0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
      end
      object tvReportGrossProfitMfgShopHours: TcxGridDBColumn
        Caption = 'Gross Profit / Mfg Shop Hours'
        DataBinding.ValueType = 'Currency'
        DataBinding.Expression = #1'[Gross Profit]/[Mfg Shop Hours]'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
      end
      object tvReportGrossProfitLFCost: TcxGridDBColumn
        Caption = 'Gross Profit LF Cost'
        DataBinding.FieldName = 'GrossProfitLFCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soDescending
        Width = 73
      end
      object tvReportJobMarkup: TcxGridDBColumn
        Caption = 'Job Markup'
        DataBinding.FieldName = 'JobMarkup'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvReportMarkupAmount: TcxGridDBColumn
        Caption = 'Markup Amount'
        DataBinding.FieldName = 'MarkupAmount'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvReportOptionsCost: TcxGridDBColumn
        Caption = 'Options Cost'
        DataBinding.FieldName = 'OptionsCost'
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
      object tvReportFinishCost: TcxGridDBColumn
        Caption = 'Finish Cost'
        DataBinding.FieldName = 'FinishCost'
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
      object tvReportOutsideServicesCost: TcxGridDBColumn
        Caption = 'Outside Services Cost'
        DataBinding.FieldName = 'OutsideServicesCost'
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
      object tvReportDeliveryCost: TcxGridDBColumn
        Caption = 'Delivery Cost'
        DataBinding.FieldName = 'DeliveryCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object tvReportStructuralOptions: TcxGridDBColumn
        Caption = 'Structural Options'
        DataBinding.FieldName = 'StructuralOptions'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvReportDesignerPackages: TcxGridDBColumn
        Caption = 'Designer Packages'
        DataBinding.FieldName = 'DesignerPackages'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvReportAdditionalCabinets: TcxGridDBColumn
        Caption = 'Additional Cabinets'
        DataBinding.FieldName = 'AdditionalCabinets'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvReportBuiltins: TcxGridDBColumn
        Caption = 'Built-ins'
        DataBinding.FieldName = 'Builtins'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvReportAdditionalCabinetFeatures: TcxGridDBColumn
        Caption = 'Additional Cabinet Features'
        DataBinding.FieldName = 'AdditionalCabinetFeatures'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvReportAppliances: TcxGridDBColumn
        DataBinding.FieldName = 'Appliances'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvReportPlumbing: TcxGridDBColumn
        DataBinding.FieldName = 'Plumbing'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvReportCountertops: TcxGridDBColumn
        DataBinding.FieldName = 'Countertops'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvReportCabinetFinishDoorOptions: TcxGridDBColumn
        Caption = 'Cabinet Finish & Door Options'
        DataBinding.FieldName = 'CabinetFinishDoorOptions'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvReportHardwareOptions: TcxGridDBColumn
        Caption = 'Hardware Options'
        DataBinding.FieldName = 'HardwareOptions'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvReportGeneralConstruction: TcxGridDBColumn
        Caption = 'General Construction'
        DataBinding.FieldName = 'GeneralConstruction'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvReportSpecialPricing: TcxGridDBColumn
        Caption = 'Special Pricing'
        DataBinding.FieldName = 'SpecialPricing'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
    end
    object lvReport: TcxGridLevel
      GridView = tvReport
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 1525
    Height = 41
    Align = alTop
    TabOrder = 2
    ExplicitWidth = 658
    object Label1: TLabel
      Left = 668
      Top = 14
      Width = 44
      Height = 13
      Alignment = taRightJustify
      Caption = 'Grid View'
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 416
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmBuilderMarginAmountsReport.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        OnClick = btnRefreshGridClick
        GridLink = grdReport
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdReport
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
      object btnCollapseAll: TPCTCollapseAll
        Left = 211
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdReport
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdReport
      end
      object ToolButton2: TToolButton
        Left = 289
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 6
        Style = tbsSeparator
      end
      object btnExcel: TToolButton
        Left = 297
        Top = 0
        Caption = 'Export to Excel'
        ImageIndex = 11
        OnClick = btnExcelClick
      end
      object ToolButton4: TToolButton
        Left = 336
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 12
        Style = tbsSeparator
      end
      object btnDateRange: TToolButton
        Left = 344
        Top = 0
        Caption = 'btnDateRange'
        Enabled = False
        ImageIndex = 10
        OnClick = btnDateRangeClick
      end
    end
    object lblDateRange: TcxLabel
      Left = 441
      Top = 12
      Caption = 'Start Date: 1/1/2007 '
      ParentColor = False
      Style.Color = clBtnFace
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      Properties.Alignment.Vert = taVCenter
      TabOrder = 1
      AnchorY = 21
    end
    object cbGridView: TcxComboBox
      Left = 718
      Top = 11
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        'Totals'
        'Averages')
      Properties.OnChange = cbGridViewPropertiesChange
      TabOrder = 2
      Text = 'Totals'
      Width = 100
    end
  end
  object cxTabControl1: TcxTabControl [3]
    Left = 0
    Top = 41
    Width = 1525
    Height = 24
    Align = alTop
    TabOrder = 3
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
    ExplicitWidth = 658
    ClientRectBottom = 24
    ClientRectRight = 1525
    ClientRectTop = 24
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 514
    Top = 596
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 551
    Top = 596
  end
  inherited tmrCheckUpdate: TTimer
    Left = 478
    Top = 596
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 587
    Top = 596
  end
  object dsReport: TDataSource
    DataSet = qryReport
    Left = 376
    Top = 304
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 656
    Top = 596
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 624
    Top = 596
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdReport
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
      ReportDocument.CreationDate = 45590.559822488420000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel File|*.xls|All Files|*.*'
    Left = 560
    Top = 264
  end
  object qryReport: TFDQuery
    Connection = dmBuilderMarginAmountsReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      ''
      'SELECT '
      #9'JD.ID AS JobID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Sales_Class AS SalesClass'
      #9',CTL.bidtype AS Markets'
      #9',JD.Construction_Type AS ConstructionType'
      #9',C.Name AS Contractor'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.Finalized_Sales_Amount_Gross AS GrossFinalizedSalesAmount'
      #9',JD.Finalized_Sales_Amount_Gross - JC.TotalCost AS GrossProfit'
      #9',JD.Lot_Num'
      #9',CASE '
      
        #9#9'WHEN (ISNULL(JD.LF_Size_Final_Gross,0) = 0) OR (ISNULL(JC.Adju' +
        'stedLF,0) = 0) THEN 0'
      #9#9'ELSE JD.Finalized_Sales_Amount_Gross / JC.AdjustedLF'
      #9'END AS GrossFinalPricePerLF'
      #9',JD.pd_pctDES AS PCTDesigner'
      #9',JD.Buyer'
      #9',JD.Owner'
      #9',JD.Sales_Initial AS SalesRep'
      #9',CustomProduction AS Department'
      
        ' '#9',CASE WHEN JD.Part IN ('#39#39', '#39'A'#39') AND ISNULL(PD.IgnoreUnitCount,' +
        '0) = 0 THEN 1 ELSE 0 END AS NumberOfUnits'
      #9',JD.Approved_Sales AS SalesDate'
      #9',JD.Sales_Amount AS SalesAmount'
      #9',JD.LF_SIZE AS SalesLF'
      ''
      
        #9',CASE WHEN ISNULL(ISNULL(B.BaseHouseLF, JD.LF_SIZE),0) = 0 THEN' +
        ' NULL ELSE (ISNULL(B.BaseHouseAmount, JD.Sales_Amount) / ISNULL(' +
        'B.BaseHouseLF, JD.LF_SIZE)) END AS SalesPricePerLF'
      ''
      #9',JD.Green_Folder_Completed AS GreenFolderCompleteDate'
      #9',JD.Finalized_Sales AS FinalizedDate'
      #9',JD.Customer_Expected_Delivery AS CustomerExpectedDeliveryDate'
      #9',JD.Finalized_Sales_Amount AS FinalizedAmount'
      #9',JD.Comments AS FinalizedSalesComments'
      ''
      #9',JD.LF_Size_Final AS FinalizedLF'
      #9
      
        #9',CASE WHEN (ISNULL(JD.LF_Size_Final_Gross,0) = 0) THEN NULL ELS' +
        'E '
      
        #9#9'(ISNULL(JD.Finalized_Sales_Amount_Gross,0) - ISNULL(ISNULL(B.B' +
        'aseHouseAmount, JD.Sales_Amount),0)) /  JD.LF_Size_Final_Gross E' +
        'ND  AS FinalizedLiftPerLF '
      ''
      
        '--'#9',(CASE WHEN (ISNULL(JD.LF_Size_Final_Gross,0) = 0) OR (ISNULL' +
        '(JC.AdjustedLF,0) = 0) THEN NULL ELSE JD.Finalized_Sales_Amount_' +
        'Gross / JC.AdjustedLF END) '
      
        '--'#9#9'- (CASE WHEN ISNULL(JD.LF_SIZE,0) = 0 THEN NULL ELSE (JD.Sal' +
        'es_Amount / JD.LF_SIZE) END) AS FinalizedLiftPerLF'
      ''
      
        #9'--,CASE WHEN ISNULL(JD.HoursPerJob,0) = 0 THEN NULL ELSE (JC.Gr' +
        'ossProfit / JD.HoursPerJob) END AS GrossProfitShopHours'
      
        #9',CASE WHEN ISNULL(JD.LF_Size_Final,0) = 0 THEN NULL ELSE (JD.Fi' +
        'nalized_Sales_Amount / JD.LF_Size_Final) END AS FinalPerLF'
      
        #9',ISNULL(JC.DeliveryCost, 0) + ISNULL(JC.InstallCost, 0) + ISNUL' +
        'L(JC.TouchUpCost, 0) AS OutsideServicesTotalCost'
      #9',CASE '
      #9#9'WHEN JD.Finalized_Sales IS NOT NULL THEN JC.JobMargin ELSE 0'
      #9' END AS JobMarkup'
      #9',CT.Region AS Region'
      #9',CT.Sub_Region'
      ''
      #9',CT.County'
      #9',JD.Mfg_Start AS MfgStartDate'
      #9',JD.Shipped AS ShippedDate'
      #9',JD.Committed_Delivery_Date AS CommittedDeliveryDate'
      #9',JD.Wood_Type_Final AS WoodTypeFinal'
      #9',JC.AdjustedLF AS GrossFinalLF'
      #9',JC.TrueJobMargin * 100 AS JobMargin'
      #9',JC.Factor AS CabinetMarkup'
      #9',JC.InstallCost'
      #9',JC.TouchUpCost'
      #9',JC.CabinetCost AS ResultingCabinetPrice'
      #9',JC.ReferralCost'
      #9',JC.MarkupAmount'
      
        #9',CASE WHEN ISNULL(JD.LF_Size_Final_Gross,0) = 0 THEN NULL ELSE ' +
        'JC.ComputerCost / JD.LF_Size_Final_Gross END AS ComputerLFCost'
      
        #9',CASE WHEN ISNULL(JD.LF_Size_Final_Gross,0) = 0 THEN NULL ELSE ' +
        'JC.OptionsCost / JD.LF_Size_Final_Gross END AS OptionsLFCost'
      
        #9',CASE WHEN ISNULL(JD.LF_Size_Final_Gross,0) = 0 THEN NULL ELSE ' +
        'JC.FinishCost / JD.LF_Size_Final_Gross END AS FinishLFCost'
      
        #9',CASE WHEN ISNULL(JD.LF_Size_Final_Gross,0) = 0 THEN NULL ELSE ' +
        'JC.DeliveryCost / JD.LF_Size_Final_Gross END AS DeliveryLFCost'
      
        #9',CASE WHEN ISNULL(JD.LF_Size_Final_Gross,0) = 0 THEN NULL ELSE ' +
        'JC.InstallCost / JD.LF_Size_Final_Gross END AS InstallLFCost'
      
        #9',CASE WHEN ISNULL(JD.LF_Size_Final_Gross,0) = 0 THEN NULL ELSE ' +
        'JC.TouchUpCost / JD.LF_Size_Final_Gross END AS TouchUpLFCost'
      
        #9',CASE WHEN ISNULL(JD.LF_Size_Final_Gross,0) = 0 THEN NULL ELSE ' +
        '(ISNULL(JC.DeliveryCost, 0) + ISNULL(JC.InstallCost, 0) + ISNULL' +
        '(JC.TouchUpCost, 0)) / JD.LF_Size_Final_Gross END AS OutsideServ' +
        'icesLFCost'
      
        #9',CASE WHEN ISNULL(JD.LF_Size_Final_Gross,0) = 0 THEN NULL ELSE ' +
        '(JD.Finalized_Sales_Amount_Gross - JC.TotalCost) / JD.LF_Size_Fi' +
        'nal_Gross END AS GrossProfitLFCost'
      #9',P.ProjectName'
      #9',P.ManagedSelfManaged'
      #9',SH.Description AS SpecHome'
      #9',JC.TotalCost'
      
        #9',CASE WHEN ISNULL(JC.AdjustedLF,0) = 0 THEN NULL ELSE JC.TotalC' +
        'ost / JC.AdjustedLF END AS LFCost'
      
        #9',CASE WHEN ISNULL(JC.AdjustedLF,0) = 0 THEN NULL ELSE (JD.Final' +
        'ized_Sales_Amount_Gross - JC.TotalCost) / JC.AdjustedLF END AS L' +
        'FGrossProfit'
      #9',JC.CabinetCost'
      #9',JC.ComputerCost'
      #9',JC.OptionsCost'
      #9',JC.FinishCost'
      #9',JC.DeliveryCost'
      
        #9',ISNULL(JC.DeliveryCost, 0) + ISNULL(JC.InstallCost, 0) + ISNUL' +
        'L(JC.TouchUpCost, 0) AS OutsideServicesCost'
      #9',PP.[Plan]'
      ''
      
        #9',ISNULL(JD.Finalized_Sales_Amount_Gross,0) - ISNULL(ISNULL(B.Ba' +
        'seHouseAmount, JD.Sales_Amount),0) AS FinalizedLiftAmount'
      
        #9',ISNULL(JD.LF_Size_Final_Gross,0) - ISNULL(ISNULL(B.BaseHouseLF' +
        ', JD.LF_SIZE),0) AS DiffFinalizedLFSalesLF'
      ' '
      #9',CASE '
      #9#9'WHEN ('
      #9#9#9#9'SELECT ProductivityPercent'
      #9#9#9#9'FROM dbo.Manuf_Task_Department'
      #9#9#9#9'WHERE (TaskDepartmentID = 1)'
      #9#9#9#9') = 0'
      #9#9#9'THEN 0'
      #9#9'ELSE ISNULL(MBL.Baseline_Custom_Hours_Total, 0) / ('
      #9#9#9#9'SELECT ProductivityPercent'
      #9#9#9#9'FROM dbo.Manuf_Task_Department'
      #9#9#9#9'WHERE (TaskDepartmentID = 1)'
      #9#9#9#9')'
      #9#9'END + CASE '
      #9#9'WHEN ('
      #9#9#9#9'SELECT ProductivityPercent'
      #9#9#9#9'FROM dbo.Manuf_Task_Department'
      #9#9#9#9'WHERE (TaskDepartmentID = 2)'
      #9#9#9#9') = 0'
      #9#9#9'THEN 0'
      #9#9'ELSE ISNULL(MBL.Baseline_Door_Hours_Total, 0) / ('
      #9#9#9#9'SELECT ProductivityPercent'
      #9#9#9#9'FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_10'
      #9#9#9#9'WHERE (TaskDepartmentID = 2)'
      #9#9#9#9')'
      #9#9'END + CASE '
      #9#9'WHEN ('
      #9#9#9#9'SELECT ProductivityPercent'
      #9#9#9#9'FROM dbo.Manuf_Task_Department'
      #9#9#9#9'WHERE (TaskDepartmentID = 4)'
      #9#9#9#9') = 0'
      #9#9#9'THEN 0'
      #9#9'ELSE ISNULL(MBL.Baseline_FF_Hours_Total, 0) / ('
      #9#9#9#9'SELECT ProductivityPercent'
      #9#9#9#9'FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_8'
      #9#9#9#9'WHERE (TaskDepartmentID = 4)'
      #9#9#9#9')'
      #9#9'END + CASE '
      #9#9'WHEN ('
      #9#9#9#9'SELECT ProductivityPercent'
      #9#9#9#9'FROM dbo.Manuf_Task_Department'
      #9#9#9#9'WHERE (TaskDepartmentID = 5)'
      #9#9#9#9') = 0'
      #9#9#9'THEN 0'
      #9#9'ELSE ISNULL(MBL.Baseline_Final_Hours_Total, 0) / ('
      #9#9#9#9'SELECT ProductivityPercent'
      #9#9#9#9'FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_7'
      #9#9#9#9'WHERE (TaskDepartmentID = 5)'
      #9#9#9#9')'
      #9#9'END + CASE '
      #9#9'WHEN ('
      #9#9#9#9'SELECT ProductivityPercent'
      #9#9#9#9'FROM dbo.Manuf_Task_Department'
      #9#9#9#9'WHERE (TaskDepartmentID = 6)'
      #9#9#9#9') = 0'
      #9#9#9'THEN 0'
      #9#9'ELSE ISNULL(MBL.Baseline_Finishing_Hours_Total, 0) / ('
      #9#9#9#9'SELECT ProductivityPercent'
      #9#9#9#9'FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_6'
      #9#9#9#9'WHERE (TaskDepartmentID = 6)'
      #9#9#9#9')'
      #9#9'END + CASE '
      #9#9'WHEN ('
      #9#9#9#9'SELECT ProductivityPercent'
      #9#9#9#9'FROM dbo.Manuf_Task_Department'
      #9#9#9#9'WHERE (TaskDepartmentID = 8)'
      #9#9#9#9') = 0'
      #9#9#9'THEN 0'
      #9#9'ELSE ISNULL(MBL.Baseline_Milling_Hours_Total, 0) / ('
      #9#9#9#9'SELECT ProductivityPercent'
      #9#9#9#9'FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_5'
      #9#9#9#9'WHERE (TaskDepartmentID = 8)'
      #9#9#9#9')'
      #9#9'END + CASE '
      #9#9'WHEN ('
      #9#9#9#9'SELECT ProductivityPercent'
      #9#9#9#9'FROM dbo.Manuf_Task_Department'
      #9#9#9#9'WHERE (TaskDepartmentID = 9)'
      #9#9#9#9') = 0'
      #9#9#9'THEN 0'
      #9#9'ELSE ISNULL(MBL.Baseline_Molding_Hours_Total, 0) / ('
      #9#9#9#9'SELECT ProductivityPercent'
      #9#9#9#9'FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_4'
      #9#9#9#9'WHERE (TaskDepartmentID = 9)'
      #9#9#9#9')'
      #9#9'END + CASE '
      #9#9'WHEN ('
      #9#9#9#9'SELECT ProductivityPercent'
      #9#9#9#9'FROM dbo.Manuf_Task_Department'
      #9#9#9#9'WHERE (TaskDepartmentID = 10)'
      #9#9#9#9') = 0'
      #9#9#9'THEN 0'
      #9#9'ELSE ISNULL(MBL.Baseline_Nailing_Hours_Total, 0) / ('
      #9#9#9#9'SELECT ProductivityPercent'
      #9#9#9#9'FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_3'
      #9#9#9#9'WHERE (TaskDepartmentID = 10)'
      #9#9#9#9')'
      #9#9'END + CASE '
      #9#9'WHEN ('
      #9#9#9#9'SELECT ProductivityPercent'
      #9#9#9#9'FROM dbo.Manuf_Task_Department'
      #9#9#9#9'WHERE (TaskDepartmentID = 11)'
      #9#9#9#9') = 0'
      #9#9#9'THEN 0'
      #9#9'ELSE ISNULL(MBL.Baseline_Storage_Hours_Total, 0) / ('
      #9#9#9#9'SELECT ProductivityPercent'
      #9#9#9#9'FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_2'
      #9#9#9#9'WHERE (TaskDepartmentID = 11)'
      #9#9#9#9')'
      #9#9'END + CASE '
      #9#9'WHEN ('
      #9#9#9#9'SELECT ProductivityPercent'
      #9#9#9#9'FROM dbo.Manuf_Task_Department'
      #9#9#9#9'WHERE (TaskDepartmentID = 13)'
      #9#9#9#9') = 0'
      #9#9#9'THEN 0'
      #9#9'ELSE ISNULL(MBL.Baseline_Sanding_Hours_Total, 0) / ('
      #9#9#9#9'SELECT ProductivityPercent'
      #9#9#9#9'FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_1'
      #9#9#9#9'WHERE (TaskDepartmentID = 13)'
      #9#9#9#9')'
      #9#9'END AS MfgShopHours'
      #9',B.BaseHouseAmount AS PCOBaseHouseAmount'
      #9',B.BaseHouseLF AS PCOBaseHouseLF'
      #9',ISNULL(B.BaseHouseAmount, JD.Sales_Amount) AS BaseHouseAmount'
      #9',ISNULL(B.BaseHouseLF, JD.LF_SIZE) AS BaseHouseLF'
      ''
      
        #9',CASE WHEN ISNULL(COALESCE(B.BaseHouseLF, JD.LF_SIZE),0) = 0 TH' +
        'EN NULL ELSE '
      #9#9'ISNULL(B.BaseHouseAmount, JD.Sales_Amount) / '
      #9#9#9'ISNULL(B.BaseHouseLF, JD.LF_SIZE) END AS BaseHouseAmountPerLF'
      ''
      #9',O.StructuralOptions'
      #9',O.DesignerPackages'
      #9',O.AdditionalCabinets'
      #9',O.Builtins'
      #9',O.AdditionalCabinetFeatures'
      #9',O.Appliances'
      #9',O.Plumbing'
      #9',O.Countertops'
      #9',O.CabinetFinishDoorOptions'
      #9',O.HardwareOptions'
      #9',O.GeneralConstruction'
      #9',O.SpecialPricing'
      #9',PCO.PCONumber'
      #9',CASE'
      
        #9#9'WHEN ISNULL(LCD.CabinetDesign,0) = 1 AND ISNULL(LCD.CabinetDes' +
        'ignComplete,0) = 0 THEN (SELECT Description FROM [dbo].[Selectio' +
        'nsStage] WHERE ID = 1) -- 0 Late Change'
      
        #9#9'WHEN JD.Shipped IS NOT NULL THEN (SELECT Description FROM [dbo' +
        '].[SelectionsStage] WHERE ID = 12) -- 7 Shipped'
      
        #9#9'WHEN JD.Finalized_Sales IS NOT NULL THEN (SELECT Description F' +
        'ROM [dbo].[SelectionsStage] WHERE ID = 11) -- 6 Manufacting'
      
        #9#9'WHEN JD.Green_Folder_Completed IS NOT NULL THEN (SELECT Descri' +
        'ption FROM [dbo].[SelectionsStage] WHERE ID = 10) -- 5 Green Fol' +
        'der Complete'
      
        #9#9'WHEN JD.Final_Field_Measure IS NOT NULL AND pd_POApproval IS N' +
        'OT NULL THEN (SELECT Description FROM [dbo].[SelectionsStage] WH' +
        'ERE ID = 9) -- 4 Order Processing'#9#9#9
      
        #9#9'WHEN JD.pd_POApproval IS NOT NULL THEN (SELECT Description FRO' +
        'M [dbo].[SelectionsStage] WHERE ID = 8) -- 3 Selections Complete'
      
        #9#9'WHEN PD.SelectionsReceived IS NOT NULL THEN (SELECT Descriptio' +
        'n FROM [dbo].[SelectionsStage] WHERE ID = 13) -- 2.5 Selections ' +
        'Processing '
      
        #9#9'WHEN JD.pd_CustomerApproval IS NOT NULL THEN (SELECT Descripti' +
        'on FROM [dbo].[SelectionsStage] WHERE ID = 7) -- 2.4 Builder App' +
        'roval'
      
        #9#9'WHEN JD.pd_SelectionsAuth IS NOT NULL THEN (SELECT Description' +
        ' FROM [dbo].[SelectionsStage] WHERE ID = 6) -- 2.3 Customer Draw' +
        'ing Approval'
      
        #9#9'WHEN JD.pd_ProposalSent IS NOT NULL THEN (SELECT Description F' +
        'ROM [dbo].[SelectionsStage] WHERE ID = 5) -- 2.2 Customer Select' +
        'ion Approval'
      
        #9#9'WHEN JD.pd_BuyerNotification IS NOT NULL THEN (SELECT Descript' +
        'ion FROM [dbo].[SelectionsStage] WHERE ID = 4) -- 2.1 Customer M' +
        'eeting'
      
        #9#9'WHEN JD.pd_ConstructionReleaseDate IS NOT NULL OR PD.SalesRele' +
        'aseDate IS NOT NULL THEN (SELECT Description FROM [dbo].[Selecti' +
        'onsStage] WHERE ID = 3) -- 2- Sales Release'
      
        #9' ELSE (SELECT Description FROM [dbo].[SelectionsStage] WHERE ID' +
        ' = 2)'
      #9' END SelectionsStage'
      'FROM dbo.PCJobData AS JD'
      #9'INNER JOIN dbo.customteamlog AS CTL ON JD.ID = CTL.jobnum'
      #9'LEFT OUTER JOIN dbo.Contractor AS C ON JD.ContractorID = C.ID'
      #9'LEFT OUTER JOIN dbo.JobCosting AS JC ON JD.ID = JC.ExternalID'
      #9'LEFT OUTER JOIN dbo.Cities AS CT ON JD.Job_Location = CT.City'
      #9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN dbo.SpecHome AS SH ON SH.ID = JD.SpecHomeID'
      
        ' '#9'LEFT OUTER JOIN LateChangesByDepartment LCD ON LCD.JobID = JD.' +
        'ID'
      #9'LEFT OUTER JOIN ('
      #9'SELECT TOP (100) PERCENT MTQ.JobID'
      #9#9',SUM(('
      #9#9#9#9'CASE '
      #9#9#9#9#9'WHEN MTD.TaskDepartmentID = '#39'1'#39
      #9#9#9#9#9#9'THEN (MTQ.TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0))'
      #9#9#9#9#9'END'
      #9#9#9#9')) AS Baseline_Custom_Hours_Total'
      #9#9',SUM(('
      #9#9#9#9'CASE '
      #9#9#9#9#9'WHEN MTD.TaskDepartmentID = '#39'2'#39
      #9#9#9#9#9#9'THEN (MTQ.TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0))'
      #9#9#9#9#9'END'
      #9#9#9#9')) AS Baseline_Door_Hours_Total'
      #9#9',SUM(('
      #9#9#9#9'CASE '
      #9#9#9#9#9'WHEN MTD.TaskDepartmentID = '#39'3'#39
      #9#9#9#9#9#9'THEN (MTQ.TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0))'
      #9#9#9#9#9'END'
      #9#9#9#9')) AS Baseline_Eng_Hours_Total'
      #9#9',SUM(('
      #9#9#9#9'CASE '
      #9#9#9#9#9'WHEN MTD.TaskDepartmentID = '#39'4'#39
      #9#9#9#9#9#9'THEN (MTQ.TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0))'
      #9#9#9#9#9'END'
      #9#9#9#9')) AS Baseline_FF_Hours_Total'
      #9#9',SUM(('
      #9#9#9#9'CASE '
      #9#9#9#9#9'WHEN MTD.TaskDepartmentID = '#39'5'#39
      #9#9#9#9#9#9'THEN (MTQ.TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0))'
      #9#9#9#9#9'END'
      #9#9#9#9')) AS Baseline_Final_Hours_Total'
      #9#9',SUM(('
      #9#9#9#9'CASE '
      #9#9#9#9#9'WHEN MTD.TaskDepartmentID = '#39'6'#39
      #9#9#9#9#9#9'THEN (MTQ.TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0))'
      #9#9#9#9#9'END'
      #9#9#9#9')) AS Baseline_Finishing_Hours_Total'
      #9#9',SUM(('
      #9#9#9#9'CASE '
      #9#9#9#9#9'WHEN MTD.TaskDepartmentID = '#39'8'#39
      #9#9#9#9#9#9'THEN (MTQ.TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0))'
      #9#9#9#9#9'END'
      #9#9#9#9')) AS Baseline_Milling_Hours_Total'
      #9#9',SUM(('
      #9#9#9#9'CASE '
      #9#9#9#9#9'WHEN MTD.TaskDepartmentID = '#39'9'#39
      #9#9#9#9#9#9'THEN (MTQ.TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0))'
      #9#9#9#9#9'END'
      #9#9#9#9')) AS Baseline_Molding_Hours_Total'
      #9#9',SUM(('
      #9#9#9#9'CASE '
      #9#9#9#9#9'WHEN MTD.TaskDepartmentID = '#39'10'#39
      #9#9#9#9#9#9'THEN (MTQ.TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0))'
      #9#9#9#9#9'END'
      #9#9#9#9')) AS Baseline_Nailing_Hours_Total'
      #9#9',SUM(('
      #9#9#9#9'CASE '
      #9#9#9#9#9'WHEN MTD.TaskDepartmentID = '#39'11'#39
      #9#9#9#9#9#9'THEN (MTQ.TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0))'
      #9#9#9#9#9'END'
      #9#9#9#9')) AS Baseline_Storage_Hours_Total'
      #9#9',SUM(('
      #9#9#9#9'CASE '
      #9#9#9#9#9'WHEN MTD.TaskDepartmentID = '#39'13'#39
      #9#9#9#9#9#9'THEN (MTQ.TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0))'
      #9#9#9#9#9'END'
      #9#9#9#9')) AS Baseline_Sanding_Hours_Total'
      
        #9#9',SUM(MTQ.TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) AS B' +
        'aseline_Mfg_Hours_Total'
      
        #9#9',SUM(EST.TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) AS E' +
        'stimated_Mfg_Hours_Total'
      
        #9#9',SUM(MTQ.RemainingQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) ' +
        'AS Baseline_Mfg_Hours_Remaining'
      #9#9',AVG(CASE '
      #9#9#9#9'WHEN MTQ.Task_ID IN ('
      #9#9#9#9#9#9'671'
      #9#9#9#9#9#9',1062'
      #9#9#9#9#9#9')'
      #9#9#9#9#9'THEN MTQ.PercentComplete'
      #9#9#9#9'END) * 100 AS OrderMaterialPerc'
      #9'FROM dbo.Manuf_Task_Department AS MTD'
      
        #9'INNER JOIN dbo.Manuf_Reference_Labor AS MRL ON MTD.TaskDepartme' +
        'ntID = MRL.TaskDepartmentID'
      
        #9'INNER JOIN dbo.Manuf_Task_Quantities AS MTQ ON MRL.LaborID = MT' +
        'Q.Task_ID'
      
        #9'LEFT OUTER JOIN dbo._MfgTasksQty_Estimate AS EST ON EST.ManufID' +
        ' = MTQ.ManufID'
      #9'GROUP BY MTQ.JobID'
      #9') AS MBL ON JD.ID = MBL.JobID'
      #9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      #9'LEFT OUTER JOIN ProjectPlans PP ON PP.ID = PD.PlanID'
      #9'LEFT OUTER JOIN mpcs.dbo.PCOs PCO ON PCO.ID = PD.PCOID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.PCOProjectStakeHolders PSH ON PSH.PCOI' +
        'D = PD.PCOID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.ProjectPlansContractAddendum B ON B.Pl' +
        'anID = PD.PlanID AND B.ContractAddendumID = PSH.ContractAddendum' +
        'ID'
      #9'LEFT OUTER JOIN '
      #9#9'('
      #9#9'SELECT '
      #9#9#9'LO.JobID'
      
        #9#9#9',SUM(CASE WHEN CAT.Description = '#39'Structural Options'#39' THEN (I' +
        'SNULL(LO.Qty,1) * LO.BuilderPrice) END) AS StructuralOptions'
      
        #9#9#9',SUM(CASE WHEN CAT.Description = '#39'Designer Packages'#39' THEN (IS' +
        'NULL(LO.Qty,1) * LO.BuilderPrice) END) AS DesignerPackages'
      
        #9#9#9',SUM(CASE WHEN CAT.Description = '#39'Additional Cabinets'#39' THEN (' +
        'ISNULL(LO.Qty,1) * LO.BuilderPrice) END) AS AdditionalCabinets'
      
        #9#9#9',SUM(CASE WHEN CAT.Description = '#39'Built-ins'#39' THEN (ISNULL(LO.' +
        'Qty,1) * LO.BuilderPrice) END) AS Builtins'
      
        #9#9#9',SUM(CASE WHEN CAT.Description = '#39'Additional Cabinet Features' +
        #39' THEN (ISNULL(LO.Qty,1) * LO.BuilderPrice) END) AS AdditionalCa' +
        'binetFeatures'
      
        #9#9#9',SUM(CASE WHEN CAT.Description = '#39'Appliances'#39' THEN (ISNULL(LO' +
        '.Qty,1) * LO.BuilderPrice) END) AS Appliances'
      
        #9#9#9',SUM(CASE WHEN CAT.Description = '#39'Plumbing'#39' THEN (ISNULL(LO.Q' +
        'ty,1) * LO.BuilderPrice) END) AS Plumbing'
      
        #9#9#9',SUM(CASE WHEN CAT.Description = '#39'Countertops'#39' THEN (ISNULL(L' +
        'O.Qty,1) * LO.BuilderPrice) END) AS Countertops'
      
        #9#9#9',SUM(CASE WHEN CAT.Description = '#39'Cabinet Finish & Door Optio' +
        'ns'#39' THEN (ISNULL(LO.Qty,1) * LO.BuilderPrice) END) AS CabinetFin' +
        'ishDoorOptions'
      
        #9#9#9',SUM(CASE WHEN CAT.Description = '#39'Hardware Options'#39' THEN (ISN' +
        'ULL(LO.Qty,1) * LO.BuilderPrice) END) AS HardwareOptions'
      
        #9#9#9',SUM(CASE WHEN CAT.Description = '#39'General Construction'#39' THEN ' +
        '(ISNULL(LO.Qty,1) * LO.BuilderPrice) END) AS GeneralConstruction'
      
        #9#9#9',SUM(CASE WHEN CAT.Description = '#39'Special Pricing'#39' THEN (ISNU' +
        'LL(LO.Qty,1) * LO.BuilderPrice) END) AS SpecialPricing'
      #9#9'FROM CompanyOptions.dbo.LotOptions LO'
      
        #9#9#9'INNER JOIN CompanyOptions.dbo.ProjectOptions PO ON PO.ID = LO' +
        '.ProjectOptionsID'
      
        #9#9#9'INNER JOIN CompanyOptions.dbo.BuilderOptions BO ON BO.ID = PO' +
        '.BuilderOptionsID'
      #9#9#9'INNER JOIN CompanyOptions.dbo.Options O ON O.ID = BO.OptionID'
      
        #9#9#9'INNER JOIN CompanyOptions.dbo.OptionsAllCategories AC ON AC.I' +
        'D = O.CategoriesID'
      
        #9#9#9'INNER JOIN CompanyOptions.dbo.LotSelectionVersions V ON V.Job' +
        'ID = LO.JobID AND V.ID = LO.VersionID AND V.FinalVersionDate IS ' +
        'NOT NULL'
      
        #9#9#9'INNER JOIN CompanyOptions.dbo.OptionMainCategories CAT ON CAT' +
        '.ID = AC.MainCategoryID'
      #9#9'GROUP BY LO.JobID) O ON O.JobID = JD.ID'
      ''
      'WHERE (COALESCE(JD.Sales_Initial, N'#39#39') NOT LIKE '#39'IT'#39')'
      #9'AND (JD.JobNum NOT IN (888, 999))'
      
        #9'AND CAST(JD.Finalized_Sales AS DATE) BETWEEN CAST(@STARTDATE AS' +
        ' DATE) AND CAST(@ENDDATE AS DATE)')
    Left = 344
    Top = 304
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45839d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45869d
      end>
  end
  object pmPeriod: TPopupMenu
    Left = 360
    Top = 242
    object GroupByDayMeet: TMenuItem
      Caption = 'Group By Day'
      Checked = True
      OnClick = GroupByDayMeetClick
    end
    object GroupByWeekMeet: TMenuItem
      Caption = 'Group By Week'
      ImageIndex = 9
      OnClick = GroupByWeekMeetClick
    end
    object GroupByMonthMeet: TMenuItem
      Caption = 'Group By Month'
      ImageIndex = 10
      OnClick = GroupByMonthMeetClick
    end
    object GroupByQuarterMeet: TMenuItem
      Caption = 'Group By Quarter'
      ImageIndex = 11
      OnClick = GroupByQuarterMeetClick
    end
    object GroupYearMeet: TMenuItem
      Caption = 'Group By Year'
      ImageIndex = 11
      OnClick = GroupYearMeetClick
    end
    object MenuItem1: TMenuItem
      Caption = '-'
    end
    object Clear1: TMenuItem
      Caption = 'Clear'
      OnClick = Clear1Click
    end
  end
  object imgSortGlyphs: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 12583272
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
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdReport
    PopupMenus = <>
    Left = 360
    Top = 377
  end
end
