unit uFrameCompetitorDataEntry;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, cxSpinEdit, cxDBEdit, cxCheckBox, cxMemo, cxCurrencyEdit,
  cxHyperLinkEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxLabel, cxTextEdit, cxControls,
  cxContainer, cxEdit, cxGroupBox, ExtCtrls, udmLeads, DB, JvDataSource,
  StdCtrls, JvExStdCtrls, JvCheckBox, DBCtrls, cxGraphics, dxSkinsCore,
  cxLookAndFeels, cxLookAndFeelPainters, cxClasses;

type
  TframeCompetitorDataEntry = class(TFrame)
    pnlGeneralInfo: TPanel;
    gbGeneralInfo: TcxGroupBox;
    edCompanyName: TcxDBTextEdit;
    edStreetAddress: TcxDBTextEdit;
    lblCompanyName: TcxLabel;
    lblStreetName: TcxLabel;
    lblCity: TcxLabel;
    lblState: TcxLabel;
    lblZip: TcxLabel;
    lblPhone: TcxLabel;
    lblFaxNumber: TcxLabel;
    lblWebSite: TcxLabel;
    cbCity: TcxDBLookupComboBox;
    cbState: TcxDBLookupComboBox;
    edZip: TcxDBMaskEdit;
    edWebSite: TcxDBHyperLinkEdit;
    edOwnerName: TcxDBTextEdit;
    lblOwnerName: TcxLabel;
    lblYearsInBusiness: TcxLabel;
    edYearsInBusiness: TcxDBMaskEdit;
    lblNumberOfEmployees: TcxLabel;
    edNumberOfEmployees: TcxDBMaskEdit;
    lblPlantSquareFootage: TcxLabel;
    lblNumberOfPlants: TcxLabel;
    edNumberOfPlants: TcxDBMaskEdit;
    lblYearlyRevenue: TcxLabel;
    edYearlyRevenue: TcxDBCurrencyEdit;
    lblPlantLocations: TcxLabel;
    memoPlantLocations: TcxDBMemo;
    lblWarrantyType: TcxLabel;
    memoWarrantyType: TcxDBMemo;
    lblLeadTime: TcxLabel;
    edLeadTime: TcxDBTextEdit;
    ckbxAcceptCreditCards: TcxDBCheckBox;
    lblAcceptCreditCards: TcxLabel;
    lblPaymentTerms: TcxLabel;
    lblCertifications: TcxLabel;
    memoCertifications: TcxDBMemo;
    memoPaymentTerms: TcxDBMemo;
    pnlMarkets: TPanel;
    gbMarkets: TcxGroupBox;
    spedPcntProduction: TcxDBSpinEdit;
    lblPcntProduction: TcxLabel;
    lblPcntCustom: TcxLabel;
    spedPcntCustom: TcxDBSpinEdit;
    lblPctnRemodel: TcxLabel;
    spedPctnRemodel: TcxDBSpinEdit;
    lblPctnCommercial: TcxLabel;
    cpedPctnCommercial: TcxDBSpinEdit;
    lblShowroomDescription: TcxLabel;
    memoShowroomDescription: TcxDBMemo;
    lblTargetTerritory: TcxLabel;
    cbTargetTerritory: TcxDBLookupComboBox;
    lblRegionName: TcxLabel;
    edRegionName: TcxDBTextEdit;
    pnlPriceQuality: TPanel;
    gbPriceQuality: TcxGroupBox;
    pnlProductInfo: TPanel;
    gbProductInfo: TcxGroupBox;
    pnlSalesProcess: TPanel;
    gbSalesProcess: TcxGroupBox;
    lblBidIncludes: TcxLabel;
    memoBidIncludes: TcxDBMemo;
    ckbxDesignServiceOffered: TcxDBCheckBox;
    ckbxChargeForDesign: TcxDBCheckBox;
    pnlServiceInfo: TPanel;
    gbServiceInfo: TcxGroupBox;
    ScrollBox1: TScrollBox;
    lblCabinetSource: TcxLabel;
    cbCabinetSource: TcxDBLookupComboBox;
    lblCabinetLines: TcxLabel;
    edCabinetLines: TcxDBTextEdit;
    gbConstructionTypes: TcxGroupBox;
    ckbxHalfOverLayOffered: TcxDBCheckBox;
    ckbxFullOverLayOffered: TcxDBCheckBox;
    ckbxInsetOffered: TcxDBCheckBox;
    ckbxBeadedInsetOffered: TcxDBCheckBox;
    ckbxFramlessOffered: TcxDBCheckBox;
    cxEditStyleControllerNormal: TcxEditStyleController;
    gbCabinets: TcxGroupBox;
    gbDoors: TcxGroupBox;
    lblDoorMaker: TcxLabel;
    edDoorMaker: TcxDBTextEdit;
    memoDoorStyles: TcxDBMemo;
    lblDoorStyles: TcxLabel;
    gbFinishing: TcxGroupBox;
    lblWhoFinishes: TcxLabel;
    edWhoFinishes: TcxDBTextEdit;
    gbFinishesOffered: TcxGroupBox;
    ckbxClearFinishOffered: TcxDBCheckBox;
    ckbxStainedFinishOffered: TcxDBCheckBox;
    ckbxPaintedFinishoffered: TcxDBCheckBox;
    ckbxGlazedFinishOffered: TcxDBCheckBox;
    ckbxFauxFinishOffered: TcxDBCheckBox;
    ckbxDistressedFinishOffered: TcxDBCheckBox;
    gbTopCoats: TcxGroupBox;
    ckbxLaqTopCoatOffered: TcxDBCheckBox;
    ckbxCatLaqTopCoatOffered: TcxDBCheckBox;
    ckbxConvVarTopCoatOffered: TcxDBCheckBox;
    gbOther: TcxGroupBox;
    ckbxReface: TcxDBCheckBox;
    ckbxGarageCabinets: TcxDBCheckBox;
    ckbxClosetSystems: TcxDBCheckBox;
    ckbxMillwork: TcxDBCheckBox;
    ckbxGlassWork: TcxDBCheckBox;
    gbCounterTops: TcxGroupBox;
    ckbxLamCountertops: TcxDBCheckBox;
    ckbxCorionCountertops: TcxDBCheckBox;
    ckbxStilestoneCountertops: TcxDBCheckBox;
    ckbxGraniteCountertops: TcxDBCheckBox;
    lblPriceComparison: TcxLabel;
    cbPriceComparison: TcxDBLookupComboBox;
    cbQualityComparison: TcxDBLookupComboBox;
    lblQualityComparison: TcxLabel;
    gbDelivery: TcxGroupBox;
    ckbxSpreadCabinets: TcxDBCheckBox;
    cbDeliveryTruckType: TcxDBLookupComboBox;
    lblDeliveryTruckType: TcxLabel;
    gbInstall: TcxGroupBox;
    ckbxInstallOffered: TcxDBCheckBox;
    gbStorage: TcxGroupBox;
    ckbxStorageOffered: TcxDBCheckBox;
    cxGroupBox1: TcxGroupBox;
    ckbxCustSvcDept: TcxDBCheckBox;
    lblRepairLeadTime: TcxLabel;
    edRepairLeadTime: TcxDBTextEdit;
    edPhoneNumber: TcxDBMaskEdit;
    edFaxNumber: TcxDBMaskEdit;
    lblStreet_Number: TcxLabel;
    edStreet_Number: TcxDBTextEdit;
    cbBusiness_Type: TcxDBLookupComboBox;
    lblBusiness_Type: TcxLabel;
    edPlantSquareFootage: TcxDBCurrencyEdit;
    cxDBCheckBox1: TcxDBCheckBox;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

implementation

{$R *.dfm}

end.
