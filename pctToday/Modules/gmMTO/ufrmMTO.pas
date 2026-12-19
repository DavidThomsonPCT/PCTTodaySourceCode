unit ufrmMTO;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles, cxCustomData,
  cxGraphics, cxFilter, cxData, System.StrUtils, cxGridExportLink,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxCalendar, cxCurrencyEdit,
  cxMemo, cxGridLevel, cxGridBandedTableView, cxGridDBBandedTableView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, cxPC, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton,
  ToolWin, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPScxCommon,
  cxCheckBox, cxHyperLinkEdit, cxGridCustomPopupMenu,
  cxGridPopupMenu, ADODB, JvXPCore, JvXPButtons, StdCtrls, Spin, cxButtonEdit,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPScxDBEditorLnks, dxPSTextLnk, dxPSLbxLnk,
  frxClass, frxBarcode, frxDBSet, System.UITypes, cxBlobEdit,
  dxScrollbarAnnotations, Vcl.AppEvnts, dxBarBuiltInMenu, dxPSPrVwAdv,
  dxPSPrVwRibbon, cxContainer, cxLabel, dxUIAClasses, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmMTO = class(TPCTSecureForm)
    grdMTO: TcxGrid;
    tvMTO: TcxGridDBTableView;
    tvMTOID: TcxGridDBColumn;
    tvMTOJobNum: TcxGridDBColumn;
    tvMTOPart: TcxGridDBColumn;
    tvMTOContractor: TcxGridDBColumn;
    tvMTOJob_Name: TcxGridDBColumn;
    lvMTO: TcxGridLevel;
    tvMTOMTO_LoggedInDate: TcxGridDBColumn;
    tvMTOMTO_LoggedInBy: TcxGridDBColumn;
    tvMTODept: TcxGridDBColumn;
    tvMTOMTO_Checked_Date: TcxGridDBColumn;
    tvMTOMTO_Checked_By: TcxGridDBColumn;
    tvMTOMTO_Ordered_Date: TcxGridDBColumn;
    tvMTOMTO_Ordered_By: TcxGridDBColumn;
    tvMTOMTO_Received_Date: TcxGridDBColumn;
    tvMTOMTO_Received_By: TcxGridDBColumn;
    tvMTOMTO_Notes: TcxGridDBColumn;
    tvMTOJobID: TcxGridDBColumn;
    tvMTOMTO_Stage: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    tvMTOMTO_Complete_Date: TcxGridDBColumn;
    tvMTOMTO_Complete_By: TcxGridDBColumn;
    tvOutstandingPOs: TcxGridDBTableView;
    tvOutstandingPOsQty: TcxGridDBColumn;
    tvOutstandingPOsUOM: TcxGridDBColumn;
    tvOutstandingPOsPartNum: TcxGridDBColumn;
    tvOutstandingPOsPartDescription: TcxGridDBColumn;
    tvOutstandingPOsMaterial: TcxGridDBColumn;
    tvOutstandingPOsManuf: TcxGridDBColumn;
    tvOutstandingPOsDist: TcxGridDBColumn;
    tvOutstandingPOsDistStock: TcxGridDBColumn;
    tvOutstandingPOsOrder_Date: TcxGridDBColumn;
    tvOutstandingPOsPONum: TcxGridDBColumn;
    tvOutstandingPOsNotes: TcxGridDBColumn;
    tvOutstandingPOsSpecial: TcxGridDBColumn;
    tvOutstandingPOsOrder_LoggedInDate: TcxGridDBColumn;
    tvOutstandingPOsOrder_LoggedInBy: TcxGridDBColumn;
    tvOutstandingPOsReceived_By: TcxGridDBColumn;
    tvOutstandingPOsReceived_Date: TcxGridDBColumn;
    tvOutstandingPOsOrder_By: TcxGridDBColumn;
    tvOutstandingPOsExpected_Date: TcxGridDBColumn;
    tvOutstandingPOsJobNum: TcxGridDBColumn;
    tvOutstandingPOsPart: TcxGridDBColumn;
    tvOutstandingPOsContractor: TcxGridDBColumn;
    tvOutstandingPOsJob_Name: TcxGridDBColumn;
    tvOutstandingPOsDept: TcxGridDBColumn;
    tvOutstandingPOsMfg_Start: TcxGridDBColumn;
    tvOutstandingPOsID: TcxGridDBColumn;
    tvOutstandingPOsMTO_ID: TcxGridDBColumn;
    tvOutstandingPOsJobID: TcxGridDBColumn;
    tvMTOMTO_Started_Date: TcxGridDBColumn;
    tvMTOMTO_Started_By: TcxGridDBColumn;
    tvMTOwonum: TcxGridDBColumn;
    tvOutstandingPOswonum: TcxGridDBColumn;
    tvOutstandingPOsLink: TcxGridDBColumn;
    tvMTOLinkToMTO: TcxGridDBColumn;
    PCTSecureGridPopUp: TcxGridPopupMenu;
    SaveDialog2: TSaveDialog;
    JvMainMenu1: TJvMainMenu;
    Reports1: TMenuItem;
    PartsOrderedReport1: TMenuItem;
    tvMTOCommitted_Delivery_Date: TcxGridDBColumn;
    tvMTOKPOrder: TcxGridDBColumn;
    tvMTOTwo_Week_Call: TcxGridDBColumn;
    tvMTOOne_Week_Call: TcxGridDBColumn;
    tvMTOTwo_Day_Call: TcxGridDBColumn;
    tvOutstandingPOsCommitted_Delivery_Date: TcxGridDBColumn;
    tvMTOMfg_Start: TcxGridDBColumn;
    tvMTOItemCount: TcxGridDBColumn;
    tvMTOItems: TcxGridDBTableView;
    dsMTOItems: TDataSource;
    tvMTOItemsJobNum: TcxGridDBColumn;
    tvMTOItemsPart: TcxGridDBColumn;
    tvMTOItemsContractor: TcxGridDBColumn;
    tvMTOItemsJob_Name: TcxGridDBColumn;
    tvMTOItemsMTO_LoggedInDate: TcxGridDBColumn;
    tvMTOItemsMTO_LoggedInBy: TcxGridDBColumn;
    tvMTOItemsDept: TcxGridDBColumn;
    tvMTOItemsMTO_Complete_Date: TcxGridDBColumn;
    tvMTOItemsMTO_Complete_By: TcxGridDBColumn;
    tvMTOItemsMTO_Checked_Date: TcxGridDBColumn;
    tvMTOItemsMTO_Checked_By: TcxGridDBColumn;
    tvMTOItemsMTO_Ordered_Date: TcxGridDBColumn;
    tvMTOItemsMTO_Ordered_By: TcxGridDBColumn;
    tvMTOItemsMTO_Received_Date: TcxGridDBColumn;
    tvMTOItemsMTO_Received_By: TcxGridDBColumn;
    tvMTOItemsReceived_By: TcxGridDBColumn;
    tvMTOItemsMTO_Notes: TcxGridDBColumn;
    tvMTOItemsJobID: TcxGridDBColumn;
    tvMTOItemsMTO_Stage: TcxGridDBColumn;
    tvMTOItemsID: TcxGridDBColumn;
    tvMTOItemsCommitted_Delivery_Date: TcxGridDBColumn;
    tvMTOItemsMfg_Start: TcxGridDBColumn;
    tvMTOItemsNo_Orders: TcxGridDBColumn;
    tvMTOItemsMTO_Started_Date: TcxGridDBColumn;
    tvMTOItemsMTO_Started_By: TcxGridDBColumn;
    tvMTOItemswonum: TcxGridDBColumn;
    tvMTOItemsLinkToMTO: TcxGridDBColumn;
    tvMTOItemsMTO_Cancelled_Date: TcxGridDBColumn;
    tvMTOItemsMTO_Cancelled_By: TcxGridDBColumn;
    tvMTOItemsApproveMgr: TcxGridDBColumn;
    tvMTOItemsKPOrder: TcxGridDBColumn;
    tvMTOItemsTwo_Week_Call: TcxGridDBColumn;
    tvMTOItemsOne_Week_Call: TcxGridDBColumn;
    tvMTOItemsTwo_Day_Call: TcxGridDBColumn;
    tvMTOItemsPartNum: TcxGridDBColumn;
    tvMTOItemsPartDescription: TcxGridDBColumn;
    tvMTOItemsQty: TcxGridDBColumn;
    tvMTOItemsUOM: TcxGridDBColumn;
    tvMTOItemsDist: TcxGridDBColumn;
    tvMTOItemsParts_CancelledDate: TcxGridDBColumn;
    tvMTOItemsOrder_LoggedInDate: TcxGridDBColumn;
    tvMTOItemsOrder_LoggedInBy: TcxGridDBColumn;
    tvMTOItemsOrder_Date: TcxGridDBColumn;
    tvMTOItemsOrder_By: TcxGridDBColumn;
    tvMTOItemsReceived_Date: TcxGridDBColumn;
    tvMTOItemsItemStage: TcxGridDBColumn;
    tvMTOItemsGridID: TcxGridDBColumn;
    dsExpectedPOs: TDataSource;
    tvExpectedPOs: TcxGridDBTableView;
    tvExpectedPOsID: TcxGridDBColumn;
    tvExpectedPOsMTO_ID: TcxGridDBColumn;
    tvExpectedPOsQty: TcxGridDBColumn;
    tvExpectedPOsUOM: TcxGridDBColumn;
    tvExpectedPOsPartNum: TcxGridDBColumn;
    tvExpectedPOsPartDescription: TcxGridDBColumn;
    tvExpectedPOsMaterial: TcxGridDBColumn;
    tvExpectedPOsManuf: TcxGridDBColumn;
    tvExpectedPOsDist: TcxGridDBColumn;
    tvExpectedPOsDistStock: TcxGridDBColumn;
    tvExpectedPOsOrder_By: TcxGridDBColumn;
    tvExpectedPOsOrder_Date: TcxGridDBColumn;
    tvExpectedPOsExpected_Date: TcxGridDBColumn;
    tvExpectedPOsPONum: TcxGridDBColumn;
    tvExpectedPOsNotes: TcxGridDBColumn;
    tvExpectedPOsSpecial: TcxGridDBColumn;
    tvExpectedPOsOrder_LoggedInDate: TcxGridDBColumn;
    tvExpectedPOsOrder_LoggedInBy: TcxGridDBColumn;
    tvExpectedPOsReceived_By: TcxGridDBColumn;
    tvExpectedPOsReceived_Date: TcxGridDBColumn;
    tvExpectedPOsJobNum: TcxGridDBColumn;
    tvExpectedPOsPart: TcxGridDBColumn;
    tvExpectedPOsContractor: TcxGridDBColumn;
    tvExpectedPOsJob_Name: TcxGridDBColumn;
    tvExpectedPOsDept: TcxGridDBColumn;
    tvExpectedPOsMfg_Start: TcxGridDBColumn;
    tvExpectedPOsJobID: TcxGridDBColumn;
    tvExpectedPOswonum: TcxGridDBColumn;
    tvExpectedPOsLink: TcxGridDBColumn;
    tvExpectedPOsCommitted_Delivery_Date: TcxGridDBColumn;
    tvOutstandingPOsAcct_Notes: TcxGridDBColumn;
    pnlTop: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton4: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton5: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton7: TToolButton;
    btnAddNew: TToolButton;
    ToolButton3: TToolButton;
    ToolButton2: TToolButton;
    ToolButton6: TToolButton;
    gbPOSearch: TGroupBox;
    edtPOSearch: TEdit;
    btnClearPOSearch: TJvXPToolButton;
    btnLoadAllPOs: TToolButton;
    tvExpectedPOsAcct_Notes: TcxGridDBColumn;
    pmDeleteGrid: TPopupMenu;
    RemoveWindowsRegistryGridSettings1: TMenuItem;
    tvToBeOrdered: TcxGridDBTableView;
    dsToBeOrdered: TDataSource;
    tvToBeOrderedID: TcxGridDBColumn;
    tvToBeOrderedMTO_ID: TcxGridDBColumn;
    tvToBeOrderedQty: TcxGridDBColumn;
    tvToBeOrderedUOM: TcxGridDBColumn;
    tvToBeOrderedPartNum: TcxGridDBColumn;
    tvToBeOrderedPartDescription: TcxGridDBColumn;
    tvToBeOrderedMaterial: TcxGridDBColumn;
    tvToBeOrderedManuf: TcxGridDBColumn;
    tvToBeOrderedDist: TcxGridDBColumn;
    tvToBeOrderedDistStock: TcxGridDBColumn;
    tvToBeOrderedOrder_By: TcxGridDBColumn;
    tvToBeOrderedOrder_Date: TcxGridDBColumn;
    tvToBeOrderedExpected_Date: TcxGridDBColumn;
    tvToBeOrderedPONum: TcxGridDBColumn;
    tvToBeOrderedNotes: TcxGridDBColumn;
    tvToBeOrderedSpecial: TcxGridDBColumn;
    tvToBeOrderedOrder_LoggedInDate: TcxGridDBColumn;
    tvToBeOrderedOrder_LoggedInBy: TcxGridDBColumn;
    tvToBeOrderedReceived_By: TcxGridDBColumn;
    tvToBeOrderedReceived_Date: TcxGridDBColumn;
    tvToBeOrderedJobNum: TcxGridDBColumn;
    tvToBeOrderedPart: TcxGridDBColumn;
    tvToBeOrderedContractor: TcxGridDBColumn;
    tvToBeOrderedJob_Name: TcxGridDBColumn;
    tvToBeOrderedDept: TcxGridDBColumn;
    tvToBeOrderedMfg_Start: TcxGridDBColumn;
    tvToBeOrderedJobID: TcxGridDBColumn;
    tvToBeOrderedwonum: TcxGridDBColumn;
    tvToBeOrderedLink: TcxGridDBColumn;
    tvToBeOrderedCommitted_Delivery_Date: TcxGridDBColumn;
    tvToBeOrderedAcct_Notes: TcxGridDBColumn;
    tvToBeOrderedInStock: TcxGridDBColumn;
    tvToBeOrderedReadyToOrderDate: TcxGridDBColumn;
    tvToBeOrderedReadyToOrderBy: TcxGridDBColumn;
    tvToBeOrderedPreOrderedDate: TcxGridDBColumn;
    tvToBeOrderedPreOrderedBy: TcxGridDBColumn;
    tvToBeOrderedItemSourceID: TcxGridDBColumn;
    dsPreOrders: TDataSource;
    tvPreOrders: TcxGridDBTableView;
    tvPreOrdersID: TcxGridDBColumn;
    tvPreOrdersMTO_ID: TcxGridDBColumn;
    tvPreOrdersQty: TcxGridDBColumn;
    tvPreOrdersUOM: TcxGridDBColumn;
    tvPreOrdersPartNum: TcxGridDBColumn;
    tvPreOrdersPartDescription: TcxGridDBColumn;
    tvPreOrdersMaterial: TcxGridDBColumn;
    tvPreOrdersManuf: TcxGridDBColumn;
    tvPreOrdersDist: TcxGridDBColumn;
    tvPreOrdersDistStock: TcxGridDBColumn;
    tvPreOrdersOrder_By: TcxGridDBColumn;
    tvPreOrdersOrder_Date: TcxGridDBColumn;
    tvPreOrdersExpected_Date: TcxGridDBColumn;
    tvPreOrdersPONum: TcxGridDBColumn;
    tvPreOrdersNotes: TcxGridDBColumn;
    tvPreOrdersSpecial: TcxGridDBColumn;
    tvPreOrdersOrder_LoggedInDate: TcxGridDBColumn;
    tvPreOrdersOrder_LoggedInBy: TcxGridDBColumn;
    tvPreOrdersReceived_By: TcxGridDBColumn;
    tvPreOrdersReceived_Date: TcxGridDBColumn;
    tvPreOrdersJobNum: TcxGridDBColumn;
    tvPreOrdersPart: TcxGridDBColumn;
    tvPreOrdersContractor: TcxGridDBColumn;
    tvPreOrdersJob_Name: TcxGridDBColumn;
    tvPreOrdersDept: TcxGridDBColumn;
    tvPreOrdersMfg_Start: TcxGridDBColumn;
    tvPreOrdersJobID: TcxGridDBColumn;
    tvPreOrderswonum: TcxGridDBColumn;
    tvPreOrdersLink: TcxGridDBColumn;
    tvPreOrdersCommitted_Delivery_Date: TcxGridDBColumn;
    tvPreOrdersAcct_Notes: TcxGridDBColumn;
    tvPreOrdersDaysToMfgStart: TcxGridDBColumn;
    tvPreOrdersReadyToOrderDate: TcxGridDBColumn;
    tvPreOrdersReadyToOrderBy: TcxGridDBColumn;
    tvPreOrdersPreOrderedDate: TcxGridDBColumn;
    tvPreOrdersPreOrderedBy: TcxGridDBColumn;
    tvPreOrdersItemSourceID: TcxGridDBColumn;
    tvPreOrdersPreOrderedQty: TcxGridDBColumn;
    tvPreOrdersEarliestAvailableDate: TcxGridDBColumn;
    rgPreOrders: TRadioGroup;
    tvPreOrdersPreOrderStatus: TcxGridDBColumn;
    tvPreOrdersConfirmAvailableDate: TcxGridDBColumn;
    POVendors1: TMenuItem;
    tvToBeOrderedLeadDays: TcxGridDBColumn;
    tvToBeOrderedToBeOrderedByDate: TcxGridDBColumn;
    btnMfgStartView: TToolButton;
    tvToBeOrderedOrderMfgStart: TcxGridDBColumn;
    tvPreOrdersOrderMfgStart: TcxGridDBColumn;
    tvOutstandingPOsOrderMfgStart: TcxGridDBColumn;
    tvMTOItemsOrderMfgStart: TcxGridDBColumn;
    tvMTOOrderMfgStart: TcxGridDBColumn;
    tvExpectedPOsOrderMfgStart: TcxGridDBColumn;
    ToolButton8: TToolButton;
    gbMTOSearch: TGroupBox;
    edtMTOSearch: TEdit;
    btnClearMTOSearch: TJvXPToolButton;
    tvScanned: TcxGridDBTableView;
    dsScanned: TDataSource;
    tvScannedID: TcxGridDBColumn;
    tvScannedJobNumPart: TcxGridDBColumn;
    tvScannedPONum: TcxGridDBColumn;
    tvScannedExpected_Date: TcxGridDBColumn;
    tvScannedQty: TcxGridDBColumn;
    tvScannedPartNum: TcxGridDBColumn;
    tvScannedRoomCabinets: TcxGridDBColumn;
    tvScannedPartDescription: TcxGridDBColumn;
    tvScannedArrivedQty: TcxGridDBColumn;
    tvScannedArrivedDate: TcxGridDBColumn;
    tvScannedDist: TcxGridDBColumn;
    tvScannedDepartment: TcxGridDBColumn;
    tvScannedMTOScannedComment: TcxGridDBColumn;
    tvScannedMTOID: TcxGridDBColumn;
    ScanUtils1: TMenuItem;
    ReceiptLabels2: TMenuItem;
    N1: TMenuItem;
    tvToBeOrderedMTO_Notes: TcxGridDBColumn;
    pmToBeOrdered: TPopupMenu;
    ConciseView1: TMenuItem;
    tvScannedOrder_Date: TcxGridDBColumn;
    tvMTOGLAccounts: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    tvPreOrdersPONotes: TcxGridDBColumn;
    tvToBeOrderedPONotes: TcxGridDBColumn;
    qryMTOs: TFDQuery;
    dsMTOs: TDataSource;
    datOutstandingPOs: TFDQuery;
    dsOutstandingPOs: TDataSource;
    qryMTOItems: TFDQuery;
    qryExpectedPOs: TFDQuery;
    datToBeOrdered: TFDQuery;
    datPreOrders: TFDQuery;
    qryScanned: TFDQuery;
    lvOutstandingPOs: TcxGridLevel;
    lvMTOItems: TcxGridLevel;
    lvExpectedPOs: TcxGridLevel;
    lvToBeOrdered: TcxGridLevel;
    lvPreOrders: TcxGridLevel;
    spUpdateMTODatesandStage: TFDStoredProc;
    MTOInventoryAudit1: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvMTODblClick(Sender: TObject);
    procedure UpdateDatesandStages;
    procedure tvOutstandingPOsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvOutstandingPOsReceived_DatePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure btnAddNewClick(Sender: TObject);
    function VarNullToString(varValue: Variant):String;
    procedure tvMTOEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvMTOLinkToMTOGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure ToolButton2Click(Sender: TObject);
    procedure PartsOrderedReport1Click(Sender: TObject);
    procedure tvMTOCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvMTOItemsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvMTOItemsDblClick(Sender: TObject);
    procedure tvExpectedPOsExpected_DateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure tvExpectedPOsReceived_DatePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure tvOutstandingPOsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnClearPOSearchClick(Sender: TObject);
    procedure edtPOSearchKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnLoadAllPOsClick(Sender: TObject);
    procedure RemoveWindowsRegistryGridSettings1Click(Sender: TObject);
    procedure tvToBeOrderedEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tvToBeOrderedInStockPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure tvToBeOrderedStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      out AStyle: TcxStyle);
    procedure tvPreOrdersDblClick(Sender: TObject);
    procedure tvPreOrdersEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvToBeOrderedDblClick(Sender: TObject);
    procedure rgPreOrdersClick(Sender: TObject);
    procedure POVendors1Click(Sender: TObject);
    procedure btnMfgStartViewClick(Sender: TObject);
    procedure tvOutstandingPOsMfg_StartStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure tvMTOCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvMTOMfg_StartStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvOutstandingPOsExpected_DateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvMTOItemsMfg_StartStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvExpectedPOsMfg_StartStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvToBeOrderedMfg_StartStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvPreOrdersMfg_StartStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure btnClearMTOSearchClick(Sender: TObject);
    procedure edtMTOSearchKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ReceiptLabels2Click(Sender: TObject);
    procedure ConciseView1Click(Sender: TObject);
    procedure PCTRefreshButton1Click(Sender: TObject);
    procedure datToBeOrderedBeforePost(DataSet: TDataSet);
    procedure grdMTOActiveTabChanged(Sender: TcxCustomGrid;
      ALevel: TcxGridLevel);
    procedure MTOInventoryAudit1Click(Sender: TObject);
  private
    { Private declarations }
    iLeadDays, iMTO: integer;
    dtScannedDateFrom, dtScannedDateTo : TDateTime;
    procedure FilterPreOrders;
    procedure MTOSearch(const aSearch: String);
    procedure POSearch(const aSearch: String);
  public
    { Public declarations }
    sMTOID, sJobID : String;
  end;

