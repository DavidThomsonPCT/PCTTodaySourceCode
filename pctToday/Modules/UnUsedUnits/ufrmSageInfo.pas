unit ufrmSageInfo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  Data.Win.ADODB, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel;

type
  TfrmSageInfo = class(TForm)
    qrySageHeader: TADODataSet;
    dsSageHeader: TDataSource;
    qrySageDetail: TADODataSet;
    dsSageDetail: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    tvHeader: TcxGridDBTableView;
    lvHeader: TcxGridLevel;
    grdHeader: TcxGrid;
    conMPCS: TADOConnection;
    tvHeaderInvoiceNo: TcxGridDBColumn;
    tvHeaderHeaderSeqNo: TcxGridDBColumn;
    tvHeaderModuleCode: TcxGridDBColumn;
    tvHeaderInvoiceType: TcxGridDBColumn;
    tvHeaderInvoiceDate: TcxGridDBColumn;
    tvHeaderTransactionDate: TcxGridDBColumn;
    tvHeaderJobNo: TcxGridDBColumn;
    tvHeaderID: TcxGridDBColumn;
    tvHeaderJobNum: TcxGridDBColumn;
    tvHeaderPart: TcxGridDBColumn;
    tvHeaderFinalized_Sales_Amount: TcxGridDBColumn;
    tvHeaderDeposit_Amount: TcxGridDBColumn;
    tvHeaderDeposit_Invoiced: TcxGridDBColumn;
    tvHeaderDeposit_Received: TcxGridDBColumn;
    tvHeaderDesign_Deposit_Amount: TcxGridDBColumn;
    tvHeaderDesign_Deposit_Received: TcxGridDBColumn;
    tvHeaderJobNumPart: TcxGridDBColumn;
    tvHeaderInvoiceDueDate: TcxGridDBColumn;
    tvHeaderDiscountDueDate: TcxGridDBColumn;
    tvHeaderSalesOrderNo: TcxGridDBColumn;
    tvHeaderOrderType: TcxGridDBColumn;
    tvHeaderOrderDate: TcxGridDBColumn;
    tvHeaderBillToName: TcxGridDBColumn;
    tvHeaderBillToAddress1: TcxGridDBColumn;
    tvHeaderBillToCity: TcxGridDBColumn;
    tvHeaderBillToState: TcxGridDBColumn;
    tvHeaderBillToZipCode: TcxGridDBColumn;
    tvHeaderBillToCountryCode: TcxGridDBColumn;
    tvHeaderShipToCode: TcxGridDBColumn;
    tvHeaderShipToName: TcxGridDBColumn;
    tvHeaderShipToAddress1: TcxGridDBColumn;
    tvHeaderShipToCity: TcxGridDBColumn;
    tvHeaderShipToState: TcxGridDBColumn;
    tvHeaderShipToZipCode: TcxGridDBColumn;
    tvHeaderShipToCountryCode: TcxGridDBColumn;
    tvHeaderShipDate: TcxGridDBColumn;
    tvHeaderSplitCommissions: TcxGridDBColumn;
    tvHeaderPaymentType: TcxGridDBColumn;
    tvHeaderUserKey: TcxGridDBColumn;
    tvHeaderEmailAddress: TcxGridDBColumn;
    tvHeaderTaxableSalesAmt: TcxGridDBColumn;
    tvHeaderNonTaxableSalesAmt: TcxGridDBColumn;
    tvHeaderFreightAmt: TcxGridDBColumn;
    tvHeaderSalesTaxAmt: TcxGridDBColumn;
    tvHeaderCostOfSalesAmt: TcxGridDBColumn;
    tvHeaderAmountSubjectToDiscount: TcxGridDBColumn;
    tvHeaderDiscountRate: TcxGridDBColumn;
    tvHeaderDiscountAmt: TcxGridDBColumn;
    tvHeaderSalesSubjectToComm: TcxGridDBColumn;
    tvHeaderCostSubjectToComm: TcxGridDBColumn;
    tvHeaderCommissionRate: TcxGridDBColumn;
    tvHeaderCommissionAmt: TcxGridDBColumn;
    tvHeaderSplitCommRate2: TcxGridDBColumn;
    tvHeaderSplitCommRate3: TcxGridDBColumn;
    tvHeaderSplitCommRate4: TcxGridDBColumn;
    tvHeaderSplitCommRate5: TcxGridDBColumn;
    tvHeaderDepositAmt: TcxGridDBColumn;
    tvHeaderWeight: TcxGridDBColumn;
    tvHeaderRetentionAmt: TcxGridDBColumn;
    tvHeaderNumberOfPackages: TcxGridDBColumn;
    tvHeaderDateUpdated: TcxGridDBColumn;
    tvHeaderTimeUpdated: TcxGridDBColumn;
    tvHeaderUserUpdatedKey: TcxGridDBColumn;
    tvHeaderUDF_INV_TYPE: TcxGridDBColumn;
    tvHeaderUDF_NAME: TcxGridDBColumn;
    tvHeaderUDF_ALT_ADD: TcxGridDBColumn;
    tvHeaderUDF_VIEW_CO: TcxGridDBColumn;
    tvHeaderMultipleSalesOrdersApplied: TcxGridDBColumn;
    tvHeaderMultipleCustomerPONos: TcxGridDBColumn;
    tvHeaderMultipleDepositsApplied: TcxGridDBColumn;
    tvHeaderEInvoiceId: TcxGridDBColumn;
    tvHeaderEncryptedVals: TcxGridDBColumn;
    lvDetail: TcxGridLevel;
    tvDetail: TcxGridDBTableView;
    tvDetailInvoiceNo: TcxGridDBColumn;
    tvDetailHeaderSeqNo: TcxGridDBColumn;
    tvDetailDetailSeqNo: TcxGridDBColumn;
    tvDetailItemCode: TcxGridDBColumn;
    tvDetailItemType: TcxGridDBColumn;
    tvDetailItemCodeDesc: TcxGridDBColumn;
    tvDetailExtendedDescriptionKey: TcxGridDBColumn;
    tvDetailSalesAcctKey: TcxGridDBColumn;
    tvDetailCostOfGoodsSoldAcctKey: TcxGridDBColumn;
    tvDetailInventoryAcctKey: TcxGridDBColumn;
    tvDetailUnitOfMeasure: TcxGridDBColumn;
    tvDetailSubjectToExemption: TcxGridDBColumn;
    tvDetailCommissionable: TcxGridDBColumn;
    tvDetailTaxClass: TcxGridDBColumn;
    tvDetailDiscount: TcxGridDBColumn;
    tvDetailDropShip: TcxGridDBColumn;
    tvDetailWarehouseCode: TcxGridDBColumn;
    tvDetailPriceLevel: TcxGridDBColumn;
    tvDetailProductLine: TcxGridDBColumn;
    tvDetailValuation: TcxGridDBColumn;
    tvDetailPriceOverridden: TcxGridDBColumn;
    tvDetailOrderWarehouse: TcxGridDBColumn;
    tvDetailRevision: TcxGridDBColumn;
    tvDetailBillOption1: TcxGridDBColumn;
    tvDetailBillOption2: TcxGridDBColumn;
    tvDetailBillOption3: TcxGridDBColumn;
    tvDetailBillOption4: TcxGridDBColumn;
    tvDetailBillOption5: TcxGridDBColumn;
    tvDetailBillOption6: TcxGridDBColumn;
    tvDetailBillOption7: TcxGridDBColumn;
    tvDetailBillOption8: TcxGridDBColumn;
    tvDetailBillOption9: TcxGridDBColumn;
    tvDetailKitItem: TcxGridDBColumn;
    tvDetailExplodedKitItem: TcxGridDBColumn;
    tvDetailSkipPrintCompLine: TcxGridDBColumn;
    tvDetailStandardKitBill: TcxGridDBColumn;
    tvDetailAliasItemNo: TcxGridDBColumn;
    tvDetailCustomerAction: TcxGridDBColumn;
    tvDetailItemAction: TcxGridDBColumn;
    tvDetailWarrantyCode: TcxGridDBColumn;
    tvDetailExpirationDate: TcxGridDBColumn;
    tvDetailExpirationOverridden: TcxGridDBColumn;
    tvDetailCostCode: TcxGridDBColumn;
    tvDetailCostType: TcxGridDBColumn;
    tvDetailCommentText: TcxGridDBColumn;
    tvDetailPromiseDate: TcxGridDBColumn;
    tvDetailQuantityShipped: TcxGridDBColumn;
    tvDetailQuantityOrdered: TcxGridDBColumn;
    tvDetailQuantityBackordered: TcxGridDBColumn;
    tvDetailUnitPrice: TcxGridDBColumn;
    tvDetailUnitCost: TcxGridDBColumn;
    tvDetailUnitOfMeasureConvFactor: TcxGridDBColumn;
    tvDetailCommissionAmt: TcxGridDBColumn;
    tvDetailLineDiscountPercent: TcxGridDBColumn;
    tvDetailQuantityPerBill: TcxGridDBColumn;
    tvDetailExtensionAmt: TcxGridDBColumn;
    tvDetailAPDivisionNo: TcxGridDBColumn;
    tvDetailVendorNo: TcxGridDBColumn;
    tvDetailPurchaseOrderNo: TcxGridDBColumn;
    tvDetailPurchaseOrderRequiredDate: TcxGridDBColumn;
    tvDetailCommodityCode: TcxGridDBColumn;
    tvDetailAlternateTaxIdentifier: TcxGridDBColumn;
    tvDetailTaxTypeApplied: TcxGridDBColumn;
    tvDetailNetGrossIndicator: TcxGridDBColumn;
    tvDetailDebitCreditIndicator: TcxGridDBColumn;
    tvDetailTaxAmt: TcxGridDBColumn;
    tvDetailTaxRate: TcxGridDBColumn;
    tvDetailAppliedSalesOrderNo: TcxGridDBColumn;
    tvDetailAppliedCustomerPONo: TcxGridDBColumn;
    tvDetailEncryptedVals: TcxGridDBColumn;
    tvDetailJobNumPart: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmSageInfo: TfrmSageInfo;

implementation

{$R *.dfm}

uses udmAccounting;

procedure TfrmSageInfo.FormShow(Sender: TObject);
begin
  qrySageHeader.Close;
  qrySageHeader.Open;
  qrySageDetail.Close;
  qrySageDetail.Open;
end;

end.
