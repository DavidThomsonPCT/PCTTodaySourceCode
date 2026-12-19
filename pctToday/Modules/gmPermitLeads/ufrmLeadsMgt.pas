unit ufrmLeadsMgt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxTextEdit, cxCalendar, cxMemo, cxCurrencyEdit,
  cxHyperLinkEdit, cxDBLookupComboBox, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, ImgList, dxPSCore, dxPScxCommon, dxDateRanges,
  cxGridCustomPopupMenu, cxGridPopupMenu, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid, ComCtrls,
  PCTRefreshButton, ToolWin, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls, cxGridCustomView,
  cxGrid, Menus, JvMenus, JvComponentBase, JvSystemPopup, ExtCtrls,
  JvExControls, JvGradient, cxPC, cxVariants, DateUtils, JvGIF, JvExExtCtrls,
  JvSpecialImage, JvAnimatedImage, JvGIFCtrl, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, cxDateUtils, System.Types,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPScxDBEditorLnks, dxPSTextLnk, cxGridExportLink,
  dxPScxEditorLnks, System.UITypes, cxBlobEdit, Vcl.StdCtrls,
  dxScrollbarAnnotations, dxBarBuiltInMenu, dxPSPrVwAdv, dxPSPrVwRibbon,
  Vcl.AppEvnts, System.ImageList, cxImageList, cxImageComboBox, Data.Win.ADODB,
  dxUIAClasses;