var
  frmMTO: TfrmMTO;

implementation

uses udmMTO, uGasBinder, uGridOperations, ufrmMTOItems, ufrmMTOAdd, ufrmMTOParts,
  ufrmMTOPOVendors, ufrmMTOChangeLogHistory, ufrmMTOLabels, ufrmMTOFind, ufrmMTOInventoryAudit;

{$R *.dfm}

procedure TfrmMTO.btnAddNewClick(Sender: TObject);
var
  iNewMTOID, iNewJobID : integer;
  frmMTOItems: TfrmMTOItems;
  frmMTOAdd: TfrmMTOAdd;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  iNewMTOID := 0;
  iNewJobID := 0;
  frmMTOAdd := TfrmMTOAdd.Create(Self);
  try
    frmMTOAdd.ShowModal;
    iNewMTOID := frmMTOAdd.MTOID;
    iNewJobID := frmMTOAdd.JobID;
  finally
    frmMTOAdd.Release;

    if iNewMTOID <> 0 then
    begin
      frmMTOItems := TfrmMTOItems.Create(Self);
      try
        frmMTOItems.MTOID := iNewMTOID;
        frmMTOItems.JobID := iNewJobID;
        frmMTOItems.UserID := gasBinder.UserID;
        frmMTOItems.Showmodal;
      finally
        frmMTOItems.Release;
      end;
      qryMTOs.Close;
      qryMTOs.Open();
    end;
  end;
