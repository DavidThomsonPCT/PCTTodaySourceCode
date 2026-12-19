unit ufrmWorkOrder;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxTextEdit, cxDBLookupComboBox, cxDropDownEdit,
  cxRichEdit, cxCheckBox, cxCalendar, cxMemo, cxHyperLinkEdit, cxCurrencyEdit,
  PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton, ToolWin,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridBandedTableView,
  cxGridDBBandedTableView, cxClasses, cxControls, cxGridCustomView, cxGrid,
  dxPSCore, dxPScxCommon, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, cxGridDBTableView, cxPC, DateUtils, cxGridExportLink, ActnList,
  ExtActns, cxGridCustomPopupMenu, cxGridPopupMenu, cxVariants,
  StdCtrls, ADODB, cxTimeEdit, cxLookAndFeels, cxLookAndFeelPainters,
  cxNavigator, dxDateRanges, uExecuteApp, System.UITypes,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, System.Actions, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPSLbxLnk, IniFiles, ShellAPI, dxScrollbarAnnotations, cxImageComboBox,
  cxContainer, cxMaskEdit, System.StrUtils, dxBarBuiltInMenu, dxPSPrVwAdv,
  dxPSPrVwRibbon, Vcl.AppEvnts, frxClass, frxDBSet, System.ImageList,
  Vcl.ImgList, cxImageList, cxDateUtils, System.Types, frCoreClasses,
  dxUIAClasses, cxButtons;