type
  TfrmLeadsMgt = class(TPCTSecureForm)
    cxStyleRepository1: TcxStyleRepository;
    styCream: TcxStyle;
    grdPermitsPopUp: TcxGridPopupMenu;
    lvCustomers: TcxGridLevel;
    PCTSecurePrinter: TdxComponentPrinter;
    PCTSecurePrinterLink1: TdxGridReportLink;
    grdPermits: TcxGrid;
    tvCustomerPermits: TcxGridDBTableView;
    tvCustomerPermitsPermitsID: TcxGridDBColumn;
    tvCustomerPermitsLoginDate: TcxGridDBColumn;
    tvCustomerPermitsLoginBy: TcxGridDBColumn;
    tvCustomerPermitsOriginalFileName: TcxGridDBColumn;
    tvCustomerPermitsReportDate: TcxGridDBColumn;
    tvCustomerPermitsCounty: TcxGridDBColumn;
    tvCustomerPermitsBuildingDept: TcxGridDBColumn;
    tvCustomerPermitsProposedWork: TcxGridDBColumn;
    tvCustomerPermitsWorkIncludes: TcxGridDBColumn;
    tvCustomerPermitsWorkValuation: TcxGridDBColumn;
    tvCustomerPermitsPermitStatus: TcxGridDBColumn;
    tvCustomerPermitsDateApplied: TcxGridDBColumn;
    tvCustomerPermitsDatePermitIssued: TcxGridDBColumn;
    tvCustomerPermitsSiteStreetNumber: TcxGridDBColumn;
    tvCustomerPermitsSiteStreetName: TcxGridDBColumn;
    tvCustomerPermitsSiteCity: TcxGridDBColumn;
    tvCustomerPermitsSiteState: TcxGridDBColumn;
    tvCustomerPermitsSiteZip: TcxGridDBColumn;
    tvCustomerPermitsOwnerFirstName: TcxGridDBColumn;
    tvCustomerPermitsOwnerLastName: TcxGridDBColumn;
    tvCustomerPermitsOwnerStreetNumber: TcxGridDBColumn;
    tvCustomerPermitsOwnerStreetName: TcxGridDBColumn;
    tvCustomerPermitsOwnerCity: TcxGridDBColumn;
    tvCustomerPermitsOwnerState: TcxGridDBColumn;
    tvCustomerPermitsOwnerZip: TcxGridDBColumn;
    tvCustomerPermitsOwnerPhone: TcxGridDBColumn;
    tvCustomerPermitsContractorName: TcxGridDBColumn;
    tvCustomerPermitsContractorStreetNumber: TcxGridDBColumn;
    tvCustomerPermitsContractorStreetName: TcxGridDBColumn;
    tvCustomerPermitsContractorCity: TcxGridDBColumn;
    tvCustomerPermitsContractorState: TcxGridDBColumn;
    tvCustomerPermitsContractorZip: TcxGridDBColumn;
    tvCustomerPermitsContractorPhone: TcxGridDBColumn;
    tvCustomerPermitsArchitect: TcxGridDBColumn;
    tvCustomerPermitsArchitectStreetNumber: TcxGridDBColumn;
    tvCustomerPermitsArchitectStreetName: TcxGridDBColumn;
    tvCustomerPermitsArchitectCity: TcxGridDBColumn;
    tvCustomerPermitsArchitectState: TcxGridDBColumn;
    tvCustomerPermitsArchitectZip: TcxGridDBColumn;
    tvCustomerPermitsArchitectPhone: TcxGridDBColumn;
    tvCustomerPermitsLastChangeDate: TcxGridDBColumn;
    tvCustomerPermitsLastChangeBy: TcxGridDBColumn;
    tvCustomerPermitsComments: TcxGridDBColumn;
    tvCustomerPermitsPermitsSalesRep: TcxGridDBColumn;
    tvCustomerPermitsNextFollowupDate: TcxGridDBColumn;
    tvCustomerPermitsClosedDate: TcxGridDBColumn;
    tvCustomerPermitsStatusID: TcxGridDBColumn;
    tvCustomerPermitsStatusDetailID: TcxGridDBColumn;
    tvCustomerPermitsContractorID: TcxGridDBColumn;
    tvCustomerPermitsContractorSales_Person: TcxGridDBColumn;
    tvCustomerPermitsAssignedSalesRep: TcxGridDBColumn;
    tvCustomerPermitsProject_Coord: TcxGridDBColumn;
    tvCustomerPermitsRegion: TcxGridDBColumn;
    tvCustomerPermitsSub_Region: TcxGridDBColumn;
    tvCustomerPermitsLicense: TcxGridDBColumn;
    tvCustomerPermitsClass: TcxGridDBColumn;
    tvCustomerPermitsLinkedJobID: TcxGridDBColumn;
    tvCustomerPermitsJobNum: TcxGridDBColumn;
    tvCustomerPermitsPart: TcxGridDBColumn;
    tvCustomerPermitsContractorPermitName: TcxGridDBColumn;
    tvCustomerPermitsRanking: TcxGridDBColumn;
    tvCustomerPermitsClosedComments: TcxGridDBColumn;
    tvCustomerPermitsClosedReason: TcxGridDBColumn;
    tvCustomerPermitsNewRemodel: TcxGridDBColumn;
    tvCustomerPermitsClosedBy: TcxGridDBColumn;
    tvCustomerPermitsAccountManager: TcxGridDBColumn;
    tvCustomerPermitsPermitCount: TcxGridDBColumn;
    tvCustomerPermitsAccountManagerID: TcxGridDBColumn;
    tvCustomerPermitsPossibleMatches: TcxGridDBColumn;
    tvCustomerPermitsContractorLinkedBy: TcxGridDBColumn;
    tvCustomerPermitsContractorLinkedDate: TcxGridDBColumn;
    tvCustomerPermitsNextFollowUpComments: TcxGridDBColumn;
    tvCustomerPermitsJobsBid: TcxGridDBColumn;
    tvCustomerPermitsEmail: TcxGridDBColumn;
    tvCustomerPermitsWebSite: TcxGridDBColumn;
    tvCustomerPermitsDesignerType: TcxGridDBColumn;
    tvCustomerPermitsDesignerCompany: TcxGridDBColumn;
    tvCustomerPermitsCustomerType: TcxGridDBColumn;
    tvCustomerPermitsAssignedPrjCoord: TcxGridDBColumn;
    lvNonCustomers: TcxGridLevel;
    tvNonCustomerPermits: TcxGridDBTableView;
    tvAllPermits: TcxGridDBTableView;
    lvAllPermits: TcxGridLevel;
    styRequiredField: TcxStyle;
    styNormalField: TcxStyle;
    SaveDialog1: TSaveDialog;
    cxLookAndFeelController1: TcxLookAndFeelController;
    pnlTop: TPanel;
    tlbrButtons: TToolBar;
    PCTResetGrid1: TPCTResetGrid;
    Separator1: TToolButton;
    btnPrint: TToolButton;
    btnPrintPreview: TToolButton;
    btnPageSetup: TPCTPageSetup;
    Separator2: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton1: TToolButton;
    btnExportToExcel: TToolButton;
    btnRankHelp: TButton;
    mReports: TMainMenu;
    Reports1: TMenuItem;
    RawPermitsData1: TMenuItem;
    pmCustomers: TPopupMenu;
    SeePermits1: TMenuItem;
    pmPeriod: TPopupMenu;
    GroupThisColumnByDay1: TMenuItem;
    GroupThisColumnByWeek1: TMenuItem;
    GroupThisColumnByMonth1: TMenuItem;
    GroupByQuarter1: TMenuItem;
    GroupThisColumnByYear1: TMenuItem;
    imgLstSortGlyphs: TcxImageList;
    qryCustomers: TADODataSet;
    dsCustomers: TDataSource;
    AssignJob1: TMenuItem;
    qryAllPermits: TADODataSet;
    dsAllPermits: TDataSource;
    ToolButton2: TToolButton;
    btnDateRange: TToolButton;
    lblDateRange0: TLabel;
    btnIncludeRanks: TButton;
    btnFindContractor: TButton;
    qryBidLog: TADODataSet;
    dsBidLog: TDataSource;
    lvBidLog: TcxGridLevel;
    tvBidLog: TcxGridDBTableView;
    tvBidLogJobID: TcxGridDBColumn;
    tvBidLogJobNum: TcxGridDBColumn;
    tvBidLogPart: TcxGridDBColumn;
    tvBidLogContractor: TcxGridDBColumn;
    tvBidLogJob_Name: TcxGridDBColumn;
    tvBidLogJob_Location: TcxGridDBColumn;
    tvBidLogSales_Initial: TcxGridDBColumn;
    tvBidLogASLoginDate: TcxGridDBColumn;
    tvBidLogCabinetBidDate: TcxGridDBColumn;
    tvBidLogCabinetBidAmount: TcxGridDBColumn;
    tvBidLogCabinetJobStage: TcxGridDBColumn;
    tvBidLogCabinetJobStageDate: TcxGridDBColumn;
    tvBidLogCabinetJobStageAmount: TcxGridDBColumn;
    tvBidLogRanking: TcxGridDBColumn;
    tvBidLogWorkValuation: TcxGridDBColumn;
    tvBidLogReportDate: TcxGridDBColumn;
    tvBidLogPossibleMatches: TcxGridDBColumn;
    tvBidLogNewRemodel: TcxGridDBColumn;
    tvBidLogPermitID: TcxGridDBColumn;
    tvBidLogContractorID: TcxGridDBColumn;
    tvBidLogArchitect: TcxGridDBColumn;
    tvBidLogDesigner: TcxGridDBColumn;
    tvBidLogProjectType: TcxGridDBColumn;
    tvBidLogCustomerJobStatus: TcxGridDBColumn;
    tvBidLogPermitArcitect: TcxGridDBColumn;
    tvBidLogPermitContractor: TcxGridDBColumn;
    tvBidLogOwnerFirstName: TcxGridDBColumn;
    tvBidLogOwnerLastName: TcxGridDBColumn;
    tvBidLogWorkIncludes: TcxGridDBColumn;
    tvBidLogPermitStatus: TcxGridDBColumn;
    tvBidLogMonthDiff: TcxGridDBColumn;
    tvBidLogLinkedCount: TcxGridDBColumn;
    tvBidLogClosedReason: TcxGridDBColumn;
    tvBidLogClosedDetail: TcxGridDBColumn;
    pmBidLog: TPopupMenu;
    ProductInput1: TMenuItem;
    PermitForm1: TMenuItem;
    ShowDupBids1: TMenuItem;
    qryNonCustomers: TADODataSet;
    dsNonCustomers: TDataSource;
    tvNonCustomerPermitsPermitsID: TcxGridDBColumn;
    tvNonCustomerPermitsLoginDate: TcxGridDBColumn;
    tvNonCustomerPermitsLoginBy: TcxGridDBColumn;
    tvNonCustomerPermitsOriginalFileName: TcxGridDBColumn;
    tvNonCustomerPermitsReportDate: TcxGridDBColumn;
    tvNonCustomerPermitsCounty: TcxGridDBColumn;
    tvNonCustomerPermitsBuildingDept: TcxGridDBColumn;
    tvNonCustomerPermitsProposedWork: TcxGridDBColumn;
    tvNonCustomerPermitsWorkIncludes: TcxGridDBColumn;
    tvNonCustomerPermitsWorkValuation: TcxGridDBColumn;
    tvNonCustomerPermitsPermitStatus: TcxGridDBColumn;
    tvNonCustomerPermitsDateApplied: TcxGridDBColumn;
    tvNonCustomerPermitsDatePermitIssued: TcxGridDBColumn;
    tvNonCustomerPermitsSiteStreetNumber: TcxGridDBColumn;
    tvNonCustomerPermitsSiteStreetName: TcxGridDBColumn;
    tvNonCustomerPermitsSiteCity: TcxGridDBColumn;
    tvNonCustomerPermitsSiteState: TcxGridDBColumn;
    tvNonCustomerPermitsSiteZip: TcxGridDBColumn;
    tvNonCustomerPermitsOwnerFirstName: TcxGridDBColumn;
    tvNonCustomerPermitsOwnerLastName: TcxGridDBColumn;
    tvNonCustomerPermitsOwnerStreetNumber: TcxGridDBColumn;
    tvNonCustomerPermitsOwnerStreetName: TcxGridDBColumn;
    tvNonCustomerPermitsOwnerCity: TcxGridDBColumn;
    tvNonCustomerPermitsOwnerState: TcxGridDBColumn;
    tvNonCustomerPermitsOwnerZip: TcxGridDBColumn;
    tvNonCustomerPermitsOwnerPhone: TcxGridDBColumn;
    tvNonCustomerPermitsContractorName: TcxGridDBColumn;
    tvNonCustomerPermitsContractorStreetNumber: TcxGridDBColumn;
    tvNonCustomerPermitsContractorStreetName: TcxGridDBColumn;
    tvNonCustomerPermitsContractorCity: TcxGridDBColumn;
    tvNonCustomerPermitsContractorState: TcxGridDBColumn;
    tvNonCustomerPermitsContractorZip: TcxGridDBColumn;
    tvNonCustomerPermitsContractorPhone: TcxGridDBColumn;
    tvNonCustomerPermitsArchitect: TcxGridDBColumn;
    tvNonCustomerPermitsArchitectStreetNumber: TcxGridDBColumn;
    tvNonCustomerPermitsArchitectStreetName: TcxGridDBColumn;
    tvNonCustomerPermitsArchitectCity: TcxGridDBColumn;
    tvNonCustomerPermitsArchitectState: TcxGridDBColumn;
    tvNonCustomerPermitsArchitectZip: TcxGridDBColumn;
    tvNonCustomerPermitsArchitectPhone: TcxGridDBColumn;
    tvNonCustomerPermitsLastChangeDate: TcxGridDBColumn;
    tvNonCustomerPermitsLastChangeBy: TcxGridDBColumn;
    tvNonCustomerPermitsComments: TcxGridDBColumn;
    tvNonCustomerPermitsPermitsSalesRep: TcxGridDBColumn;
    tvNonCustomerPermitsNextFollowupDate: TcxGridDBColumn;
    tvNonCustomerPermitsClosedDate: TcxGridDBColumn;
    tvNonCustomerPermitsStatusID: TcxGridDBColumn;
    tvNonCustomerPermitsStatusDetailID: TcxGridDBColumn;
    tvNonCustomerPermitsContractorID: TcxGridDBColumn;
    tvNonCustomerPermitsContractorSales_Person: TcxGridDBColumn;
    tvNonCustomerPermitsAssignedSalesRep: TcxGridDBColumn;
    tvNonCustomerPermitsProject_Coord: TcxGridDBColumn;
    tvNonCustomerPermitsRegion: TcxGridDBColumn;
    tvNonCustomerPermitsSub_Region: TcxGridDBColumn;
    tvNonCustomerPermitsLicense: TcxGridDBColumn;
    tvNonCustomerPermitsClass: TcxGridDBColumn;
    tvNonCustomerPermitsLinkedJobID: TcxGridDBColumn;
    tvNonCustomerPermitsJobNum: TcxGridDBColumn;
    tvNonCustomerPermitsPart: TcxGridDBColumn;
    tvNonCustomerPermitsContractorPermitName: TcxGridDBColumn;
    tvNonCustomerPermitsRanking: TcxGridDBColumn;
    tvNonCustomerPermitsClosedComments: TcxGridDBColumn;
    tvNonCustomerPermitsClosedReason: TcxGridDBColumn;
    tvNonCustomerPermitsNewRemodel: TcxGridDBColumn;
    tvNonCustomerPermitsClosedBy: TcxGridDBColumn;
    tvNonCustomerPermitsAccountManager: TcxGridDBColumn;
    tvNonCustomerPermitsPermitCount: TcxGridDBColumn;
    tvNonCustomerPermitsAccountManagerID: TcxGridDBColumn;
    tvNonCustomerPermitsPossibleMatches: TcxGridDBColumn;
    tvNonCustomerPermitsContractorLinkedBy: TcxGridDBColumn;
    tvNonCustomerPermitsContractorLinkedDate: TcxGridDBColumn;
    tvNonCustomerPermitsNextFollowUpComments: TcxGridDBColumn;
    tvNonCustomerPermitsJobsBid: TcxGridDBColumn;
    tvNonCustomerPermitsEmail: TcxGridDBColumn;
    tvNonCustomerPermitsWebSite: TcxGridDBColumn;
    tvNonCustomerPermitsDesignerType: TcxGridDBColumn;
    tvNonCustomerPermitsDesignerCompany: TcxGridDBColumn;
    tvNonCustomerPermitsCustomerType: TcxGridDBColumn;
    tvNonCustomerPermitsAssignedPrjCoord: TcxGridDBColumn;
    tvAllPermitsPermitsID: TcxGridDBColumn;
    tvAllPermitsLoginDate: TcxGridDBColumn;
    tvAllPermitsLoginBy: TcxGridDBColumn;
    tvAllPermitsOriginalFileName: TcxGridDBColumn;
    tvAllPermitsReportDate: TcxGridDBColumn;
    tvAllPermitsCounty: TcxGridDBColumn;
    tvAllPermitsBuildingDept: TcxGridDBColumn;
    tvAllPermitsProposedWork: TcxGridDBColumn;
    tvAllPermitsWorkIncludes: TcxGridDBColumn;
    tvAllPermitsWorkValuation: TcxGridDBColumn;
    tvAllPermitsPermitStatus: TcxGridDBColumn;
    tvAllPermitsDateApplied: TcxGridDBColumn;
    tvAllPermitsDatePermitIssued: TcxGridDBColumn;
    tvAllPermitsSiteStreetNumber: TcxGridDBColumn;
    tvAllPermitsSiteStreetName: TcxGridDBColumn;
    tvAllPermitsSiteCity: TcxGridDBColumn;
    tvAllPermitsSiteState: TcxGridDBColumn;
    tvAllPermitsSiteZip: TcxGridDBColumn;
    tvAllPermitsOwnerFirstName: TcxGridDBColumn;
    tvAllPermitsOwnerLastName: TcxGridDBColumn;
    tvAllPermitsOwnerStreetNumber: TcxGridDBColumn;
    tvAllPermitsOwnerStreetName: TcxGridDBColumn;
    tvAllPermitsOwnerCity: TcxGridDBColumn;
    tvAllPermitsOwnerState: TcxGridDBColumn;
    tvAllPermitsOwnerZip: TcxGridDBColumn;
    tvAllPermitsOwnerPhone: TcxGridDBColumn;
    tvAllPermitsContractorName: TcxGridDBColumn;
    tvAllPermitsContractorStreetNumber: TcxGridDBColumn;
    tvAllPermitsContractorStreetName: TcxGridDBColumn;
    tvAllPermitsContractorCity: TcxGridDBColumn;
    tvAllPermitsContractorState: TcxGridDBColumn;
    tvAllPermitsContractorZip: TcxGridDBColumn;
    tvAllPermitsContractorPhone: TcxGridDBColumn;
    tvAllPermitsArchitect: TcxGridDBColumn;
    tvAllPermitsArchitectStreetNumber: TcxGridDBColumn;
    tvAllPermitsArchitectStreetName: TcxGridDBColumn;
    tvAllPermitsArchitectCity: TcxGridDBColumn;
    tvAllPermitsArchitectState: TcxGridDBColumn;
    tvAllPermitsArchitectZip: TcxGridDBColumn;
    tvAllPermitsArchitectPhone: TcxGridDBColumn;
    tvAllPermitsLastChangeDate: TcxGridDBColumn;
    tvAllPermitsLastChangeBy: TcxGridDBColumn;
    tvAllPermitsComments: TcxGridDBColumn;
    tvAllPermitsPermitsSalesRep: TcxGridDBColumn;
    tvAllPermitsClosedDate: TcxGridDBColumn;
    tvAllPermitsStatusID: TcxGridDBColumn;
    tvAllPermitsStatusDetailID: TcxGridDBColumn;
    tvAllPermitsContractorID: TcxGridDBColumn;
    tvAllPermitsContractorSales_Person: TcxGridDBColumn;
    tvAllPermitsAssignedSalesRep: TcxGridDBColumn;
    tvAllPermitsProject_Coord: TcxGridDBColumn;
    tvAllPermitsRegion: TcxGridDBColumn;
    tvAllPermitsSub_Region: TcxGridDBColumn;
    tvAllPermitsLicense: TcxGridDBColumn;
    tvAllPermitsClass: TcxGridDBColumn;
    tvAllPermitsLinkedJobID: TcxGridDBColumn;
    tvAllPermitsJobNum: TcxGridDBColumn;
    tvAllPermitsPart: TcxGridDBColumn;
    tvAllPermitsContractorPermitName: TcxGridDBColumn;
    tvAllPermitsRanking: TcxGridDBColumn;
    tvAllPermitsClosedComments: TcxGridDBColumn;
    tvAllPermitsClosedReason: TcxGridDBColumn;
    tvAllPermitsNewRemodel: TcxGridDBColumn;
    tvAllPermitsClosedBy: TcxGridDBColumn;
    tvAllPermitsAccountManager: TcxGridDBColumn;
    tvAllPermitsPermitCount: TcxGridDBColumn;
    tvAllPermitsAccountManagerID: TcxGridDBColumn;
    tvAllPermitsPossibleMatches: TcxGridDBColumn;
    tvAllPermitsContractorLinkedBy: TcxGridDBColumn;
    tvAllPermitsContractorLinkedDate: TcxGridDBColumn;
    tvAllPermitsJobsBid: TcxGridDBColumn;
    tvAllPermitsEmail: TcxGridDBColumn;
    tvAllPermitsWebSite: TcxGridDBColumn;
    tvAllPermitsDesignerType: TcxGridDBColumn;
    tvAllPermitsDesignerCompany: TcxGridDBColumn;
    tvAllPermitsCustomerType: TcxGridDBColumn;
    tvAllPermitsAssignedPrjCoord: TcxGridDBColumn;
    tvCustomerPermitsContractorAccountManager: TcxGridDBColumn;
    tvNonCustomerPermitsContractorAccountManager: TcxGridDBColumn;
    tvAllPermitsContractorAccountManager: TcxGridDBColumn;
    Modules1: TMenuItem;
    PermitClosedReasons1: TMenuItem;
    btnRefreshGrid: TPCTRefreshButton;
    tvBidLogContrAcctManager: TcxGridDBColumn;
    tvBidLogPermtAcctManager: TcxGridDBColumn;
    PermitContractorIgnoreList1: TMenuItem;
    tvNonCustomerPermitsInIgnoreList: TcxGridDBColumn;
    pmNonCustomers: TPopupMenu;
    MenuItem1: TMenuItem;
    MenuItem2: TMenuItem;
    cmdInsertIgnoreList: TADOCommand;
    N2: TMenuItem;
    ContractorAlias1: TMenuItem;
    tvCustomerPermitsFollowupPurpose: TcxGridDBColumn;
    tvNonCustomerPermitsFollowupPurpose: TcxGridDBColumn;
    tvCustomerPermitsContractorLinkedMethod: TcxGridDBColumn;
    tvNonCustomerPermitsColumn1: TcxGridDBColumn;
    tvAllPermitsContractorLinkedMethod: TcxGridDBColumn;
    N1: TMenuItem;
    AddtoIgnoreList1: TMenuItem;
    tvCustomerPermitsInIgnoreList: TcxGridDBColumn;
    ClosedAudit1: TMenuItem;
    tvBidLogContractorsMatches: TcxGridDBColumn;
    tvBidLogHasPermit: TcxGridDBColumn;
    tvCustomerPermitsFinalizedSalesAmount: TcxGridDBColumn;
    tvCustomerPermitsPercentOfWork: TcxGridDBColumn;
    ToolButton3: TToolButton;
    lblDateRange1: TLabel;
    lblDateRange2: TLabel;
    lblDateRange3: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvCustomerPermitsDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvCustomerPermitsCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure btnPrintClick(Sender: TObject);
    procedure btnPrintPreviewClick(Sender: TObject);
    procedure tvCustomerPermitsDblClick(Sender: TObject);
    procedure tvCustomerPermitsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnExportToExcelClick(Sender: TObject);
    procedure tvCustomerPermitsContractorNamePropertiesStartClick(
      Sender: TObject);
    procedure btnRankHelpClick(Sender: TObject);
    procedure RawPermitsData1Click(Sender: TObject);
    procedure SeePermits1Click(Sender: TObject);
    procedure tvCustomerPermitsMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure GroupThisColumnByDay1Click(Sender: TObject);
    procedure GroupThisColumnByWeek1Click(Sender: TObject);
    procedure GroupThisColumnByMonth1Click(Sender: TObject);
    procedure GroupByQuarter1Click(Sender: TObject);
    procedure GroupThisColumnByYear1Click(Sender: TObject);
    procedure AssignJob1Click(Sender: TObject);
    procedure btnDateRangeClick(Sender: TObject);
    procedure btnIncludeRanksClick(Sender: TObject);
    procedure btnFindContractorClick(Sender: TObject);
    procedure tvBidLogMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure tvBidLogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvBidLogDblClick(Sender: TObject);
    procedure ProductInput1Click(Sender: TObject);
    procedure PermitForm1Click(Sender: TObject);
    procedure tvBidLogDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvBidLogCustomerJobStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure pmBidLogPopup(Sender: TObject);
    procedure ShowDupBids1Click(Sender: TObject);
    procedure tvAllPermitsDblClick(Sender: TObject);
    procedure grdPermitsActiveTabChanged(Sender: TcxCustomGrid;
      ALevel: TcxGridLevel);
    procedure tvCustomerPermitsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvNonCustomerPermitsDblClick(Sender: TObject);
    procedure PermitClosedReasons1Click(Sender: TObject);
    procedure PermitContractorIgnoreList1Click(Sender: TObject);
    procedure ContractorAlias1Click(Sender: TObject);
    procedure tvCustomerPermitsPermitStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure AddtoIgnoreList1Click(Sender: TObject);
    procedure ClosedAudit1Click(Sender: TObject);
    procedure tvNonCustomerPermitsReportDateGetFilterValues(
      Sender: TcxCustomGridTableItem; AValueList: TcxDataFilterValueList);
  private
    { Private declarations }
    sSalesInit: String;
    HitColumn: Integer;
    bOnly1, bOnly2, bOnly3, bOnly4: boolean;
    DateBeginning0, DateEnding0: TDateTime;
    DateBeginning1, DateEnding1: TDateTime;
    DateBeginning2, DateEnding2: TDateTime;
    DateBeginning3, DateEnding3: TDateTime;
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure GetCustomers;
    procedure GetNonCustomers;
    procedure GetAllPermits;
    procedure GetBidlog;

  public
    { Public declarations }
  end;