//  FJobID := iNewJobID;
  Screen.Cursor := crDefault;
end;

procedure TfrmMTO.btnLoadAllPOsClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    datOutstandingPOs.DisableControls;
    datOutstandingPOs.Close;
    datOutstandingPOs.SQL.Add('SELECT * FROM vMTO_OutstandingPOs');
    datOutstandingPOs.Open();
  finally
    Screen.Cursor := crDefault;
    datOutstandingPOs.EnableControls;
  end;
end;

procedure TfrmMTO.btnMfgStartViewClick(Sender: TObject);
var
  I: Integer;
begin
  inherited;
  for I := tvToBeOrdered.GroupedColumnCount - 1 downto 0 do
  with tvToBeOrdered.GroupedColumns[I] do
  begin
    GroupIndex := -1;
  end;
  tvToBeOrdered.DataController.ClearSorting(False);
  tvToBeOrderedMfg_Start.GroupIndex := 1;
end;

procedure TfrmMTO.ConciseView1Click(Sender: TObject);
var
  I : integer;
begin
  inherited;
  for I := tvToBeOrdered.GroupedColumnCount - 1 downto 0 do
  begin
    tvToBeOrdered.GroupedColumns[i].GroupIndex := -1;
  end;

  for I := 0 to tvToBeOrdered.ColumnCount - 1 do
  begin
    if (tvToBeOrdered.Columns[I].Name = 'tvToBeOrderedJobNum') or
        (tvToBeOrdered.Columns[I].Name = 'tvToBeOrderedPart') or
          (tvToBeOrdered.Columns[I].Name = 'tvToBeOrderedMfg_Start') or
            (tvToBeOrdered.Columns[I].Name = 'tvToBeOrderedCommitted_Delivery_Date') or
              (tvToBeOrdered.Columns[I].Name = 'tvToBeOrderedPartNum') or
                (tvToBeOrdered.Columns[I].Name = 'tvToBeOrderedQty') or
                  (tvToBeOrdered.Columns[I].Name = 'tvToBeOrderedUOM') or
                    (tvToBeOrdered.Columns[I].Name = 'tvToBeOrderedPartDescription') or
                      (tvToBeOrdered.Columns[I].Name = 'tvToBeOrderedManuf') or
                        (tvToBeOrdered.Columns[I].Name = 'tvToBeOrderedInStock') then
    tvToBeOrdered.Columns[I].Visible := True
  else
    tvToBeOrdered.Columns[I].Visible := False;
  end;

  tvToBeOrderedMfg_Start.SortIndex := 1;
  tvToBeOrderedMfg_Start.SortOrder := TcxDataSortOrder.soAscending;
