object frmSageInfo: TfrmSageInfo
  Left = 0
  Top = 0
  Caption = 'frmSageInfo'
  ClientHeight = 814
  ClientWidth = 1348
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 1348
    Height = 81
    Align = alTop
    Buttons = []
    Caption = 'Job Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitWidth = 1063
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 81
    Width = 1348
    Height = 733
    Align = alClient
    Buttons = []
    Caption = 'Sage Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitLeft = 8
    ExplicitTop = 200
    ExplicitWidth = 1041
    ExplicitHeight = 409
    object grdHeader: TcxGrid
      Left = 1
      Top = 24
      Width = 1340
      Height = 702
      Align = alClient
      TabOrder = 0
      RootLevelOptions.DetailTabsPosition = dtpTop
      ExplicitLeft = 16
      ExplicitTop = 32
      ExplicitWidth = 1001
      ExplicitHeight = 353
      object tvHeader: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        FindPanel.InfoText = 'Enter text to Filter...'
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsSageHeader
        DataController.KeyFieldNames = 'InvoiceNo'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmAccounting.styOddRow
        object tvHeaderJobNumPart: TcxGridDBColumn
          DataBinding.FieldName = 'JobNumPart'
          Width = 81
        end
        object tvHeaderInvoiceNo: TcxGridDBColumn
          DataBinding.FieldName = 'InvoiceNo'
          Width = 63
        end
        object tvHeaderHeaderSeqNo: TcxGridDBColumn
          Caption = 'Header Seq No'
          DataBinding.FieldName = 'HeaderSeqNo'
          Width = 67
        end
        object tvHeaderModuleCode: TcxGridDBColumn
          Caption = 'Module Code'
          DataBinding.FieldName = 'ModuleCode'
          Width = 45
        end
        object tvHeaderInvoiceType: TcxGridDBColumn
          Caption = 'Invoice Type'
          DataBinding.FieldName = 'InvoiceType'
          Width = 50
        end
        object tvHeaderInvoiceDate: TcxGridDBColumn
          Caption = 'Invoice Date'
          DataBinding.FieldName = 'InvoiceDate'
          Width = 80
        end
        object tvHeaderTransactionDate: TcxGridDBColumn
          Caption = 'Transaction Date'
          DataBinding.FieldName = 'TransactionDate'
          Width = 78
        end
        object tvHeaderJobNo: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNo'
          Width = 59
        end
        object tvHeaderID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Width = 55
        end
        object tvHeaderJobNum: TcxGridDBColumn
          DataBinding.FieldName = 'JobNum'
        end
        object tvHeaderPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
        end
        object tvHeaderFinalized_Sales_Amount: TcxGridDBColumn
          Caption = 'Finalized Sales Amount'
          DataBinding.FieldName = 'Finalized_Sales_Amount'
        end
        object tvHeaderDeposit_Amount: TcxGridDBColumn
          DataBinding.FieldName = 'Deposit_Amount'
          Width = 84
        end
        object tvHeaderDeposit_Invoiced: TcxGridDBColumn
          DataBinding.FieldName = 'Deposit_Invoiced'
        end
        object tvHeaderDeposit_Received: TcxGridDBColumn
          DataBinding.FieldName = 'Deposit_Received'
        end
        object tvHeaderDesign_Deposit_Amount: TcxGridDBColumn
          Caption = 'Design Deposit Amount'
          DataBinding.FieldName = 'Design_Deposit_Amount'
          Width = 111
        end
        object tvHeaderDesign_Deposit_Received: TcxGridDBColumn
          Caption = 'Design Deposit Received'
          DataBinding.FieldName = 'Design_Deposit_Received'
        end
        object tvHeaderInvoiceDueDate: TcxGridDBColumn
          DataBinding.FieldName = 'InvoiceDueDate'
        end
        object tvHeaderDiscountDueDate: TcxGridDBColumn
          DataBinding.FieldName = 'DiscountDueDate'
        end
        object tvHeaderSalesOrderNo: TcxGridDBColumn
          DataBinding.FieldName = 'SalesOrderNo'
        end
        object tvHeaderOrderType: TcxGridDBColumn
          Caption = 'Order Type'
          DataBinding.FieldName = 'OrderType'
          Width = 65
        end
        object tvHeaderOrderDate: TcxGridDBColumn
          DataBinding.FieldName = 'OrderDate'
        end
        object tvHeaderBillToName: TcxGridDBColumn
          DataBinding.FieldName = 'BillToName'
          Width = 153
        end
        object tvHeaderBillToAddress1: TcxGridDBColumn
          DataBinding.FieldName = 'BillToAddress1'
          Width = 160
        end
        object tvHeaderBillToCity: TcxGridDBColumn
          DataBinding.FieldName = 'BillToCity'
          Width = 114
        end
        object tvHeaderBillToState: TcxGridDBColumn
          Caption = 'BillTo State'
          DataBinding.FieldName = 'BillToState'
          Width = 38
        end
        object tvHeaderBillToZipCode: TcxGridDBColumn
          Caption = 'BillTo Zip Code'
          DataBinding.FieldName = 'BillToZipCode'
        end
        object tvHeaderBillToCountryCode: TcxGridDBColumn
          Caption = 'BillTo Country Code'
          DataBinding.FieldName = 'BillToCountryCode'
          Width = 64
        end
        object tvHeaderShipToCode: TcxGridDBColumn
          Caption = 'ShipTo Code'
          DataBinding.FieldName = 'ShipToCode'
          Width = 41
        end
        object tvHeaderShipToName: TcxGridDBColumn
          DataBinding.FieldName = 'ShipToName'
          Width = 145
        end
        object tvHeaderShipToAddress1: TcxGridDBColumn
          DataBinding.FieldName = 'ShipToAddress1'
          Width = 92
        end
        object tvHeaderShipToCity: TcxGridDBColumn
          DataBinding.FieldName = 'ShipToCity'
          Width = 73
        end
        object tvHeaderShipToState: TcxGridDBColumn
          Caption = 'ShipTo State'
          DataBinding.FieldName = 'ShipToState'
          Width = 51
        end
        object tvHeaderShipToZipCode: TcxGridDBColumn
          Caption = 'ShipTo Zip Code'
          DataBinding.FieldName = 'ShipToZipCode'
        end
        object tvHeaderShipToCountryCode: TcxGridDBColumn
          Caption = 'ShipTo Country Code'
          DataBinding.FieldName = 'ShipToCountryCode'
          Width = 56
        end
        object tvHeaderShipDate: TcxGridDBColumn
          DataBinding.FieldName = 'ShipDate'
        end
        object tvHeaderSplitCommissions: TcxGridDBColumn
          Caption = 'Split Commissions'
          DataBinding.FieldName = 'SplitCommissions'
          Width = 80
        end
        object tvHeaderPaymentType: TcxGridDBColumn
          Caption = 'Payment Type'
          DataBinding.FieldName = 'PaymentType'
          Width = 53
        end
        object tvHeaderUserKey: TcxGridDBColumn
          DataBinding.FieldName = 'UserKey'
        end
        object tvHeaderEmailAddress: TcxGridDBColumn
          DataBinding.FieldName = 'EmailAddress'
          Width = 100
        end
        object tvHeaderTaxableSalesAmt: TcxGridDBColumn
          DataBinding.FieldName = 'TaxableSalesAmt'
        end
        object tvHeaderNonTaxableSalesAmt: TcxGridDBColumn
          DataBinding.FieldName = 'NonTaxableSalesAmt'
        end
        object tvHeaderFreightAmt: TcxGridDBColumn
          DataBinding.FieldName = 'FreightAmt'
        end
        object tvHeaderSalesTaxAmt: TcxGridDBColumn
          DataBinding.FieldName = 'SalesTaxAmt'
        end
        object tvHeaderCostOfSalesAmt: TcxGridDBColumn
          DataBinding.FieldName = 'CostOfSalesAmt'
        end
        object tvHeaderAmountSubjectToDiscount: TcxGridDBColumn
          DataBinding.FieldName = 'AmountSubjectToDiscount'
        end
        object tvHeaderDiscountRate: TcxGridDBColumn
          DataBinding.FieldName = 'DiscountRate'
        end
        object tvHeaderDiscountAmt: TcxGridDBColumn
          DataBinding.FieldName = 'DiscountAmt'
        end
        object tvHeaderSalesSubjectToComm: TcxGridDBColumn
          DataBinding.FieldName = 'SalesSubjectToComm'
        end
        object tvHeaderCostSubjectToComm: TcxGridDBColumn
          DataBinding.FieldName = 'CostSubjectToComm'
        end
        object tvHeaderCommissionRate: TcxGridDBColumn
          DataBinding.FieldName = 'CommissionRate'
        end
        object tvHeaderCommissionAmt: TcxGridDBColumn
          DataBinding.FieldName = 'CommissionAmt'
        end
        object tvHeaderSplitCommRate2: TcxGridDBColumn
          DataBinding.FieldName = 'SplitCommRate2'
        end
        object tvHeaderSplitCommRate3: TcxGridDBColumn
          DataBinding.FieldName = 'SplitCommRate3'
        end
        object tvHeaderSplitCommRate4: TcxGridDBColumn
          DataBinding.FieldName = 'SplitCommRate4'
        end
        object tvHeaderSplitCommRate5: TcxGridDBColumn
          DataBinding.FieldName = 'SplitCommRate5'
        end
        object tvHeaderDepositAmt: TcxGridDBColumn
          DataBinding.FieldName = 'DepositAmt'
        end
        object tvHeaderWeight: TcxGridDBColumn
          DataBinding.FieldName = 'Weight'
        end
        object tvHeaderRetentionAmt: TcxGridDBColumn
          DataBinding.FieldName = 'RetentionAmt'
        end
        object tvHeaderNumberOfPackages: TcxGridDBColumn
          DataBinding.FieldName = 'NumberOfPackages'
          Width = 128
        end
        object tvHeaderDateUpdated: TcxGridDBColumn
          DataBinding.FieldName = 'DateUpdated'
          Width = 93
        end
        object tvHeaderTimeUpdated: TcxGridDBColumn
          DataBinding.FieldName = 'TimeUpdated'
          Width = 81
        end
        object tvHeaderUserUpdatedKey: TcxGridDBColumn
          DataBinding.FieldName = 'UserUpdatedKey'
          Width = 76
        end
        object tvHeaderUDF_INV_TYPE: TcxGridDBColumn
          DataBinding.FieldName = 'UDF_INV_TYPE'
          Width = 54
        end
        object tvHeaderUDF_NAME: TcxGridDBColumn
          DataBinding.FieldName = 'UDF_NAME'
          Width = 75
        end
        object tvHeaderUDF_ALT_ADD: TcxGridDBColumn
          DataBinding.FieldName = 'UDF_ALT_ADD'
          Width = 59
        end
        object tvHeaderUDF_VIEW_CO: TcxGridDBColumn
          DataBinding.FieldName = 'UDF_VIEW_CO'
          Width = 43
        end
        object tvHeaderMultipleSalesOrdersApplied: TcxGridDBColumn
          DataBinding.FieldName = 'MultipleSalesOrdersApplied'
          Width = 61
        end
        object tvHeaderMultipleCustomerPONos: TcxGridDBColumn
          DataBinding.FieldName = 'MultipleCustomerPONos'
          Width = 45
        end
        object tvHeaderMultipleDepositsApplied: TcxGridDBColumn
          DataBinding.FieldName = 'MultipleDepositsApplied'
          Width = 80
        end
        object tvHeaderEInvoiceId: TcxGridDBColumn
          DataBinding.FieldName = 'EInvoiceId'
          Width = 67
        end
        object tvHeaderEncryptedVals: TcxGridDBColumn
          DataBinding.FieldName = 'EncryptedVals'
          Width = 75
        end
      end
      object tvDetail: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsSageDetail
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmAccounting.styOddRow
        object tvDetailJobNumPart: TcxGridDBColumn
          DataBinding.FieldName = 'JobNumPart'
        end
        object tvDetailInvoiceNo: TcxGridDBColumn
          DataBinding.FieldName = 'InvoiceNo'
          Width = 66
        end
        object tvDetailHeaderSeqNo: TcxGridDBColumn
          DataBinding.FieldName = 'HeaderSeqNo'
          Width = 62
        end
        object tvDetailDetailSeqNo: TcxGridDBColumn
          DataBinding.FieldName = 'DetailSeqNo'
          Width = 55
        end
        object tvDetailItemCode: TcxGridDBColumn
          DataBinding.FieldName = 'ItemCode'
          Width = 105
        end
        object tvDetailItemType: TcxGridDBColumn
          DataBinding.FieldName = 'ItemType'
          Width = 55
        end
        object tvDetailItemCodeDesc: TcxGridDBColumn
          DataBinding.FieldName = 'ItemCodeDesc'
        end
        object tvDetailExtendedDescriptionKey: TcxGridDBColumn
          DataBinding.FieldName = 'ExtendedDescriptionKey'
        end
        object tvDetailSalesAcctKey: TcxGridDBColumn
          DataBinding.FieldName = 'SalesAcctKey'
        end
        object tvDetailCostOfGoodsSoldAcctKey: TcxGridDBColumn
          DataBinding.FieldName = 'CostOfGoodsSoldAcctKey'
        end
        object tvDetailInventoryAcctKey: TcxGridDBColumn
          DataBinding.FieldName = 'InventoryAcctKey'
        end
        object tvDetailUnitOfMeasure: TcxGridDBColumn
          DataBinding.FieldName = 'UnitOfMeasure'
        end
        object tvDetailSubjectToExemption: TcxGridDBColumn
          DataBinding.FieldName = 'SubjectToExemption'
        end
        object tvDetailCommissionable: TcxGridDBColumn
          DataBinding.FieldName = 'Commissionable'
        end
        object tvDetailTaxClass: TcxGridDBColumn
          DataBinding.FieldName = 'TaxClass'
        end
        object tvDetailDiscount: TcxGridDBColumn
          DataBinding.FieldName = 'Discount'
        end
        object tvDetailDropShip: TcxGridDBColumn
          DataBinding.FieldName = 'DropShip'
        end
        object tvDetailWarehouseCode: TcxGridDBColumn
          DataBinding.FieldName = 'WarehouseCode'
        end
        object tvDetailPriceLevel: TcxGridDBColumn
          DataBinding.FieldName = 'PriceLevel'
        end
        object tvDetailProductLine: TcxGridDBColumn
          DataBinding.FieldName = 'ProductLine'
        end
        object tvDetailValuation: TcxGridDBColumn
          DataBinding.FieldName = 'Valuation'
        end
        object tvDetailPriceOverridden: TcxGridDBColumn
          DataBinding.FieldName = 'PriceOverridden'
        end
        object tvDetailOrderWarehouse: TcxGridDBColumn
          DataBinding.FieldName = 'OrderWarehouse'
        end
        object tvDetailRevision: TcxGridDBColumn
          DataBinding.FieldName = 'Revision'
        end
        object tvDetailBillOption1: TcxGridDBColumn
          DataBinding.FieldName = 'BillOption1'
        end
        object tvDetailBillOption2: TcxGridDBColumn
          DataBinding.FieldName = 'BillOption2'
        end
        object tvDetailBillOption3: TcxGridDBColumn
          DataBinding.FieldName = 'BillOption3'
        end
        object tvDetailBillOption4: TcxGridDBColumn
          DataBinding.FieldName = 'BillOption4'
        end
        object tvDetailBillOption5: TcxGridDBColumn
          DataBinding.FieldName = 'BillOption5'
        end
        object tvDetailBillOption6: TcxGridDBColumn
          DataBinding.FieldName = 'BillOption6'
        end
        object tvDetailBillOption7: TcxGridDBColumn
          DataBinding.FieldName = 'BillOption7'
        end
        object tvDetailBillOption8: TcxGridDBColumn
          DataBinding.FieldName = 'BillOption8'
        end
        object tvDetailBillOption9: TcxGridDBColumn
          DataBinding.FieldName = 'BillOption9'
        end
        object tvDetailKitItem: TcxGridDBColumn
          DataBinding.FieldName = 'KitItem'
        end
        object tvDetailExplodedKitItem: TcxGridDBColumn
          DataBinding.FieldName = 'ExplodedKitItem'
        end
        object tvDetailSkipPrintCompLine: TcxGridDBColumn
          DataBinding.FieldName = 'SkipPrintCompLine'
        end
        object tvDetailStandardKitBill: TcxGridDBColumn
          DataBinding.FieldName = 'StandardKitBill'
        end
        object tvDetailAliasItemNo: TcxGridDBColumn
          DataBinding.FieldName = 'AliasItemNo'
        end
        object tvDetailCustomerAction: TcxGridDBColumn
          DataBinding.FieldName = 'CustomerAction'
        end
        object tvDetailItemAction: TcxGridDBColumn
          DataBinding.FieldName = 'ItemAction'
        end
        object tvDetailWarrantyCode: TcxGridDBColumn
          DataBinding.FieldName = 'WarrantyCode'
        end
        object tvDetailExpirationDate: TcxGridDBColumn
          DataBinding.FieldName = 'ExpirationDate'
        end
        object tvDetailExpirationOverridden: TcxGridDBColumn
          DataBinding.FieldName = 'ExpirationOverridden'
        end
        object tvDetailCostCode: TcxGridDBColumn
          DataBinding.FieldName = 'CostCode'
        end
        object tvDetailCostType: TcxGridDBColumn
          DataBinding.FieldName = 'CostType'
        end
        object tvDetailCommentText: TcxGridDBColumn
          DataBinding.FieldName = 'CommentText'
          Width = 204
        end
        object tvDetailPromiseDate: TcxGridDBColumn
          DataBinding.FieldName = 'PromiseDate'
        end
        object tvDetailQuantityShipped: TcxGridDBColumn
          DataBinding.FieldName = 'QuantityShipped'
        end
        object tvDetailQuantityOrdered: TcxGridDBColumn
          DataBinding.FieldName = 'QuantityOrdered'
        end
        object tvDetailQuantityBackordered: TcxGridDBColumn
          DataBinding.FieldName = 'QuantityBackordered'
        end
        object tvDetailUnitPrice: TcxGridDBColumn
          DataBinding.FieldName = 'UnitPrice'
        end
        object tvDetailUnitCost: TcxGridDBColumn
          DataBinding.FieldName = 'UnitCost'
        end
        object tvDetailUnitOfMeasureConvFactor: TcxGridDBColumn
          DataBinding.FieldName = 'UnitOfMeasureConvFactor'
        end
        object tvDetailCommissionAmt: TcxGridDBColumn
          DataBinding.FieldName = 'CommissionAmt'
        end
        object tvDetailLineDiscountPercent: TcxGridDBColumn
          DataBinding.FieldName = 'LineDiscountPercent'
        end
        object tvDetailQuantityPerBill: TcxGridDBColumn
          DataBinding.FieldName = 'QuantityPerBill'
        end
        object tvDetailExtensionAmt: TcxGridDBColumn
          DataBinding.FieldName = 'ExtensionAmt'
        end
        object tvDetailAPDivisionNo: TcxGridDBColumn
          DataBinding.FieldName = 'APDivisionNo'
        end
        object tvDetailVendorNo: TcxGridDBColumn
          DataBinding.FieldName = 'VendorNo'
        end
        object tvDetailPurchaseOrderNo: TcxGridDBColumn
          DataBinding.FieldName = 'PurchaseOrderNo'
        end
        object tvDetailPurchaseOrderRequiredDate: TcxGridDBColumn
          DataBinding.FieldName = 'PurchaseOrderRequiredDate'
        end
        object tvDetailCommodityCode: TcxGridDBColumn
          DataBinding.FieldName = 'CommodityCode'
        end
        object tvDetailAlternateTaxIdentifier: TcxGridDBColumn
          DataBinding.FieldName = 'AlternateTaxIdentifier'
        end
        object tvDetailTaxTypeApplied: TcxGridDBColumn
          DataBinding.FieldName = 'TaxTypeApplied'
        end
        object tvDetailNetGrossIndicator: TcxGridDBColumn
          DataBinding.FieldName = 'NetGrossIndicator'
        end
        object tvDetailDebitCreditIndicator: TcxGridDBColumn
          DataBinding.FieldName = 'DebitCreditIndicator'
        end
        object tvDetailTaxAmt: TcxGridDBColumn
          DataBinding.FieldName = 'TaxAmt'
        end
        object tvDetailTaxRate: TcxGridDBColumn
          DataBinding.FieldName = 'TaxRate'
        end
        object tvDetailAppliedSalesOrderNo: TcxGridDBColumn
          DataBinding.FieldName = 'AppliedSalesOrderNo'
        end
        object tvDetailAppliedCustomerPONo: TcxGridDBColumn
          DataBinding.FieldName = 'AppliedCustomerPONo'
        end
        object tvDetailEncryptedVals: TcxGridDBColumn
          DataBinding.FieldName = 'EncryptedVals'
        end
      end
      object lvHeader: TcxGridLevel
        Caption = 'Header'
        GridView = tvHeader
      end
      object lvDetail: TcxGridLevel
        Caption = 'Detail'
        GridView = tvDetail
      end
    end
  end
  object qrySageHeader: TADODataSet
    Connection = conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT [InvoiceNo]'#13#10'      ,[HeaderSeqNo]'#13#10'      ,[ModuleCode]'#13#10' ' +
      '     ,[InvoiceType]'#13#10'      ,[InvoiceDate]'#13#10'      ,[TransactionDa' +
      'te]'#13#10'      ,[JobNo]'#13#10#9'  ,JD.*'#13#10'      ,[InvoiceDueDate]'#13#10'      ,[' +
      'DiscountDueDate]'#13#10'      ,[SalesOrderNo]'#13#10'      ,[OrderType]'#13#10'   ' +
      '   ,[OrderDate]'#13#10'      ,[BillToName]'#13#10'      ,[BillToAddress1]'#13#10' ' +
      '     ,[BillToCity]'#13#10'      ,[BillToState]'#13#10'      ,[BillToZipCode]' +
      #13#10'      ,[BillToCountryCode]'#13#10'      ,[ShipToCode]'#13#10'      ,[ShipT' +
      'oName]'#13#10'      ,[ShipToAddress1]'#13#10'      ,[ShipToCity]'#13#10'      ,[Sh' +
      'ipToState]'#13#10'      ,[ShipToZipCode]'#13#10'      ,[ShipToCountryCode]'#13#10 +
      '      ,[ShipDate]'#13#10'      ,[SplitCommissions]'#13#10'      ,[PaymentTyp' +
      'e]'#13#10'      ,[UserKey]'#13#10'      ,[EmailAddress]'#13#10'      ,[TaxableSale' +
      'sAmt]'#13#10'      ,[NonTaxableSalesAmt]'#13#10'      ,[FreightAmt]'#13#10'      ,' +
      '[SalesTaxAmt]'#13#10'      ,[CostOfSalesAmt]'#13#10'      ,[AmountSubjectToD' +
      'iscount]'#13#10'      ,[DiscountRate]'#13#10'      ,[DiscountAmt]'#13#10'      ,[S' +
      'alesSubjectToComm]'#13#10'      ,[CostSubjectToComm]'#13#10'      ,[Commissi' +
      'onRate]'#13#10'      ,[CommissionAmt]'#13#10'      ,[SplitCommRate2]'#13#10'      ' +
      ',[SplitCommRate3]'#13#10'      ,[SplitCommRate4]'#13#10'      ,[SplitCommRat' +
      'e5]'#13#10'      ,[DepositAmt]'#13#10'      ,[Weight]'#13#10'      ,[RetentionAmt]' +
      #13#10'      ,[NumberOfPackages]'#13#10'      ,[DateUpdated]'#13#10'      ,[TimeU' +
      'pdated]'#13#10'      ,[UserUpdatedKey]'#13#10'      ,[UDF_INV_TYPE]'#13#10'      ,' +
      '[UDF_NAME]'#13#10'      ,[UDF_ALT_ADD]'#13#10'      ,[UDF_VIEW_CO]'#13#10'      ,[' +
      'MultipleSalesOrdersApplied]'#13#10'      ,[MultipleCustomerPONos]'#13#10'   ' +
      '   ,[MultipleDepositsApplied]'#13#10'      ,[EInvoiceId]'#13#10'      ,[Encr' +
      'yptedVals]'#13#10'  FROM [SageInfo].[dbo].[AR_InvoiceHistoryHeader] S'#13 +
      #10'   INNER JOIN '#13#10#9'(SELECT '#13#10#9#9'ID'#13#10#9#9',JobNum'#13#10#9#9',Part'#13#10#9#9',Finaliz' +
      'ed_Sales_Amount'#13#10#9#9',Deposit_Amount'#13#10#9#9',Deposit_Invoiced'#13#10#9#9',Depo' +
      'sit_Received'#13#10#9#9',Design_Deposit_Amount'#13#10#9#9',Design_Deposit_Receiv' +
      'ed'#13#10#9#9',CASE WHEN LEN(Part) = 0 THEN RIGHT('#39'0000000'#39' + CAST(JobNu' +
      'm AS VARCHAR(7)),7) ELSE CAST(JobNum AS VARCHAR(10))+'#39'-'#39'+Part EN' +
      'D AS JobNumPart '#13#10#9' FROM [mpcs].dbo.PCJobData) JD ON JD.JobNumPa' +
      'rt = S.JobNo'
    Parameters = <>
    Left = 744
    Top = 328
  end
  object dsSageHeader: TDataSource
    DataSet = qrySageHeader
    Left = 744
    Top = 384
  end
  object qrySageDetail: TADODataSet
    Connection = conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT * '#13#10'FROM [SageInfo].[dbo].[AR_InvoiceHistoryDetail]'#13#10'WHER' +
      'E JobNumPart = :JobNumPart'
    DataSource = dsSageHeader
    MasterFields = 'JobNumPart'
    Parameters = <
      item
        Name = 'JobNumPart'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 21
        Value = '0001902'
      end>
    Left = 864
    Top = 344
  end
  object dsSageDetail: TDataSource
    DataSet = qrySageDetail
    Left = 872
    Top = 408
  end
  object conMPCS: TADOConnection
    ConnectionString = 
      'Provider=SQLOLEDB.1;Integrated Security=SSPI;Persist Security In' +
      'fo=False;Initial Catalog=mpcs;Data Source=PCT-SQLPROD;'
    LoginPrompt = False
    Provider = 'SQLOLEDB.1'
    Left = 640
    Top = 312
  end
end