type
  TfrmWorkOrder = class(TPCTSecureForm)
    dxComponentPrinter1: TdxComponentPrinter;
    prntrLinkWoGrid: TdxGridReportLink;
    grdWO: TcxGrid;
    lvWO: TcxGridLevel;
    cxTabControl1: TcxTabControl;
    tvContractors: TcxGridDBTableView;
    tvContractorsName: TcxGridDBColumn;
    tvContractorsOwner: TcxGridDBColumn;
    tvContractorsPhone: TcxGridDBColumn;
    tvContractorsSales_Person: TcxGridDBColumn;
    tvContractorsBilling_Terms: TcxGridDBColumn;
    tvContractorsAcctStatus: TcxGridDBColumn;
    tvContractorsStatusDetail: TcxGridDBColumn;
    tvContractorsWeb_Site: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    styBKG_YELLOW: TcxStyle;
    styBKG_RED: TcxStyle;
    styBKG_WHITE: TcxStyle;
    styEvenRow: TcxStyle;
    cxGridBandedTableViewStyleSheet1: TcxGridBandedTableViewStyleSheet;
    SaveDialog1: TSaveDialog;
    cxGridPopupMenu1: TcxGridPopupMenu;
    JvMainMenu1: TJvMainMenu;
    mitmReports: TMenuItem;
    WorkorderFollowUpReport1: TMenuItem;
    tvWOProcess: TcxGridDBTableView;
    tvTechSchedule: TcxGridDBTableView;
    tvShopComplete: TcxGridDBTableView;
    tvWOProcessjobnum: TcxGridDBColumn;
    tvWOProcesspart: TcxGridDBColumn;
    tvWOProcesswonum: TcxGridDBColumn;
    tvWOProcesswologgedin: TcxGridDBColumn;
    tvWOProcessworeinstateddate: TcxGridDBColumn;
    tvWOProcesswobinnum: TcxGridDBColumn;
    tvWOProcesswoshippedby: TcxGridDBColumn;
    tvWOProcesswoapptdate: TcxGridDBColumn;
    tvWOProcesswoby: TcxGridDBColumn;
    tvWOProcesswocomments: TcxGridDBColumn;
    tvWOProcesswoclass: TcxGridDBColumn;
    tvWOProcesswoNextFollowupDate: TcxGridDBColumn;
    tvWOProcesswoRegion: TcxGridDBColumn;
    tvWOProcesswoTargetedShopComplete: TcxGridDBColumn;
    tvWOProcessSales_Class: TcxGridDBColumn;
    tvWOProcessContractor: TcxGridDBColumn;
    tvWOProcessJob_Name: TcxGridDBColumn;
    tvWOProcessID: TcxGridDBColumn;
    tvWOProcessJob_Location: TcxGridDBColumn;
    tvWOProcesswoJobID: TcxGridDBColumn;
    tvWOProcessSales_Initial: TcxGridDBColumn;
    tvWOProcesswoLinktoPDF: TcxGridDBColumn;
    tvWOProcesswoErrorCount: TcxGridDBColumn;
    tvWOProcesswoErrorCost: TcxGridDBColumn;
    tvWOProcessGreenFolderLink: TcxGridDBColumn;
    tvWOProcesswoErrorsComplete: TcxGridDBColumn;
    tvWOProcessWho_Requested: TcxGridDBColumn;
    tvWOProcessProblem_Arrises: TcxGridDBColumn;
    tvWOProcessRequest_Turned_In: TcxGridDBColumn;
    tvWOProcessSuitePOBox: TcxGridDBColumn;
    tvWOProcessStreet_Num: TcxGridDBColumn;
    tvWOProcessStreet_Name: TcxGridDBColumn;
    tvWOProcessDocs_Complete: TcxGridDBColumn;
    tvWOProcessStage: TcxGridDBColumn;
    tvWOProcessStop_Num: TcxGridDBColumn;
    tvWOProcessArrival_Time: TcxGridDBColumn;
    tvWOProcessLength_Appt: TcxGridDBColumn;
    tvWOProcesswoContactName2: TcxGridDBColumn;
    tvWOProcesswoContactPhone2: TcxGridDBColumn;
    tvTechSchedulejobnum: TcxGridDBColumn;
    tvTechSchedulepart: TcxGridDBColumn;
    tvTechSchedulewonum: TcxGridDBColumn;
    tvTechSchedulewodescription: TcxGridDBColumn;
    tvTechSchedulewolotnum: TcxGridDBColumn;
    tvTechSchedulewopercentfinish: TcxGridDBColumn;
    tvTechSchedulewowoodtype: TcxGridDBColumn;
    tvTechSchedulewoinstall: TcxGridDBColumn;
    tvTechSchedulewobinnum: TcxGridDBColumn;
    tvTechSchedulewoshippedby: TcxGridDBColumn;
    tvTechSchedulewocomplete: TcxGridDBColumn;
    tvTechSchedulewoapptdate: TcxGridDBColumn;
    tvTechSchedulewoby: TcxGridDBColumn;
    tvTechSchedulewocomments: TcxGridDBColumn;
    tvTechSchedulewoReceived: TcxGridDBColumn;
    tvTechSchedulewoRegion: TcxGridDBColumn;
    tvTechScheduleContractor: TcxGridDBColumn;
    tvTechScheduleJob_Name: TcxGridDBColumn;
    tvTechScheduleID: TcxGridDBColumn;
    tvTechScheduleJob_Location: TcxGridDBColumn;
    tvTechSchedulewoJobID: TcxGridDBColumn;
    tvTechSchedulewoLinktoPDF: TcxGridDBColumn;
    tvTechScheduleGreenFolderLink: TcxGridDBColumn;
    tvTechScheduleStreet_Num: TcxGridDBColumn;
    tvTechScheduleStreet_Name: TcxGridDBColumn;
    tvTechScheduleStop_Num: TcxGridDBColumn;
    tvTechScheduleArrival_Time: TcxGridDBColumn;
    tvTechScheduleLength_Appt: TcxGridDBColumn;
    tvShopCompletejobnum: TcxGridDBColumn;
    tvShopCompletepart: TcxGridDBColumn;
    tvShopCompletewonum: TcxGridDBColumn;
    tvShopCompletewodescription: TcxGridDBColumn;
    tvShopCompletewologgedin: TcxGridDBColumn;
    tvShopCompleteworeinstateddate: TcxGridDBColumn;
    tvShopCompletewobinnum: TcxGridDBColumn;
    tvShopCompletewoshippedby: TcxGridDBColumn;
    tvShopCompletewoapptdate: TcxGridDBColumn;
    tvShopCompletewoby: TcxGridDBColumn;
    tvShopCompletewocomments: TcxGridDBColumn;
    tvShopCompletewopartsrecv: TcxGridDBColumn;
    tvShopCompletewoNextFollowupDate: TcxGridDBColumn;
    tvShopCompletewoRegion: TcxGridDBColumn;
    tvShopCompletewoTargetedShopComplete: TcxGridDBColumn;
    tvShopCompleteContractor: TcxGridDBColumn;
    tvShopCompleteJob_Name: TcxGridDBColumn;
    tvShopCompleteJob_Location: TcxGridDBColumn;
    tvShopCompletewoCreatedBy: TcxGridDBColumn;
    tvShopCompleteTurned_into_Stain_Dept: TcxGridDBColumn;
    tvShopCompleteStop_Num: TcxGridDBColumn;
    tvShopCompleteArrival_Time: TcxGridDBColumn;
    tvShopCompleteLength_Appt: TcxGridDBColumn;
    tvTechSchedulePhone: TcxGridDBColumn;
    tvTechScheduleCell: TcxGridDBColumn;
    tvTechScheduleHomePhone: TcxGridDBColumn;
    tvTechScheduleName: TcxGridDBColumn;
    tvWOProcessStage_1_Complete_DT: TcxGridDBColumn;
    tvWOProcessStage_2_Complete_DT: TcxGridDBColumn;
    tvFinishing: TcxGridDBTableView;
    tvFinishingFinish_Type: TcxGridDBColumn;
    tvFinishingFinish_Color: TcxGridDBColumn;
    tvFinishingJobID: TcxGridDBColumn;
    tvFinishingID: TcxGridDBColumn;
    tvFinishingwonum: TcxGridDBColumn;
    tvFinishingTurned_into_Stain_Dept: TcxGridDBColumn;
    tvFinishingwoTargetedShopComplete: TcxGridDBColumn;
    tvFinishingJobNum: TcxGridDBColumn;
    tvFinishingPart: TcxGridDBColumn;
    tvFinishingQuantity: TcxGridDBColumn;
    tvFinishingParts: TcxGridDBColumn;
    tvFinishingWood_Type: TcxGridDBColumn;
    tvFinishingIn_Process: TcxGridDBColumn;
    tvFinishingFinish_Complete: TcxGridDBColumn;
    tvFinishingStage_3_Complete_DT: TcxGridDBColumn;
    tvFinishingComments: TcxGridDBColumn;
    tvFinishingwoTargetedFinishComplete: TcxGridDBColumn;
    tvFinishingMfg_Start: TcxGridDBColumn;
    tvFinishingRejected_Date: TcxGridDBColumn;
    tvFinishingRejected_Comments: TcxGridDBColumn;
    prntrFinishingQueue: TdxGridReportLink;
    Finish_White: TcxStyle;
    Finish_Grey: TcxStyle;
    tvWOProcessQuantityParts: TcxGridDBColumn;
    tvShopCompletewoTargetedFinishComplete: TcxGridDBColumn;
    tvShopCompleteID: TcxGridDBColumn;
    DoorOrders1: TMenuItem;
    tvWOProcesswoCreatedBy: TcxGridDBColumn;
    tvWOProcessShipped: TcxGridDBColumn;
    tvTechScheduleMiles_From_Shop: TcxGridDBColumn;
    tvWOProcesswoCancel: TcxGridDBColumn;
    CSApptScorecard1: TMenuItem;
    tvTechSchedulewoCancel: TcxGridDBColumn;
    tvTechSchedulewoappt_complete: TcxGridDBColumn;
    tvTechSchedulewoappt_completedate: TcxGridDBColumn;
    tvTechSchedulewoclass: TcxGridDBColumn;
    tvTechSchedulewoappt_missing: TcxGridDBColumn;
    tvTechSchedulewoappt_reason: TcxGridDBColumn;
    tvTechSchedulewoappt_commitdate: TcxGridDBColumn;
    tvWOProcesswoappt_commitdate: TcxGridDBColumn;
    tvWOProcesswoFinalizedDate: TcxGridDBColumn;
    tvWOProcesswoFinalizedAmount: TcxGridDBColumn;
    tvWOProcesswoPaymentReceived: TcxGridDBColumn;
    tvWOProcesswoappt_completedate: TcxGridDBColumn;
    tvWOProcesswoEngineered: TcxGridDBColumn;
    tvWOProcesswoManufactured: TcxGridDBColumn;
    tvWOProcesswoFinished: TcxGridDBColumn;
    tvTechSchedulewoTargetedShopComplete: TcxGridDBColumn;
    tvWOProcesswoReceived: TcxGridDBColumn;
    RequestsforAction1: TMenuItem;
    tvWOProcessMTO_Started_Date: TcxGridDBColumn;
    tvWOProcessMTO_Checked_Date: TcxGridDBColumn;
    tvWOProcessMTO_Expected_Date: TcxGridDBColumn;
    tvTechScheduleEmail: TcxGridDBColumn;
    tvWOProcessLot_Num: TcxGridDBColumn;
    tvWOProcessFUCount: TcxGridDBColumn;
    tvWOProcessSort: TcxGridDBColumn;
    tvWOProcesswoLinktoRFA: TcxGridDBColumn;
    tvWOProcesspd_FieldManager: TcxGridDBColumn;
    tvTechSchedulepd_FieldManager: TcxGridDBColumn;
    tvWOProcesswoappt_loggedindate: TcxGridDBColumn;
    tvWOProcesswoCompleteDate: TcxGridDBColumn;
    tvWOProcesswoArrival_Time: TcxGridDBColumn;
    tvWOProcesspd_LinkToBuilderPO: TcxGridDBColumn;
    tvWOProcessServices: TcxGridDBColumn;
    tvShopCompleteServices: TcxGridDBColumn;
    tvTechScheduleServices: TcxGridDBColumn;
    tvAllWorkOrders: TcxGridDBTableView;
    tvAllWorkOrdersJobNum: TcxGridDBColumn;
    tvAllWorkOrdersPart: TcxGridDBColumn;
    tvAllWorkOrdersContractor: TcxGridDBColumn;
    tvAllWorkOrdersJob_Name: TcxGridDBColumn;
    tvAllWorkOrdersSales_Initial: TcxGridDBColumn;
    tvAllWorkOrderswonum: TcxGridDBColumn;
    tvAllWorkOrderswoclass: TcxGridDBColumn;
    tvAllWorkOrderswoJobID: TcxGridDBColumn;
    tvAllWorkOrderswologgedin: TcxGridDBColumn;
    tvAllWorkOrderswoCreatedBy: TcxGridDBColumn;
    tvAllWorkOrderswodescription: TcxGridDBColumn;
    tvAllWorkOrderswoReceived: TcxGridDBColumn;
    tvAllWorkOrderswoEngineered: TcxGridDBColumn;
    tvAllWorkOrderswoManufactured: TcxGridDBColumn;
    tvAllWorkOrderswoFinished: TcxGridDBColumn;
    tvAllWorkOrderswoCompleteDate: TcxGridDBColumn;
    tvAllWorkOrderswoShipped: TcxGridDBColumn;
    tvAllWorkOrderswoCancel: TcxGridDBColumn;
    tvAllWorkOrderswoFinalizedDate: TcxGridDBColumn;
    tvAllWorkOrderswoTargetedShopComplete: TcxGridDBColumn;
    ScanUtils1: TMenuItem;
    N1: TMenuItem;
    DefaultPrinters1: TMenuItem;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton4: TToolButton;
    btnNewWorkOrder: TToolButton;
    ToolButton5: TToolButton;
    btnExportToExcel: TToolButton;
    ToolButton7: TToolButton;
    btnToggleDataSets: TToolButton;
    ToolButton6: TToolButton;
    btnSearchPO: TToolButton;
    ToolButton10: TToolButton;
    btnPrintWOForm: TToolButton;
    ToolButton9: TToolButton;
    tvWOProcessjobSiteClosed: TcxGridDBColumn;
    styClosed: TcxStyle;
    styOpen: TcxStyle;
    tvWOProcessClosureLoggedInDate: TcxGridDBColumn;
    tvWOProcessClosureLoggedInBy: TcxGridDBColumn;
    tvWOProcessClosureComments: TcxGridDBColumn;
    tvWOProcessClosurePriority: TcxGridDBColumn;
    pmScoreCards: TPopupMenu;
    Scorecard1: TMenuItem;
    updWorkOrderSort: TADOCommand;
    gbSearch: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    edtJobNum: TcxCurrencyEdit;
    edtWONum: TcxCurrencyEdit;
    qryFindWONum: TADODataSet;
    qryWOFound: TADODataSet;
    btnRefreshGrid: TToolButton;
    btnResetGrid: TToolButton;
    cxLookAndFeelController1: TcxLookAndFeelController;
    tvShopCompleteJobID: TcxGridDBColumn;
    btnMultiPrint: TButton;
    frxWOOrders: TfrxReport;
    frxDBMultiPrint: TfrxDBDataset;
    qryMultiPrint: TADODataSet;
    dsMultiPrint: TDataSource;
    btnOpenItems: TButton;
    updBinStatus: TADOCommand;
    imgLstSortGlyphs: TcxImageList;
    pmPeriod: TPopupMenu;
    GroupThisColumnByDay1: TMenuItem;
    GroupThisColumnByWeek1: TMenuItem;
    GroupThisColumnByMonth1: TMenuItem;
    GroupByQuarter1: TMenuItem;
    GroupThisColumnByYear1: TMenuItem;
    rgData: TRadioGroup;
    tvWOProcesswoLinktoMiscCharges: TcxGridDBColumn;
    tvWOProcesswoLinkToApproval: TcxGridDBColumn;
    btnViewSalesCharges: TButton;
    Modules1: TMenuItem;
    WorkOrderCategories1: TMenuItem;
    WorkOrderClasses1: TMenuItem;
    WorkOrderCancelReasons1: TMenuItem;
    tvWOProcessWorkOrderCategory: TcxGridDBColumn;
    tvWOProcessCancelledBy: TcxGridDBColumn;
    tvWOProcessCancelledReason: TcxGridDBColumn;
    tvTechScheduleWorkOrderCategory: TcxGridDBColumn;
    tvTechScheduleCancelledBy: TcxGridDBColumn;
    tvTechScheduleCancelledReason: TcxGridDBColumn;
    tvAllWorkOrdersWorkOrderCategory: TcxGridDBColumn;
    tvAllWorkOrdersCancelledBy: TcxGridDBColumn;
    tvAllWorkOrdersCancelledReason: TcxGridDBColumn;
    tvWOProcessWorkOrder_Written_By: TcxGridDBColumn;
    tvWOProcessMarketingName: TcxGridDBColumn;
    tvTechScheduleMarketingName: TcxGridDBColumn;
    tvAllWorkOrdersMarketingName: TcxGridDBColumn;
    tvWOProcessInstallScoredBy: TcxGridDBColumn;
    tvWOProcessInstallScoredDate: TcxGridDBColumn;
    tvWOProcessPunchlistScoredBy: TcxGridDBColumn;
    tvWOProcessPunchlistScoredDate: TcxGridDBColumn;
    tvWOProcessJobCount: TcxGridDBColumn;
    tvWOProcessCADTool: TcxGridDBColumn;
    tvWOProcesssvc_CompletedBy: TcxGridDBColumn;
    tvWOProcessAppointmentLength: TcxGridDBColumn;
    tvTechScheduleAppointmentLength: TcxGridDBColumn;
    procedure grdWODBTableViewContractorDblClick(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvContractorsEditing(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
      var AAllow: Boolean);
    procedure btnToggleDataSetsClick(Sender: TObject);
    procedure btnExportToExcelClick(Sender: TObject);
    procedure tvWOProcess1DblClick(Sender: TObject);
    procedure btnNewWorkOrderClick(Sender: TObject);
    procedure tvTechSchedule1DblClick(Sender: TObject);
    procedure tvShopComplete1DblClick(Sender: TObject);
    procedure grdWODBTableViewFollowUpGreenFolderLinkGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    function GetAddressURL(ACellViewInfo: TcxGridTableDataCellViewInfo): String;
    procedure tvWOProcess1CustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure btnSearchPOClick(Sender: TObject);
    procedure WorkorderFollowUpReport1Click(Sender: TObject);
    procedure tvWOProcesswoLinktoPDFGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvWOProcessEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvFinishingEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvFinishingStylesGetGroupStyle(
      Sender: TcxGridTableView; ARecord: TcxCustomGridRecord; ALevel: Integer;
      var AStyle: TcxStyle);
    procedure DoorOrders1Click(Sender: TObject);
    procedure tvTechScheduleDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure CSApptScorecard1Click(Sender: TObject);
    procedure btnPrintWOFormClick(Sender: TObject);
    procedure GetDates;
    procedure tvTechSchedulewoReceivedStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvWOProcesswoReceivedStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure RequestsforAction1Click(Sender: TObject);
    procedure tvWOProcessMTO_Checked_DateGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvTechScheduleEditing(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
      var AAllow: Boolean);
    procedure tvWOProcesswonumStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure GetSort;
    procedure DefaultPrinters1Click(Sender: TObject);
    procedure tvWOProcessjobSiteClosedStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure Scorecard1Click(Sender: TObject);
    procedure tvWOProcessDblClick(Sender: TObject);
    procedure tvWOProcessCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure edtJobNumKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnRefreshGridClick(Sender: TObject);
    procedure btnResetGridClick(Sender: TObject);
    procedure btnMultiPrintClick(Sender: TObject);
    procedure btnOpenItemsClick(Sender: TObject);
    procedure tvWOProcesswobinnumStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvWOProcesswoNextFollowupDateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvWOProcessDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvWOProcessCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure tvWOProcessMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure GroupThisColumnByDay1Click(Sender: TObject);
    procedure GroupThisColumnByWeek1Click(Sender: TObject);
    procedure GroupThisColumnByMonth1Click(Sender: TObject);
    procedure GroupByQuarter1Click(Sender: TObject);
    procedure GroupThisColumnByYear1Click(Sender: TObject);
    procedure rgDataClick(Sender: TObject);
    procedure btnViewSalesChargesClick(Sender: TObject);
    procedure WorkOrderCategories1Click(Sender: TObject);
    procedure WorkOrderClasses1Click(Sender: TObject);
    procedure WorkOrderCancelReasons1Click(Sender: TObject);
    procedure tvWOProcessCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
  private
    { Private declarations }
    HitColumn: Integer;
    FWorkOrderPrinter, FBarCodePrinter: String;
    FViewSalesMiscCharges: boolean;
    function Search(const aJobNum: integer): integer; overload;
    function Search(const aWONum: integer; var aJobID: integer): integer; overload;
    procedure GetWOList(const aJobNum: integer);
    procedure GetWorkOrderDEF(const aWOID, aJobID: integer; aFromProdSchedule, aFromCustomSales: boolean);
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function GetDateQuarterValue(ADate: TDateTime): String;
  public
    { Public declarations }
    sUserID, sContractor, sWoNum, sPWONum, sApptDate, sPickupDate : String;
    sConfirmDate, sCompDate, sTech, sYellow, sRed, sGreen, sTargetDate : String;
    sJobNum, sPart, sJobName, sJobID, sPOLink : String;
    bLoadAllRecords : boolean;
  end;

var
  frmWorkOrder: TfrmWorkOrder;

const
  cGroupByWeek    = 1;
  cGroupByMonth   = 2;
  cGroupByQuarter = 4;
  cGroupByYear    = 3;

implementation

uses
  udmWorkorder, udmGASBinder, ugasBinder, uVersioning,
  uGridOperations, ufrmScorecard, ufrmWOStageReport, ufrmJobOpenLineItems,
  ufrmContractorDetail, uHandleQuotes, ufrmWOForm, ufrmScoreForm,
  uAssocExec, udmErrors, ufrmPOSearch, ufrmWOFollowups,
  ufrmDoorOrderReport, udmDoorOrderReport, ufrmRFAReport, ufrmScoreCardWorkOrderList,
  ufrmJobWOList, ufrmWorkorderDEF, udmAccountManager, ufrmWOCategories, ufrmWOClasses,
  ufrmWOCancelReasons, ufrmJobsList;

{$R *.dfm}

procedure TfrmWorkOrder.btnExportToExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
    ExportGridToXLSX(SaveDialog1.FileName, grdWO, False, True, True, 'xlsx');
end;

procedure TfrmWorkOrder.btnNewWorkOrderClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  GetWorkOrderDEF(-1, -1, False, False);
  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmWorkOrder.btnSearchPOClick(Sender: TObject);
begin
  inherited;
   Screen.Cursor := crSQLWait;
  if frmPOSearch = nil then
      Application.CreateForm(TfrmPOSearch, frmPOSearch);

  try
    frmPOSearch.ShowModal;
  finally
    FreeAndNil(frmPOSearch);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmWorkOrder.btnToggleDataSetsClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor:= crSQLWait;
  if bLoadAllRecords = True then
  begin
    with dmWorkorder.qryWorkOrderGrid do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM WorkOrder_View WHERE (wocancel is null) and (Stage NOT LIKE ''6 - Completed'') and (Stage NOT LIKE ''8 - Job Service Waiting to Ship'') ');
      Open;
    end;
    bLoadAllRecords := False;
    btnToggleDataSets.Down := False;
  end
  else
  begin
    with dmWorkorder.qryWorkOrderGrid do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM WorkOrder_View ');
      Open;
    end;
    bLoadAllRecords := True;
    btnToggleDataSets.Down := True;
  end;
  Screen.Cursor:= crDefault;
end;

procedure TfrmWorkOrder.btnViewSalesChargesClick(Sender: TObject);
begin
  inherited;
  if FViewSalesMiscCharges then
  begin
    FViewSalesMiscCharges := False;
    btnViewSalesCharges.Caption := 'View Sales Misc. Charges';
  end
  else
  begin
    FViewSalesMiscCharges := True;
    btnViewSalesCharges.Caption := 'Hide Sales Misc. Charges';
  end;
  rgData.OnClick(Self);
end;

procedure TfrmWorkOrder.btnMultiPrintClick(Sender: TObject);
var
  woList: String;
  row: integer;
begin
  inherited;
  if tvTechSchedule.DataController.FilteredRecordCount > 5 then
  begin
    if (MessageDlg('You are about to print '''+IntToStr(tvTechSchedule.DataController.FilteredRecordCount)
              +''' Documents.'+#13+#10+'OK?', mtConfirmation, [mbOK, mbCancel], 0) = mrCancel) then
      exit;
  end;

  with tvTechSchedule.DataController do
  begin
    for row := 0 to FilteredRecordCount - 1 do
    begin
      woList := woList + DisplayTexts[FilteredRecordIndex[row], 2]+',';
    end;
  end;
  woList := Copy(ReverseString(woList),2,Length(woList)-1);
  woList := '"'+woList+'"';
  woList := ReverseString(StringReplace(woList,',','","',[rfReplaceAll]));
  qryMultiPrint.Close;
  qryMultiPrint.Parameters.ParamByName('woList').Value := woList;
  qryMultiPrint.Open;
  if frxWOOrders.PrepareReport then frxWOOrders.ShowPreparedReport;
  qryMultiPrint.Close;
end;

procedure TfrmWorkOrder.CSApptScorecard1Click(Sender: TObject);
var
  frmScorecard : TfrmScorecard;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmScorecard := TfrmScorecard.Create(Self);
  try
    frmScorecard.ShowModal;
  finally
    frmScorecard.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmWorkOrder.grdWODBTableViewContractorDblClick(Sender: TObject);
var
  iRecordID : Integer;
begin
  inherited;
  try
    Screen.Cursor:= crSQLWait;
    if frmContractorDetail = nil then
      Application.CreateForm(TfrmContractorDetail, frmContractorDetail);

    with frmContractorDetail do
    begin
      iRecordID := tvContractors.Controller.SelectedRecords[0].RecordIndex;
      sContractor := tvContractors.DataController.GetValue(iRecordID, tvContractorsName.Index);
      ShowModal;
    end;
  finally
    FreeAndNil(frmContractorDetail);
    Screen.Cursor:= crDefault;
  end;
end;

procedure TfrmWorkOrder.tvContractorsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvContractorsWeb_Site then AAllow := True;
end;

procedure TfrmWorkOrder.tvFinishingEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if ((AItem = tvFinishingIn_Process) or
      (AItem = tvFinishingFinish_Complete) or
       (AItem = tvFinishingComments) or
        (AItem = tvFinishingRejected_Date) or
         (AItem = tvFinishingRejected_Comments)) then AAllow := True;
end;

procedure TfrmWorkOrder.tvFinishingStylesGetGroupStyle(
  Sender: TcxGridTableView; ARecord: TcxCustomGridRecord; ALevel: Integer;
  var AStyle: TcxStyle);
begin
  inherited;
  if ALevel = 1 then AStyle := Finish_White;
  if ALevel = 0 then AStyle := Finish_Grey;
end;

procedure TfrmWorkOrder.grdWODBTableViewFollowUpGreenFolderLinkGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  AText := ExtractFilename(AText);
end;

procedure TfrmWorkOrder.GroupByQuarter1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdWO.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByQuarter;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  dmAccountmanager.imgLstNavButtons.GetBitMap(4,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmWorkOrder.GroupThisColumnByDay1Click(Sender: TObject);
var
  CurrentView: TcxGridDBTableView;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdWO.ActiveLevel.GridView);
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
end;

procedure TfrmWorkOrder.GroupThisColumnByMonth1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdWO.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByMonth;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  dmAccountmanager.imgLstSortGlyphs.GetBitMap(2,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmWorkOrder.GroupThisColumnByWeek1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdWO.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByWeek;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  dmAccountmanager.imgLstSortGlyphs.GetBitMap(1,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmWorkOrder.GroupThisColumnByYear1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdWO.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByYear;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  dmAccountmanager.imgLstSortGlyphs.GetBitMap(3,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmWorkOrder.tvShopComplete1DblClick(Sender: TObject);
var
  iRecordID : Integer;
  sWOID, sJobID: String;
begin
  inherited;
  iRecordID := tvShopComplete.Controller.SelectedRecords[0].RecordIndex;
  sWOID := tvShopComplete.DataController.GetValue(iRecordID, tvShopCompleteID.Index);
  sJobID := tvShopComplete.DataController.GetValue(iRecordID, tvShopCompleteJobID.Index);

  GetWorkOrderDEF(StrToIntDef(sWOID,0), StrToIntDef(sJobID,0),False, False);

  Screen.Cursor:= crSQLWait;
  btnRefreshGrid.Click;
  Screen.Cursor:= crDefault;
end;

procedure TfrmWorkOrder.tvTechSchedule1DblClick(
  Sender: TObject);
var
  iRecordID : Integer;
  sWOID, sJobID: String;
begin
  inherited;

  iRecordID := tvTechSchedule.Controller.SelectedRecords[0].RecordIndex;
  sWOID := VarToStr(tvTechSchedule.DataController.GetValue(iRecordID, tvTechScheduleID.Index));
  sJobID := VarToStr(tvTechSchedule.DataController.GetValue(iRecordID, tvTechSchedulewoJobID.Index));

  GetWorkOrderDEF(StrToIntDef(sWOID,0), StrToIntDef(sJobID,0),False, False);

  Screen.Cursor:= crSQLWait;
  btnRefreshGrid.Click;
  Screen.Cursor:= crDefault;
end;

procedure TfrmWorkOrder.tvTechScheduleDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
begin
  inherited;
    if VarType(V1) = varNull then
    begin
      if VarType(V2) = varNull then
        Compare := 0
      else
        Compare := 1
    end
    else
    if VarType(V2) = varNull then
      Compare := -1
    else
      Compare := VarCompare(V1, V2);
end;

procedure TfrmWorkOrder.tvTechScheduleEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if ((AItem = tvTechScheduleEmail)
    or (AItem = tvTechSchedulewoLinktoPDF)
      or (AItem = tvTechScheduleGreenFolderLink)) then AAllow := True else AAllow := False;
end;

procedure TfrmWorkOrder.tvTechSchedulewoReceivedStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (ARecord.Values[tvTechSchedulewoTargetedShopComplete.Index] = sYellow) then AStyle :=  dmWorkorder.cxYellow;
  if (ARecord.Values[tvTechSchedulewoTargetedShopComplete.Index] = sGreen) then AStyle :=  dmWorkorder.cxGreen;
  if ((ARecord.Values[tvTechSchedulewoTargetedShopComplete.Index] <> '1/1/1900') and
       (ARecord.Values[tvTechSchedulewoTargetedShopComplete.Index] <> NULL) and
        ((ARecord.Values[tvTechSchedulewoTargetedShopComplete.Index] <= sRed)) and
         (ARecord.Values[tvTechSchedulewoReceived.Index] = NULL)) then AStyle :=  dmWorkorder.cxRed;
end;

function TfrmWorkOrder.GetDateQuarterValue(ADate: TDateTime): String;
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

procedure TfrmWorkOrder.GetDates;
begin
  //Find 5th Work Day before Pickup Date
  with dmWorkorder.qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT TOP(5)CalendarDays FROM Calendar WHERE OfficeWorkDays like ''Workday'' AND CalendarDays >= '''+DateToStr(Now)+''' ');
    Open;
    Last;
    sYellow := FieldValues['CalendarDays'];
    Prior;
    sGreen  := FieldValues['CalendarDays'];
    Prior;
    sRed := FieldValues['CalendarDays'];
  end;
end;

procedure TfrmWorkOrder.GetSort;
begin
  updWorkOrderSort.Execute;
end;

procedure TfrmWorkOrder.GetWOList(const aJobNum: integer);
var
  frmJobWOList: TfrmJobWOList;
begin
  Screen.Cursor := crSQLWait;
  frmJobWOList := TfrmJobWOList.Create(Self);
  try
    frmJobWOList.JobNum := aJobNum;
    frmJobWOList.WorkOrderPrinter := Self.FWorkOrderPrinter;
    frmJobWOList.BarCodePrinter := Self.FBarCodePrinter;
    frmJobWOList.ShowModal;
  finally
    frmJobWOList.Release;
    btnRefreshGrid.Click;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmWorkOrder.GetWorkOrderDEF(const aWOID, aJobID: integer; aFromProdSchedule, aFromCustomSales: boolean);
var
  frmWorkOrderDEF: TfrmWorkOrderDEF;
begin
  Screen.Cursor:= crSQLWait;
  frmWorkOrderDEF := TfrmWorkOrderDEF.Create(Self);
  try
    frmWorkOrderDEF.WOID := aWOID;
    frmWorkOrderDEF.JobID := aJobID;
    frmWorkOrderDEF.WorkOrderPrinter := Self.FWorkOrderPrinter;
    frmWorkOrderDEF.BarCodePrinter := Self.FBarCodePrinter;
    frmWorkOrderDEF.UserID := gasBinder.UserID;
    frmWOrkOrderDEF.FromProdSchedule := aFromProdSchedule;
    frmWOrkOrderDEF.FromCustomSales := aFromCustomSales;
    frmWorkOrderDEf.ShowModal;
  finally
    frmWorkOrderDEF.Release;
    btnRefreshGrid.Click;
    Screen.Cursor:= crDefault;
  end;
end;

procedure TfrmWorkOrder.tvWOProcesswobinnumStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sText: String;
begin
  inherited;
  sText := VarToStr(ARecord.Values[Aitem.Index]);
  if ContainsText(sText,'Completed') then AStyle := dmWorkorder.cxGreen
  else
  if ContainsText(sText,'Partial') then AStyle := dmWorkorder.cxYellow;
end;

procedure TfrmWorkOrder.tvWOProcesswoLinktoPDFGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  AText := ExtractFilename(AText);
end;

procedure TfrmWorkOrder.tvWOProcesswoNextFollowupDateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ARecord.Values[AItem.Index] < Date then AStyle := dmWorkOrder.cxRed;
  if ARecord.Values[AItem.Index] = Date then AStyle := dmWorkOrder.styJob;
end;

procedure TfrmWorkOrder.tvWOProcesswonumStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (ARecord.Values[tvWOProcessSort.Index] = '1') then  AStyle := dmWorkorder.cxRed;
end;

procedure TfrmWorkOrder.tvWOProcesswoReceivedStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (ARecord.Values[tvWOProcesswoTargetedShopComplete.Index] = sYellow) then AStyle := dmWorkorder.cxYellow;
  if (ARecord.Values[tvWOProcesswoTargetedShopComplete.Index] = sGreen) then AStyle := dmWorkorder.cxGreen;
  if ((ARecord.Values[tvWOProcesswoTargetedShopComplete.Index] <> '1/1/1900') and
       (ARecord.Values[tvWOProcesswoTargetedShopComplete.Index] <> NULL) and
        ((ARecord.Values[tvWOProcesswoTargetedShopComplete.Index] <= sRed)) and
         (ARecord.Values[tvWOProcesswoReceived.Index] = NULL)) then AStyle :=  dmWorkorder.cxRed;
end;

procedure TfrmWorkOrder.btnOpenItemsClick(Sender: TObject);
var
  frmJobOpenLineItems : TfrmJobOpenLineItems;
begin
  inherited;
  if (Length(edtJobNum.Text) = 0) and (Length(edtWONum.Text) = 0) then
  begin
    MessageDlg('Please enter a Job # or a WO #', mtError, [mbNo], 0);
    edtJobNum.SetFocus;
    exit;
  end;

  frmJobOpenLineItems := TfrmJobOpenLineItems.Create(self);
  try
    frmJobOpenLineItems.WONum := StrToIntDef(edtWONum.Text,0);
    frmJobOpenLineItems.JobNum := StrToIntDef(edtJobNum.Text,0);
    frmJobOpenLineItems.ShowModal;
  finally
    frmJobOpenLineItems.Release;
  end;
end;

procedure TfrmWorkOrder.RequestsforAction1Click(Sender: TObject);
var
  frmRFAReport: TfrmRFAReport;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmRFAReport := TfrmRFAReport.Create(Self);
  try
    frmRFAReport.ShowModal;
  finally
    frmRFAReport.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmWorkOrder.rgDataClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  case rgData.ItemIndex of
    0:
      begin
        with cxTabControl1 do
        begin
          if TabIndex = 1 then
          begin
            with dmWorkorder.qryWorkOrderGrid do
            begin
              Close;
              sql.Clear;
              if FViewSalesMiscCharges then
              begin
                sql.Add
                (
                'SELECT * '+
                'FROM Workorder_View '+
                'WHERE Stage NOT IN (''6 - Completed'', ''7 - Cancelled'',''8 - Job Service Waiting to Ship'') '+
                '  AND NOT(woclass = ''DP'' AND (Sales_Initial = ''PD'' AND woclass IS NOT NULL)) '+
                '  AND NOT(woclass = ''TPU'' AND DATEDIFF(dd, Shipped, GETDATE()) < 7) '
                );
              end
              else
              begin
                sql.Add
                (
                'SELECT * '+
                'FROM Workorder_View '+
                'WHERE Stage NOT IN (''6 - Completed'', ''7 - Cancelled'',''8 - Job Service Waiting to Ship'') '+
                '  AND NOT(woclass = ''DP'' AND (Sales_Initial = ''PD'' AND woclass IS NOT NULL)) '+
                '  AND NOT(woclass = ''TPU'' AND DATEDIFF(dd, Shipped, GETDATE()) < 7) ' +
                '  AND ((Stage LIKE ''%Request%'' AND woclass NOT IN (''Misc'',''Misc-D'')) ' +
                '    OR Stage NOT LIKE ''%Request%'') '
                );
              end;
              Open;
            end;
          end
        else
        begin
          if TabIndex = 3 then
          begin
            with dmWorkorder.qryWorkOrderGrid do
            begin
              Close;
              sql.Clear;
              sql.add
                (
                'SELECT * '+
                'FROM Workorder_View '+
                'WHERE Stage NOT IN (''6 - Completed'', ''7 - Cancelled'') '+
                '  AND NOT((woclass = ''DP'') AND (Sales_Initial = ''PD'')) '+
                '  AND (woapptdate IS NOT NULL) '
                );
              Open;
            end;
          end;
        end;
        end;
      end;

    1: begin
        with dmWorkorder.qryWorkOrderGrid do
        begin
          Close;
          sql.Clear;
          sql.Add(
            'SELECT * '+
            'FROM Workorder_View '+
            'WHERE (woclass = ''DP'') AND (Sales_Initial <> ''PD'') AND wologgedin >= GETDATE()-365 '+
              'OR (woclass <> ''DP'') AND (Sales_Initial = ''PD'') AND wologgedin >= GETDATE()-365 '+
              'OR (woclass <> ''DP'') AND (Sales_Initial <> ''PD'') AND wologgedin >= GETDATE()-365 '+
              'OR (woclass IS NULL) AND wologgedin >= GETDATE()-365 ');
          Open;
        end;
        tvTechSchedule.DataController.Filter.Clear;
    end;

    2: begin
        with dmWorkorder.qryWorkOrderGrid do
        begin
          Close;
          sql.Clear;

          sql.Add(
            'SELECT * '+
            'FROM WorkOrder_View '+
            'WHERE NOT((woclass = ''DP'') AND (Sales_Initial = ''PD'')) AND Sales_Initial IS NOT NULL '+
            'OR (woclass IS NULL) ');
          Open;
        end;
        tvTechSchedule.DataController.Filter.Clear;
      end;
  end;
  Screen.Cursor      := crDefault;
  PCTExpandAll1.Click;
end;

procedure TfrmWorkOrder.Scorecard1Click(Sender: TObject);
var
  frmScoreCardWorkorderList: TfrmScoreCardWorkorderList;
begin
  inherited;
  frmScoreCardWorkorderList := TfrmScoreCardWorkorderList.Create(Self);
  try
    Screen.Cursor := crSQLWait;
    frmScoreCardWorkorderList.sJobID := TcxGridDBTableView(lvWO.GridView).DataController.dataset.FieldValues['woJobID'];
    frmScoreCardWorkorderList.sJobNum := TcxGridDBTableView(lvWO.GridView).DataController.dataset.FieldValues['JobNum'];
    frmScoreCardWorkorderList.sPart  := TcxGridDBTableView(lvWO.GridView).DataController.dataset.FieldValues['Part'];
    frmScoreCardWorkorderList.sCaller := 'Install';
    frmScoreCardWorkorderList.ShowModal;
  finally
    frmScoreCardWorkorderList.Release;
    btnRefreshGrid.Click;
  end;
  Screen.Cursor := crDefault;
end;

function TfrmWorkOrder.Search(const aWONum: integer;
  var aJobID: integer): integer;
begin
  Result := -1;
  qryFindWONum.Close;
  qryFindWONum.Parameters.ParamByName('ID').Value := aWONum;
  qryFindWONum.Parameters.ParamByName('LookFor').Value := 'WO';
  qryFindWONum.Open;
  if qryFindWONum.RecordCount > 0 then
  begin
    Result := qryFindWONum.FieldByName('ID').AsInteger;
    aJobID := qryFindWONum.FieldByName('JobID').AsInteger;
  end;
  qryFindWONum.Close;
end;

function TfrmWorkOrder.Search(const aJobNum: integer): integer;
begin
  inherited;
  Result := -1;
  qryFindWONum.Close;
  qryFindWONum.Parameters.ParamByName('ID').Value := aJobNum;
  qryFindWONum.Parameters.ParamByName('LookFor').Value := 'Job';
  qryFindWONum.Open;
  if qryFindWONum.RecordCount > 0 then
    Result := qryFindWONum.FieldByName('ID').AsInteger;
  qryFindWONum.Close;
end;

function TfrmWorkOrder.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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

procedure TfrmWorkOrder.btnResetGridClick(Sender: TObject);
begin
  inherited;
  LoadGridFromRegistry(TcxGridDBTableView(lvWO.GridView));
  btnRefreshGrid.Click;
end;

procedure TfrmWorkOrder.btnRefreshGridClick(Sender: TObject);
begin
  inherited;
  cxTabControl1Change(self);
end;

procedure TfrmWorkOrder.btnPrintWOFormClick(Sender: TObject);
var
  iRecordID : Integer;
begin
  inherited;
  iRecordID := tvWOProcess.Controller.SelectedRecords[0].RecordIndex;
  sWoNum    := VarToStr(tvWOProcess.DataController.GetValue(iRecordID, tvWOProcesswonum.Index));

  Screen.Cursor:= crSQLWait;
  if frmWoForm = nil then
    Application.CreateForm(TfrmWoForm, frmWoForm);

  with frmWoForm do
  begin
    sWoNum    := self.sWoNum;
    frmWoForm.bPrint := True;
    frmWoForm.ShowModal;
  end;

  FreeAndNil(frmWoForm);
  Screen.Cursor:= crDefault;
end;

procedure TfrmWorkOrder.tvWOProcess1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if Length(VarToStr(AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('wonum').Index])) < 1 then
    ACanvas.Brush.Color := $000080FF;
end;

procedure TfrmWorkOrder.tvWOProcess1DblClick(Sender: TObject);
var
  iRecordID : Integer;
  sWOID, sJobID: String;
begin
  inherited;

  iRecordID := tvWOProcess.Controller.SelectedRecords[0].RecordIndex;
  sWOID := VarToStr(tvWOProcess.DataController.GetValue(iRecordID, tvWOProcessID.Index));
  sJobID := VarToStr(tvWOProcess.DataController.GetValue(iRecordID, tvWOProcesswoJobID.Index));

  GetWorkOrderDEF(StrToIntDef(sWOID,0), StrToIntDef(sJobID,0),False,False);

  Screen.Cursor:= crSQLWait;
  btnRefreshGrid.Click;
  Screen.Cursor:= crDefault;
end;

procedure TfrmWorkOrder.tvWOProcessCellClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
  frmJobsList: TfrmJobsList;
  sJobID: String;
  iJobID, iWOID: integer;
begin
  inherited;
  if tvWOProcess.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crSQLWait;
  APoint := GetMouseCursorPos;
  APoint := Sender.Site.ScreenToClient((APoint));
  AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);

  if AHitTest is TcxGridRecordHitTest then
  begin
    AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;
    if AColumn.DataBinding.FieldName = 'JobCount' then
    begin
      iRecordID := tvWOProcess.Controller.SelectedRecords[0].RecordIndex;
      sJobID := VartoStr(tvWOProcess.DataController.GetValue(iRecordID, tvWOProcesswoJobID.Index));
      frmJobsList := TfrmJobsList.Create(Self);
      try
        frmJobsList.JobID := StrTointDef(sJobID,0);
        frmJobsList.UserID := gasBinder.UserID;
        frmJobsList.ShowModal;
        iJobID := frmJobsList.JobID;
        iWOID := frmJobsList.WOID;
      finally
        frmJobsList.Release;
      end;
    end;
  end;

//  if iWOID <> 0 then
//  begin
//    GetWorkOrderDEF(iWOID, iJobID, False, False);
//    btnRefreshGrid.Click;
//    tvWOProcess.DataController.Search.Locate(tvWOProcessID.Index, IntToStr(iWOID));
//  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmWorkOrder.tvWOProcessCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmWorkOrder.tvWOProcessCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(Sender).ItemCount - 1 do
  begin
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
    end
    else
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

procedure TfrmWorkOrder.tvWOProcessDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
  if (TcxGridDBTableView(grdWO.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdWO.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdWO.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(grdWO.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdWO.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdWO.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(grdWO.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdWO.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdWO.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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
  if (TcxGridDBTableView(grdWO.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdWO.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByYear) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdWO.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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

procedure TfrmWorkOrder.tvWOProcessDblClick(Sender: TObject);
var
  iRecordID : Integer;
  sFocusedColumnName, sWOID, sJobID: String;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  sFocusedColumnName := VarToStr(tvWOProcess.Controller.FocusedColumn.Name);
  iRecordID := tvWOProcess.Controller.SelectedRecords[0].RecordIndex;

  if ((sFocusedColumnName <> 'tvWOProcessMTO_Started_Date') and
       (sFocusedColumnName <> 'tvWOProcessMTO_Checked_Date') and
        (sFocusedColumnName <> 'tvWOProcessMTO_Expected_Date')) then
  begin
    sWOID  := VarToStr(tvWOProcess.DataController.GetValue(iRecordID, tvWOProcessID.Index));
    sJobID  := VarToStr(tvWOProcess.DataController.GetValue(iRecordID, tvWOProcesswoJobID.Index));
    GetWorkOrderDEF(StrToIntDef(sWOID,0), StrToIntDef(sJobID,0),False,False);
  end;
  btnRefreshGrid.Click;

  tvWOProcess.DataController.Search.Locate(tvWOProcessID.Index, sWOID);
  Screen.Cursor:= crDefault;
end;

procedure TfrmWorkOrder.tvWOProcessEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if ((AItem = tvWOProcesswoLinktoPDF) or
       (AItem = tvWOProcessGreenFolderLink) or
        (AItem = tvWOProcesswoLinktoRFA) or
         (AItem = tvWOProcesswoLinktoMiscCharges) or
          (AItem = tvWOProcesswoLinkToApproval) or
           (AItem = tvWOProcesspd_LinkToBuilderPO)) then
    AAllow := True
  else
    AAllow := False;
end;

procedure TfrmWorkOrder.tvWOProcessjobSiteClosedStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (UpperCase(VarToStr(ARecord.Values[AItem.Index])) = 'TRUE') then aStyle := styClosed;
  if (UpperCase(VarToStr(ARecord.Values[AItem.Index])) = 'FALSE') then aStyle := styOpen;
end;

procedure TfrmWorkOrder.tvWOProcessMouseDown(Sender: TObject;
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
    end;
  end;
end;

procedure TfrmWorkOrder.tvWOProcessMTO_Checked_DateGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText = '1/1/1900' then AText := 'NA';
end;

procedure TfrmWorkOrder.WorkOrderCancelReasons1Click(Sender: TObject);
var
  frmWOCancelReasons: TfrmWOCancelReasons;
begin
  inherited;
  frmWOCancelReasons := TfrmWOCancelReasons.Create(Self);
  try
    frmWOCancelReasons.ShowModal;
  finally
    frmWOCancelReasons.Release;
  end;
end;

procedure TfrmWorkOrder.WorkOrderCategories1Click(Sender: TObject);
var
  frmWOCategories: TfrmWOCategories;
begin
  inherited;
  frmWOCategories := TfrmWOCategories.Create(Self);
  try
    frmWOCategories.ShowModal;
  finally
    frmWOCategories.Release;
  end;
end;

procedure TfrmWorkOrder.WorkOrderClasses1Click(Sender: TObject);
var
  frmWOClasses: TfrmWOClasses;
begin
  inherited;
  frmWOClasses := TfrmWOClasses.Create(Self);
  try
    frmWOClasses.ShowModal;
  finally
    frmWOClasses.Release;
  end;
end;

procedure TfrmWorkOrder.WorkorderFollowUpReport1Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  Application.CreateForm(TfrmWOFollowups, frmWOFollowups);
  frmWOFollowups.ShowModal;
  FreeAndNil(frmWOFollowups);
  Screen.Cursor := crDefault;
end;

function TfrmWorkOrder.GetAddressURL(ACellViewInfo: TcxGridTableDataCellViewInfo): String;
var
  I: Integer;
  sStAddress, sCity, sStreetNum, sStreetName : String;
  iRecordID: Integer;
  iJob_LocationIndex, iStreet_NumIndex, iStreet_NameIndex : Integer;
begin

  sStreetName := ACellViewInfo.DisplayValue;
  if sStreetName = '' then exit;

  iJob_LocationIndex:= -1;
  for I := 0 to TcxGridDBTableView(ACellViewInfo.GridView).ColumnCount - 1 do
  begin
    if UpperCase(TcxGridDBTableView(ACellViewInfo.GridView).Columns[I].DataBinding.FieldName) = 'JOB_LOCATION' then
    begin
      iJob_LocationIndex:= I;
      break;
    end;
  end;

  if iJob_LocationIndex = -1 then
  begin
    Result:= '';
    exit;
  end;

  iStreet_NumIndex:= -1;
  for I := 0 to TcxGridDBTableView(ACellViewInfo.GridView).ColumnCount - 1 do
  begin
    if UpperCase(TcxGridDBTableView(ACellViewInfo.GridView).Columns[I].DataBinding.FieldName) = 'STREET_NUM' then
    begin
      iStreet_NumIndex:= I;
      break;
    end;
  end;

  if iStreet_NumIndex = -1 then
  begin
    Result:= '';
    exit;
  end;

  iStreet_NameIndex:= -1;
  for I := 0 to TcxGridDBTableView(ACellViewInfo.GridView).ColumnCount - 1 do
  begin
    if UpperCase(TcxGridDBTableView(ACellViewInfo.GridView).Columns[I].DataBinding.FieldName) = 'STREET_NAME' then
    begin
      iStreet_NameIndex:= I;
      break;
    end;
  end;

  if iStreet_NameIndex = -1 then
  begin
    Result:= '';
    exit;
  end;

  iRecordID:= ACellViewInfo.GridView.DataController.FocusedRecordIndex;
  sCity:= ACellViewInfo.GridView.DataController.GetDisplayText(iRecordID, iJob_LocationIndex);
  sStreetNum := ACellViewInfo.GridView.DataController.GetDisplayText(iRecordID, iStreet_NumIndex);
  sStreetName := ACellViewInfo.GridView.DataController.GetDisplayText(iRecordID, iStreet_NameIndex);
  sStreetNum := Trim(sStreetNum);
  sStreetName := Trim(sStreetName);
  sCity:= Trim(sCity);
  sStreetNum:= StringReplace(sStreetNum,' ','+',[rfReplaceAll]);
  sStreetNum:= StringReplace(sStreetNum,' ','+',[rfReplaceAll]);
  sStreetNum:= StringReplace(sStreetNum,' ','+',[rfReplaceAll]);
  sStreetName:= StringReplace(sStreetName,' ','+',[rfReplaceAll]);
  sStreetName:= StringReplace(sStreetName,'  ','+',[rfReplaceAll]);
  sStreetName:= StringReplace(sStreetName,'   ','+',[rfReplaceAll]);
  sCity:= StringReplace(sCity,' ','+',[rfReplaceAll]);
  sCity:= StringReplace(sCity,'  ','+',[rfReplaceAll]);
  sCity:= StringReplace(sCity,'   ','+',[rfReplaceAll]);
  sStAddress:= sStreetNum + ' ' + sStreetName + ',';
  sCity:= '+' + sCity + ',';
  Result:= 'http://maps.google.com/maps?oi=map&q=' + sStAddress + sCity + '+CA'
end;

procedure TfrmWorkOrder.cxTabControl1Change(Sender: TObject);
var
  sToday, sCommit : String;
  AItemList: TcxFilterCriteriaItemList;
  TotalTime: Integer;
  StartTime: TDateTime;
begin
  inherited;
  StartTime := Now;
  btnMultiPrint.Enabled := cxTabControl1.TabIndex = 3;
  Screen.Cursor := crSQLWait;
  grdWO.Visible := False;
  with cxTabControl1 do
  begin
    //Contractors
    {$region 'Tab 0 - Contractors'}
    if TabIndex = 0 then
    begin
      lvWO.GridView := tvContractors;
      rgData.Visible := False;
      btnToggleDataSets.Visible := True;
      btnToggleDataSets.Enabled := False;
      btnExportToExcel.Visible  := False;
      btnNewWorkorder.Visible   := False;
      btnPrintWOForm.Visible    := True;
      btnSearchPO.Visible       := True;
      ToolButton6.Visible       := True;

      with dmWorkorder.qryContractorGrid do
      begin
        sql.Clear;
        Close;
        sql.Add('SELECT * FROM Contractor ');
        Open;
      end;
    end;
    {$endregion}

    //WorkOrder Grid
    {$region 'Tab 1 - WorkOrder Process View'}
    if TabIndex = 1 then
    begin
      Screen.Cursor := crHourglass;
      dxComponentPrinter1.CurrentLink := prntrLinkWoGrid;
      lvWO.GridView := tvWOProcess;

      rgData.Visible := True;
      tvTechSchedulewoappt_complete.Visible := False;
      btnToggleDataSets.Visible := True;
      btnToggleDataSets.Enabled := False;
      btnExportToExcel.Visible  := True;
      btnNewWorkorder.Visible   := True;
      btnPrintWOForm.Visible    := True;
      btnSearchPO.Visible       := True;
      ToolButton6.Visible       := False;

      sCommit := DateToStr(Now);
      dmWorkorder.spUpdateWOStages.ExecProc;
      updBinStatus.Execute;

      GetSort;

      rgData.OnClick(Self);

      PCTExpandAll1.Click;
      Screen.Cursor := crDefault;
    end;
    {$endregion}

    //Shop Complete
    {$region 'Tab 2 - Shop Complete'}
    if TabIndex = 2 then
    begin
      Screen.Cursor := crHourglass;
      dxComponentPrinter1.CurrentLink := prntrLinkWoGrid;
      lvWO.GridView := tvShopComplete;

      rgData.Visible         := False;
      btnToggleDataSets.Visible := True;
      btnToggleDataSets.Enabled := True;
      btnExportToExcel.Visible  := True;
      btnNewWorkorder.Visible   := True;
      btnPrintWOForm.Visible    := False;
      btnSearchPO.Visible       := True;
      ToolButton6.Visible       := True;
      tvTechSchedulewoappt_complete.Visible := False;

      with dmWorkorder.qryWorkOrderGrid do
      begin
        Close;
        sql.Clear;
        sql.Add('SELECT * FROM WorkOrder_View');
        sql.Add('WHERE (wocancel is null) and (Stage <> ''6 - Completed'') ');
        Open;
      end;

      tvShopComplete.DataController.Filter.BeginUpdate;
      try
        tvShopComplete.DataController.Filter.Root.Clear;
        AItemList := tvShopComplete.DataController.Filter.Root.AddItemList(fboOr);
        AItemList.AddItem(tvShopCompletewobinnum, foEqual,null,'Blank');
        AItemList.AddItem(tvShopCompletewobinnum, foLike,'','NULL');
      finally
        tvShopComplete.DataController.Filter.Active := True;
        tvShopComplete.DataController.Filter.EndUpdate;
      end;

      Screen.Cursor := crDefault;
    end;
    {$endregion}

    //Technicians Schedule
    {$region 'Tab 3 - Technicians Schedule'}
    if TabIndex = 3 then
    begin
      Screen.Cursor := crHourglass;
      dxComponentPrinter1.CurrentLink := prntrLinkWoGrid;
      lvWO.GridView := tvTechSchedule;
      tvTechSchedulewoby.GroupIndex := 1;
      tvTechSchedulewoappt_commitdate.GroupIndex := -1;
      tvTechSchedulewoapptdate.GroupIndex := 0;
      tvTechScheduleContractor.Visible := True;
      tvTechScheduleJob_Name.Visible := True;
      tvTechScheduleStreet_Num.Visible := True;
      tvTechScheduleStreet_Name.Visible := True;
      tvTechScheduleJob_Location.Visible := True;
      tvTechSchedulewolotnum.Visible := True;
      tvTechScheduleMiles_From_Shop.Visible := True;
      tvTechSchedulewobinnum.Visible := True;
      tvTechScheduleStop_Num.Visible := True;
      tvTechScheduleName.Visible := True;
      tvTechSchedulePhone.Visible := True;
      tvTechScheduleCell.Visible := True;
      tvTechScheduleHomePhone.Visible := True;
      tvTechSchedulewoappt_complete.Visible := False;
      tvTechSchedulewoapptdate.Visible := False;
      tvTechSchedulewoappt_missing.Visible := False;
      tvTechSchedulewoappt_reason.Visible := False;
      tvTechScheduleArrival_Time.Visible := True;
      tvTechScheduleLength_Appt.Visible := True;
      tvTechSchedulewoappt_completedate.Visible := False;
      tvTechSchedulewoclass.Visible := False;
      tvTechScheduleWorkOrderCategory.Visible := True;

      rgData.Visible         := True;

      btnToggleDataSets.Visible := True;
      btnToggleDataSets.Enabled := False;
      btnExportToExcel.Visible  := True;
      btnNewWorkorder.Visible   := True;
      btnPrintWOForm.Visible    := False;
      btnSearchPO.Visible       := True;
      ToolButton6.Visible       := True;

      sToday := DateToStr(Now);

      //POST woappt_commitDate
      with dmWorkorder.ADOCommand1 do
      begin
        CommandText := 'UPDATE Workorder SET woappt_commitDate = woapptdate WHERE woapptdate = '''+sToday+''' and woappt_commitdate is null ';
        Execute;
      end;

      rgData.OnClick(Self);

      Screen.Cursor := crDefault;
    end;
    {$endregion}

    //Appt Scoring Grid for DP workorders
    {$region 'Tab 4 - Appt Scoring'}
    if TabIndex = 4 then
    begin
      Screen.Cursor := crHourglass;
      dxComponentPrinter1.CurrentLink := prntrLinkWoGrid;
      lvWO.GridView := tvTechSchedule;
      tvTechSchedulewoby.GroupIndex := -1;
      tvTechSchedulewoappt_commitdate.GroupIndex := 0;
      tvTechSchedulewoapptdate.GroupIndex := -1;
      tvTechScheduleContractor.Visible := True;
      tvTechScheduleJob_Name.Visible := True;
      tvTechScheduleStreet_Num.Visible := False;
      tvTechScheduleStreet_Name.Visible := False;
      tvTechScheduleJob_Location.Visible := False;
      tvTechSchedulewolotnum.Visible := False;
      tvTechScheduleMiles_From_Shop.Visible := False;
      tvTechSchedulewobinnum.Visible := False;
      tvTechScheduleStop_Num.Visible := False;
      tvTechScheduleName.Visible := False;
      tvTechSchedulePhone.Visible := False;
      tvTechScheduleCell.Visible := False;
      tvTechScheduleHomePhone.Visible := False;
      tvTechSchedulewoappt_complete.Visible := True;
      tvTechSchedulewoShippedby.Visible := True;
      tvTechSchedulewoapptdate.Visible := True;
      tvTechSchedulewoappt_missing.Visible := True;
      tvTechSchedulewoappt_reason.Visible := True;
      tvTechSchedulewoappt_commitdate.Visible := False;
      tvTechScheduleArrival_Time.Visible := False;
      tvTechScheduleLength_Appt.Visible := False;
      tvTechSchedulewoCancel.Visible := False;
      tvTechScheduleCancelledBy.Visible := False;
      tvTechScheduleCancelledReason.Visible := False;
      tvTechSchedulewoappt_completedate.Visible := True;
      tvTechSchedulewoReceived.Visible := False;
      tvTechSchedulewoclass.Visible := True;

      rgData.Visible         := False;

      btnToggleDataSets.Visible := True;
      btnToggleDataSets.Enabled := True;
      btnToggleDataSets.Enabled := True;
      btnExportToExcel.Visible  := True;
      btnNewWorkorder.Visible   := True;
      btnPrintWOForm.Visible    := False;
      btnSearchPO.Visible       := True;
      ToolButton6.Visible       := True;

      with dmWorkorder.qryWorkOrderGrid do
      begin
        Close;
        sql.Clear;
        sql.add('SELECT *  ');
        sql.add('FROM Workorder_View ');
        sql.Add('WHERE (wocancel is null) and (woappt_commitdate is not null)');
        Open;
      end;

      with tvTechSchedule.DataController.Filter do
      begin
        Clear;
        tvTechSchedule.DataController.Filter.Root.BoolOperatorKind := fboAND;
        tvTechSchedule.DataController.Filter.AddItem(Root,tvTechSchedulewoappt_completedate, foEqual,null,'Blank');
        tvTechSchedule.DataController.Filter.AddItem(Root,tvTechSchedulewoCancel, foEqual,null,'Blank');
        Active := True;
      end;

      Screen.Cursor := crDefault;
    end;
    {$endregion}

    // View All WorkOrders
    {$region 'Tab 5 - View All WorkOrders'}
    if TabIndex = 5 then
    begin
      lvWO.GridView := tvAllWorkOrders;
      with dmWorkorder.qryViewAll do
      begin
        Close;
        sql.Clear;
        sql.add('SELECT *  ');
        sql.add('FROM Workorder_Combined_View ');
        Open;
      end;
      with tvAllWorkOrders.DataController.Filter do
      begin
        Clear;
        tvAllWorkOrders.DataController.Filter.Root.BoolOperatorKind := fboAND;
        tvAllWorkOrders.DataController.Filter.AddItem(Root,tvAllWorkOrderswoCompleteDate, foEqual,null,'Blank');
        Active := True;
      end;
    end;
    {$endregion}
  end;

  TotalTime:= SecondsBetween(StartTime, Now);
  Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
  grdWO.Visible := True;
  Screen.Cursor := crDefault;
end;

procedure TfrmWorkOrder.DefaultPrinters1Click(Sender: TObject);
var
  iniFile: String;
begin
  inherited;
  iniFile := ChangeFileExt(Application.ExeName, '.INI');
  if FileExists(iniFile) then
    ShellExecute(Handle, 'open', PCHar(iniFile),nil,nil,SW_SHOWNORMAL) ;
end;

procedure TfrmWorkOrder.DoorOrders1Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  if dmDoorOrderReport = nil then Application.CreateForm(TdmDoorOrderReport, dmDoorOrderReport);
  if frmDoorOrderReport = nil then Application.CreateForm(TfrmDoorOrderReport, frmDoorOrderReport);
  frmDoorOrderReport.ShowModal;
  FreeAndNil(frmDoorOrderReport);
  Screen.Cursor := crDefault;
end;

procedure TfrmWorkOrder.edtJobNumKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  iFindID: integer;
  iID, iJobID: integer;
begin
  inherited;
  if Key = VK_RETURN then
  begin
    iFindID := Round((Sender AS TcxCurrencyEdit).Value);
    begin
      if ContainsText((Sender AS TcxCurrencyEdit).Name,'Job') then
      begin
        iId := Search(iFindID);
        if iID <> -1 then
          GetWOList(iID)
        else
          MessageDlg('No Error found.', mtConfirmation, [mbOK], 0);
      end
      else
      if ContainsText((Sender AS TcxCurrencyEdit).Name,'WO') then
      begin
        iId := Search(iFindID, iJobiD);
        if iID <> -1 then
          GetWorkOrderDEF(iId,iJobID,False,False)
        else
          MessageDlg('No Error found.', mtConfirmation, [mbOK], 0);
      end;
    end;
  end;
end;

function TfrmWorkOrder.EndDateOfQuarter(ADate: TDateTime;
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

procedure TfrmWorkOrder.FormCreate(Sender: TObject);
begin
  FormRev := '4.1h';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmWorkOrder.FormShow(Sender: TObject);
var
  sToday: String;
  iniFile : TIniFile;
  iniFileName : String;
  fFilter1, fFilter2 : TcxFilterCriteriaItemList;
begin
  inherited;
  Self.WindowState := TWindowState.wsMaximized;
  FViewSalesMiscCharges := False;

  SaveGridtoRegistry(tvContractors);
  SaveGridtoRegistry(tvWOProcess);
  SaveGridtoRegistry(tvShopComplete);
  SaveGridtoRegistry(tvTechSchedule);
  SaveGridtoRegistry(tvTechSchedule);

  tvWOProcessjobSiteClosed.Visible := False;

  iniFileName := ExtractFilePath(Application.ExeName) + ExtractFileName(Application.ExeName);
  iniFileName := ChangeFileExt(iniFileName, '.ini');
  if FileExists(iniFileName) then
  begin
    iniFile := TiniFile.Create(iniFileName);
    FWorkOrderPrinter := iniFile.ReadString('Printers','WorkOrder','Error');
    FBarCodePrinter := iniFile.ReadString('Printers','BarCode','Error');
    iniFile.Free;
  end;

  ToolBar1.SetFocus;
  dmWorkOrder.tblCities.Open;
  dmWorkOrder.tblMaterials.Open;
  dmWorkOrder.tblCheckBoxes.Open;
  dmWorkOrder.tblStatusDetail.Open;
  dmWorkOrder.tblDoorCompanies.Open;
  if dmWorkOrder.tblDoorCompanies.Active = False then
    MessageDlg('Error opening door company table... NOT open', mtError, [mbOK], 0);

  sToday := DateTimeToStr(Now);
  GetDates;
  cxTabControl1Change(cxTabControl1);
end;

end.