end;

procedure TfrmMTO.btnClearMTOSearchClick(Sender: TObject);
begin
  inherited;
  edtMTOSearch.Clear;
end;

procedure TfrmMTO.datToBeOrderedBeforePost(DataSet: TDataSet);
begin
  inherited;
  if not(DataSet.FieldByName('Received_Date').IsNull) then
    DataSet.FieldByName('Received_By').AsString := gasBinder.UserID
  else
    DataSet.FieldByName('Received_By').Clear;

  if not(DataSet.FieldByName('Order_Date').IsNull) then
    DataSet.FieldByName('Order_By').AsString := gasBinder.UserID
  else
    DataSet.FieldByName('Order_By').Clear;
end;

procedure TfrmMTO.edtMTOSearchKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then
  begin
    if (Length(edtMTOSearch.Text) > 0) then
      MTOSearch(edtMTOSearch.Text)
    else
      btnClearMTOSearchClick(Self);
  end;
end;

procedure TfrmMTO.edtPOSearchKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then
  begin
    if (Length(edtPOSearch.Text) > 0) then
      POSearch(edtPOSearch.Text)
    else
      btnClearPOSearchClick(Self);
  end;
end;

function TfrmMTO.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmMTO.UpdateDatesandStages;
begin
  spUpdateMTODatesandStage.ExecProc;