var
  frmLeadsMgt: TfrmLeadsMgt;

const
  cGroupByWeek    = 1;
  cGroupByMonth   = 2;
  cGroupByQuarter = 4;
  cGroupByYear    = 3;

implementation

uses
  StrUtils, ufrmProgress, ufrmPermitMaintenance, ufrmAbout,
  pctUserClass, ugasBinder, ufrmContractorInfo, udmJobLeads,
  uGridOperations, ufrmPermitsDateRange, ufrmRawPermitsCSV,
  uHandleQuotes, ufrmPermitRanking, ufrmLeadsDataEntry,
  ufrmPossibleJobMatches, ufrmContractorPermits, ufrmPermitClosedReason,
  ufrmBusinessSearch, ufrmProductLines, ufrmPossiblePermitMatches,
  ufrmDuplicateBids, ufrmIgnoreList, ufrmIgnoreReason, ufrmContractorAlias,
  ufrmClosedAudit;

{$R *.dfm}

procedure TfrmLeadsMgt.FormCreate(Sender: TObject);
begin
  FormRev:= '2.1x';
  inherited;
  TdxVisualRefinements.Reset;
  WindowState:= wsMaximized;
  dmJobLeads.tblCities.Close;
end;

procedure TfrmLeadsMgt.FormShow(Sender: TObject);
begin
  inherited;
  DateEnding0 := Date;
  DateBeginning0 := DateEnding0 - 365;
  lblDateRange0.Caption:= 'Start Date: ' + DateToStr(DateBeginning0) + #10#13 + 'End Date: ' + DateToStr(DateEnding0);

  DateEnding1 := Date;
  DateBeginning1 := DateEnding0 - 365;
  lblDateRange1.Caption:= 'Start Date: ' + DateToStr(DateBeginning1) + #10#13 + 'End Date: ' + DateToStr(DateEnding1);

  DateEnding2 := Date;
  DateBeginning2 := DateEnding0 - 365;
  lblDateRange2.Caption:= 'Start Date: ' + DateToStr(DateBeginning2) + #10#13 + 'End Date: ' + DateToStr(DateEnding2);

  DateEnding3 := Date;
  DateBeginning3 := DateEnding0 - 365;
  lblDateRange3.Caption:= 'Start Date: ' + DateToStr(DateBeginning3) + #10#13 + 'End Date: ' + DateToStr(DateEnding3);

  with dmJobLeads.qrySalesReps do
  begin
    sql.Clear;
    sql.Add('Select * from SalesReps where UserID = ''' + gasBinder.UserID + '''');
    Open;
    sSalesInit := FieldByName('SalesRep').AsString;

    if sSalesInit = '' then
      sSalesInit := gasBinder.UserID
    else
      Self.Caption :=
        Self.Caption+' for '+FieldByName('Name').AsString+' ('+sSalesInit + ')';
    Close;
  end;

  with dmJobLeads do
  begin
    tblStatusDetail.Open;
    tblStatus.Open;
    tblProjectCoordinators.Open;
    tblCities.Open;
  end;

  tvCustomerPermits.DataController.Filter.BeginUpdate;
  try
    tvCustomerPermits.DataController.Filter.Root.Clear;
    tvCustomerPermits.DataController.Filter.Root.AddItem(tvCustomerPermitsAssignedSalesRep, foNotEqual,'PD','PD');
  finally
    tvCustomerPermits.DataController.Filter.Active := True;
    tvCustomerPermits.DataController.Filter.EndUpdate;
  end;

  tvBidLog.DataController.Filter.BeginUpdate;
  try
    tvBidLog.DataController.Filter.Root.Clear;
    tvBidLog.DataController.Filter.Root.AddItem(tvBidLogPossibleMatches, foGreater,'0','0');
    tvBidLog.DataController.Filter.Root.AddItem(tvBidLogPermitID, foEqual,NULL,'Blank');
  finally
    tvBidLog.DataController.Filter.Active := True;
    tvBidLog.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvCustomerPermits);
  SaveGridToRegistry(tvNonCustomerPermits);
  SaveGridToRegistry(tvAllPermits);
  SaveGridToRegistry(tvBidLog);

  bOnly1 := True;
  bOnly2 := True;
  bOnly3 := False;
  bOnly4 := False;

  grdPermits.ActiveLevel := lvNonCustomers;

  GetCustomers;
end;

procedure TfrmLeadsMgt.GetAllPermits;
begin
  qryAllPermits.Close;
  qryAllPermits.Parameters.ParamByName('StartDate').Value := DateBeginning2;
  qryAllPermits.Parameters.ParamByName('EndDate').Value := DateEnding2;
  qryAllPermits.Open;
end;

procedure TfrmLeadsMgt.GetBidlog;
begin
  qryBidLog.Close;
  qryBidLog.Parameters.ParamByName('StartDate').Value := DateBeginning3;
  qryBidLog.Parameters.ParamByName('EndDate').Value := DateEnding3;
  qryBidLog.Open;
end;

procedure TfrmLeadsMgt.GetCustomers;
begin
  qryCustomers.Close;
  qryCustomers.Parameters.ParamByName('StartDate').Value := DateBeginning0;
  qryCustomers.Parameters.ParamByName('EndDate').Value := DateEnding0;
  qryCustomers.Parameters.ParamByName('Only1').Value := bOnly1;
  qryCustomers.Parameters.ParamByName('Only2').Value := bOnly2;
  qryCustomers.Parameters.ParamByName('Only3').Value := bOnly3;
  qryCustomers.Parameters.ParamByName('Only4').Value := bOnly4;
  qryCustomers.Open;
end;

function TfrmLeadsMgt.GetDateQuarterValue(ADate: TDateTime): String;
var
  sqtr, sYr: string;
  i, iQtr: integer;
begin
  iQtr := 0;
  i := dxGetDateElement(ADate, demonth);
  if (i >= 1) and (i <= 3 ) then
    iQtr := 1
  else if (i >= 4) and (i <= 6) then
    iQtr := 2
  else if (i >= 7) and (i <= 9) then
    iQtr := 3
  else if (i >= 10) and (i <= 12) then
    iQtr := 4;

   sQtr := IntToStr(iQtr);
   i := dxGetDateElement(ADate, deYear);
   sYr := IntToStr(i);
   Result := sQtr + ': ' +sYr;
end;

procedure TfrmLeadsMgt.GetNonCustomers;
begin
  qryNonCustomers.Close;
  qryNonCustomers.Parameters.ParamByName('StartDate').Value := DateBeginning1;
  qryNonCustomers.Parameters.ParamByName('EndDate').Value := DateEnding1;
  qryNonCustomers.Parameters.ParamByName('Only1').Value := bOnly1;
  qryNonCustomers.Parameters.ParamByName('Only2').Value := bOnly2;
  qryNonCustomers.Parameters.ParamByName('Only3').Value := bOnly3;
  qryNonCustomers.Parameters.ParamByName('Only4').Value := bOnly4;
  qryNonCustomers.Open;
end;

procedure TfrmLeadsMgt.grdPermitsActiveTabChanged(Sender: TcxCustomGrid;
  ALevel: TcxGridLevel);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  lblDateRange0.Visible := False;
  lblDateRange1.Visible := False;
  lblDateRange2.Visible := False;
  lblDateRange3.Visible := False;

  if (ALevel = lvCustomers) then
  begin
    btnIncludeRanks.Enabled := True;
    lblDateRange0.Visible := True;
    tvCustomerPermitsReportDate.Tag := 1;
    pctSecurePrinter.CurrentLink.ReportTitle.Text := 'Customer Permits Report';
    tlbrButtons.SetFocus;
    if not(qryCustomers.Active) then GetCustomers;
  end
  else
  if (ALevel = lvNonCustomers) then
  begin
    btnIncludeRanks.Enabled := True;
    lblDateRange1.Visible := True;
    pctSecurePrinter.CurrentLink.ReportTitle.Text := 'Non-Customer Permits Report';
    tlbrButtons.SetFocus;
    if not(qryNonCustomers.Active) then GetNonCustomers;
  end
  else
  if (ALevel = lvAllPermits) then
  begin
    btnIncludeRanks.Enabled := False;
    lblDateRange2.Visible := True;
    pctSecurePrinter.CurrentLink.ReportTitle.Text := 'All Permits Report';
    tlbrButtons.SetFocus;
    if not(qryAllPermits.Active) then GetAllPermits;
  end
  else
  if (ALevel = lvbidLog) then
  begin
    lblDateRange3.Visible := True;
    tlbrButtons.SetFocus;
    btnIncludeRanks.Enabled := False;
    if not(qryBidLog.Active) then GetBidLog
  end;

  Screen.Cursor := crDefault;
end;

procedure TfrmLeadsMgt.GroupByQuarter1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdPermits.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByQuarter;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(4,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmLeadsMgt.GroupThisColumnByDay1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdPermits.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(0,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmLeadsMgt.GroupThisColumnByMonth1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdPermits.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByMonth;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(2,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmLeadsMgt.GroupThisColumnByWeek1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdPermits.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByWeek;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(1,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmLeadsMgt.GroupThisColumnByYear1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdPermits.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByYear;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(3,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

function TfrmLeadsMgt.EndDateOfQuarter(ADate: TDateTime;
  AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear, aMonthDays: Integer;
begin
  AYear := dxGetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  aMonthDays := MonthDays[IsLeapYear(AYear), AMonth];
  Result := EncodeDate(AYear, AMonth, aMonthDays);
  if not AIgnoreTime then
    Result := Result + EncodeTime(23,59,59,999);
end;

procedure TfrmLeadsMgt.btnRankHelpClick(Sender: TObject);
var
  frmPermitRanking: TfrmPermitRanking;
begin
  inherited;
  frmPermitRanking := TfrmPermitRanking.Create((Self));
  frmPermitRanking.UserID := gasBinder.UserID;
  frmPermitRanking.ShowModal;
  frmPermitRanking.Free;
end;

procedure TfrmLeadsMgt.ClosedAudit1Click(Sender: TObject);
var
  frmClosedAudit: TfrmClosedAudit;
begin
  inherited;
  frmClosedAudit := TfrmClosedAudit.Create(self);
  try
    frmClosedAudit.ShowModal;
  finally
    frmClosedAudit.Release;
  end;
end;

procedure TfrmLeadsMgt.ContractorAlias1Click(Sender: TObject);
var
  frmContractorAlias: TfrmContractorAlias;
begin
  inherited;
  frmContractorAlias := TfrmContractorAlias.Create(self);
  try
    frmContractorAlias.UserID := gasBinder.UserID;
    frmContractorAlias.ShowModal;
  finally
    frmContractorAlias.Release;
  end;
end;

procedure TfrmLeadsMgt.AddtoIgnoreList1Click(Sender: TObject);
var
  iRecordID, BMID: integer;
  sName, sReason : String;
  frmIgnoreReason : TfrmIgnoreReason;
  FBookMark : TBookmark;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  FBookMark := TcxGridDBTableView(grdPermits.ActiveView).DataController.DataSet.BookMark;
  iRecordID := tvCustomerPermits.Controller.SelectedRecords[0].RecordIndex;
  frmIgnoreReason := TfrmIgnoreReason.Create(Self);
  try
    if frmIgnoreReason.ShowModal = mrOk then
    begin
      sReason := frmIgnoreReason.Reason;
      sName :=
        VarToStr(tvCustomerPermits.DataController.GetValue(iRecordID,
                  tvCustomerPermitsContractorPermitName.Index));

      cmdInsertIgnoreList.Parameters.ParamByName('PermitContractorName').Value := sName;
      cmdInsertIgnoreList.Parameters.ParamByName('UserID').Value := gasBinder.UserID;
      cmdInsertIgnoreList.Parameters.ParamByName('Reason').Value := sReason;
      cmdInsertIgnoreList.Execute;
      GetNonCustomers;
    end;
  finally
    frmIgnoreReason.Release;
    BMID := StrToIntDef(VarToStr(tvCustomerPermits.DataController.GetValue(iRecordID, tvCustomerPermitsPermitsID.Index)),0);
    TcxGridDBTableView(grdPermits.ActiveView).DataController.DataSet.BookMark := FBookMark;
    if tvCustomerPermits.DataController.Search.Locate(tvCustomerPermitsPermitsID.Index, IntToStr(BMID)) then
    begin
      if not(tvCustomerPermits.Controller.FocusedRow.IsData) then
      begin
        tvCustomerPermits.Controller.FocusedRow.Expand(false);
        tvCustomerPermits.Controller.GoToNext(False);
      end;
    end
    else
    begin
      tvCustomerPermits.Controller.GoToNext(true);
      tvCustomerPermits.Controller.FocusedRow.Expand(false);
    end;
    tvCustomerPermits.Controller.MakeFocusedRecordVisible;
  end;
  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmLeadsMgt.AssignJob1Click(Sender: TObject);
var
  FBookMark : TBookmark;
  iRecordID, FThisID, FNextID : Integer;
  frmPossibleJobMatches: TfrmPossibleJobMatches;
begin
  inherited;
  FBookMark := TcxGridDBTableView(grdPermits.ActiveView).DataController.DataSet.BookMark;

  {$region 'Customers'}
  if grdPermits.ActiveView = tvCustomerPermits then
  begin
    if tvCustomerPermits.Controller.SelectedRecordCount < 1 then exit;
    iRecordID := tvCustomerPermits.Controller.SelectedRecords[0].RecordIndex;
    FBookMark := TcxGridDBTableView(grdPermits.ActiveView).DataController.DataSet.BookMark;
    FThisID := StrToIntDef(VarToStr(tvCustomerPermits.DataController.GetValue(iRecordID, tvCustomerPermitsPermitsID.Index)),0);

    frmPossibleJobMatches := TfrmPossibleJobMatches.Create(Self);
    try
      frmPossibleJobMatches.PermitID := tvCustomerPermits.DataController.GetValue(iRecordID, tvCustomerPermitsPermitsID.Index);
      frmPossibleJobMatches.UserID := gasBinder.UserID;
      frmPossibleJobMatches.ShowModal;
    finally
      frmPossibleJobMatches.Release;
    end;

    tvCustomerPermits.Controller.GoToNext(False);
    iRecordID := tvCustomerPermits.Controller.SelectedRecords[0].RecordIndex;
    FNextID := StrToIntDef(VarToStr(tvCustomerPermits.DataController.GetValue(iRecordID, tvCustomerPermitsPermitsID.Index)),0);

    qryCustomers.Close;
    qryCustomers.Open;

    tvCustomerPermits.DataController.Groups.FullCollapse;
    TcxGridDBTableView(grdPermits.ActiveView).DataController.DataSet.BookMark := FBookMark;
    if tvCustomerPermits.DataController.Search.Locate(tvCustomerPermitsPermitsID.Index, IntToStr(FThisID)) then
    begin
      if not(tvCustomerPermits.Controller.FocusedRow.IsData) then
      begin
        tvCustomerPermits.Controller.FocusedRow.Expand(false);
        tvCustomerPermits.Controller.GoToNext(False);
      end;
    end
    else
    begin
      if tvCustomerPermits.DataController.Search.Locate(tvCustomerPermitsPermitsID.Index, IntToStr(FNextID)) then
      begin
        tvCustomerPermits.Controller.FocusedRow.Expand(false);
        tvCustomerPermits.Controller.GoToNext(False);
      end
      else
      begin
        tvCustomerPermits.Controller.GoToNext(true);
        tvCustomerPermits.Controller.FocusedRow.Expand(false);
      end;
    end;
    tvCustomerPermits.Controller.MakeFocusedRecordVisible;
  end;
  {$endregion}

  {$region 'Non Customers'}
  if grdPermits.ActiveView = tvNonCustomerPermits then
  begin
    if tvNonCustomerPermits.Controller.SelectedRecordCount < 1 then exit;
    iRecordID := tvNonCustomerPermits.Controller.SelectedRecords[0].RecordIndex;
    FBookMark := TcxGridDBTableView(grdPermits.ActiveView).DataController.DataSet.BookMark;
    FThisID := StrToIntDef(VarToStr(tvNonCustomerPermits.DataController.GetValue(iRecordID, tvNonCustomerPermitsPermitsID.Index)),0);

    frmPossibleJobMatches := TfrmPossibleJobMatches.Create(Self);
    try
      frmPossibleJobMatches.PermitID := tvNonCustomerPermits.DataController.GetValue(iRecordID, tvNonCustomerPermitsPermitsID.Index);
      frmPossibleJobMatches.UserID := gasBinder.UserID;
      frmPossibleJobMatches.ShowModal;
    finally
      frmPossibleJobMatches.Release;
    end;

    tvNonCustomerPermits.Controller.GoToNext(False);
    iRecordID := tvNonCustomerPermits.Controller.SelectedRecords[0].RecordIndex;
    FNextID := StrToIntDef(VarToStr(tvNonCustomerPermits.DataController.GetValue(iRecordID, tvNonCustomerPermitsPermitsID.Index)),0);

    qryNonCustomers.Close;
    qryNonCustomers.Open;

    tvNonCustomerPermits.DataController.Groups.FullCollapse;
    TcxGridDBTableView(grdPermits.ActiveView).DataController.DataSet.BookMark := FBookMark;
    if tvNonCustomerPermits.DataController.Search.Locate(tvNonCustomerPermitsPermitsID.Index, IntToStr(FThisID)) then
    begin
      if not(tvNonCustomerPermits.Controller.FocusedRow.IsData) then
      begin
        tvNonCustomerPermits.Controller.FocusedRow.Expand(false);
        tvNonCustomerPermits.Controller.GoToNext(False);
      end;
    end
    else
    begin
      if tvNonCustomerPermits.DataController.Search.Locate(tvNonCustomerPermitsPermitsID.Index, IntToStr(FNextID)) then
      begin
        tvNonCustomerPermits.Controller.FocusedRow.Expand(false);
        tvNonCustomerPermits.Controller.GoToNext(False);
      end
      else
      begin
        tvNonCustomerPermits.Controller.GoToNext(true);
        tvNonCustomerPermits.Controller.FocusedRow.Expand(false);
      end;
    end;
    tvNonCustomerPermits.Controller.MakeFocusedRecordVisible;
  end;
  {$endregion}

  Screen.Cursor := crDefault;
end;

procedure TfrmLeadsMgt.btnDateRangeClick(Sender: TObject);
var
  frmPermitsDateRange : TfrmPermitsDateRange;
  DateBeginning, DateEnding: TDateTime;
begin
  inherited;
  DateEnding := Date;
  DateBeginning := DateEnding - 365;

  frmPermitsDateRange := TfrmPermitsDateRange.Create(Self);
  try
    frmPermitsDateRange.Top:= btnDateRange.Top + 20;
    frmPermitsDateRange.Left:= btnDateRange.Left + btnDateRange.Width;
    frmPermitsDateRange.StartDate := DateBeginning;
    frmPermitsDateRange.EndDate := DateEnding;

    if frmPermitsDateRange.ShowModal = mrOK then
    begin
      DateBeginning := frmPermitsDateRange.StartDate;
      DateEnding    := frmPermitsDateRange.EndDate;
    end;
  finally
    frmPermitsDateRange.Release;
  end;

  if grdPermits.ActiveView = tvCustomerPermits then
  begin
    qryCustomers.Close;
    lblDateRange0.Caption:= 'Start Date: ' + DateToStr(DateBeginning) + #10#13 + 'End Date: ' + DateToStr(DateEnding);
    DateBeginning0 := DateBeginning;
    DateEnding0 := DateEnding;
  end
  else
  if grdPermits.ActiveView = tvNonCustomerPermits then
  begin
    qryNonCustomers.Close;
    lblDateRange1.Caption:= 'Start Date: ' + DateToStr(DateBeginning) + #10#13 + 'End Date: ' + DateToStr(DateEnding);
    DateBeginning1 := DateBeginning;
    DateEnding1 := DateEnding;
  end
  else
  if grdPermits.ActiveView = tvAllPermits then
  begin
    qryAllPermits.Close;
    lblDateRange2.Caption:= 'Start Date: ' + DateToStr(DateBeginning) + #10#13 + 'End Date: ' + DateToStr(DateEnding);
    DateBeginning2 := DateBeginning;
    DateEnding2 := DateEnding;
  end
  else
  if grdPermits.ActiveView = tvBidLog then
  begin
    qryBidLog.Close;
    lblDateRange3.Caption:= 'Start Date: ' + DateToStr(DateBeginning) + #10#13 + 'End Date: ' + DateToStr(DateEnding);
    DateBeginning3 := DateBeginning;
    DateEnding3 := DateEnding;
  end;
  grdPermitsActiveTabChanged(grdPermits, grdPermits.ActiveLevel);
end;

procedure TfrmLeadsMgt.btnExportToExcelClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
      ExportGridToExcel(SaveDialog1.FileName, grdPermits, False, True, True, 'xls');
  end;
end;

procedure TfrmLeadsMgt.btnFindContractorClick(Sender: TObject);
var
  frmBusinessSearch: TfrmBusinessSearch;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmBusinessSearch := TfrmBusinessSearch.Create(Self);
  try
    frmBusinessSearch.UserID := gasBinder.UserID;
    frmBusinessSearch.CallingApp := 'PermitLeads';
    frmBusinessSearch.ShowModal;
  finally
    frmBusinessSearch.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmLeadsMgt.btnIncludeRanksClick(Sender: TObject);
begin
  inherited;
  if bOnly3 = True then
  begin
    btnIncludeRanks.Caption := 'Include Ranks 3 && 4';
    bOnly3 := False;
    bOnly4 := False;
  end
  else
  begin
    btnIncludeRanks.Caption := 'Exclude Ranks 3 && 4';
    bOnly3 := True;
    bOnly4 := True;
  end;
  qryCustomers.Close;
  qryNonCustomers.Close;
  qryAllPermits.Close;
  qryBidLog.Close;
  grdPermitsActiveTabChanged(grdPermits, grdPermits.ActiveLevel);
end;

procedure TfrmLeadsMgt.btnPrintClick(Sender: TObject);
begin
  inherited;
  if lvCustomers.GridView = tvCustomerPermits then
    pctSecurePrinter.CurrentLink.ReportTitle.Text := 'Customer Permit List'
  else
  if lvCustomers.GridView = tvNonCustomerPermits then
    pctSecurePrinter.CurrentLink.ReportTitle.Text := 'Non-Customer Permit List'
  else
  if lvCustomers.GridView = tvAllPermits then
    pctSecurePrinter.CurrentLink.ReportTitle.Text := 'All Permits'
  else
  if lvCustomers.GridView = tvBidLog then
    pctSecurePrinter.CurrentLink.ReportTitle.Text := 'Bid Log';

  pctSecurePrinter.Print(False, nil, nil);
end;

procedure TfrmLeadsMgt.btnPrintPreviewClick(Sender: TObject);
begin
  inherited;
  if lvCustomers.GridView = tvCustomerPermits then
    pctSecurePrinter.CurrentLink.ReportTitle.Text := 'Customer Permit List'
  else
  if lvCustomers.GridView = tvNonCustomerPermits then
    pctSecurePrinter.CurrentLink.ReportTitle.Text := 'Non-Customer Permit List'
  else
  if lvCustomers.GridView = tvAllPermits then
    pctSecurePrinter.CurrentLink.ReportTitle.Text := 'All Permits'
  else
  if lvCustomers.GridView = tvBidLog then
    pctSecurePrinter.CurrentLink.ReportTitle.Text := 'Bid Log';
  pctSecurePrinter.Preview(True, nil);
end;


procedure TfrmLeadsMgt.tvBidLogCustomerJobStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  aStyle := dmJobLeads.styRed;

  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Not Awarded') then aStyle := dmJobLeads.styRed
  else
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Awarded') then aStyle := dmJobLeads.styGreen
  else
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Bidding') then aStyle := dmJobLeads.styYellow;
end;

procedure TfrmLeadsMgt.tvBidLogDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
  if (TcxGridDBTableView(grdPermits.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdPermits.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdPermits.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(grdPermits.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdPermits.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdPermits.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(grdPermits.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdPermits.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdPermits.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    T := EndDateOfQuarter(V1, True);
    V := EndDateOfQuarter(V2, True);

    if T = V then Compare := 0
    else
    if T < V then Compare := -1
    else
    if T > V then Compare := 1;
  end
  //group by year
  else
  if (TcxGridDBTableView(grdPermits.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdPermits.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByYear) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdPermits.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := AYear - AYear2;
  end

  // default compare
  else
  if VarType(V1) = varNull then
  begin
    if VarType(V2) = varNull then
      Compare := 0
    else
      Compare := -1
  end
  else
    if VarType(V2) = varNull then
      Compare := 1
    else
      Compare := VarCompare(V1, V2);
end;

procedure TfrmLeadsMgt.tvBidLogDblClick(Sender: TObject);
var
  FBookMark : TBookmark;
  iRecordID, FThisID, FNextID : Integer;
  frmPossiblePermitMatches: TfrmPossiblePermitMatches;
begin
  inherited;
  FBookMark := TcxGridDBTableView(grdPermits.ActiveView).DataController.DataSet.BookMark;

  if tvBidLog.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvBidLog.Controller.SelectedRecords[0].RecordIndex;
  FBookMark := TcxGridDBTableView(grdPermits.ActiveView).DataController.DataSet.BookMark;
  FThisID := StrToIntDef(VarToStr(tvBidLog.DataController.GetValue(iRecordID, tvBidLogJobID.Index)),0);

  frmPossiblePermitMatches := TfrmPossiblePermitMatches.Create(Self);
  try
    frmPossiblePermitMatches.JobID := tvBidLog.DataController.GetValue(iRecordID, tvBidLogJobID.Index);
    frmPossiblePermitMatches.UserID := gasBinder.UserID;
    frmPossiblePermitMatches.ShowModal;
  finally
    frmPossiblePermitMatches.Release;
  end;

  tvBidLog.Controller.GoToNext(False);
  iRecordID := tvBidLog.Controller.SelectedRecords[0].RecordIndex;
  FNextID := StrToIntDef(VarToStr(tvBidLog.DataController.GetValue(iRecordID, tvBidLogJobID.Index)),0);

  qryBidLog.Close;
  qryBidLog.Open;

  tvBidLog.DataController.Groups.FullCollapse;
  TcxGridDBTableView(grdPermits.ActiveView).DataController.DataSet.BookMark := FBookMark;
  if tvBidLog.DataController.Search.Locate(tvBidLogJobID.Index, IntToStr(FThisID)) then
  begin
    if not(tvBidLog.Controller.FocusedRow.IsData) then
    begin
      tvBidLog.Controller.FocusedRow.Expand(false);
      tvBidLog.Controller.GoToNext(False);
    end;
  end
  else
  begin
    if tvBidLog.DataController.Search.Locate(tvBidLogJobID.Index, IntToStr(FNextID)) then
    begin
      tvBidLog.Controller.FocusedRow.Expand(false);
      tvBidLog.Controller.GoToNext(False);
    end
    else
    begin
      tvBidLog.Controller.GoToNext(true);
      if TcxGridDBTableView(grdPermits.ActiveView).DataController.FilteredRecordCount > 0 then
        tvBidLog.Controller.FocusedRow.Expand(false);
    end;
  end;
  tvBidLog.Controller.MakeFocusedRecordVisible;
//  tvBidLog.DataController.Groups.FullExpand;
  Screen.Cursor := crDefault;
end;

procedure TfrmLeadsMgt.tvBidLogEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmLeadsMgt.tvBidLogMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  s: Integer;
begin
  inherited;
  if (Button = mbRight) then
  begin
    Site := Sender as TcxGridSite;
    HitTest := Site.GridView.ViewInfo.GetHitTest(X, Y);
    if (HitTest is TcxGridColumnHeaderHitTest) then
    begin
      s := TcxGridColumnHeaderHitTest(HitTest).Column.Index;
      if TcxGridDBTableView(Site.GridView).Items[s].Properties is TcxDateEditProperties then
      begin
        APoint := Point(X, Y);
        APoint := Site.ClientToScreen(APoint);
        HitColumn := s;
        pmPeriod.Popup(APoint.X,Apoint.Y)
      end
    end
    else
    if (HitTest.HitTestCode = htCell) and
        (HitTest is TcxGridRecordCellHitTest) and
          Assigned(TcxGridRecordCellHitTest(HitTest).GridRecord) and
           TcxGridRecordCellHitTest(hitTEst).GridRecord.IsData then
    begin
      APoint := Point(X, Y);
      APoint := Site.ClientToScreen(APoint);
      pmBidLog.Popup(APoint.X,Apoint.Y);
    end
  end;
end;

procedure TfrmLeadsMgt.tvCustomerPermitsContractorNamePropertiesStartClick(
  Sender: TObject);
var
  FBookMark : TBookmark;
  FThisID, FNextID : Integer;
  iRecordID, iContractorID : Integer;
  sContractor : String;
  SelectedContractor: String;
begin
  inherited;
  if tvCustomerPermits.Controller.SelectedRecordCount < 1 then exit;

  FBookMark := TcxGridDBTableView(grdPermits.ActiveView).DataController.DataSet.BookMark;

  iRecordID:= tvCustomerPermits.Controller.SelectedRecords[0].RecordIndex;
  FThisID := StrToIntDef(VarToStr(tvCustomerPermits.DataController.GetValue(iRecordID, tvCustomerPermitsPermitsID.Index)),0);
  SelectedContractor:= VarToStr(tvCustomerPermits.DataController.GetValue(iRecordID, tvCustomerPermitsContractorName.Index));

  if Length(SelectedContractor) = 0 then exit;

  Screen.Cursor := crSQLWait;
  iContractorID := tvCustomerPermits.DataController.GetValue(iRecordID, tvCustomerPermitsContractorID.Index);
  sContractor := SelectedContractor;
  tvCustomerPermits.Controller.GoToNext(False);
  iRecordID := tvCustomerPermits.Controller.SelectedRecords[0].RecordIndex;
  FNextID := StrToIntDef(VarToStr(tvCustomerPermits.DataController.GetValue(iRecordID, tvCustomerPermitsPermitsID.Index)),0);

  frmLeadsDataEntry.SelectedContractor := SelectedContractor;
  frmLeadsDataEntry.iContractorID := iContractorID;
  frmLeadsDataEntry.sContractor := sContractor;
  frmLeadsDataEntry.ProductLine := 'AccountManager';
  frmLeadsDataEntry.AsBusiness := 'Contractor';
  frmLeadsDataEntry.ShowModal;

  TcxGridDBTableView(grdPermits.ActiveView).DataController.DataSet.BookMark := FBookMark;

  if tvCustomerPermits.DataController.Search.Locate(tvCustomerPermitsPermitsID.Index, IntToStr(FThisID)) then
  begin
    if tvCustomerPermits.Controller.FocusedRow.IsData then
    begin
      tvCustomerPermits.Controller.FocusedRow.Expand(True);
      tvCustomerPermits.Controller.MakeFocusedRecordVisible
    end
    else
    begin
      tvCustomerPermits.Controller.FocusedRow.Expand(false);
      tvCustomerPermits.Controller.GoToNext(False);
    end;
  end
  else
  if tvCustomerPermits.DataController.Search.Locate(tvCustomerPermitsPermitsID.Index, IntToStr(FNextID)) then
  begin
    if tvCustomerPermits.Controller.FocusedRow.IsData then
      tvCustomerPermits.Controller.MakeFocusedRecordVisible
    else
    begin
      tvCustomerPermits.Controller.FocusedRow.Expand(false);
      tvCustomerPermits.Controller.GoToNext(False);
    end;
  end
  else
  begin
    tvCustomerPermits.Controller.GoToNext(true);
    tvCustomerPermits.Controller.FocusedRow.Expand(false);
  end;
//  tvCustomerPermits.Controller.MakeFocusedRecordVisible;

//  btnRefresh.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmLeadsMgt.tvCustomerPermitsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmLeadsMgt.tvCustomerPermitsCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(Sender).ItemCount - 1 do
  begin
    // by week tag = 1
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by month tag = 2
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by quarter Tag=4
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
    end
    else // by year Tag=3
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
    end;
  end;
end;

// sort data by week
procedure TfrmLeadsMgt.tvCustomerPermitsDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
  if (TcxGridDBTableView(grdPermits.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdPermits.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdPermits.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(grdPermits.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdPermits.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdPermits.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(grdPermits.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdPermits.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdPermits.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    T := EndDateOfQuarter(V1, True);
    V := EndDateOfQuarter(V2, True);

    if T = V then
      Compare := 0
    else
    if T < V then
      Compare := -1
    else
    if T > V then
      Compare := 1;
  end
  //group by year
  else
  if (TcxGridDBTableView(grdPermits.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdPermits.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByYear) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdPermits.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := AYear - AYear2;
  end

  // default compare
  else
  if VarType(V1) = varNull then
  begin
    if VarType(V2) = varNull then
      Compare := 0
    else
      Compare := -1
  end
  else
    if VarType(V2) = varNull then
      Compare := 1
    else
      Compare := VarCompare(V1, V2);
end;

procedure TfrmLeadsMgt.tvCustomerPermitsDblClick(Sender: TObject);
var
  iRecordID: Integer;
  frmPermitMaint : TfrmPermitMaint;
begin
  inherited;
  iRecordID := tvCustomerPermits.Controller.SelectedRecords[0].RecordIndex;

  frmPermitMaint := TfrmPermitMaint.Create(Self);
  try
    frmPermitMaint.ContractorName :=
      VarToStr(tvCustomerPermits.DataController.GetValue(iRecordID, tvCustomerPermitsContractorName.Index));
    frmPermitMaint.ContractorID :=
      StrToIntDef(VarToStr(tvCustomerPermits.DataController.GetValue(iRecordID, tvCustomerPermitsContractorID.Index)),0);
    frmPermitMaint.PermitID :=
      StrToIntDef(VarToStr(tvCustomerPermits.DataController.GetValue(iRecordID, tvCustomerPermitsPermitsID.Index)), 0);
    frmPermitMaint.UserID := gasBinder.UserID;
    frmPermitMaint.ShowModal;
  finally
    frmPermitMaint.Release;
  end;
end;

procedure TfrmLeadsMgt.tvCustomerPermitsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if AItem <> tvCustomerPermitsContractorName then AAllow := False;
end;

procedure TfrmLeadsMgt.tvCustomerPermitsMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  s: Integer;
begin
  inherited;
  if (Button = mbRight) then
  begin
    Site := Sender as TcxGridSite;
    HitTest := Site.GridView.ViewInfo.GetHitTest(X, Y);
    if (HitTest is TcxGridColumnHeaderHitTest) then
    begin
      s := TcxGridColumnHeaderHitTest(HitTest).Column.Index;
      if TcxGridDBTableView(Site.GridView).Items[s].Properties is TcxDateEditProperties then
      begin
        APoint := Point(X, Y);
        APoint := Site.ClientToScreen(APoint);
        HitColumn := s;
        pmPeriod.Popup(APoint.X,Apoint.Y)
      end
    end
    else
    if (grdPermits.ActiveView = tvCustomerPermits) or
         (grdPermits.ActiveView = tvAllPermits) then
    begin
      if (HitTest.HitTestCode = htCell) and
          (HitTest is TcxGridRecordCellHitTest) and
            Assigned(TcxGridRecordCellHitTest(HitTest).GridRecord) and
             TcxGridRecordCellHitTest(hitTEst).GridRecord.IsData then
      begin
        APoint := Point(X, Y);
        APoint := Site.ClientToScreen(APoint);
        pmCustomers.Popup(APoint.X,Apoint.Y)
      end
    end
    else
    if (grdPermits.ActiveView = tvNonCustomerPermits) then
    begin
      if (HitTest.HitTestCode = htCell) and
          (HitTest is TcxGridRecordCellHitTest) and
            Assigned(TcxGridRecordCellHitTest(HitTest).GridRecord) and
             TcxGridRecordCellHitTest(hitTEst).GridRecord.IsData then
      begin
        APoint := Point(X, Y);
        APoint := Site.ClientToScreen(APoint);
        pmNonCustomers.Popup(APoint.X,Apoint.Y)
      end
    end;
  end;
end;

procedure TfrmLeadsMgt.tvCustomerPermitsPermitStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Renewal') or
      ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Pending') then aStyle := dmJobLeads.styRed;
end;

procedure TfrmLeadsMgt.PermitClosedReasons1Click(Sender: TObject);
var
  frmPermitClosedReason: TfrmPermitClosedReason;
begin
  inherited;
  frmPermitClosedReason := TfrmPermitClosedReason.Create(self);
  try
    frmPermitClosedReason.ShowModal;
  finally
    frmPermitClosedReason.Release;
  end;
end;

procedure TfrmLeadsMgt.PermitContractorIgnoreList1Click(Sender: TObject);
var
  frmIgnoreList: TfrmIgnoreList;
begin
  inherited;
  frmIgnoreList := TfrmIgnoreList.Create(self);
  try
    frmIgnoreList.UserID := gasBinder.UserID;
    frmIgnoreList.ShowModal;
  finally
    frmIgnoreList.Release;
  end;
end;

procedure TfrmLeadsMgt.PermitForm1Click(Sender: TObject);
var
  FBookMark : TBookmark;
  iRecordID, FThisID, FNextID: integer;
  frmPermitMaint : TfrmPermitMaint;
  iPermitID: Integer;
begin
  inherited;
  if tvBidLog.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvBidLog.Controller.SelectedRecords[0].RecordIndex;
  iPermitID := StrToIntDef(VarToStr(tvBidLog.DataController.GetValue(iRecordID, tvBidLogPermitID.Index)),0);
  FThisID := StrToIntDef(VarToStr(tvBidLog.DataController.GetValue(iRecordID, tvBidLogJobID.Index)),0);

  if iPermitID = 0 then
  begin
    MessageDlg('No Permit Linked.', mtError, [mbOK], 0);
    Exit;
  end;

  Screen.Cursor := crSQLWait;
  tvBidLog.Controller.GoToNext(False);
  iRecordID := tvBidLog.Controller.SelectedRecords[0].RecordIndex;
  FNextID := StrToIntDef(VarToStr(tvBidLog.DataController.GetValue(iRecordID, tvBidLogJobID.Index)),0);

  frmPermitMaint := TfrmPermitMaint.Create(Self);
  try
    frmPermitMaint.ContractorName :=
      VarToStr(tvBidLog.DataController.GetValue(iRecordID, tvBidLogContractor.Index));
    frmPermitMaint.ContractorID :=
      StrToIntDef(VarToStr(tvBidLog.DataController.GetValue(iRecordID, tvBidLogContractorID.Index)),0);
    frmPermitMaint.PermitID :=
      StrToIntDef(VarToStr(tvBidLog.DataController.GetValue(iRecordID, tvBidLogPermitID.Index)), 0);
    frmPermitMaint.UserID := gasBinder.UserID;
    frmPermitMaint.ShowModal;
  finally
    frmPermitMaint.Release;
  end;

  tvBidLog.DataController.Groups.FullCollapse;
  TcxGridDBTableView(grdPermits.ActiveView).DataController.DataSet.BookMark := FBookMark;
  if tvBidLog.DataController.Search.Locate(tvBidLogJobID.Index, IntToStr(FThisID)) then
  begin
    if not(tvBidLog.Controller.FocusedRow.IsData) then
    begin
      tvBidLog.Controller.FocusedRow.Expand(false);
      tvBidLog.Controller.GoToNext(False);
    end;
  end
  else
  begin
    if tvBidLog.DataController.Search.Locate(tvBidLogJobID.Index, IntToStr(FNextID)) then
    begin
      tvBidLog.Controller.FocusedRow.Expand(false);
      tvBidLog.Controller.GoToNext(False);
    end
    else
    begin
      tvBidLog.Controller.GoToNext(true);
//      tvCustomerPermits.Controller.FocusedRow.Expand(false);
    end;
  end;
  tvBidLog.Controller.MakeFocusedRecordVisible;
//  tvCustomerPermits.DataController.Groups.FullExpand;
  Screen.Cursor := crDefault;
end;

procedure TfrmLeadsMgt.pmBidLogPopup(Sender: TObject);
var
  iRecordID, iPermitID, iLinkedCount: Integer;
begin
  inherited;
  ProductInput1.Enabled := True;
  PermitForm1.Enabled := True;
  ShowDupBids1.Enabled := True;

  if tvBidLog.Controller.SelectedRecordCount < 1 then
  begin
    ProductInput1.Enabled := False;
    PermitForm1.Enabled := False;
  end;

  iRecordID := tvBidLog.Controller.SelectedRecords[0].RecordIndex;
  iPermitID := StrToIntDef(VarToStr(tvBidLog.DataController.GetValue(iRecordID, tvBidLogPermitID.Index)),0);
  iLinkedCount := StrToIntDef(VarToStr(tvBidLog.DataController.GetValue(iRecordID, tvBidLogLinkedCount.Index)),0);

  if iPermitID = 0 then PermitForm1.Enabled := False;
  if iLinkedCount = 0 then ShowDupBids1.Enabled := False;
end;

procedure TfrmLeadsMgt.ProductInput1Click(Sender: TObject);
var
  FBookMark : TBookmark;
  iRecordID, FThisID, FNextID: integer;
  frmProductLines: TfrmProductLines;
  sJobID: String;
begin
  inherited;
  if tvBidLog.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crSQLWait;
  iRecordID := tvBidLog.Controller.SelectedRecords[0].RecordIndex;
  sJobID := tvBidLog.DataController.GetValue(iRecordID, tvBidLogJobID.Index);
  FThisID := StrToIntDef(VarToStr(tvBidLog.DataController.GetValue(iRecordID, tvBidLogJobID.Index)),0);

  tvBidLog.Controller.GoToNext(False);
  iRecordID := tvBidLog.Controller.SelectedRecords[0].RecordIndex;
  FNextID := StrToIntDef(VarToStr(tvBidLog.DataController.GetValue(iRecordID, tvBidLogJobID.Index)),0);

  frmProductLines := TfrmProductLines.Create(Self);
  try
    frmProductLines.JobID := StrToIntDef(sJobID,0);
    frmProductLines.UserID := gasBinder.UserID;
    frmProductLines.ShowAppliance := False;
    frmProductLines.ShowCounterTop := False;
    frmProductLines.ShowFloor := False;
    frmProductLines.ShowDesign := False;
    frmProductLines.ShowWindow := False;
    frmProductLines.ShowModal;
  finally
    frmProductLines.Release;
  end;

  tvCustomerPermits.DataController.Groups.FullCollapse;
  TcxGridDBTableView(grdPermits.ActiveView).DataController.DataSet.BookMark := FBookMark;
  if tvCustomerPermits.DataController.Search.Locate(tvCustomerPermitsPermitsID.Index, IntToStr(FThisID)) then
  begin
    if not(tvCustomerPermits.Controller.FocusedRow.IsData) then
    begin
      tvCustomerPermits.Controller.FocusedRow.Expand(false);
      tvCustomerPermits.Controller.GoToNext(False);
    end;
  end
  else
  begin
    if tvCustomerPermits.DataController.Search.Locate(tvCustomerPermitsPermitsID.Index, IntToStr(FNextID)) then
    begin
      tvCustomerPermits.Controller.FocusedRow.Expand(false);
      tvCustomerPermits.Controller.GoToNext(False);
    end
    else
    begin
      tvCustomerPermits.Controller.GoToNext(true);
//      tvCustomerPermits.Controller.FocusedRow.Expand(false);
    end;
  end;
  tvCustomerPermits.Controller.MakeFocusedRecordVisible;
//  tvCustomerPermits.DataController.Groups.FullExpand;
  Screen.Cursor := crDefault;
end;

procedure TfrmLeadsMgt.tvAllPermitsDblClick(Sender: TObject);
var
  iRecordID: Integer;
  frmPermitMaint : TfrmPermitMaint;
begin
  inherited;
  iRecordID := tvAllPermits.Controller.SelectedRecords[0].RecordIndex;

  frmPermitMaint := TfrmPermitMaint.Create(Self);
  try
    frmPermitMaint.ContractorName :=
      VarToStr(tvAllPermits.DataController.GetValue(iRecordID, tvAllPermitsContractorName.Index));
    frmPermitMaint.ContractorID :=
      StrToIntDef(VarToStr(tvAllPermits.DataController.GetValue(iRecordID, tvAllPermitsContractorID.Index)),0);
    frmPermitMaint.PermitID :=
      StrToIntDef(VarToStr(tvAllPermits.DataController.GetValue(iRecordID, tvAllPermitsPermitsID.Index)), 0);
    frmPermitMaint.UserID := gasBinder.UserID;
    frmPermitMaint.ShowModal;
  finally
    frmPermitMaint.Release;
  end;
end;

procedure TfrmLeadsMgt.tvNonCustomerPermitsDblClick(Sender: TObject);
var
  iRecordID: Integer;
  iID: Integer;
  frmPermitMaint : TfrmPermitMaint;
  FBookMark : TBookmark;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  FBookMark := TcxGridDBTableView(grdPermits.ActiveView).DataController.DataSet.BookMark;

  iRecordID := tvNonCustomerPermits.Controller.SelectedRecords[0].RecordIndex;
  iID := StrToIntDef(VarToStr(tvNonCustomerPermits.DataController.GetValue(iRecordID, tvNonCustomerPermitsPermitsID.Index)), 0);
  tvNonCustomerPermits.Controller.GoToNext(False);

  frmPermitMaint := TfrmPermitMaint.Create(Self);
  try
    frmPermitMaint.ContractorName :=
      VarToStr(tvNonCustomerPermits.DataController.GetValue(iRecordID, tvNonCustomerPermitsContractorPermitName.Index));
    frmPermitMaint.ContractorID :=
      StrToIntDef(VarToStr(tvNonCustomerPermits.DataController.GetValue(iRecordID, tvNonCustomerPermitsContractorID.Index)),0);
    frmPermitMaint.PermitID :=
      StrToIntDef(VarToStr(tvNonCustomerPermits.DataController.GetValue(iRecordID, tvNonCustomerPermitsPermitsID.Index)), 0);
    frmPermitMaint.UserID := gasBinder.UserID;
    frmPermitMaint.ShowModal;
  finally
    frmPermitMaint.Release;
  end;
  btnRefreshGrid.Click;

  try
    TcxGridDBTableView(grdPermits.ActiveView).DataController.DataSet.BookMark := FBookMark;

    if tvNonCustomerPermits.DataController.Search.Locate(tvNonCustomerPermitsPermitsID.Index, IntToStr(iID)) then
    begin
      if not(tvNonCustomerPermits.Controller.FocusedRow.IsData) then
      begin
        tvNonCustomerPermits.Controller.FocusedRow.Expand(false);
        tvNonCustomerPermits.Controller.GoToNext(False);
      end;
    end
    else
    begin
      if not(tvNonCustomerPermits.DataController.Search.Locate(tvNonCustomerPermitsPermitsID.Index, IntToStr(iID))) then
      begin
        tvNonCustomerPermits.Controller.GoToNext(true);
        tvNonCustomerPermits.Controller.FocusedRow.Expand(false);
      end;
    end;
    tvNonCustomerPermits.Controller.MakeFocusedRecordVisible;
  except on E: Exception do
  end;

  Screen.Cursor := crDefault;
end;

procedure TfrmLeadsMgt.tvNonCustomerPermitsReportDateGetFilterValues(
  Sender: TcxCustomGridTableItem; AValueList: TcxDataFilterValueList);
var
  i:integer;
begin
  inherited;
  with AValueList do
  begin
  for i:= Count-1 downto 0 do
    if (Items[i].Kind = fviValue) then
    begin
      Add(
        Items[i].Kind,
        Items[i].Value,
        Items[i].DisplayText,
        True
        );
      Delete(i);
    end;
  end;
end;

procedure TfrmLeadsMgt.RawPermitsData1Click(Sender: TObject);
var
  frmRawPermitsCSV: TfrmRawPermitsCSV;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  try
    frmRawPermitsCSV := TfrmRawPermitsCSV.Create(Self);
    frmRawPermitsCSV.ShowModal
  finally
    frmRawPermitsCSV.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmLeadsMgt.SeePermits1Click(Sender: TObject);
var
  iRecordID : integer;
  frmContractorPermits: TfrmContractorPermits;
  sContractorName: String;
  iContractorID: Integer;
begin
  inherited;

  if grdPermits.ActiveView = tvCustomerPermits then
  begin
    iRecordID := tvCustomerPermits.Controller.SelectedRecords[0].RecordIndex;
    iContractorID := StrToIntDef(VarToStr(tvCustomerPermits.DataController.GetValue(iRecordID, tvCustomerPermitsContractorID.Index)),0);
  end
  else
  if grdPermits.ActiveView = tvNonCustomerPermits then
  begin
    iRecordID := tvNonCustomerPermits.Controller.SelectedRecords[0].RecordIndex;
    sContractorName := VarToStr(tvNonCustomerPermits.DataController.GetValue(iRecordID, tvNonCustomerPermitsContractorPermitName.Index))
  end;

  Screen.Cursor := crSQLWait;
  frmContractorPermits := TfrmContractorPermits.Create(Self);
  try
    frmContractorPermits.UserID := gasBinder.UserID;
    frmContractorPermits.ContractorName := sContractorName;
    frmContractorPermits.ContractorID := iContractorID;
    frmContractorPermits.ShowModal;
  finally
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmLeadsMgt.ShowDupBids1Click(Sender: TObject);
var
  frmDuplicateBids:  TfrmDuplicateBids;
  iRecordID, iJobID: integer;
begin
  inherited;
  if tvBidLog.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvBidLog.Controller.SelectedRecords[0].RecordIndex;
  iJobID := StrToIntDef(VarToStr(tvBidLog.DataController.GetValue(iRecordID, tvBidLogJobID.Index)),0);

  frmDuplicateBids := TfrmDuplicateBids.Create(Self);
  try
    frmDuplicateBids.JobID := iJobID;
    frmDuplicateBids.ShowModal;
  finally
    frmDuplicateBids.Release;
  end;
end;

function TfrmLeadsMgt.StartMonthOfQuarter(const ADate: TDateTime): Integer;
var
  iMonth: Integer;
begin
  iMonth := dxGetDateElement(ADate, demonth);
  if (iMonth >= 1) and (iMonth <= 3 ) then
    Result := 1
  else if (iMonth >= 4) and (iMonth <= 6) then
    Result := 4
  else if (iMonth >= 7) and (iMonth <= 9) then
    Result := 7
  else if (iMonth >= 10) and (iMonth <= 12) then
    Result := 10
end;

end.