end;

procedure TfrmMTO.FilterPreOrders;
var
  sToday: string;
begin
  with tvPreOrders.DataController.Filter do
  begin
    Clear;
    case rgPreOrders.ItemIndex of
      0: begin
        Root.BoolOperatorKind := fboAND;
        Root.AddItem(tvPreOrdersPreOrderStatus, foEqual, 'Ready To PreOrder','Ready To PreOrder');
        Active := True;
      end;

      1: begin
        Root.BoolOperatorKind := fboAND;
        Root.AddItem(tvPreOrdersPreOrderStatus, foEqual, 'Ready To Confirm','Ready To Confirm');
        Active := True;
      end;

      2: begin
        sToday := DateToStr(Date);
        Root.BoolOperatorKind := fboAND;
        Root.AddItem(tvPreOrdersConfirmAvailableDate, foEqual, sToday, sToday);
        Active := True;
      end;
    end;
  end;
  PCTExpandAll1.Click;
  tvPreOrders.Controller.TopRowIndex := 0;
end;

procedure TfrmMTO.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if datToBeOrdered.State in [dsInsert, dsEdit] then datToBeOrdered.Post;
  if datOutstandingPOs.State in [dsInsert, dsEdit] then datOutstandingPOs.Post;
end;

procedure TfrmMTO.FormCreate(Sender: TObject);
var
  I: integer;
begin
  FormRev := '2.1k';
  inherited;
  TdxVisualRefinements.Reset;

  for I := 1 to System.ParamCount do
  begin
    if ContainsText(ParamStr(i),'mto:') then
    begin
      iMTO := StrToIntDEf(Copy(ParamStr(I), Pos(':',ParamStr(I)) + 1, Length(ParamStr(I)) - Pos(':',ParamStr(I))),0);
    end;
  end;
end;

procedure TfrmMTO.FormShow(Sender: TObject);
var
  fltMTO: TcxFilterCriteriaItemList;
  frmMTOItems : TfrmMTOItems;
  dtExpectedDate : TDateTime;
begin
  inherited;

  dtScannedDateFrom := Date - 21;
  dtScannedDateTo := Date + 5;

  Toolbar1.SetFocus;
  iLeadDays := 7;
  dtExpectedDate := Date + 1;

  Screen.Cursor := crSQLWait;

  if iMTO > 0 then
  begin
    frmMTOItems := TfrmMTOItems.Create(Self);
    try
      frmMTOItems.MTOID := iMTO;
      frmMTOItems.UserID := gasBinder.UserID;
      frmMTOItems.Showmodal;
    finally
      frmMTOItems.Release;
    end;
  end;
  btnClearMTOSearchClick(Self);
//
  with tvScanned.DataController.Filter do
  begin
    Clear;
    Root.AddItem(tvScannedArrivedQty, foNotEqual, NULL, '0');
    Active := True;
  end;

  tvMTO.DataController.Filter.BeginUpdate;
  try
    tvMTO.DataController.Filter.Root.Clear;
    fltMTO := tvMTO.DataController.Filter.Root.AddItemList(fboAnd);
    fltMTO.AddItem(tvMTOMTO_Stage, foNotEqual, '5 - MTOs Received','Received');
    fltMTO.AddItem(tvMTOMTO_Stage, foNotEqual, '6 - MTO Not Needed','Not Needed');
  finally
    tvMTO.DataController.Filter.Active := True;
    tvMTO.DataController.Filter.EndUpdate;
  end;

  with tvOutstandingPOs.DataController.Filter do
  begin
    Clear;
    Root.BoolOperatorKind := fboAND;
    Root.AddItem(tvMTOItemsReceived_Date, foEqual, null, 'Blank');
    Root.AddItem(tvMTOItemsReceived_Date,  foLike, '', 'NULL');
    Active := True;
  end;

  with tvExpectedPOs.DataController.Filter do
  begin
    Clear;
    Root.BoolOperatorKind := fboAND;
    Root.AddItem(tvExpectedPOsExpected_Date, foLessEqual, DateToStr(dtExpectedDate), DateToStr(dtExpectedDate));
    Active := True;
  end;

//  SaveGridToRegistry(tvScanned);
  SaveGridToRegistry(tvPreOrders);
  SaveGridToRegistry(tvToBeOrdered);
  SaveGridToRegistry(tvExpectedPOs);
  SaveGridToRegistry(tvMTOItems);
  SaveGridToRegistry(tvOutstandingPOs);
  SaveGridToRegistry(tvMTO);

  grdMTO.ActiveLevel := lvToBeOrdered;

  Screen.Cursor := crDefault;
end;

procedure TfrmMTO.grdMTOActiveTabChanged(Sender: TcxCustomGrid;
  ALevel: TcxGridLevel);
begin
  inherited;

  Screen.Cursor := crHourglass;

  if datToBeOrdered.State in [dsInsert, dsEdit] then datToBeOrdered.Post;
  if datOutstandingPOs.State in [dsInsert, dsEdit] then datOutstandingPOs.Post;

  gbPOSearch.Visible := False;
  gbMTOSearch.Visible := False;
  btnLoadAllPOs.Visible := False;
  rgPreOrders.Visible := False;
  btnMfgStartView.Visible := False;

  if ALevel = lvMTO then
  begin
    gbMTOSearch.Visible := True;
    tvMTOMTO_Stage.GroupIndex := 0;

    if not(qryMTOs.Active) then
    begin
      qryMTOs.Close;
      qryMTOs.Open();
    end;
  end
  else
  if ALevel = lvOutstandingPOs then
  begin
    gbPOSearch.Visible := True;
    btnLoadAllPOs.Visible := True;

    if not(datOutstandingPOs.Active) then
    begin
      datOutstandingPOs.Close;
      datOutstandingPOs.SQL.Clear;
      datOutstandingPOs.SQL.Add('SELECT * FROM vMTO_OutstandingPOs WHERE (Received_Date IS NULL)');
      datOutstandingPOs.Open();
    end;
  end
  else
  if ALevel = lvMToItems then
  begin
    if not(qryMTOItems.Active) then
    begin
      qryMTOItems.Close;
      qryMTOItems.Open();
    end;
  end
  else
  if ALevel = lvExpectedPOs then
  begin
    gbPOSearch.Visible := True;
    if not(qryExpectedPOs.Active) then
    begin
      qryExpectedPOs.Close;
      qryExpectedPOs.Open();
    end;
  end
  else
  if ALevel = lvToBeOrdered then
  begin
    btnMfgStartView.Visible := True;
    if not(datToBeOrdered.Active) then
    begin
      datToBeOrdered.Close;
      datToBeOrdered.Open();
    end;
  end
  else
  if ALevel = lvPreOrders then
  begin
    rgPreOrders.Visible := True;
    if not(datPreOrders.Active) then
    begin
      datPreOrders.Close;
      datPreOrders.Open();
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmMTO.tvExpectedPOsExpected_DateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  if ((ARecord.Values[tvExpectedPOsExpected_Date.Index]) > (ARecord.Values[tvExpectedPOsMfg_Start.Index])) then AStyle := dmMTO.styRed;
end;

procedure TfrmMTO.tvExpectedPOsMfg_StartStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Changed: TcxCustomGridTableItem;
begin
  inherited;
  Changed := (Sender as TcxGridDBTableView).GetColumnByFieldName('OrderMfgStart');

  if (Changed <> nil) and
     (VarToStr(ARecord.Values[Changed.Index]) <> VarToStr(ARecord.Values[AItem.Index])) then
    aStyle := dmMTO.styChanged;
end;

procedure TfrmMTO.tvExpectedPOsReceived_DatePropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  tvExpectedPOs.DataController.DataSet.FieldValues['Received_Date']  := DisplayValue;
  tvExpectedPOs.DataController.DataSet.FieldValues['Received_By']    := gasBinder.UserID;
end;

procedure TfrmMTO.tvMTOCellClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
  frmMTOChangeLogHistory: TfrmMTOChangeLogHistory;
begin
  inherited;
  iRecordID := tvMTO.Controller.SelectedRecords[0].RecordIndex;

  APoint := GetMouseCursorPos;
  APoint := Sender.Site.ScreenToClient((APoint));
  AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);

  if AHitTest is TcxGridRecordHitTest then
  begin
    AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;
    if not(VarIsNull(tvMTO.DataController.GetValue(iRecordID, tvMTOMfg_Start.Index))) then
    begin
      if AColumn.DataBinding.FieldName = 'Mfg_Start' then   (***  if AColumn.Caption = 'Check/Ref' then ***)
      begin
        frmMTOChangeLogHistory := TfrmMTOChangeLogHistory.Create(Self);
        try
          frmMTOChangeLogHistory.MTOID := tvMTO.DataController.GetValue(iRecordID, tvMTOID.Index);
          frmMTOChangeLogHistory.ShowModal;
        finally
          frmMTOChangeLogHistory.Release;
        end;
      end;
    end;
  end;
end;

procedure TfrmMTO.tvMTOCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmMTO.tvMTODblClick(Sender: TObject);
var
  iRecordID: Integer;
  frmMTOItems: TfrmMTOItems;
  FMTOID, FJobID: integer;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  iRecordID := tvMTO.Controller.SelectedRecords[0].RecordIndex;
  FMTOID := StrToIntDef(VarToStr(tvMTO.DataController.GetValue(iRecordID, tvMTOID.Index)),0);
  FJobID := StrToIntDef(VarToStr(tvMTO.DataController.GetValue(iRecordID, tvMTOJobID.Index)),0);

  frmMTOItems := TfrmMTOItems.Create(Self);
  try
    frmMTOItems.MTOID := FMTOID;
    frmMTOItems.JobID := FJobID;
    frmMTOItems.UserID := gasBinder.UserID;
    frmMTOItems.ShowModal;
  finally
    frmMTOItems.Release;
  end;

  Screen.Cursor := crDefault;
  PCTRefreshButton1.Click;

//  if Length(frmMTOForm.NewMTOID) > 0 then edtMTOSearch.Text := frmMTOForm.NewMTOID;
end;

procedure TfrmMTO.tvMTOEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvMTOLinkToMTO then AAllow := True;
end;

procedure TfrmMTO.tvMTOItemsCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  inherited;
    if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmMTO.tvMTOItemsDblClick(Sender: TObject);
var
  iRecordID: integer;
  frmMTOItems: TfrmMTOItems;

begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmMTOItems := TfrmMTOItems.Create(Self);
  try
    iRecordID := tvMTOItems.Controller.SelectedRecords[0].RecordIndex;

    frmMTOItems.MTOID := StrToIntDef(VarToStr(tvMTOItems.DataController.GetValue(iRecordID, tvMTOItemsID.Index)),0);
    frmMTOItems.JobID := StrtoIntDef(VarToStr(tvMTOItems.DataController.GetValue(iRecordID, tvMTOItemsJobID.Index)),0);
    frmMTOItems.UserID := gasBinder.UserID;
    frmMTOItems.Showmodal;
  finally
    frmMTOItems.Release;
  end;
  Screen.Cursor := crDefault;
  PCTRefreshButton1.Click;
//  if Length(frmMTOForm.NewMTOID) > 0 then edtMTOSearch.Text := frmMTOForm.NewMTOID;
end;

procedure TfrmMTO.tvMTOItemsMfg_StartStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Changed: TcxCustomGridTableItem;
begin
  inherited;
  Changed := (Sender as TcxGridDBTableView).GetColumnByFieldName('OrderMfgStart');

  if (Changed <> nil) and
     (VarToStr(ARecord.Values[Changed.Index]) <> VarToStr(ARecord.Values[AItem.Index])) then
    aStyle := dmMTO.styChanged;
end;

procedure TfrmMTO.tvMTOLinkToMTOGetDisplayText(Sender: TcxCustomGridTableItem;
  ARecord: TcxCustomGridRecord; var AText: string);
begin
  inherited;
  AText := ExtractFilename(AText);
end;

procedure TfrmMTO.tvMTOMfg_StartStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Changed: TcxCustomGridTableItem;
begin
  inherited;

  inherited;
  Changed := (Sender as TcxGridDBTableView).GetColumnByFieldName('OrderMfgStart');

  if (Changed <> nil) and (Length(VarToStr(ARecord.Values[Changed.Index])) > 0) and
     (VarToStr(ARecord.Values[Changed.Index]) <> VarToStr(ARecord.Values[AItem.Index])) then
    aStyle := dmMTO.styChanged;
end;

procedure TfrmMTO.tvOutstandingPOsCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  inherited;
    if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmMTO.tvOutstandingPOsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if ((AItem = tvOutstandingPOsReceived_Date)
    or (AItem = tvOutstandingPOsLink)
      or (AItem = tvOutstandingPOsExpected_Date)
        or (AItem = tvOutstandingPOsAcct_Notes))
    then AAllow := True;
end;

procedure TfrmMTO.tvOutstandingPOsExpected_DateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ((ARecord.Values[tvOutstandingPOsExpected_Date.Index]) > (ARecord.Values[tvOutstandingPOsMfg_Start.Index])) then AStyle := dmMTO.styRed;
end;

procedure TfrmMTO.tvOutstandingPOsMfg_StartStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
var
  Changed: TcxCustomGridTableItem;
begin
  inherited;
  Changed := (Sender as TcxGridDBTableView).GetColumnByFieldName('OrderMfgStart');

  if (Changed <> nil) and
     (VarToStr(ARecord.Values[Changed.Index]) <> VarToStr(ARecord.Values[AItem.Index])) then
    aStyle := dmMTO.styChanged;
end;

procedure TfrmMTO.tvOutstandingPOsReceived_DatePropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  if Length(DisplayValue) = 0 then
    datOutstandingPOs.FieldByName('Received_Date').Clear
  else
    tvOutstandingPOs.DataController.DataSet.FieldValues['Received_Date'] := DisplayValue;

  tvOutstandingPOs.DataController.DataSet.FieldValues['Received_By'] := gasBinder.UserID;
end;

procedure TfrmMTO.tvPreOrdersDblClick(Sender: TObject);
var
  iRecordID : Integer;
  frmMTOItems : TfrmMTOItems;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmMTOItems := TfrmMTOItems.Create(Self);
  try
    iRecordID := tvPreOrders.Controller.SelectedRecords[0].RecordIndex;

    frmMTOItems.MTOID := StrtoIntDef(VarToStr(tvPreOrders.DataController.GetValue(iRecordID, tvPreOrdersMTO_ID.Index)),0);
    frmMTOItems.JobID := StrtoIntDef(VarToStr(tvPreOrders.DataController.GetValue(iRecordID, tvPreOrdersJobID.Index)),0);
    frmMTOItems.UserID := gasBinder.UserID;
    frmMTOItems.Showmodal;
  finally
    frmMTOItems.Release;
  end;

  Screen.Cursor := crDefault;
  PCTRefreshButton1.Click;
//  if Length(frmMTOForm.NewMTOID) > 0 then edtMTOSearch.Text := frmMTOForm.NewMTOID;
end;

procedure TfrmMTO.tvPreOrdersEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if (AItem = tvPreOrdersSpecial) or
      (AItem = tvPreOrdersDist) or
        (AItem = tvPreOrdersDistStock) or
          (AItem = tvPreOrdersOrder_Date) or
            (AItem = tvPreOrdersExpected_Date) or
              (AItem = tvPreOrdersPONum) or
                (AItem = tvPreOrdersReceived_Date) or
                  (AItem = tvPreOrdersAcct_Notes) or
                    (AItem = tvPreOrdersPreOrderedDate) or
                      (AItem = tvPreOrdersEarliestAvailableDate) or
                        (AItem = tvPreOrdersPreOrderedQty) or
                          (AItem = tvPreOrdersPONotes) then
    AAllow := True;

end;

procedure TfrmMTO.tvPreOrdersMfg_StartStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Changed: TcxCustomGridTableItem;
begin
  inherited;
  Changed := (Sender as TcxGridDBTableView).GetColumnByFieldName('OrderMfgStart');

  if (Changed <> nil) and
     (VarToStr(ARecord.Values[Changed.Index]) <> VarToStr(ARecord.Values[AItem.Index])) then
    aStyle := dmMTO.styChanged;
end;

procedure TfrmMTO.tvToBeOrderedDblClick(Sender: TObject);
var
  iRecordID : Integer;
  frmMTOItems : TfrmMTOItems;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmMTOItems := TfrmMTOItems.Create(Self);
  try
    iRecordID := tvToBeOrdered.Controller.SelectedRecords[0].RecordIndex;

    frmMTOItems.MTOID := StrToIntDef(VarToStr(tvToBeOrdered.DataController.GetValue(iRecordID, tvToBeOrderedMTO_ID.Index)),0);
    frmMTOItems.JobID := StrToIntDef(VarToStr(tvToBeOrdered.DataController.GetValue(iRecordID, tvToBeOrderedJobID.Index)),0);
    frmMTOItems.UserID := gasBinder.UserID;
    frmMTOItems.Showmodal;
  finally
    frmMTOItems.Release;
  end;
  Screen.Cursor := crDefault;
  PCTRefreshButton1.Click;
//  if Length(frmMTOForm.NewMTOID) > 0 then edtMTOSearch.Text := frmMTOForm.NewMTOID;
end;

procedure TfrmMTO.tvToBeOrderedEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if (AItem = tvToBeOrderedSpecial) or
      (AItem = tvToBeOrderedDist) or
        (AItem = tvToBeOrderedDistStock) or
          (AItem = tvToBeOrderedOrder_Date) or
            (AItem = tvToBeOrderedExpected_Date) or
              (AItem = tvToBeOrderedPONum) or
                (AItem = tvToBeOrderedReceived_Date) or
                  (AItem = tvToBeOrderedAcct_Notes) or
                    (AItem = tvToBeOrderedPreOrderedDate) or
                      (AItem = tvToBeOrderedInStock) or
                        (AItem = tvToBeOrderedLeadDays) or
                          (AItem = tvToBeOrderedPONotes) then
    AAllow := True;
end;

procedure TfrmMTO.tvToBeOrderedInStockPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  inherited;
  datToBeOrdered.Edit;
  datToBeOrdered.FieldByName('Order_Date').AsDateTime := Date;
  datToBeOrdered.FieldByName('Expected_Date').AsDateTime := Date;
  datToBeOrdered.FieldByName('Received_Date').AsDateTime := Date;
  datToBeOrdered.FieldByName('Order_By').AsString := gasBinder.UserID;
  datToBeOrdered.FieldByName('Received_By').AsString := gasBinder.UserID;
  datToBeOrdered.FieldByName('PONum').AsString := 'in-stock';
  datToBeOrdered.Post;
end;

procedure TfrmMTO.tvToBeOrderedMfg_StartStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Changed: TcxCustomGridTableItem;
begin
  inherited;
  Changed := (Sender as TcxGridDBTableView).GetColumnByFieldName('OrderMfgStart');

  if (Changed <> nil) and
     (VarToStr(ARecord.Values[Changed.Index]) <> VarToStr(ARecord.Values[AItem.Index])) then
    aStyle := dmMTO.styChanged;
end;

procedure TfrmMTO.tvToBeOrderedStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
var
  PreOrder: TcxCustomGridTableItem;
begin
  inherited;
  PreOrder := (Sender as TcxGridDBTableView).GetColumnByFieldName('ItemSourceID');

  if (PreOrder <> nil) and
     (UpperCase(VarToStr(ARecord.Values[PreOrder.Index])) = 'Y') then
    aStyle := dmMTO.styPreOrder;
end;

procedure TfrmMTO.MTOInventoryAudit1Click(Sender: TObject);
var
  frmMTOInventoryAudit: TfrmMTOInventoryAudit;
begin
  inherited;
  frmMTOInventoryAudit := TfrmMTOInventoryAudit.Create(self);
  try
    frmMTOInventoryAudit.ShowModal;
  finally
    frmMTOInventoryAudit.Release;
  end;
end;

procedure TfrmMTO.MTOSearch(const aSearch: String);
var
  MTOIDFound, JOBIDFound: Integer;
  frmMTOItems: TfrmMTOItems;
begin
  Screen.Cursor := crSQLWait;
  if FindMTO(edtMTOSearch.Text, MTOIDFound, JOBIDFound) then
  begin
    frmMTOItems := TfrmMTOItems.Create(Self);
    try
      frmMTOItems.MTOID := MTOIDFound;
      frmMTOItems.JobID := JOBIDFound;
      frmMTOItems.UserID := gasBinder.UserID;
      frmMTOItems.Showmodal;
    finally
      frmMTOItems.Release;
    end;
  end;
  btnClearMTOSearchClick(Self);
  Screen.Cursor := crDefault;
  PCTRefreshButton1.Click;
//  if (frmMTOForm <> nil) and (Length(frmMTOForm.NewMTOID) > 0) then edtMTOSearch.Text := frmMTOForm.NewMTOID;
end;

procedure TfrmMTO.btnClearPOSearchClick(Sender: TObject);
begin
  inherited;
  edtPOSearch.Clear;
  if grdMTO.ActiveLevel = lvOutstandingPOs then qryMTOs.Filtered := False;
  if grdMTO.ActiveLevel = lvExpectedPOs then qryExpectedPOs.Filtered := False;
end;

procedure TfrmMTO.PartsOrderedReport1Click(Sender: TObject);
var
  frmMTOParts: TfrmMTOParts;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmMTOParts := TfrmMTOParts.Create(Self);
  try
    frmMTOParts.ShowModal;
  finally
    frmMTOParts.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmMTO.PCTRefreshButton1Click(Sender: TObject);
begin
  inherited;
  UpdateDatesandStages;
end;

procedure TfrmMTO.POSearch(const aSearch: String);
begin
  datOutstandingPOs.DisableControls;
  Screen.Cursor := crSQLWait;
  try
    if grdMTO.ActiveLevel = lvOutstandingPOs then
    begin
      datOutstandingPOs.Filter := 'PONum LIKE '+QuotedStr(UpperCase(aSearch)+'%');
      datOutstandingPOs.Filtered := True;
    end;

    if grdMTO.ActiveLevel = lvExpectedPOs then
    begin
      qryExpectedPOs.Filter := 'PONum LIKE '+QuotedStr(UpperCase(aSearch)+'%') ;
      qryExpectedPOs.Filtered := True;
    end;
  finally
    datOutstandingPOs.EnableControls;
    Screen.Cursor := crDefault;
  end;
  PCTExpandAll1.Click;
end;

procedure TfrmMTO.POVendors1Click(Sender: TObject);
var
  frmMTOPOVendors: TfrmMTOPOVendors;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmMTOPOVendors := TfrmMTOPOVendors.Create(Self);
  try
    frmMTOPOVendors.ShowModal;
  finally
    frmMTOPOVendors.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmMTO.ReceiptLabels2Click(Sender: TObject);
var
  frmMTOLabels: TfrmMTOLabels;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmMTOLabels := TfrmMTOLabels.Create(Self);
  try
    frmMTOLabels.MTOID := 0;
    frmMTOLabels.ShowModal;
  finally
    frmMTOLabels.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmMTO.RemoveWindowsRegistryGridSettings1Click(Sender: TObject);
begin
  inherited;
  if (MessageDlg('Are you sure about this?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    DeleteGridFromRegistry(TcxGridTableView(grdMTO.ActiveView));
  end;
end;

procedure TfrmMTO.rgPreOrdersClick(Sender: TObject);
begin
  inherited;
  FilterPreOrders;
end;

procedure TfrmMTO.ToolButton2Click(Sender: TObject);
begin
  inherited;
  with SaveDialog2 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
      ExportGridToExcel(SaveDialog2.FileName, grdMTO, False, True, True, 'xls');
  end;
end;

end.

