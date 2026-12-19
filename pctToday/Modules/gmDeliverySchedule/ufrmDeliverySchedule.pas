unit ufrmDeliverySchedule;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, PCTExpandAll,
  PCTCollapseAll, ImgList, PCTPageSetup, PCTPrintPreview, PCTPrint,
  PCTResetGrid, PCTRefreshButton, ToolWin, DB, ADODB, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, uExecuteApp, cxGridExportLink,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, cxDBData, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView, cxVariants,
  cxGridTableView, cxGridDBTableView, cxGrid, cxPropertiesStore, cxTextEdit,
  cxCalendar, strUtils, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore,
  dxPScxCommon, cxCurrencyEdit, DateUtils, IniFiles,
  cxMemo, cxGridCustomPopupMenu, cxGridPopupMenu, cxPC, cxHyperLinkEdit,
  StdCtrls, Buttons, JvExButtons, JvBitBtn, cxTimeEdit, cxDBLookupComboBox,
  cxDropDownEdit, cxCheckBox, cxContainer, cxMaskEdit, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, System.ImageList, dxPScxDBEditorLnks, dxPSTextLnk,
  dxScrollbarAnnotations, cxImageComboBox, System.UITypes, dxPSLbxLnk,
  dxBarBuiltInMenu, dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, dxUIAClasses,
  Vcl.Clipbrd, IdMessage, IdBaseComponent, IdComponent, IdTCPConnection,
  IdTCPClient, IdExplicitTLSClientServerBase, IdMessageClient, IdSMTPBase,
  IdSMTP;

type
  TfrmDeliverySchedule = class(TPCTSecureForm)
    PCTResetGrid1: TPCTResetGrid;
    Images: TImageList;
    qryGrid: TADOQuery;
    dsGrid: TDataSource;
    tvDelivery: TcxGridDBTableView;
    lvSchedule: TcxGridLevel;
    grdSchedule: TcxGrid;
    tvDeliveryjobnum: TcxGridDBColumn;
    tvDeliverypart: TcxGridDBColumn;
    tvDeliverycontractor: TcxGridDBColumn;
    tvDeliveryjob_name: TcxGridDBColumn;
    tvDeliveryjob_location: TcxGridDBColumn;
    tvDeliveryplanned_install_date: TcxGridDBColumn;
    tvDeliveryInstallCrew: TcxGridDBColumn;
    tvDeliverylf_size_final: TcxGridDBColumn;
    tvDeliveryDriver: TcxGridDBColumn;
    tvDeliverycomments: TcxGridDBColumn;
    tvDeliverydelivery_comments: TcxGridDBColumn;
    tvDeliveryInstallComments: TcxGridDBColumn;
    tvDeliveryProjectSuper: TcxGridDBColumn;
    tvDeliveryOfficePhone: TcxGridDBColumn;
    tvDeliveryCellPhone: TcxGridDBColumn;
    tvDeliverysales_Initial: TcxGridDBColumn;
    tvDeliveryRegion: TcxGridDBColumn;
    tvDeliveryFinish_type: TcxGridDBColumn;
    tvDeliveryShipped: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    styOddRow: TcxStyle;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    tvDeliveryFinalized_Sales: TcxGridDBColumn;
    tvDeliveryFinalized_Sales_Amount: TcxGridDBColumn;
    tvDeliveryCommitted_Delivery_Date: TcxGridDBColumn;
    tvDeliverySite_Ready_Date: TcxGridDBColumn;
    tvDeliveryWood_Type_Final: TcxGridDBColumn;
    tvDeliveryInstalled: TcxGridDBColumn;
    dsReinstate: TDataSource;
    qryReinstate: TADOQuery;
    tvDeliverySales_Class: TcxGridDBColumn;
    tvDeliveryJobID: TcxGridDBColumn;
    tvDeliveryID: TcxGridDBColumn;
    dsDelivery: TDataSource;
    qryDelivery: TADOQuery;
    tvDeliveryPreBill_Sent: TcxGridDBColumn;
    tvDeliveryplanned_ship_Date_byWeek: TcxGridDBColumn;
    dsJobInfo: TDataSource;
    qryJobInfo: TADOQuery;
    dsSiteReady: TDataSource;
    dsCommittedDel: TDataSource;
    qrySiteReady: TADOQuery;
    dsStatusList: TDataSource;
    tblStatusList: TADOTable;
    cxStyleRepository2: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    styRequiredField: TcxStyle;
    qryCommittedDel: TADOQuery;
    tvDeliveryJobSiteComments: TcxGridDBColumn;
    tvDeliveryStreet_Num: TcxGridDBColumn;
    tvDeliveryStreet_Name: TcxGridDBColumn;
    tvDeliverySuitePOBox: TcxGridDBColumn;
    tvDeliveryMfg_Start: TcxGridDBColumn;
    tvDeliveryMfg_Days: TcxGridDBColumn;
    tvDeliveryMfg_Complete: TcxGridDBColumn;
    tvDeliveryMfgStage: TcxGridDBColumn;
    qrySearch1: TADOQuery;
    ADOCommand1: TADOCommand;
    qryOriginalCommit: TADOQuery;
    dsOriginalCommit: TDataSource;
    qryMainReason: TADOQuery;
    dsMainReason: TDataSource;
    qrySubReason: TADOQuery;
    dsSubReason: TDataSource;
    dsworkordernote: TDataSource;
    qryworkordernote: TADOQuery;
    tvDeliveryConstruction_Type: TcxGridDBColumn;
    tvDeliveryMiles_From_Shop: TcxGridDBColumn;
    SaveDialog1: TSaveDialog;
    tvDeliveryMasterSchedule_Comment: TcxGridDBColumn;
    tvDeliverypd_DaysStartCommit: TcxGridDBColumn;
    cxStyle3: TcxStyle;
    cxGrayText: TcxStyle;
    cxStyle4: TcxStyle;
    dsMasterHistory: TDataSource;
    qryMasterHistory: TADOQuery;
    tvDeliveryCommitted_Delivery_Qualifier: TcxGridDBColumn;
    cxStyle5: TcxStyle;
    tvDeliveryShipped_Complete: TcxGridDBColumn;
    tvDeliveryMissing_Items: TcxGridDBColumn;
    tvDeliveryMissing_Comments: TcxGridDBColumn;
    JvMainMenu1: TJvMainMenu;
    mitmReports: TMenuItem;
    DoorOrders1: TMenuItem;
    cxGridPopupMenu1: TcxGridPopupMenu;
    tvDeliveryClosed_by_Delivery: TcxGridDBColumn;
    tvDeliveryDelivery_Complete: TcxGridDBColumn;
    tvDeliveryDelivery_Missing_Comments: TcxGridDBColumn;
    tvDeliveryDelivery_Missing_LoggedInBy: TcxGridDBColumn;
    tvDeliveryDelivery_Missing_LoggedInDate: TcxGridDBColumn;
    CompletionScorecard1: TMenuItem;
    tvDeliveryClosed_by_Mfg: TcxGridDBColumn;
    tvDeliveryCommitted_CabInstall: TcxGridDBColumn;
    dsInstCrew: TDataSource;
    qryInstCrew: TADOQuery;
    tvDeliveryDeliveryStage: TcxGridDBColumn;
    tvDeliveryPunch_Del_CommitDate: TcxGridDBColumn;
    tvDeliveryComDel_Confirmed: TcxGridDBColumn;
    tvDeliveryTwo_Week_Call: TcxGridDBColumn;
    tvDeliveryOne_Week_Call: TcxGridDBColumn;
    tvDeliveryTwo_Day_Call: TcxGridDBColumn;
    tvDeliveryThree_Week_Call: TcxGridDBColumn;
    cxTabControl1: TcxTabControl;
    tvDeliveryEmail: TcxGridDBColumn;
    dsTwoWeekCall: TDataSource;
    qryTwoWeekCall: TADOQuery;
    dsTwoWeekCall1: TDataSource;
    qryTwoWeekCall1: TADOQuery;
    qrySearch: TADOQuery;
    tvTruckSchedule: TcxGridDBTableView;
    dsTruckSched: TDataSource;
    qryTruckSched: TADOQuery;
    tvTruckScheduleJobID: TcxGridDBColumn;
    tvTruckScheduleJobNum: TcxGridDBColumn;
    tvTruckScheduleContractor: TcxGridDBColumn;
    tvTruckScheduleJob_Name: TcxGridDBColumn;
    tvTruckScheduleJob_Location: TcxGridDBColumn;
    tvTruckScheduleDelivery_Comments: TcxGridDBColumn;
    tvTruckScheduleLF_Size_Final: TcxGridDBColumn;
    tvTruckScheduleStreet_Num: TcxGridDBColumn;
    tvTruckScheduleStreet_Name: TcxGridDBColumn;
    tvTruckScheduleOfficePhone: TcxGridDBColumn;
    tvTruckScheduleCellPhone: TcxGridDBColumn;
    tvTruckScheduletr_Shift: TcxGridDBColumn;
    tvTruckScheduletr_Rout: TcxGridDBColumn;
    tvTruckScheduletr_Truck: TcxGridDBColumn;
    tvTruckScheduletr_Stop: TcxGridDBColumn;
    tvTruckScheduletr_DepartureTime: TcxGridDBColumn;
    tvTruckScheduletr_OnsiteTime: TcxGridDBColumn;
    tvTruckScheduletr_CKatDel: TcxGridDBColumn;
    tvTruckScheduletr_Driver: TcxGridDBColumn;
    tvTruckScheduletr_Helper1: TcxGridDBColumn;
    tvTruckScheduletr_Helper2: TcxGridDBColumn;
    tvTruckSchedulePlanned_Install_Date: TcxGridDBColumn;
    tvTruckScheduleCommitted_Delivery_Date: TcxGridDBColumn;
    dsDriver: TDataSource;
    qryDriver: TADOQuery;
    tvTruckSchedulePart: TcxGridDBColumn;
    tvTruckScheduleSales_Class: TcxGridDBColumn;
    tvTruckScheduleSales_Initial: TcxGridDBColumn;
    tvTruckScheduleProjectSuper: TcxGridDBColumn;
    dsHelper: TDataSource;
    qryHelper: TADOQuery;
    dsOCone: TDataSource;
    qryOCone: TADOQuery;
    dsAide: TDataSource;
    qryAide: TADOQuery;
    tvDeliverytr_CKatDel: TcxGridDBColumn;
    tvTruckScheduleSite_Ready_Date: TcxGridDBColumn;
    tvTruckScheduleMfg_Start: TcxGridDBColumn;
    dsContractor: TDataSource;
    qryContractor: TADOQuery;
    dsCS: TDataSource;
    qryCS: TADOQuery;
    qryInstall: TADOQuery;
    dsInstall: TDataSource;
    tvTruckScheduleMasterSchedule_Comment: TcxGridDBColumn;
    tvTruckScheduleFull_Address: TcxGridDBColumn;
    tvDeliveryCabMfg_Missing_Comments: TcxGridDBColumn;
    dsPartsList: TDataSource;
    qryPartsList: TADOQuery;
    dsSearch2: TDataSource;
    qrySearch2: TADOQuery;
    dsSearch3: TDataSource;
    qrySearch3: TADOQuery;
    tvDeliveryCabPL_Missing_Comments: TcxGridDBColumn;
    dsUnionDel: TDataSource;
    qryUnionDel: TADOQuery;
    tvDeliverySC: TcxGridDBTableView;
    tvDeliverySCID: TcxGridDBColumn;
    tvDeliverySCJobNum: TcxGridDBColumn;
    tvDeliverySCPart: TcxGridDBColumn;
    tvDeliverySCJob_Name: TcxGridDBColumn;
    tvDeliverySCJob_Location: TcxGridDBColumn;
    tvDeliverySCSales_Initial: TcxGridDBColumn;
    tvDeliverySCCommitted_Delivery_Date: TcxGridDBColumn;
    tvDeliverySCSite_Ready_Date: TcxGridDBColumn;
    tvDeliverySCCommitted_CabInstall: TcxGridDBColumn;
    tvDeliverySCPlanned_Install_Date: TcxGridDBColumn;
    tvDeliverySCShipped: TcxGridDBColumn;
    tvDeliverySCMfg_Start: TcxGridDBColumn;
    tvDeliverySCSales_Class: TcxGridDBColumn;
    tvDeliverySCStreet_Num: TcxGridDBColumn;
    tvDeliverySCStreet_Name: TcxGridDBColumn;
    tvDeliverySCtr_Driver: TcxGridDBColumn;
    tvDeliverySCDelivery_Comments: TcxGridDBColumn;
    tvDeliverySCMasterSchedule_Comment: TcxGridDBColumn;
    tvDeliveryCheck: TcxGridDBColumn;
    tvDeliveryFFM_ExportDate: TcxGridDBColumn;
    tvDeliveryFFM_ExportBy: TcxGridDBColumn;
    tvDeliveryZip: TcxGridDBColumn;
    tvExport: TcxGridDBTableView;
    dsExport: TDataSource;
    qryExport: TADOQuery;
    tvExportID: TcxGridDBColumn;
    tvExportJobID: TcxGridDBColumn;
    tvExportJobType: TcxGridDBColumn;
    tvExportJobName: TcxGridDBColumn;
    tvExportDescription: TcxGridDBColumn;
    tvExportTimeZone: TcxGridDBColumn;
    tvExportScheduledStartDateTime: TcxGridDBColumn;
    tvExportSendJobtoMobileDevice: TcxGridDBColumn;
    tvExportAssignedTo: TcxGridDBColumn;
    tvExportStreetAddress: TcxGridDBColumn;
    tvExportCity: TcxGridDBColumn;
    tvExportState: TcxGridDBColumn;
    tvExportZip: TcxGridDBColumn;
    tvExportContactName: TcxGridDBColumn;
    tvExportContactPhone: TcxGridDBColumn;
    tvExportImportDate: TcxGridDBColumn;
    tvExportImportBy: TcxGridDBColumn;
    tvExportApt_Suite: TcxGridDBColumn;
    tvExportDuration: TcxGridDBColumn;
    tvExportPriority: TcxGridDBColumn;
    tvExportLocationName: TcxGridDBColumn;
    tvExportLocationReferenceNumber: TcxGridDBColumn;
    tvExportCountry: TcxGridDBColumn;
    tvExportlatitude: TcxGridDBColumn;
    tvExportLongitude: TcxGridDBColumn;
    tvExportColumn1: TcxGridDBColumn;
    dsWorkorders1: TDataSource;
    qryWorkorders1: TADOQuery;
    tvDeliverywonum: TcxGridDBColumn;
    dsCategory: TDataSource;
    qryCategory: TADOQuery;
    dsWoodType: TDataSource;
    qryWoodType: TADOQuery;
    dsFinishColor: TDataSource;
    qryFinishColor: TADOQuery;
    dsFinishType: TDataSource;
    qryFinishType: TADOQuery;
    tvTruckSchedulewonum: TcxGridDBColumn;
    dsWorkorders2: TDataSource;
    qryWorkorders2: TADOQuery;
    tvTruckScheduleShipped: TcxGridDBColumn;
    tvDeliveryCompleted: TcxGridDBColumn;
    tvDeliveryOrig_InstallCrew: TcxGridDBColumn;
    tvDeliveryFull_Address: TcxGridDBColumn;
    tvDeliveryGreen_Folder_Completed: TcxGridDBColumn;
    tvTruckScheduleMiles_From_Shop: TcxGridDBColumn;
    qryOwner: TADOQuery;
    dsOwner: TDataSource;
    dsBuyer: TDataSource;
    qryBuyer: TADOQuery;
    qryDesigner: TADOQuery;
    dsDesigner: TDataSource;
    tvTruckScheduleTruckSchedID: TcxGridDBColumn;
    spUpdateWODeliveryStages: TADOStoredProc;
    tvDeliveryServices: TcxGridDBColumn;
    tvTruckScheduleServices: TcxGridDBColumn;
    cxStyle6: TcxStyle;
    cxLookAndFeelController1: TcxLookAndFeelController;
    tvDeliveryNextFollowUp: TcxGridDBColumn;
    tvDeliveryJobSiteClosed: TcxGridDBColumn;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid2: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton4: TToolButton;
    btnReinstate: TToolButton;
    ToolButton5: TToolButton;
    btnToggleDataSets: TToolButton;
    ToolButton7: TToolButton;
    btnExport: TToolButton;
    ToolButton8: TToolButton;
    GroupBox1: TGroupBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    RadioButton3: TRadioButton;
    RadioButton4: TRadioButton;
    RadioButton5: TRadioButton;
    cbJobType: TcxComboBox;
    styClosed: TcxStyle;
    styOpen: TcxStyle;
    tvDeliveryClosureLoggedInDate: TcxGridDBColumn;
    tvDeliveryClosureLoggedInBy: TcxGridDBColumn;
    tvDeliveryClosureComments: TcxGridDBColumn;
    tvDeliveryClosurePriority: TcxGridDBColumn;
    tvDeliveryMfg7DaysOut: TcxGridDBColumn;
    Modules1: TMenuItem;
    InstallEmployees1: TMenuItem;
    btnPickUpSchedule: TButton;
    tvTruckSchedulePONum: TcxGridDBColumn;
    tvTruckScheduleTruckScheduleID: TcxGridDBColumn;
    tvTruckScheduleSplitCount: TcxGridDBColumn;
    tvTruckScheduleProductLine: TcxGridDBColumn;
    tvTruckScheduleCompleteBy: TcxGridDBColumn;
    tvTruckScheduleCompleteDate: TcxGridDBColumn;
    tvDeliveryScheduledTemplateDate: TcxGridDBColumn;
    tvTruckScheduleConstruction_Type: TcxGridDBColumn;
    qryTwoDays: TADODataSet;
    tvTruckScheduleLunchTime: TcxGridDBColumn;
    tvTruckScheduleLeaveJobTime: TcxGridDBColumn;
    tvDeliveryMarketingName: TcxGridDBColumn;
    tvDeliveryProjectName: TcxGridDBColumn;
    tvDeliveryPlan: TcxGridDBColumn;
    pmAddress: TPopupMenu;
    CopyAddress1: TMenuItem;
    tvTruckScheduleNumOfCabs: TcxGridDBColumn;
    tvDeliveryNoOfCabs: TcxGridDBColumn;
    tvFieldMeasure: TcxGridDBTableView;
    btnUploadDocs: TButton;
    datFieldMeasures: TADODataSet;
    dsFieldMeasures: TDataSource;
    tvFieldMeasureJobID: TcxGridDBColumn;
    tvFieldMeasureReadyForMeasure: TcxGridDBColumn;
    tvFieldMeasureReadyForMeasureDate: TcxGridDBColumn;
    tvFieldMeasureReadyForMeasureBy: TcxGridDBColumn;
    tvFieldMeasureScheduledForMeasureDate: TcxGridDBColumn;
    tvFieldMeasureFirstMeasureCompletedDate: TcxGridDBColumn;
    tvFieldMeasureSecondMeasureNeeded: TcxGridDBColumn;
    tvFieldMeasureSecondScheduledMeasureDate: TcxGridDBColumn;
    tvFieldMeasureSecondMeasureCompletedDate: TcxGridDBColumn;
    tvFieldMeasureJobNum: TcxGridDBColumn;
    tvFieldMeasurePart: TcxGridDBColumn;
    tvFieldMeasureContractor: TcxGridDBColumn;
    tvFieldMeasureJob_Name: TcxGridDBColumn;
    tvFieldMeasureStreet_Num: TcxGridDBColumn;
    tvFieldMeasureStreet_Name: TcxGridDBColumn;
    tvFieldMeasureJob_Location: TcxGridDBColumn;
    tvFieldMeasureLF_SIZE: TcxGridDBColumn;
    tvFieldMeasureSales_Initial: TcxGridDBColumn;
    tvFieldMeasureFinalFieldMeasure: TcxGridDBColumn;
    tvFieldMeasureRole_JobSuper: TcxGridDBColumn;
    tvFieldMeasureName: TcxGridDBColumn;
    tvFieldMeasurePhone: TcxGridDBColumn;
    tvFieldMeasureEmail: TcxGridDBColumn;
    tvFieldMeasureStage: TcxGridDBColumn;
    tvFieldMeasureReadyForSecondMeasure: TcxGridDBColumn;
    tvFieldMeasureNextFollowUpDate: TcxGridDBColumn;
    tvFieldMeasureFollowUpComment: TcxGridDBColumn;
    qryAssignedTo: TADODataSet;
    dsAssignedTo: TDataSource;
    IdSMTP1: TIdSMTP;
    IdMessage1: TIdMessage;
    qryGetSalesRepEmail: TADODataSet;
    qryGetUserEmail: TADODataSet;
    procedure tvDeliveryCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvDeliveryDblClick(Sender: TObject);
    procedure tvDeliveryEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnReinstateClick(Sender: TObject);
    procedure btnUpdateClick(Sender: TObject);
    procedure tvDeliveryDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure qrySiteReadyAfterInsert(DataSet: TDataSet);
    procedure qryCommittedDelAfterInsert(DataSet: TDataSet);
    procedure btnToggleDataSetsClick(Sender: TObject);
    procedure tvDeliveryCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure btnExportClick(Sender: TObject);
    procedure tvDeliverySite_Ready_DateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvDeliveryplanned_install_dateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvDeliveryMfg_StartStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure DoorOrders1Click(Sender: TObject);
    procedure CompletionScorecard1Click(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
    procedure RadioButton3Click(Sender: TObject);
    procedure RadioButton4Click(Sender: TObject);
    procedure RadioButton5Click(Sender: TObject);
    procedure tvTruckScheduleDblClick(Sender: TObject);
    procedure tvTruckScheduleEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure PCTResetGrid2Click(Sender: TObject);
    procedure tvDeliverySCCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvDeliverySCEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvDeliverySCDblClick(Sender: TObject);
    procedure btnExportToFFMClick(Sender: TObject);
    procedure tvExportJobIDGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure LoadData;
    procedure cbJobTypePropertiesEditValueChanged(Sender: TObject);
    procedure tvDeliverywonumGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure tvTruckSchedulewonumGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvTruckSchedulePlanned_Install_DateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvTruckScheduleJobNumCustomDrawHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure tvDeliveryServicesStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvDeliveryCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvDeliveryJobSiteClosedStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure InstallEmployees1Click(Sender: TObject);
    procedure btnPickUpScheduleClick(Sender: TObject);
    procedure tvTruckScheduleProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure CopyAddress1Click(Sender: TObject);
    procedure datFieldMeasuresBeforePost(DataSet: TDataSet);
    procedure btnUploadDocsClick(Sender: TObject);
    procedure tvFieldMeasureCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure datFieldMeasuresNewRecord(DataSet: TDataSet);
    procedure tvFieldMeasureCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvFieldMeasureEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tvFieldMeasureDblClick(Sender: TObject);
  private
    FClosureJobID: String;
    FJobID: integer;
    procedure SendMeasureCompleteEmail(const aJobNum, aJobName, aSalesRep: String);
    procedure ConfigureSMTPForIPRelay;
    function GetSalesRepEmail(aSalesRep: String): String;
    function GetUserEmail(aUserID: String): String;
    { Private declarations }
  public
    { Public declarations }
    FBarCodePrinter: String;
    FWorkOrderPrinter: String;
    dtNewDateOut: TDateTime;
    dtTwoDaysOut : TDateTime;
    qryPost: TADOQuery;
    FieldA, sJobNumFull, sJobID, sStreetNum, sStreetName, sLocation, sReinstateID, sClass, sFilter, sContractor, sCallType, sCall : String;
    dtLastChangeDateSR: TDateTime;
    dtLastChangeDateCD: TDateTime;
    bLoadAllRecords, bDriver, bDelivery, bPunchList : boolean;
  end;

var
  frmDeliverySchedule: TfrmDeliverySchedule;

const
  Host = 'precisioncabinets-com.mail.protection.outlook.com';
  Port = '25';

implementation

uses
  udmDeliverySchedule, udmGasBinder, ugasbinder, uGridOperations, ufrmFindAddress,
  ufrmPickUpScheduleDEF, ufrmReinstateAdd, ufrmReinstateDataEntry,
  ufrmDeliverySchedDataEntry, ufrmDeliverySchedWo, ufrmShippedReport, ufrmUploadDocs,
  ufrmSalesMeasureDEF;

{$R *.dfm}

procedure TfrmDeliverySchedule.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if datFieldMeasures.State in dsEditModes then datFieldMeasures.Post;
end;

procedure TfrmDeliverySchedule.FormCreate(Sender: TObject);
begin
  FormRev := '3.6z';
  inherited;
  TdxVisualRefinements.Reset;
  WindowState := wsMaximized;
end;

procedure TfrmDeliverySchedule.FormShow(Sender: TObject);
var
  iniFile : TIniFile;
  iniFileName : String;
begin
  inherited;
  iniFileName := ExtractFilePath(Application.ExeName) + ExtractFileName(Application.ExeName);
  iniFileName := ChangeFileExt(iniFileName, '.ini');

  if FileExists(iniFileName) then
  begin
    iniFile := TiniFile.Create(iniFileName);
    FWorkOrderPrinter := iniFile.ReadString('Printers','WorkOrder','Error');
    FBarCodePrinter := iniFile.ReadString('Printers','BarCode','Error');
    iniFile.Free;
  end;

  tvDeliveryJobSiteClosed.Visible := False;

  tvFieldMeasure.DataController.Filter.BeginUpdate;
  try
    tvFieldMeasure.DataController.Filter.Root.Clear;
    tvFieldMeasure.DataController.Filter.Root.AddItem(tvFieldMeasureStage, foNotEqual, '3-Field Measure Complete','3-Field Measure Complete');
    tvFieldMeasure.DataController.Filter.Root.AddItem(tvFieldMeasureStage, foNotEqual, '4-Complete','4-Complete');
  finally
    tvFieldMeasure.DataController.Filter.Active := True;
    tvFieldMeasure.DataController.Filter.EndUpdate;
  end;
  SaveGridToRegistry(tvFieldMeasure);

  cxTabControl1Change(self);

  qryTwoDays.Close;
  qryTwoDays.Open;
  if qryTwoDays.RecordCount = 1 then
  begin
    dtTwoDaysOut := qryTwoDays.FieldByName('CalendarDays').AsDateTime;
  end;
  qryTwoDays.Close;
end;

function TfrmDeliverySchedule.GetSalesRepEmail(aSalesRep: String): String;
begin
  Result := '';
  qryGetSalesRepEmail.Close;
  qryGetSalesRepEmail.Parameters.ParamByName('SalesRep').Value := aSalesRep;
  qryGetSalesRepEmail.Open;
  if qryGetSalesRepEmail.RecordCount = 1 then
    Result := qryGetSalesRepEmail.FieldByName('Email').AsString;
  qryGetSalesRepEmail.Close;
end;

function TfrmDeliverySchedule.GetUserEmail(aUserID: String): String;
begin
  Result := '';
  qryGetUserEmail.Close;
  qryGetUserEmail.Parameters.ParamByName('UserID').Value := aUserID;
  qryGetUserEmail.Open;
  if qryGetUserEmail.RecordCount = 1 then
    Result := qryGetUserEmail.FieldByName('Email').AsString;
  qryGetUserEmail.Close;
end;

procedure TfrmDeliverySchedule.btnToggleDataSetsClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor:= crSQLWait;
  if bLoadAllRecords = True then
  begin
    with qryGrid do
    begin
      Close;
      sql.Clear;
      sql.Add
        {$region 'SQL'}
        ('DECLARE @DATE DATETIME '+
        '  '+
        'SET @DATE = DATEADD(dd,-120,GETDATE()) '+
        '  '+
        'SELECT DelInstView.ID '+
        '	,DelInstView.jobnum '+
        '	,DelInstView.part '+
        '	,sales_class '+
        '	,contractor '+
        '	,job_name '+
        '	,job_location '+
        '	,Committed_Delivery_Date AS planned_ship_Date_byWeek '+
        '	,planned_install_date '+
        '	,Installed '+
        '	,InstallCrew '+
        '	,lf_size_final '+
        '	,Driver '+
        '	,DelInstView.comments '+
        '	,delivery_comments '+
        '	,jobsitecomments '+
        '	,Incomplete_Delivery '+
        '	,Incomplete_Delivery_Comments '+
        '	,InstallComments '+
        '	,ProjectSuper '+
        '	,OfficePhone '+
        '	,CellPhone '+
        '	,sales_Initial '+
        '	,Region '+
        '	,Finish_type '+
        '	,Shipped '+
        '	,StreetAdress '+
        '	,Construction_Type '+
        '	,Miles_From_Shop '+
        '	,Full_Address '+
        '	,Finalized_Sales '+
        '	,Finalized_Sales_Amount '+
        '	,Committed_Delivery_Date '+
        '	,Site_Ready_Date '+
        '	,Wood_Type_Final '+
        '	,street_num '+
        '	,street_name '+
        '	,SuitePOBox '+
        '	,MasterSchedule_Comment '+
        '	,Orig_InstallCrew '+
        '	,Installed '+
        '	,PreBill_Sent '+
        '	,DelInstView.JobID '+
        '	,MfgStage '+
        '	,Mfg_Start '+
        '	,Mfg_Days '+
        '	,Mfg_Complete '+
        '	,pd_DaysStartCommit '+
        '	,Committed_Delivery_Qualifier '+
        '	,Delivery_Missing_LoggedInBy '+
        '	,Delivery_Missing_LoggedInDate '+
        '	,Shipped_Complete '+
        '	,Missing_Items '+
        '	,Missing_Comments '+
        '	,Closed_by_Delivery '+
        '	,Delivery_Complete '+
        '	,Closed_by_Mfg '+
        '	,DelInst_SentToCS '+
        '	,Committed_CabInstall '+
        '	,DeliveryStage '+
        '	,Punch_Del_Complete '+
        '	,Punch_Del_CompleteDate '+
        '	,ComDel_Confirmed '+
        '	,Three_Week_Call '+
        '	,Two_Week_Call '+
        '	,One_Week_Call '+
        '	,Two_Day_Call '+
        '	,Email '+
        '	,tr_CKatDel '+
        '	,tr_Driver '+
        '	,Completed '+
        '	,services '+
        '	,ClosureLoggedInDate '+
        '	,ClosureLoggedInBy '+
        '	,JobSiteClosed '+
        '	,ClosureComments '+
        '	,ClosurePriority '+
        '	,CASE  '+
        '		WHEN Mfg_7_DaysOut > Site_Ready_Date THEN Mfg_7_DaysOut  '+
        '		ELSE Site_Ready_Date  '+
        '		END AS EarliestDelvDate '+
        ',CASE '+
        '  WHEN Punch_Del_CommitDate <= GETDATE() AND Committed_CabInstall IS NOT NULL AND InstallScorecardDate IS NULL AND Punch_Del_CompleteDate IS NULL AND CabInstall_Complete LIKE ''No'' THEN ''5 - Punchlist to Ship'' '+
        '  WHEN Committed_Delivery_Date <= GETDATE() AND shipped IS NULL THEN ''5 - Jobs/Workorders to Ship'' '+
        '  WHEN Committed_Delivery_Date <= (SELECT MAX(CalendarDays) FROM (SELECT TOP 2 CalendarDays FROM Calendar WHERE OfficeWorkdays = ''Workday'' AND Calendardays >= GETDATE()) AS C) THEN ''4 - Two Days Prior To Committed Delivery Date'' '+
        '  WHEN DATEDIFF(week, GETDATE(), Committed_Delivery_Date) = 3 THEN ''1 - Three Weeks Prior To Committed Delivery Date'' '+
        '  WHEN DATEDIFF(week, GETDATE(), Committed_Delivery_Date) = 2 THEN ''2 - Two Weeks Prior To Committed Delivery Date'' '+
        '  WHEN DATEDIFF(week, GETDATE(), Committed_Delivery_Date) = 1 THEN ''3 - One Week Prior To Committed Delivery Date'' '+
        ' END AS DeliveryStageCalc '+
        '	,P.MarketingName '+
        '	,P.ProjectName '+
        '	,PP.[Plan] '+
        '	,NC.[#ofCabs] '+
        'FROM DelInstView '+
        'LEFT OUTER JOIN ( '+
        '	SELECT ID '+
        '		,JobID '+
        '		,LoggedInDate AS ClosureLoggedInDate '+
        '		,LoggedInBy AS ClosureLoggedInBy '+
        '		,JobSiteClosed '+
        '		,Comments AS ClosureComments '+
        '		,Priority AS ClosurePriority '+
        '	FROM dbo.ChangeLog_JobSiteClosures AS MI '+
        '	WHERE (ID =  '+
        '			(SELECT MAX(ID) AS MaxID '+
        '			 FROM dbo.ChangeLog_JobSiteClosures AS M '+
        '			 WHERE (JobID = MI.JobID))) '+
        '	) AS ChangeLog_JobSiteClosures ON ChangeLog_JobSiteClosures.JobID = DelInstView.JobID '+
        ' LEFT OUTER JOIN ProductProjects P ON P.ID = DelInstView.ProjectID '+
        ' LEFT OUTER JOIN PCProductionData PD ON PD.JobID = DelInstView.JobID '+
        ' LEFT OUTER JOIN ProjectPlans PP ON PP.ProjectID = DelInstView.ProjectID AND PP.ID = PD.PlanID '+
        ' LEFT OUTER JOIN dbo._vMfgNoOfCabs AS NC ON NC.JobID = DelInstView.JobID '+
        'WHERE DelInstView.JobNum <> 888 AND Committed_Delivery_Date >= @DATE '+
        '  '+
        'UNION ALL '+
        '  '+
        'SELECT Reinstates.ID '+
        '	,Reinstates.jobnum '+
        '	,Reinstates.part '+
        '	,sales_class '+
        '	,contractor '+
        '	,job_name '+
        '	,job_location '+
        '	,Committed_Delivery_Date AS planned_ship_Date_byWeek '+
        '	,planned_install_date '+
        '	,Installed '+
        '	,InstallCrew '+
        '	,lf_size_final '+
        '	,Driver '+
        '	,Reinstates.comments '+
        '	,delivery_comments '+
        '	,jobsitecomments '+
        '	,Incomplete_Delivery '+
        '	,Incomplete_Delivery_Comments '+
        '	,InstallComments '+
        '	,ProjectSuper '+
        '	,OfficePhone '+
        '	,CellPhone '+
        '	,sales_Initial '+
        '	,Region '+
        '	,Finish_type '+
        '	,Shipped '+
        '	,StreetAdress '+
        '	,Construction_Type '+
        '	,Miles_From_Shop '+
        '	,Full_Address '+
        '	,Finalized_Sales '+
        '	,Finalized_Sales_Amount '+
        '	,Committed_Delivery_Date '+
        '	,Site_Ready_Date '+
        '	,Wood_Type_Final '+
        '	,street_num '+
        '	,street_name '+
        '	,SuitePOBox '+
        '	,MasterSchedule_Comment '+
        '	,Orig_InstallCrew '+
        '	,Installed '+
        '	,PreBill_Sent '+
        '	,Reinstates.JobID '+
        '	,MfgStage '+
        '	,Mfg_Start '+
        '	,Mfg_Days '+
        '	,Mfg_Complete '+
        '	,pd_DaysStartCommit '+
        '	,Committed_Delivery_Qualifier '+
        '	,Delivery_Missing_LoggedInBy '+
        '	,Delivery_Missing_LoggedInDate '+
        '	,Shipped_Complete '+
        '	,Missing_Items '+
        '	,Missing_Comments '+
        '	,Closed_by_Delivery '+
        '	,Delivery_Complete '+
        '	,Closed_by_Mfg '+
        '	,DelInst_SentToCS '+
        '	,Committed_CabInstall '+
        '	,DeliveryStage '+
        '	,Punch_Del_Complete '+
        '	,Punch_Del_CompleteDate '+
        '	,ComDel_Confirmed '+
        '	,Three_Week_Call '+
        '	,Two_Week_Call '+
        '	,One_Week_Call '+
        '	,Two_Day_Call '+
        '	,Email '+
        '	,tr_CKatDel '+
        '	,tr_Driver '+
        '	,Completed '+
        '	,'''' AS services '+
        '	,ClosureLoggedInDate '+
        '	,ClosureLoggedInBy '+
        '	,JobSiteClosed '+
        '	,ClosureComments '+
        '	,ClosurePriority '+
        '	,NULL AS EarliestDelvDate '+
        ' ,CASE '+
        '    WHEN Sales_Class LIKE ''RE'' AND ScheduleRequestApproved IS NULL AND Closed_by_Delivery IS NULL THEN ''0 - Need To Process'' '+
        '    WHEN DATEDIFF(week, GETDATE(), Committed_Delivery_Date) = 3 THEN ''1 - Three Weeks Prior To Committed Delivery Date'' '+
        '    WHEN DATEDIFF(week, GETDATE(), Committed_Delivery_Date) = 2 THEN ''2 - Two Weeks Prior To Committed Delivery Date'' '+
        '    WHEN DATEDIFF(week, GETDATE(), Committed_Delivery_Date) = 1 THEN ''3 - One Week Prior To Committed Delivery Date'' '+
        '    WHEN Committed_Delivery_Date <= (SELECT MAX(CalendarDays) FROM (SELECT TOP 2 CalendarDays FROM Calendar WHERE OfficeWorkdays = ''Workday'' AND Calendardays >= GETDATE()) AS C) THEN ''4 - Two Days Prior To Committed Delivery Date'' '+
        '    WHEN Committed_Delivery_Date <= GETDATE() AND shipped IS NULL THEN ''5 - Jobs/Workorders to Ship'' '+
        '  END AS DeliveryStageCalc '+
        '	,NULL AS MarketingName '+
        '	,NULL AS ProjectName '+
        '	,NULL AS [Plan] '+
        '	,NULL AS [#ofCabs] '+
        'FROM Reinstates '+
        'LEFT OUTER JOIN ( '+
        '	SELECT ID '+
        '		,JobID '+
        '		,LoggedInDate AS ClosureLoggedInDate '+
        '		,LoggedInBy AS ClosureLoggedInBy '+
        '		,JobSiteClosed '+
        '		,Comments AS ClosureComments '+
        '		,Priority AS ClosurePriority '+
        '	FROM dbo.ChangeLog_JobSiteClosures AS MI '+
        '	WHERE (ID =  '+
        '			(SELECT MAX(ID) AS MaxID '+
        '			 FROM dbo.ChangeLog_JobSiteClosures AS M '+
        '			 WHERE (JobID = MI.JobID))) '+
        '	) AS ChangeLog_JobSiteClosures ON ChangeLog_JobSiteClosures.JobID = Reinstates.JobID '+
        'WHERE DelInstView.JobNum <> 888 AND Committed_Delivery_Date >= @DATE '+
        '  '+
        'UNION ALL '+
        '  '+
        'SELECT Workorders_Del_View.ID '+
        '	,Workorders_Del_View.jobnum '+
        '	,Workorders_Del_View.part '+
        '	,sales_class '+
        '	,contractor '+
        '	,job_name '+
        '	,job_location '+
        '	,Committed_Delivery_Date AS planned_ship_Date_byWeek '+
        '	,planned_install_date '+
        '	,Installed '+
        '	,InstallCrew '+
        '	,lf_size_final '+
        '	,Driver '+
        '	,Workorders_Del_View.comments '+
        '	,delivery_comments '+
        '	,jobsitecomments '+
        '	,Incomplete_Delivery '+
        '	,Incomplete_Delivery_Comments '+
        '	,InstallComments '+
        '	,ProjectSuper '+
        '	,OfficePhone '+
        '	,CellPhone '+
        '	,sales_Initial '+
        '	,Region '+
        '	,Finish_type '+
        '	,Shipped '+
        '	,StreetAdress '+
        '	,Construction_Type '+
        '	,Miles_From_Shop '+
        '	,Full_Address '+
        '	,Finalized_Sales '+
        '	,Finalized_Sales_Amount '+
        '	,Committed_Delivery_Date '+
        '	,Site_Ready_Date '+
        '	,Wood_Type_Final '+
        '	,street_num '+
        '	,street_name '+
        '	,SuitePOBox '+
        '	,MasterSchedule_Comment '+
        '	,Orig_InstallCrew '+
        '	,Installed '+
        '	,PreBill_Sent '+
        '	,Workorders_Del_View.JobID '+
        '	,MfgStage '+
        '	,Mfg_Start '+
        '	,Mfg_Days '+
        '	,Mfg_Complete '+
        '	,pd_DaysStartCommit '+
        '	,Committed_Delivery_Qualifier '+
        '	,Delivery_Missing_LoggedInBy '+
        '	,Delivery_Missing_LoggedInDate '+
        '	,Shipped_Complete '+
        '	,Missing_Items '+
        '	,Missing_Comments '+
        '	,Closed_by_Delivery '+
        '	,Delivery_Complete '+
        '	,Closed_by_Mfg '+
        '	,DelInst_SentToCS '+
        '	,Committed_CabInstall '+
        '	,DeliveryStage '+
        '	,Punch_Del_Complete '+
        '	,Punch_Del_CompleteDate '+
        '	,ComDel_Confirmed '+
        '	,Three_Week_Call '+
        '	,Two_Week_Call '+
        '	,One_Week_Call '+
        '	,Two_Day_Call '+
        '	,Email '+
        '	,tr_CKatDel '+
        '	,tr_Driver '+
        '	,Completed '+
        '	,services '+
        '	,ClosureLoggedInDate '+
        '	,ClosureLoggedInBy '+
        '	,JobSiteClosed '+
        '	,ClosureComments '+
        '	,ClosurePriority '+
        '	,NULL AS EarliestDelvDate '+
        '	,DeliveryStage AS DeliveryStageCalc '+
        '	,NULL AS MarketingName '+
        '	,NULL AS ProjetName '+
        '	,NULL AS [Plan] '+
        '	,NULL AS [#ofCabs] '+
        'FROM Workorders_Del_View '+
        'LEFT OUTER JOIN ( '+
        '	SELECT ID '+
        '		,JobID '+
        '		,LoggedInDate AS ClosureLoggedInDate '+
        '		,LoggedInBy AS ClosureLoggedInBy '+
        '		,JobSiteClosed '+
        '		,Comments AS ClosureComments '+
        '		,Priority AS ClosurePriority '+
        '	FROM dbo.ChangeLog_JobSiteClosures AS MI '+
        '	WHERE (ID =  '+
        '			(SELECT MAX(ID) AS MaxID '+
        '			 FROM dbo.ChangeLog_JobSiteClosures AS M '+
        '			 WHERE (JobID = MI.JobID))) '+
        '	) AS ChangeLog_JobSiteClosures ON ChangeLog_JobSiteClosures.JobID = Workorders_Del_View.JobID '+
        'WHERE JobNum <> 888 AND Closed_By_Mfg >= Committed_Delivery_Date '+
        'ORDER BY  '+
        '	Committed_Delivery_Date '+
        '	,jobnum ');
        {$endregion}
      Open;
    end;
    bLoadAllRecords := False;
  end
  else
  begin
    with qryGrid do
    begin
      Close;
      sql.Clear;
      sql.Add
        {$region 'SQL'}
        (
';WITH LatestClosure AS '+
'(SELECT '+
'    JobID, '+
'    LoggedInDate AS ClosureLoggedInDate, '+
'    LoggedInBy   AS ClosureLoggedInBy, '+
'    JobSiteClosed, '+
'    Comments     AS ClosureComments, '+
'    Priority     AS ClosurePriority, '+
'    ROW_NUMBER() OVER (PARTITION BY JobID ORDER BY ID DESC) AS RN '+
'FROM dbo.ChangeLog_JobSiteClosures), '+
'BaseData AS '+
'(SELECT '+
'    DIV.ID, '+
'    DIV.jobnum, '+
'    DIV.part, '+
'    DIV.sales_class, '+
'    DIV.contractor, '+
'    DIV.job_name, '+
'    DIV.job_location, '+
'    DIV.Committed_Delivery_Date AS planned_ship_Date_byWeek, '+
'    DIV.planned_install_date, '+
'    DIV.Installed, '+
'    DIV.InstallCrew, '+
'    DIV.lf_size_final, '+
'    DIV.Driver, '+
'    DIV.comments, '+
'    DIV.delivery_comments, '+
'    DIV.jobsitecomments, '+
'    DIV.Incomplete_Delivery, '+
'    DIV.Incomplete_Delivery_Comments, '+
'    DIV.InstallComments, '+
'    DIV.ProjectSuper, '+
'    DIV.OfficePhone, '+
'    DIV.CellPhone, '+
'    DIV.sales_Initial, '+
'    DIV.Region, '+
'    DIV.Finish_type, '+
'    DIV.Shipped, '+
'    DIV.StreetAdress, '+
'    DIV.Construction_Type, '+
'    DIV.Miles_From_Shop, '+
'    DIV.Full_Address, '+
'    DIV.Finalized_Sales, '+
'    DIV.Finalized_Sales_Amount, '+
'    DIV.Committed_Delivery_Date, '+
'    DIV.Site_Ready_Date, '+
'    DIV.Wood_Type_Final, '+
'    DIV.street_num, '+
'    DIV.street_name, '+
'    DIV.SuitePOBox, '+
'    DIV.MasterSchedule_Comment, '+
'    DIV.Orig_InstallCrew, '+
'    DIV.Installed AS Installed2, '+
'    DIV.PreBill_Sent, '+
'    DIV.JobID, '+
'    DIV.MfgStage, '+
'    DIV.Mfg_Start, '+
'    DIV.Mfg_Days, '+
'    DIV.Mfg_Complete, '+
'    DIV.pd_DaysStartCommit, '+
'    DIV.Committed_Delivery_Qualifier, '+
'    DIV.Delivery_Missing_LoggedInBy, '+
'    DIV.Delivery_Missing_LoggedInDate, '+
'    DIV.Shipped_Complete, '+
'    DIV.Missing_Items, '+
'    DIV.Missing_Comments, '+
'    DIV.Closed_by_Delivery, '+
'    DIV.Delivery_Complete, '+
'    DIV.Closed_by_Mfg, '+
'    DIV.DelInst_SentToCS, '+
'    DIV.Committed_CabInstall, '+
'    DIV.DeliveryStage, '+
'    DIV.Punch_Del_Complete, '+
'    DIV.Punch_Del_CompleteDate, '+
'    DIV.ComDel_Confirmed, '+
'    DIV.Three_Week_Call, '+
'    DIV.Two_Week_Call, '+
'    DIV.One_Week_Call, '+
'    DIV.Two_Day_Call, '+
'    DIV.Email, '+
'    DIV.tr_CKatDel, '+
'    DIV.tr_Driver, '+
'    DIV.Completed, '+
'    DIV.services, '+
'    CASE '+
'        WHEN DIV.Mfg_7_DaysOut > DIV.Site_Ready_Date '+
'            THEN DIV.Mfg_7_DaysOut '+
'        ELSE DIV.Site_Ready_Date '+
'    END AS EarliestDelvDate, '+
'    P.MarketingName, '+
'    P.ProjectName, '+
'    PP.[Plan], '+
'    NC.[#ofCabs] '+
'FROM DelInstView DIV '+
'LEFT JOIN ProductProjects P '+
'    ON P.ID = DIV.ProjectID '+
'LEFT JOIN PCProductionData PD '+
'    ON PD.JobID = DIV.JobID '+
'LEFT JOIN ProjectPlans PP '+
'    ON PP.ProjectID = DIV.ProjectID '+
'    AND PP.ID = PD.PlanID '+
'LEFT JOIN dbo._vMfgNoOfCabs NC '+
'    ON NC.JobID = DIV.JobID '+
' '+
'UNION ALL '+
'SELECT '+
'    R.ID, '+
'    R.jobnum, '+
'    R.part, '+
'    R.sales_class, '+
'    R.contractor, '+
'    R.job_name, '+
'    R.job_location, '+
'    R.Committed_Delivery_Date, '+
'    R.planned_install_date, '+
'    R.Installed, '+
'    R.InstallCrew, '+
'    R.lf_size_final, '+
'    R.Driver, '+
'    R.comments, '+
'    R.delivery_comments, '+
'    R.jobsitecomments, '+
'    R.Incomplete_Delivery, '+
'    R.Incomplete_Delivery_Comments, '+
'    R.InstallComments, '+
'    R.ProjectSuper, '+
'    R.OfficePhone, '+
'    R.CellPhone, '+
'    R.sales_Initial, '+
'    R.Region, '+
'    R.Finish_type, '+
'    R.Shipped, '+
'    R.StreetAdress, '+
'    R.Construction_Type, '+
'    R.Miles_From_Shop, '+
'    R.Full_Address, '+
'    R.Finalized_Sales, '+
'    R.Finalized_Sales_Amount, '+
'    R.Committed_Delivery_Date, '+
'    R.Site_Ready_Date, '+
'    R.Wood_Type_Final, '+
'    R.street_num, '+
'    R.street_name, '+
'    R.SuitePOBox, '+
'    R.MasterSchedule_Comment, '+
'    R.Orig_InstallCrew, '+
'    R.Installed, '+
'    R.PreBill_Sent, '+
'    R.JobID, '+
'    R.MfgStage, '+
'    R.Mfg_Start, '+
'    R.Mfg_Days, '+
'    R.Mfg_Complete, '+
'    R.pd_DaysStartCommit, '+
'    R.Committed_Delivery_Qualifier, '+
'    R.Delivery_Missing_LoggedInBy, '+
'    R.Delivery_Missing_LoggedInDate, '+
'    R.Shipped_Complete, '+
'    R.Missing_Items, '+
'    R.Missing_Comments, '+
'    R.Closed_by_Delivery, '+
'    R.Delivery_Complete, '+
'    R.Closed_by_Mfg, '+
'    R.DelInst_SentToCS, '+
'    R.Committed_CabInstall, '+
'    R.DeliveryStage, '+
'    R.Punch_Del_Complete, '+
'    R.Punch_Del_CompleteDate, '+
'    R.ComDel_Confirmed, '+
'    R.Three_Week_Call, '+
'    R.Two_Week_Call, '+
'    R.One_Week_Call, '+
'    R.Two_Day_Call, '+
'    R.Email, '+
'    R.tr_CKatDel, '+
'    R.tr_Driver, '+
'    R.Completed, '+
'    '''' AS services, '+
'    CAST(NULL AS DATETIME) AS EarliestDelvDate, '+
'    CAST(NULL AS VARCHAR(200)) AS MarketingName, '+
'    CAST(NULL AS VARCHAR(200)) AS ProjectName, '+
'    CAST(NULL AS VARCHAR(200)) AS [Plan], '+
'    CAST(NULL AS INT) AS [#ofCabs] '+
'FROM Reinstates R '+
'UNION ALL '+
'SELECT '+
'    W.ID, '+
'    W.jobnum, '+
'    W.part, '+
'    W.sales_class, '+
'    W.contractor, '+
'    W.job_name, '+
'    W.job_location, '+
'    W.Committed_Delivery_Date, '+
'    W.planned_install_date, '+
'    W.Installed, '+
'    W.InstallCrew, '+
'    W.lf_size_final, '+
'    W.Driver, '+
'    W.comments, '+
'    W.delivery_comments, '+
'    W.jobsitecomments, '+
'    W.Incomplete_Delivery, '+
'    W.Incomplete_Delivery_Comments, '+
'    W.InstallComments, '+
'    W.ProjectSuper, '+
'    W.OfficePhone, '+
'    W.CellPhone, '+
'    W.sales_Initial, '+
'    W.Region, '+
'    W.Finish_type, '+
'    W.Shipped, '+
'    W.StreetAdress, '+
'    W.Construction_Type, '+
'    W.Miles_From_Shop, '+
'    W.Full_Address, '+
'    W.Finalized_Sales, '+
'    W.Finalized_Sales_Amount, '+
'    W.Committed_Delivery_Date, '+
'    W.Site_Ready_Date, '+
'    W.Wood_Type_Final, '+
'    W.street_num, '+
'    W.street_name, '+
'    W.SuitePOBox, '+
'    W.MasterSchedule_Comment, '+
'    W.Orig_InstallCrew, '+
'    W.Installed, '+
'    W.PreBill_Sent, '+
'    W.JobID, '+
'    W.MfgStage, '+
'    W.Mfg_Start, '+
'    W.Mfg_Days, '+
'    W.Mfg_Complete, '+
'    W.pd_DaysStartCommit, '+
'    W.Committed_Delivery_Qualifier, '+
'    W.Delivery_Missing_LoggedInBy, '+
'    W.Delivery_Missing_LoggedInDate, '+
'    W.Shipped_Complete, '+
'    W.Missing_Items, '+
'    W.Missing_Comments, '+
'    W.Closed_by_Delivery, '+
'    W.Delivery_Complete, '+
'    W.Closed_by_Mfg, '+
'    W.DelInst_SentToCS, '+
'    W.Committed_CabInstall, '+
'    W.DeliveryStage, '+
'    W.Punch_Del_Complete, '+
'    W.Punch_Del_CompleteDate, '+
'    W.ComDel_Confirmed, '+
'    W.Three_Week_Call, '+
'    W.Two_Week_Call, '+
'    W.One_Week_Call, '+
'    W.Two_Day_Call, '+
'    W.Email, '+
'    W.tr_CKatDel, '+
'    W.tr_Driver, '+
'    W.Completed, '+
'    W.services, '+
'    CAST(NULL AS DATETIME) AS EarliestDelvDate, '+
'    CAST(NULL AS VARCHAR(200)) AS MarketingName, '+
'    CAST(NULL AS VARCHAR(200)) AS ProjectName, '+
'    CAST(NULL AS VARCHAR(200)) AS [Plan], '+
'    CAST(NULL AS INT) AS [#ofCabs] '+
'FROM Workorders_Del_View W '+
') '+
'SELECT '+
'    B.*, '+
'    LC.ClosureLoggedInDate, '+
'    LC.ClosureLoggedInBy, '+
'    LC.JobSiteClosed, '+
'    LC.ClosureComments, '+
'    LC.ClosurePriority '+
'FROM BaseData B '+
'    LEFT JOIN LatestClosure LC ON LC.JobID = B.JobID AND LC.RN = 1 '+
'ORDER BY '+
'    B.Committed_Delivery_Date, '+
'    B.jobnum; '        );

//        ('SELECT DelInstView.ID '+
//        '	,DelInstView.jobnum '+
//        '	,DelInstView.part '+
//        '	,sales_class '+
//        '	,contractor '+
//        '	,job_name '+
//        '	,job_location '+
//        '	,Committed_Delivery_Date AS planned_ship_Date_byWeek '+
//        '	,planned_install_date '+
//        '	,Installed '+
//        '	,InstallCrew '+
//        '	,lf_size_final '+
//        '	,Driver '+
//        '	,DelInstView.comments '+
//        '	,delivery_comments '+
//        '	,jobsitecomments '+
//        '	,Incomplete_Delivery '+
//        '	,Incomplete_Delivery_Comments '+
//        '	,InstallComments '+
//        '	,ProjectSuper '+
//        '	,OfficePhone '+
//        '	,CellPhone '+
//        '	,sales_Initial '+
//        '	,Region '+
//        '	,Finish_type '+
//        '	,Shipped '+
//        '	,StreetAdress '+
//        '	,Construction_Type '+
//        '	,Miles_From_Shop '+
//        '	,Full_Address '+
//        '	,Finalized_Sales '+
//        '	,Finalized_Sales_Amount '+
//        '	,Committed_Delivery_Date '+
//        '	,Site_Ready_Date '+
//        '	,Wood_Type_Final '+
//        '	,street_num '+
//        '	,street_name '+
//        '	,SuitePOBox '+
//        '	,MasterSchedule_Comment '+
//        '	,Orig_InstallCrew '+
//        '	,Installed '+
//        '	,PreBill_Sent '+
//        '	,DelInstView.JobID '+
//        '	,MfgStage '+
//        '	,Mfg_Start '+
//        '	,Mfg_Days '+
//        '	,Mfg_Complete '+
//        '	,pd_DaysStartCommit '+
//        '	,Committed_Delivery_Qualifier '+
//        '	,Delivery_Missing_LoggedInBy '+
//        '	,Delivery_Missing_LoggedInDate '+
//        '	,Shipped_Complete '+
//        '	,Missing_Items '+
//        '	,Missing_Comments '+
//        '	,Closed_by_Delivery '+
//        '	,Delivery_Complete '+
//        '	,Closed_by_Mfg '+
//        '	,DelInst_SentToCS '+
//        '	,Committed_CabInstall '+
//        '	,DeliveryStage '+
//        '	,Punch_Del_Complete '+
//        '	,Punch_Del_CompleteDate '+
//        '	,ComDel_Confirmed '+
//        '	,Three_Week_Call '+
//        '	,Two_Week_Call '+
//        '	,One_Week_Call '+
//        '	,Two_Day_Call '+
//        '	,Email '+
//        '	,tr_CKatDel '+
//        '	,tr_Driver '+
//        '	,Completed '+
//        '	,services '+
//        '	,ClosureLoggedInDate '+
//        '	,ClosureLoggedInBy '+
//        '	,JobSiteClosed '+
//        '	,ClosureComments '+
//        '	,ClosurePriority '+
//        '	,CASE  '+
//        '		WHEN Mfg_7_DaysOut > Site_Ready_Date THEN Mfg_7_DaysOut  '+
//        '		ELSE Site_Ready_Date  '+
//        '		END AS EarliestDelvDate '+
//        '	,P.MarketingName '+
//        '	,P.ProjectName '+
//        '	,PP.[Plan] '+
//        '	,NC.[#ofCabs] '+
//        'FROM DelInstView '+
//        'LEFT OUTER JOIN ( '+
//        '	SELECT ID '+
//        '		,JobID '+
//        '		,LoggedInDate AS ClosureLoggedInDate '+
//        '		,LoggedInBy AS ClosureLoggedInBy '+
//        '		,JobSiteClosed '+
//        '		,Comments AS ClosureComments '+
//        '		,Priority AS ClosurePriority '+
//        '	FROM dbo.ChangeLog_JobSiteClosures AS MI '+
//        '	WHERE (ID =  '+
//        '			(SELECT MAX(ID) AS MaxID '+
//        '			 FROM dbo.ChangeLog_JobSiteClosures AS M '+
//        '			 WHERE (JobID = MI.JobID))) '+
//        '	) AS ChangeLog_JobSiteClosures ON ChangeLog_JobSiteClosures.JobID = DelInstView.JobID '+
//        ' LEFT OUTER JOIN ProductProjects P ON P.ID = DelInstView.ProjectID '+
//        ' LEFT OUTER JOIN PCProductionData PD ON PD.JobID = DelInstView.JobID '+
//        ' LEFT OUTER JOIN ProjectPlans PP ON PP.ProjectID = DelInstView.ProjectID AND PP.ID = PD.PlanID '+
//        ' LEFT OUTER JOIN dbo._vMfgNoOfCabs AS NC ON NC.JobID = DelInstView.JobID '+
//        '  '+
//        'UNION ALL '+
//        '  '+
//        'SELECT Reinstates.ID '+
//        '	,Reinstates.jobnum '+
//        '	,Reinstates.part '+
//        '	,sales_class '+
//        '	,contractor '+
//        '	,job_name '+
//        '	,job_location '+
//        '	,Committed_Delivery_Date AS planned_ship_Date_byWeek '+
//        '	,planned_install_date '+
//        '	,Installed '+
//        '	,InstallCrew '+
//        '	,lf_size_final '+
//        '	,Driver '+
//        '	,Reinstates.comments '+
//        '	,delivery_comments '+
//        '	,jobsitecomments '+
//        '	,Incomplete_Delivery '+
//        '	,Incomplete_Delivery_Comments '+
//        '	,InstallComments '+
//        '	,ProjectSuper '+
//        '	,OfficePhone '+
//        '	,CellPhone '+
//        '	,sales_Initial '+
//        '	,Region '+
//        '	,Finish_type '+
//        '	,Shipped '+
//        '	,StreetAdress '+
//        '	,Construction_Type '+
//        '	,Miles_From_Shop '+
//        '	,Full_Address '+
//        '	,Finalized_Sales '+
//        '	,Finalized_Sales_Amount '+
//        '	,Committed_Delivery_Date '+
//        '	,Site_Ready_Date '+
//        '	,Wood_Type_Final '+
//        '	,street_num '+
//        '	,street_name '+
//        '	,SuitePOBox '+
//        '	,MasterSchedule_Comment '+
//        '	,Orig_InstallCrew '+
//        '	,Installed '+
//        '	,PreBill_Sent '+
//        '	,Reinstates.JobID '+
//        '	,MfgStage '+
//        '	,Mfg_Start '+
//        '	,Mfg_Days '+
//        '	,Mfg_Complete '+
//        '	,pd_DaysStartCommit '+
//        '	,Committed_Delivery_Qualifier '+
//        '	,Delivery_Missing_LoggedInBy '+
//        '	,Delivery_Missing_LoggedInDate '+
//        '	,Shipped_Complete '+
//        '	,Missing_Items '+
//        '	,Missing_Comments '+
//        '	,Closed_by_Delivery '+
//        '	,Delivery_Complete '+
//        '	,Closed_by_Mfg '+
//        '	,DelInst_SentToCS '+
//        '	,Committed_CabInstall '+
//        '	,DeliveryStage '+
//        '	,Punch_Del_Complete '+
//        '	,Punch_Del_CompleteDate '+
//        '	,ComDel_Confirmed '+
//        '	,Three_Week_Call '+
//        '	,Two_Week_Call '+
//        '	,One_Week_Call '+
//        '	,Two_Day_Call '+
//        '	,Email '+
//        '	,tr_CKatDel '+
//        '	,tr_Driver '+
//        '	,Completed '+
//        '	,'''' AS services '+
//        '	,ClosureLoggedInDate '+
//        '	,ClosureLoggedInBy '+
//        '	,JobSiteClosed '+
//        '	,ClosureComments '+
//        '	,ClosurePriority '+
//        '	,NULL AS EarliestDelvDate '+
//        '	,NULL AS MarketingName '+
//        '	,NULL AS ProjectName '+
//        '	,NULL AS [Plan] '+
//        '	,NULL AS [#ofCabs] '+
//        'FROM Reinstates '+
//        'LEFT OUTER JOIN ( '+
//        '	SELECT ID '+
//        '		,JobID '+
//        '		,LoggedInDate AS ClosureLoggedInDate '+
//        '		,LoggedInBy AS ClosureLoggedInBy '+
//        '		,JobSiteClosed '+
//        '		,Comments AS ClosureComments '+
//        '		,Priority AS ClosurePriority '+
//        '	FROM dbo.ChangeLog_JobSiteClosures AS MI '+
//        '	WHERE (ID =  '+
//        '			(SELECT MAX(ID) AS MaxID '+
//        '			 FROM dbo.ChangeLog_JobSiteClosures AS M '+
//        '			 WHERE (JobID = MI.JobID))) '+
//        '	) AS ChangeLog_JobSiteClosures ON ChangeLog_JobSiteClosures.JobID = Reinstates.JobID '+
//        '  '+
//        'UNION ALL '+
//        '  '+
//        'SELECT Workorders_Del_View.ID '+
//        '	,Workorders_Del_View.jobnum '+
//        '	,Workorders_Del_View.part '+
//        '	,sales_class '+
//        '	,contractor '+
//        '	,job_name '+
//        '	,job_location '+
//        '	,Committed_Delivery_Date AS planned_ship_Date_byWeek '+
//        '	,planned_install_date '+
//        '	,Installed '+
//        '	,InstallCrew '+
//        '	,lf_size_final '+
//        '	,Driver '+
//        '	,Workorders_Del_View.comments '+
//        '	,delivery_comments '+
//        '	,jobsitecomments '+
//        '	,Incomplete_Delivery '+
//        '	,Incomplete_Delivery_Comments '+
//        '	,InstallComments '+
//        '	,ProjectSuper '+
//        '	,OfficePhone '+
//        '	,CellPhone '+
//        '	,sales_Initial '+
//        '	,Region '+
//        '	,Finish_type '+
//        '	,Shipped '+
//        '	,StreetAdress '+
//        '	,Construction_Type '+
//        '	,Miles_From_Shop '+
//        '	,Full_Address '+
//        '	,Finalized_Sales '+
//        '	,Finalized_Sales_Amount '+
//        '	,Committed_Delivery_Date '+
//        '	,Site_Ready_Date '+
//        '	,Wood_Type_Final '+
//        '	,street_num '+
//        '	,street_name '+
//        '	,SuitePOBox '+
//        '	,MasterSchedule_Comment '+
//        '	,Orig_InstallCrew '+
//        '	,Installed '+
//        '	,PreBill_Sent '+
//        '	,Workorders_Del_View.JobID '+
//        '	,MfgStage '+
//        '	,Mfg_Start '+
//        '	,Mfg_Days '+
//        '	,Mfg_Complete '+
//        '	,pd_DaysStartCommit '+
//        '	,Committed_Delivery_Qualifier '+
//        '	,Delivery_Missing_LoggedInBy '+
//        '	,Delivery_Missing_LoggedInDate '+
//        '	,Shipped_Complete '+
//        '	,Missing_Items '+
//        '	,Missing_Comments '+
//        '	,Closed_by_Delivery '+
//        '	,Delivery_Complete '+
//        '	,Closed_by_Mfg '+
//        '	,DelInst_SentToCS '+
//        '	,Committed_CabInstall '+
//        '	,DeliveryStage '+
//        '	,Punch_Del_Complete '+
//        '	,Punch_Del_CompleteDate '+
//        '	,ComDel_Confirmed '+
//        '	,Three_Week_Call '+
//        '	,Two_Week_Call '+
//        '	,One_Week_Call '+
//        '	,Two_Day_Call '+
//        '	,Email '+
//        '	,tr_CKatDel '+
//        '	,tr_Driver '+
//        '	,Completed '+
//        '	,services '+
//        '	,ClosureLoggedInDate '+
//        '	,ClosureLoggedInBy '+
//        '	,JobSiteClosed '+
//        '	,ClosureComments '+
//        '	,ClosurePriority '+
//        '	,NULL AS EarliestDelvDate '+
//        '	,NULL AS MarketingName '+
//        '	,NULL AS ProjectName '+
//        '	,NULL AS [Plan] '+
//        '	,NULL AS [#ofCabs] '+
//        'FROM Workorders_Del_View '+
//        'LEFT OUTER JOIN ( '+
//        '	SELECT ID '+
//        '		,JobID '+
//        '		,LoggedInDate AS ClosureLoggedInDate '+
//        '		,LoggedInBy AS ClosureLoggedInBy '+
//        '		,JobSiteClosed '+
//        '		,Comments AS ClosureComments '+
//        '		,Priority AS ClosurePriority '+
//        '	FROM dbo.ChangeLog_JobSiteClosures AS MI '+
//        '	WHERE (ID =  '+
//        '			(SELECT MAX(ID) AS MaxID '+
//        '			 FROM dbo.ChangeLog_JobSiteClosures AS M '+
//        '			 WHERE (JobID = MI.JobID))) '+
//        '	) AS ChangeLog_JobSiteClosures ON ChangeLog_JobSiteClosures.JobID = Workorders_Del_View.JobID '+
//        'ORDER BY  '+
//        '	Committed_Delivery_Date '+
//        '	,jobnum ');
        {$endregion}
      Open;
    end;
    bLoadAllRecords := True;
  end;
  Screen.Cursor:= crDefault;
end;

procedure TfrmDeliverySchedule.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
      ExportGridToExcel(SaveDialog1.FileName, grdSchedule, False, True, True, 'xls');
  end;
end;

procedure TfrmDeliverySchedule.btnExportToFFMClick(Sender: TObject);
var
  sSql1, sJobID, sJobNum, sPart, sLogInDate, sLoggedInBy, sJobName :String;
  sDelivery, sAssignedTo, sAddress, sCity, sZip, sContactName, sContactPhone : String;
begin
  inherited;
  Toolbar1.SetFocus;
  Screen.Cursor := crHourglass;
  with qrySearch3 do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM DataEntryView WHERE (FFM_Export = ''True'') AND (Shipped IS NULL) ');
    Open;
    First;
    //insert new entries for affected job records
    while not qrySearch3.eof do
    begin
      sJobID      := FieldValues['ctJobID'];
      sJobNum     := FieldValues['JobNum'];
      sPart       := VarToStr(FieldValues['Part']);
      sJobName    := VarToStr(FieldValues['Job_Name']);
      sDelivery   := DateTimeToStr(FieldValues['Committed_Delivery_Date']);
      sAssignedTo := VarToStr(FieldValues['Driver']);
      sStreetNum  := VarToStr(FieldValues['Street_Num']);
      sStreetName := VarToStr(FieldValues['Street_Name']);
      sAddress    := sStreetNum + ' ' + sStreetName;
      sCity       := VarToStr(FieldValues['Job_Location']);
      sZip        := VarToStr(FieldValues['Zip']);
      sContactName  := VarToStr(FieldValues['ProjectSuper']);
      sContactPhone := VarToStr(FieldValues['CellPhone']);
      sLogInDate  := DateToStr(Now);
      sLoggedInBy := gasBinder.UserID;
      if sPart <> '' then sJobNumFull := sJobNum + '-' + sPart else sJobNumFull:= sJobNum;
      //update change log
      sSql1 :=
        ' INSERT into FieldForce_Imports '+
        '  (JobID, JobName, JobType, Description, TimeZone, ScheduledStartDateTime, SendJobtoMobileDevice, AssignedTo, '+
        '   StreetAddress, City, State, Zip, ContactName, ContactPhone, ImportDate, ImportBy  ) '+
        ' VALUES ('''+
          sJobID+''', '''+
          sJobNumFull+''', ''Delivery'', '''+
          sJobName+''', ''US/Pacific'','''+
          sDelivery+''','''+
          sDelivery+''', '''+
          sAssignedTo+''', '''+
          sAddress+''', '''+
          sCity+''', ''CA'', '''+
          sZip+''', '''+
          sContactName+''', '''+
          sContactPhone+''', '''+
          sLogInDate+''', '''+
          sLoggedInBy+''' ) ';
      ADOCommand1.CommandText := sSql1;
      ADOCommand1.Execute;
      //update pcJobData
      sSql1 :=
        ' UPDATE PCJobData SET FFM_ExportDate = '''+
          DateToStr(Now)+''', FFM_ExportBy = '''+gasBinder.UserID+''' WHERE ID = '''+sJobID+''' ';
      ADOCommand1.CommandText := sSql1;
      ADOCommand1.Execute;
      qrySearch3.Next;
    end;
  end;

  if qrySearch3.RecordCount > 0 then
  begin
  //OPEN EXPORT TAB
  lvSchedule.GridView := tvExport;
  with qryExport do begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM FieldForce_Imports WHERE ImportDate = '''+sLogInDate+''' ');
      Open;
  end;
  btnExpandAll.Click;
  //EXPORT TO EXCEL FUNCTION HERE
  btnExport.Click;

  //NULL Export To Excel marker
  sSql1 := ' UPDATE PCJobData SET FFM_Export = NULL ';
  ADOCommand1.CommandText := sSql1;
  ADOCommand1.Execute;

  MessageDLG('Your selected jobs have been exported to excel.', mtError, [mbOk], 0);
  end;

  Screen.Cursor := crDefault;
end;

procedure TfrmDeliverySchedule.btnPickUpScheduleClick(Sender: TObject);
var
  frmFindAddress: TfrmFindAddress;
  frmPickUpScheduleDEF: TfrmPickUpScheduleDEF;
  iAddressID, iPONum, iJobID: integer;
begin
  inherited;
  frmFindAddress := TfrmFindAddress.Create(Self);
  try
    frmFindAddress.ShowModal;
    iAddressID := frmFindAddress.AddressID;
    iPONum := frmFindAddress.PONum;
    iJobID := frmFindAddress.JobID;
  finally
    frmFindAddress.Release;
  end;
  if iAddressID <> -1 then
  begin
    frmPickUpScheduleDEF := TfrmPickUpScheduleDEF.Create(Self);
    try
      frmPickUpScheduleDEF.JobID := iJobID;
      frmPickUpScheduleDEF.PONum := iPONum;
      frmPickUpScheduleDEF.AddressID := iAddressID;
      frmPickUpScheduleDEF.UserID := gasBinder.UserID;
      frmPickUpScheduleDEF.ShowModal;
    finally
      frmPickUpScheduleDEF.Release;
    end;
  end;
  PCTRefreshButton1.Click;
end;

procedure TfrmDeliverySchedule.btnReinstateClick(Sender: TObject);
var
  frmReinstateAdd : TfrmReinstateAdd;
begin
  inherited;
  frmReinstateAdd := TfrmReinstateAdd.Create(Self);
  try
    frmReinstateAdd.sReID := '0';
    frmReinstateAdd.ShowModal;
  finally
    frmReinstateAdd.Release;
    PCTRefreshButton1.Click;
  end
end;

// show filtered columns in sky blue
procedure TfrmDeliverySchedule.tvDeliveryCellClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : integer;
  APoint: TPoint;
  AHitTest: TcxCustomGridHitTest;
begin
  inherited;
  if TcxGridDBTableView(Sender).Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crSQLWait;
  try

    APoint := GetMouseCursorPos;
    APoint := Sender.Site.ScreenToClient((APoint));
    AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);

    if AHitTest is TcxGridRecordHitTest then
    begin
      iRecordID := TcxGridDBTableView(Sender).Controller.SelectedRecords[0].RecordIndex;
      FClosureJobID := VarToStr(TcxGridDBTableView(Sender).DataController.GetValue(iRecordID, tvDeliveryJobID.Index));
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmDeliverySchedule.tvDeliveryCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmDeliverySchedule.tvDeliveryCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var I : Integer;
  begin
  inherited;
    for I := 0 to TcxGridDBTableView(lvSchedule.GridView).ItemCount - 1 do
    begin
      if TcxGridDBTableView(lvSchedule.GridView).Items[I].Caption = 'Mfg Stage' then
      begin
        if AViewInfo.Text = 'Mfg Stage : 101' then
           AViewInfo.Text := 'Delivering Jobs'
         else if AViewInfo.Text = 'Mfg Stage : 102' then
           AViewInfo.Text := 'Loading Jobs'
         else if AViewInfo.Text = 'Mfg Stage : 103' then
           AViewInfo.Text := 'Jobs Completed into Storage'
         else if AViewInfo.Text = 'Mfg Stage : 104' then
           AViewInfo.Text := 'Nailing, Sanding, Finishing & Final Assembly Started'
         else if AViewInfo.Text = 'Mfg Stage : 105' then
           AViewInfo.Text := 'Milling, Faceframe and Stacking Started'
         else if AViewInfo.Text = 'Mfg Stage : 106' then
           AViewInfo.Text := 'All Paperwork Delivered to Mfg Floor, Molding & Doors Gathered, Custom Started'
         else if AViewInfo.Text = 'Mfg Stage : 107' then
           AViewInfo.Text := 'Doors Delivered From Supplier'
         else if AViewInfo.Text = 'Mfg Stage : 108' then
           AViewInfo.Text := 'Order Doors'
         else if AViewInfo.Text = 'Mfg Stage : 109' then
           AViewInfo.Text := 'Engineering Complete'
         else if AViewInfo.Text = 'Mfg Stage : 110' then
           AViewInfo.Text := 'In Engineering'
      end;
    end;
end;

procedure TfrmDeliverySchedule.tvDeliveryDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
begin
  inherited;
  if (TcxGridDBTableView(lvSchedule.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvSchedule.GridView).Items[AItemIndex].Tag = 1) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvSchedule.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  else
    if VarType(V1) = varNull then
    begin
      if VarType(V2) = varNull then
        Compare := 0
      else
        Compare := -1   {1}
    end
    else
      if VarType(V2) = varNull then
        Compare := 1    {-1}
      else
        Compare := VarCompare(V1, V2);
end;

// show delivery schedule data entry form
procedure TfrmDeliverySchedule.tvDeliveryDblClick(Sender: TObject);
var
  sJobNum, sPart, sClass: String;
  frmReinstateDataEntry: TfrmReinstateDataEntry;
begin
  inherited;
  Screen.Cursor := crHourglass;

  sClass := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldValues['Sales_Class']);

  if sClass = 'RE' then sCallType := 'Reinstate'
  else
  if sClass = 'Shop' then sCallType := 'Workorder'
  else
  if sClass = 'Delivery' then sCallType := 'Workorder'
  else
  if sClass = 'Install' then sCallType := 'Workorder'
  else
  if sClass = 'Punchlist' then sCallType := 'Workorder'
  else
    sCallType := 'Original';

  if sCallType = 'Reinstate' then
  begin
//    if not Assigned(frmReinstateDataEntry) then
//      frmReinstateDataEntry := TfrmReinstateDataEntry.Create(Self);
    frmReinstateDataEntry := TfrmReinstateDataEntry.Create(Self);
    try
//      frmReinstateDataEntry.sJobID := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldValues['JobID']);
//      frmReinstateDataEntry.sReinstateID:= VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldValues['ID']);
//      frmReinstateDataEntry.sJobnum := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldValues['Jobnum']);
//      frmReinstateDataEntry.sPart := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldValues['Part']);
//      frmReinstateDataEntry.sClass := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldValues['Sales_Class']);
//      frmReinstateDataEntry.ShowModal;

      frmReinstateDataEntry.JobID := StrTointDef(VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldValues['JobID']),0);
      frmReinstateDataEntry.ReinstateID:= StrToIntDef(VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldValues['ID']),0);
      frmReinstateDataEntry.ShowModal;

    finally
      frmReinstateDataEntry.Release;
      PCTRefreshButton1.Click;
    end;

  end
  else
  if sCallType = 'Original' then
  begin
    if frmDeliverySchedDataEntry = nil then
      frmDeliverySchedDataEntry := TfrmDeliverySchedDataEntry.Create(Self);

    with frmDeliverySchedDataEntry do
    begin
      sJobnum   := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldValues['Jobnum']);
      sPart     := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldValues['Part']);
      sJobID    := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldValues['JobID']);
      sClass    := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldValues['Sales_Class']);
      sReady    := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldValues['Site_Ready_Date']);
      sStart    := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldValues['Mfg_Start']);
      sDelivery := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldValues['Committed_Delivery_Date']);
      sInstall  := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldValues['planned_install_date']);
      sDeliveryStatus := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldByName('Committed_Delivery_Qualifier').AsString);
      sServices := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldByName('Services').AsString);
      WorkOrderPrinter := FWorkOrderPrinter;
      BarCodePrinter := FBarCodePrinter;
      ShowModal;
    end;
    FreeandNil(frmDeliverySchedDataEntry);
    PCTRefreshButton1.Click;
  end
  else
  if sCallType = 'Workorder' then
  begin
    if frmDeliverySchedWo = nil then frmDeliverySchedWo := TfrmDeliverySchedWo.Create(Self);
    with frmDeliverySchedWo do
    begin
      sJobnum    := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldValues['Jobnum']);
      sPart      := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldValues['Part']);
      sWoID      := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldValues['ID']);
      sJobID     := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldValues['JobID']);
      sClass     := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldValues['Sales_Class']);
      ShowModal;
    end;
    FreeandNil(frmDeliverySchedWo);
    PCTRefreshButton1.Click;
  end;

 Screen.Cursor := crDefault;
end;

// no edits in grid
procedure TfrmDeliverySchedule.tvDeliveryEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if (AItem = tvDeliveryEmail) OR (AItem = tvDeliveryCheck) then AAllow := True
  else AAllow := False;
end;

procedure TfrmDeliverySchedule.tvDeliveryJobSiteClosedStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (UpperCase(VarToStr(ARecord.Values[AItem.Index])) = 'TRUE') then aStyle := styClosed;
  if (UpperCase(VarToStr(ARecord.Values[AItem.Index])) = 'FALSE') then aStyle := styOpen;
end;

procedure TfrmDeliverySchedule.tvDeliveryMfg_StartStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sComm, sStart : String;
  dComm, dStart : TDateTime;
begin
  inherited;

  sJobID:= (ARecord.Values[tvDeliveryJobID.Index]);
  sComm := VarToStr(ARecord.Values[tvDeliveryCommitted_Delivery_Date.Index]);
  sStart:= VarToStr(ARecord.Values[tvDeliveryMfg_Start.Index]);
  if ((sComm <> '') AND (sStart <> '')) then begin
  dComm := StrToDate(sComm);
  dStart:= StrToDate(sStart);
  if DaysBetween(dComm, dStart) < 6 then AStyle := cxStyle3;                                                              // was < 7       Changed on 10/30/2015
 end;
end;

procedure TfrmDeliverySchedule.tvDeliveryplanned_install_dateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sJobID, sComm, sInstall : String;
  dComm, dInstall : TDateTime;
begin
  inherited;

  sJobID := VarToStr(ARecord.Values[tvDeliveryID.Index]);
  sComm := VarToStr(ARecord.Values[tvDeliveryCommitted_Delivery_Date.Index]);
  sInstall := VarToStr(ARecord.Values[tvDeliveryplanned_install_date.Index]);

  if sInstall = '1/1/1900' then AStyle := cxGrayText;

  if ((sComm <> '') AND
      (sInstall <> '') AND
        (sInstall <> '1/1/1900') and
          (sInstall <> '12:00:00 AM')) then
  begin
    dComm     := StrToDate(sComm);
    dInstall  := StrToDate(sInstall);
    if dInstall < dComm then AStyle := cxStyle3;
    if dInstall = dComm then AStyle := cxStyle4;
   end;
end;

procedure TfrmDeliverySchedule.tvDeliverySCCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmDeliverySchedule.tvDeliverySCDblClick(Sender: TObject);
begin
  inherited;
  if not Assigned(frmDeliverySchedDataEntry) then
      frmDeliverySchedDataEntry := TfrmDeliverySchedDataEntry.Create(Self);

  with frmDeliverySchedDataEntry do begin
    sJobnum := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldValues['Jobnum']);
    sPart   := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldValues['Part']);
    sJobID  := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldValues['ID']);
    sClass  := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldValues['Sales_Class']);
    sReady  := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldValues['Site_Ready_Date']);
    sStart  := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldValues['Mfg_Start']);
    sDelivery := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldValues['Committed_Delivery_Date']);
    sInstall  := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldValues['planned_install_date']);
    if (sClass = 'RE') then exit;
    ShowModal;
  end;
  FreeandNil(frmDeliverySchedDataEntry);
  PCTRefreshButton1.Click;
end;

procedure TfrmDeliverySchedule.tvDeliverySCEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmDeliverySchedule.tvDeliveryServicesStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (ARecord.Values[tvDeliveryServices.Index] = 'Will Call') then AStyle := cxStyle4;
  if (ARecord.Values[tvDeliveryServices.Index] = 'Delivery Only') then AStyle := cxStyle6;

end;

procedure TfrmDeliverySchedule.tvDeliverySite_Ready_DateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sComm, sSite, sJobID : String;
  dComm, dSite : TDateTime;
begin
  inherited;

  sJobID:= VarToStr(ARecord.Values[tvDeliveryID.Index]);
  sComm := VarToStr(ARecord.Values[tvDeliveryCommitted_Delivery_Date.Index]);
  sSite := VarToStr(ARecord.Values[tvDeliverySite_Ready_Date.Index]);
  if ((sComm <> '') AND (sSite <> '')) then begin
  dComm  := StrToDate(sComm);
  dSite  := StrToDate(sSite);
  if dSite > dComm then AStyle := cxStyle3;
 end;
end;


procedure TfrmDeliverySchedule.tvDeliverywonumGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText = '0' then AText := '';
end;

procedure TfrmDeliverySchedule.tvExportJobIDGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  AText := '';
end;

procedure TfrmDeliverySchedule.tvFieldMeasureCellClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
begin
  inherited;
  iRecordID := tvFieldMeasure.Controller.SelectedRecords[0].RecordIndex;
  FJobID := StrToIntDef(VarToStr(tvFieldMeasure.DataController.GetValue(iRecordID, tvFieldMeasureJobID.Index)),0);
end;

procedure TfrmDeliverySchedule.tvFieldMeasureCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmDeliverySchedule.tvFieldMeasureDblClick(Sender: TObject);
var
  frmSalesMeasureDEF: TfrmSalesMeasureDEF;
  iRecordID, FJobID : Integer;
begin
  inherited;
  if tvFieldMeasure.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvFieldMeasure.Controller.SelectedRecords[0].RecordIndex;
  FJobID := StrToIntDef(VarToStr(tvFieldMeasure.DataController.GetValue(iRecordID, tvFieldMeasureJobID.Index)),0);

  if datFieldMeasures.Active and (datFieldMeasures.State in dsEditModes) then datFieldMeasures.Post;

  frmSalesMeasureDEF := TfrmSalesMeasureDEF.Create(Self);
  try
    frmSalesMeasureDEF.UserID := gasBinder.UserID;
    frmSalesMeasureDEF.JobID := FJobID;
    frmSalesMeasureDEF.ShowModal;
  finally
    frmSalesMeasureDEF.Release;
    datFieldMeasures.Close;
    datFieldMeasures.Open;
    btnExpandAll.Click;
    tvFieldMeasure.DataController.Search.Locate(tvFieldMeasureJobID.Index, IntToStr(FJobID));
  end;
end;

procedure TfrmDeliverySchedule.tvFieldMeasureEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if (AItem = tvFieldMeasureScheduledForMeasureDate) or
      (AItem = tvFieldMeasureSecondMeasureNeeded) or
       (AItem = tvFieldMeasureFirstMeasureCompletedDate) or
        (AItem = tvFieldMeasureSecondScheduledMeasureDate) or
         (AItem = tvFieldMeasureSecondMeasureCompletedDate) or
          (AItem = tvFieldMeasureReadyForMeasureBy) then
  begin
    AAllow := True;
  end;
end;

procedure TfrmDeliverySchedule.tvTruckScheduleDblClick(Sender: TObject);
var
  sClass, sServices, sPONum: String;
  iRecordID : integer;
  frmReinstateDataEntry : TfrmReinstateDataEntry;
begin
  inherited;
  Screen.Cursor := crSQLWait;

  sClass := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldValues['Sales_Class']);
  sServices := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldValues['Services']);
  sPONum := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldValues['PONum']);

  if ContainsText(sServices,'PickUp') or (Length(sPONum) > 0) then sCallType := 'PickUp'
  else
  begin
    if sClass = 'RE' then sCallType := 'Reinstate'
    else
    if sClass = 'Shop' then sCallType := 'Workorder'
    else
    if sClass = 'Delivery' then sCallType := 'Workorder'
    else
    if sClass = 'Install' then sCallType := 'Workorder'
    else
    if sClass = 'Punchlist' then sCallType := 'Workorder'
    else
      sCallType := 'Original';
  end;

  // Open Correct Form Based On Type Of Job
  if sCallType = 'Reinstate' then
  begin
    frmReinstateDataEntry := TfrmReinstateDataEntry.Create(Self);
    try
      frmReinstateDataEntry.JobID := StrTointDef(VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldValues['JobID']),0);
      frmReinstateDataEntry.ReinstateID:= StrToIntDef(VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldValues['ID']),0);
      frmReinstateDataEntry.ShowModal;

    finally
      frmReinstateDataEntry.Release;
      PCTRefreshButton1.Click;
    end;
  end
  else
  if sCallType = 'Original' then
  begin
    iRecordID := tvTruckSchedule.Controller.SelectedRecords[0].RecordIndex;

    if frmDeliverySchedDataEntry = nil then
        frmDeliverySchedDataEntry := TfrmDeliverySchedDataEntry.Create(Self);

    with frmDeliverySchedDataEntry do
    begin
      sJobnum := VarToStr(tvTruckSchedule.DataController.GetValue(iRecordID, tvTruckScheduleJobNum.Index));
      sPart   := VarToStr(tvTruckSchedule.DataController.GetValue(iRecordID, tvTruckSchedulePart.Index));
      sJobID  := VarToStr(tvTruckSchedule.DataController.GetValue(iRecordID, tvTruckScheduleJobID.Index));
      sClass  := VarToStr(tvTruckSchedule.DataController.GetValue(iRecordID, tvTruckScheduleSales_Class.Index));
      sReady  := VarToStr(tvTruckSchedule.DataController.GetValue(iRecordID, tvTruckScheduleSite_Ready_Date.Index));
      sStart  := VarToStr(tvTruckSchedule.DataController.GetValue(iRecordID, tvTruckScheduleMfg_Start.Index));
      sDelivery := VarToStr(tvTruckSchedule.DataController.GetValue(iRecordID, tvTruckScheduleCommitted_Delivery_Date.Index));
      sInstall  := VarToStr(tvTruckSchedule.DataController.GetValue(iRecordID, tvTruckSchedulePlanned_Install_Date.Index));

      ShowModal;
    end;
    FreeandNil(frmDeliverySchedDataEntry);
    PCTRefreshButton1.Click;
  end
  else
  if sCallType = 'Workorder' then
  begin
    if frmDeliverySchedWo = nil then
        frmDeliverySchedWo := TfrmDeliverySchedWo.Create(Self);

    with frmDeliverySchedWo do
    begin
      sWoID := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldValues['ID']);
      sJobID := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldValues['JobID']);
      sClass := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldValues['Sales_Class']);
      ShowModal;
    end;
    FreeandNil(frmDeliverySchedWo);
    PCTRefreshButton1.Click;
  end
  else
  if sCallType = 'PickUp' then
  begin
    frmPickUpScheduleDEF := TfrmPickUpScheduleDEF.Create(Self);
    try
      frmPickUpScheduleDEF.TruckScheduleID :=
        StrToIntDef(VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldValues['TruckScheduleID']),0);
      frmPickUpScheduleDEF.UserID := gasBinder.UserID;
      frmPickUpScheduleDEF.ShowModal;
    finally
      frmPickUpScheduleDEF.Release;
    end;
    PCTRefreshButton1.Click;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmDeliverySchedule.tvTruckScheduleEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := True;
end;

procedure TfrmDeliverySchedule.tvTruckScheduleJobNumCustomDrawHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmDeliverySchedule.tvTruckSchedulePlanned_Install_DateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sJobID, sComm, sInstall : String;
  dComm, dInstall : TDateTime;
begin
  inherited;
  sJobID  := VarToStr(ARecord.Values[tvTruckScheduleJobID.Index]);
  sComm   := VarToStr(ARecord.Values[tvTruckScheduleCommitted_Delivery_Date.Index]);
  sInstall:= VarToStr(ARecord.Values[tvTruckSchedulePlanned_Install_Date.Index]);

  if sInstall = '1/1/1900' then AStyle := cxGrayText;
  if ((sComm <> '') AND (sInstall <> '') AND (sInstall <> '1/1/1900')) then begin
  dComm     := StrToDate(sComm);
  dInstall  := StrToDate(sInstall);
  if dInstall < dComm then AStyle := cxStyle3;
  if dInstall = dComm then AStyle := cxStyle4;
 end;
end;

procedure TfrmDeliverySchedule.tvTruckScheduleProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := VarToStr((ARecord.Values[Aitem.Index]));
  if (ContainsText(ProductLine, 'Cabinet')) then aStyle := gasBinder.styCabinets;
  if (ContainsText(ProductLine, 'Appliance')) then aStyle := gasBinder.styAppliance;
  if (ContainsText(ProductLine, 'Solid Surface')) then aStyle := gasBinder.stySolidSurface;
  if (ContainsText(ProductLine, 'Tile')) then aStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, 'Wood')) then aStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then aStyle := gasBinder.styCarpet;
  if (ContainsText(ProductLine, 'Design')) then aStyle := gasBinder.styDesign;
  if (ContainsText(ProductLine, 'Window')) then aStyle := gasBinder.styWindow;
end;

procedure TfrmDeliverySchedule.tvTruckSchedulewonumGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText = '0' then AText := '';
end;

procedure TfrmDeliverySchedule.InstallEmployees1Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('C:\pctToday\modules\gmInstallEmployees.exe'  + ' Key=pctToday'
         + ' User=' + gasBinder.UserID, 'C:\pctToday\modules\');
  Screen.Cursor := crDefault;
end;

// show percent sign
procedure TfrmDeliverySchedule.PCTResetGrid2Click(Sender: TObject);
begin
  inherited;
  cxTabControl1Change(self);
end;

procedure TfrmDeliverySchedule.qryCommittedDelAfterInsert(DataSet: TDataSet);
begin
  inherited;
  DataSet.Edit;
  DataSet.FieldValues['LogInDate'] := Now;
  DataSet.FieldValues['LoggedInBy'] := gasBinder.UserID;
end;

procedure TfrmDeliverySchedule.qrySiteReadyAfterInsert(DataSet: TDataSet);
begin
  inherited;
  DataSet.Edit;
  DataSet.FieldValues['LogInDate'] := Now;
  DataSet.FieldValues['LoggedInBy'] := gasBinder.UserID;
end;

procedure TfrmDeliverySchedule.RadioButton1Click(Sender: TObject);
var
  sSevenDays, sTwoWeeks : string;
begin
  inherited;

  sSevenDays := DateToStr(Now +9);
  sTwoWeeks  := DateToStr(Now +14);

    // query, add filters, show grid. For Stage 1: Two Week Calls
  with tvDelivery.DataController.Filter do
  begin
    BeginUpdate;
    try
      Active := False;
      Root.Clear;
      Root.BoolOperatorKind := fboAND;
      Root.AddItem(tvDeliveryCommitted_Delivery_Date, foGreaterEqual, sSevenDays, ''+sSevenDays+'' );
      Root.AddItem(tvDeliveryCommitted_Delivery_Date, foLessEqual, sTwoWeeks, ''+sTwoWeeks+'' );
      Root.AddItem(tvDeliveryShipped, foEqual, Null, 'Null' );
      Root.AddItem(tvDeliveryTwo_Week_Call, foEqual, Null, 'Null');
      Root.AddItem(tvDeliverySales_Class, foNotEqual, 'CC', 'CC');
      Root.AddItem(tvDeliverySales_Class, foNotEqual, 'RE', 'RE');
//      Root.AddItem(tvDeliveryJobNum, foNotEqual, '888', '888');
    finally
      Active := True;
      EndUpdate;
    end;
    btnExpandAll.Click;
  end;
end;

procedure TfrmDeliverySchedule.RadioButton2Click(Sender: TObject);
var
  sToday2, sOneWeek : string;
begin
  inherited;

  sToday2 := DateToStr(Now +2);
  sOneWeek := DateToStr(Now +9);

    // query, add filters, show grid. For Stage 2: One Week Calls
  with tvDelivery.DataController.Filter do
  begin
    BeginUpdate;
    try
      Active := False;
      Root.Clear;
      Root.BoolOperatorKind := fboAND;
      Root.AddItem(tvDeliveryCommitted_Delivery_Date, foGreaterEqual, sToday2, ''+sToday2+'' );
      Root.AddItem(tvDeliveryCommitted_Delivery_Date, foLessEqual, sOneWeek, ''+sOneWeek+'' );
      Root.AddItem(tvDeliveryShipped, foEqual, Null, 'Null' );
      Root.AddItem(tvDeliveryOne_Week_Call, foEqual, Null, 'Null');
      Root.AddItem(tvDeliverySales_Class, foNotEqual, 'CC', 'CC');
      Root.AddItem(tvDeliverySales_Class, foNotEqual, 'RE', 'RE');
//      Root.AddItem(tvDeliveryJobNum, foNotEqual, '888', '888');
    finally
      Active := True;
      EndUpdate;
    end;
    btnExpandAll.Click;
  end;
end;

procedure TfrmDeliverySchedule.RadioButton3Click(Sender: TObject);
var
  sToday, sTwoDays : string;
begin
  inherited;

  sToday   := DateToStr(Now);
  sTwoDays := DateToStr(dtTwoDaysOut);

    // query, add filters, show grid. For Stage 3: Two Day Calls
  with tvDelivery.DataController.Filter do
  begin
    BeginUpdate;
    try
      Active := False;
      Root.Clear;
      Root.BoolOperatorKind := fboAND;
      Root.AddItem(tvDeliveryCommitted_Delivery_Date, foGreaterEqual, sToday, ''+sToday+'' );
      Root.AddItem(tvDeliveryCommitted_Delivery_Date, foLessEqual, sTwoDays, ''+sTwoDays+'' );
      Root.AddItem(tvDeliveryShipped, foEqual, Null, 'Null' );
      Root.AddItem(tvDeliveryTwo_Day_Call, foEqual, Null, 'Null');
      Root.AddItem(tvDeliverySales_Class, foNotEqual, 'CC', 'CC');
      Root.AddItem(tvDeliverySales_Class, foNotEqual, 'RE', 'RE');
//      Root.AddItem(tvDeliveryJobNum, foNotEqual, '888', '888');
    finally
      Active := True;
      EndUpdate;
    end;
    btnExpandAll.Click;
  end;
end;

procedure TfrmDeliverySchedule.RadioButton4Click(Sender: TObject);
var
  sTwoWeek, sThreeWeeks : string;
begin
  inherited;

  sTwoWeek     := DateToStr(Now +14);
  sThreeWeeks  := DateToStr(Now +21);

    // query, add filters, show grid. For 3 Week Calls
  with tvDelivery.DataController.Filter do
  begin
    BeginUpdate;
    try
      Active := False;
      Root.Clear;
      Root.BoolOperatorKind := fboAND;
      Root.AddItem(tvDeliveryCommitted_Delivery_Date, foGreater, sTwoWeek, ''+sTwoWeek+'' );
      Root.AddItem(tvDeliveryCommitted_Delivery_Date, foLessEqual, sThreeWeeks, ''+sThreeWeeks+'' );
      Root.AddItem(tvDeliveryShipped, foEqual, Null, 'Null' );
      Root.AddItem(tvDeliveryThree_Week_Call, foEqual, Null, 'Null');
      Root.AddItem(tvDeliverySales_Class, foNotEqual, 'CC', 'CC');
      Root.AddItem(tvDeliverySales_Class, foNotEqual, 'RE', 'RE');
//      Root.AddItem(tvDeliveryJobNum, foNotEqual, '888', '888');
    finally
      Active := True;
      EndUpdate;
    end;
    btnExpandAll.Click;
  end;
end;

procedure TfrmDeliverySchedule.RadioButton5Click(Sender: TObject);
begin
  inherited;
  with tvDelivery.DataController.Filter do
  begin
    BeginUpdate;
    try
      Active := False;
      Root.Clear;
      Root.BoolOperatorKind := fboAND;
      Root.AddItem(tvDeliveryCommitted_Delivery_Date, foNotEqual, '1/1/1900', '1/1/1900');
      Root.AddItem(tvDeliverySales_Class, foNotEqual, 'CC', 'CC');
      Root.AddItem(tvDeliveryShipped, foEqual, NULL, 'NULL');
//      Root.AddItem(tvDeliveryJobNum, foNotEqual, '888', '888');
    finally
      Active := True;
      EndUpdate;
    end;
    PCTRefreshButton1.Click;
  end;
end;

procedure TfrmDeliverySchedule.SendMeasureCompleteEmail(const aJobNum, aJobName, aSalesRep: String);
begin
  ConfigureSMTPForIPRelay;
  IdMessage1.Clear;

  IdMessage1.From.Address := Trim(GetUserEmail(gasBinder.UserID));
  IdMessage1.From.Name    := '';

  IdMessage1.Recipients.Clear;
  IdMessage1.Recipients.EmailAddresses := Trim(GetSalesRepEmail(aSalesRep));

  if Length(IdMessage1.Recipients.EmailAddresses) = 0 then exit;

  IdMessage1.Subject := 'Field Measure Complete: ' + aJobNum +' / '+aJobName;

  IdMessage1.ContentType := 'text/html';
  IdMessage1.Body.Text :=
    'Field measure complete and documents are uploaded. <br>'+
    'Thank you, <br>'+
    'Outside Service';

  try
    IdSMTP1.Connect;
    try
      IdSMTP1.Send(IdMessage1);
      ShowMessage('Email sent.');
    finally
      IdSMTP1.Disconnect;
    end;
  except
    on E: Exception do
      ShowMessage('Error sending email: ' + E.Message);
  end;
end;

// close form
procedure TfrmDeliverySchedule.btnUpdateClick(Sender: TObject);
begin
  inherited;
  if not Assigned(frmDeliverySchedDataEntry) then
      frmDeliverySchedDataEntry := TfrmDeliverySchedDataEntry.Create(Self);
  with frmDeliverySchedDataEntry do
  begin
    sJobID  := TcxGridDBTableView(lvSchedule.GridView).DataController.dataset.FieldValues['JobID'];
    ShowModal;
  end;
  FreeandNil(frmDeliverySchedDataEntry);
end;

procedure TfrmDeliverySchedule.btnUploadDocsClick(Sender: TObject);
var
  frmUploadJobDocs : TfrmUploadJobDocs;
  iRecordID : Integer;
  sJobNum: String;
begin
  inherited;
  iRecordID := tvFieldMeasure.Controller.SelectedRecords[0].RecordIndex;
  sJobNum := VarToStr(tvFieldMeasure.DataController.GetValue(iRecordID, tvFieldMeasureJobNum.Index));

  if Length(sJobNum) > 0 then
  begin
    Screen.Cursor := crHourGlass;
    frmUploadJobDocs := TfrmUploadJobDocs.Create(Self);
    try
      frmUploadJobDocs.Caption := 'Upload WorkOrder Pictures for Job #' + sJobNum;
      frmUploadJobDocs.sJobnum := sJobNum;
      frmUploadJobDocs.sCaller := 'WORKORDER';
      frmUploadJobDocs.ShowModal;
    finally
      frmUploadJobDocs.Release;
    end;
    Screen.Cursor := crDefault;
  end
  else
    MessageDlg('Please Select a Job.', mtError, [mbOK], 0);
end;

procedure TfrmDeliverySchedule.cbJobTypePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if cbJobType.Text = 'Delivery' then
  begin
    bDelivery   := True;
    bPunchList  := False;
    LoadData;
  end;
  if cbJobType.Text = 'Punchlist' then
  begin
    bDelivery   := False;
    bPunchList  := True;
    LoadData;
  end;
end;

procedure TfrmDeliverySchedule.CompletionScorecard1Click(Sender: TObject);
var
  frmShippedReport: TfrmShippedReport;
begin
  inherited;
  frmShippedReport := TfrmShippedReport.Create(Self);
  try
    frmShippedReport.sCaller := 'SCORECARD';
    frmShippedReport.ShowModal;
  finally
    frmShippedReport.Release;
  end;
end;

procedure TfrmDeliverySchedule.ConfigureSMTPForIPRelay;
begin
  IdSMTP1.Host := Host;
  IdSMTP1.Port := StrToIntDef(Trim(Port), 25);

  IdSMTP1.Username := '';
  IdSMTP1.Password := '';
  IdSMTP1.AuthType := satNone;
end;

procedure TfrmDeliverySchedule.CopyAddress1Click(Sender: TObject);
var
  iRecordID : integer;
  sAddress: String;
begin
  inherited;
  if tvDelivery.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvDelivery.Controller.SelectedRecords[0].RecordIndex;
  sAddress :=  VarToStr(tvDelivery.DataController.GetValue(iRecordID, tvDeliveryFull_Address.Index));
  ClipBoard.AsText := sAddress;
end;

procedure TfrmDeliverySchedule.cxTabControl1Change(Sender: TObject);
var
  sToday, sTwoWeeksAgo: String;
  AItemList: TcxFilterCriteriaItemList;
  TotalTime: Integer;
  StartTime: TDateTime;
begin
  inherited;
  Toolbar1.SetFocus;

  Screen.Cursor := crHourglass;
  StartTime := Now;
  Self.ShowStatusMsg('Loading Grid...');

  if datFieldMeasures.State in dsEditModes then datFieldMeasures.Post;
  btnUploadDocs.Visible := False;

  {$region 'Tab - 0: Full Job View'}
  if cxTabControl1.TabIndex = 0 then
  begin
    lvSchedule.GridView := tvDelivery;
    dxComponentPrinter1Link1.ReportTitle.Text := 'Job View';
    dxComponentPrinter1.CurrentLink.PrinterPage.DMPaper := 5;
    GroupBox1.Visible := False;
    cbJobType.Visible := False;

    tvDeliverywonum.Visible := True;
    tvDeliveryCompleted.Visible := False;
    tvDeliveryMissing_Comments.Visible := False;
    tvDeliveryThree_Week_Call.Visible := False;
    tvDeliveryTwo_Week_Call.Visible := False;
    tvDeliveryOne_Week_Call.Visible := False;
    tvDeliveryTwo_Day_Call.Visible := False;
    tvDeliveryRegion.Visible := True;
    tvDeliverylf_size_final.Visible := True;
    tvDeliverydelivery_comments.Visible := True;
    tvDeliveryEmail.Visible := False;
    tvDeliveryDeliveryStage.Visible := False;
    tvDeliveryClosed_by_Delivery.Visible := False;
    tvDeliveryPunch_Del_CommitDate.Visible := False;
    tvDeliveryFull_Address.Visible := True;
    tvDeliveryStreet_Num.Visible := False;
    tvDeliveryStreet_Name.Visible := False;
    tvDeliveryJob_Location.Visible := True;
    tvDeliveryComDel_Confirmed.Visible := False;
    tvDeliveryCabMfg_Missing_Comments.Visible := False;
    tvDeliveryJobSiteClosed.Visible := False;
    tvDeliveryScheduledTemplateDate.Visible := False;

    with qryGrid do
    begin
      Close;
      sql.Clear;
      //ORIGINAL JOBS
      {$region 'SQL - Original Jobs'}
      sql.Add(
        'DECLARE @DATE DATETIME '+
        ' '+
        'SET @DATE = DATEADD(dd,-120,GETDATE()) '+
        ' '+
        'SELECT DelInstView.ID '+
        '	,DelInstView.jobnum '+
        '	,DelInstView.part '+
        '	,wonum '+
        '	,sales_class '+
        '	,contractor '+
        '	,job_name '+
        '	,job_location '+
        '	,Committed_Delivery_Date AS planned_ship_Date_byWeek '+
        '	,Green_Folder_Completed '+
        '	,planned_install_date '+
        '	,Installed '+
        '	,InstallCrew '+
        '	,lf_size_final '+
        '	,Driver '+
        '	,DelInstView.comments '+
        '	,delivery_comments '+
        '	,jobsitecomments '+
        '	,Incomplete_Delivery '+
        '	,Incomplete_Delivery_Comments '+
        '	,InstallComments '+
        '	,ProjectSuper '+
        '	,OfficePhone '+
        '	,CellPhone '+
        '	,sales_Initial '+
        '	,Region '+
        '	,Finish_type '+
        '	,Shipped '+
        '	,StreetAdress '+
        '	,Construction_Type '+
        '	,Miles_From_Shop '+
        '	,Full_Address '+
        '	,Finalized_Sales '+
        '	,Finalized_Sales_Amount '+
        '	,Committed_Delivery_Date '+
        '	,Site_Ready_Date '+
        '	,Wood_Type_Final '+
        '	,street_num '+
        '	,street_name '+
        '	,SuitePOBox '+
        '	,MasterSchedule_Comment '+
        '	,Orig_InstallCrew '+
        '	,Installed '+
        '	,PreBill_Sent '+
        '	,DelInstView.JobID '+
        '	,MfgStage '+
        '	,Mfg_Start '+
        '	,Mfg_Days '+
        '	,Mfg_Complete '+
        '	,pd_DaysStartCommit '+
        '	,Committed_Delivery_Qualifier '+
        '	,Delivery_Missing_LoggedInBy '+
        '	,Delivery_Missing_LoggedInDate '+
        '	,Shipped_Complete '+
        '	,Missing_Items '+
        '	,Missing_Comments '+
        '	,Closed_by_Delivery '+
        '	,Delivery_Complete '+
        '	,Closed_by_Mfg '+
        '	,DelInst_SentToCS '+
        '	,Committed_CabInstall '+
        '	,DeliveryStage '+
        '	,CabPL_Missing_Comments '+
        '	,Punch_Del_Complete '+
        '	,Punch_Del_CompleteDate '+
        '	,ComDel_Confirmed '+
        '	,Three_Week_Call '+
        '	,Two_Week_Call '+
        '	,One_Week_Call '+
        '	,Two_Day_Call '+
        '	,Email '+
        '	,tr_CKatDel '+
        '	,tr_Driver '+
        '	,CabMfg_Missing_Comments '+
        '	,Completed '+
        '	,Services '+
        '	,ClosureLoggedInDate '+
        '	,ClosureLoggedInBy '+
        '	,JobSiteClosed '+
        '	,ClosureComments '+
        '	,ClosurePriority '+
        '	,CASE  '+
        '		WHEN Mfg_7_DaysOut > Site_Ready_Date '+
        '			THEN Mfg_7_DaysOut '+
        '		ELSE Site_Ready_Date '+
        '		END AS EarliestDelvDate '+
        '	,P.MarketingName '+
        '	,P.ProjectName '+
        '	,PP.[Plan] '+
        '	,NC.[#ofCabs] '+
        'FROM DelInstView '+
        ' LEFT OUTER JOIN ( '+
        '	 SELECT ID '+
        '		,JobID '+
        '		,LoggedInDate AS ClosureLoggedInDate '+
        '		,LoggedInBy AS ClosureLoggedInBy '+
        '		,JobSiteClosed '+
        '		,Comments AS ClosureComments '+
        '		,Priority AS ClosurePriority '+
        '	 FROM dbo.ChangeLog_JobSiteClosures AS MI '+
        '	 WHERE ( '+
        '			ID = ( '+
        '				SELECT MAX(ID) AS MaxID '+
        '				FROM dbo.ChangeLog_JobSiteClosures AS M '+
        '				WHERE (JobID = MI.JobID) '+
        '				) '+
        '			) '+
        '	) AS ChangeLog_JobSiteClosures ON ChangeLog_JobSiteClosures.JobID = DelInstView.JobID '+
        ' LEFT OUTER JOIN ProductProjects P ON P.ID = DelInstView.ProjectID '+
        ' LEFT OUTER JOIN PCProductionData PD ON PD.JobID = DelInstView.JobID '+
        ' LEFT OUTER JOIN ProjectPlans PP ON PP.ProjectID = DelInstView.ProjectID AND PP.ID = PD.PlanID '+
        ' LEFT OUTER JOIN dbo._vMfgNoOfCabs AS NC ON NC.JobID = DelInstView.JobID '+
        'WHERE DelInstView.JobNum <> 888 AND Punch_Del_CommitDate IS NULL '+
        '	AND Committed_Delivery_Date >= @DATE ' +
      {$endregion}

      //REINSTATES
      {$region 'SQL - Re-Instates'}
      'UNION ALL '+
      ' '+
      'SELECT Reinstates.ID '+
      '	,jobnum '+
      '	,part '+
      '	,wonum '+
      '	,sales_class '+
      '	,contractor '+
      '	,job_name '+
      '	,job_location '+
      '	,Committed_Delivery_Date AS planned_ship_Date_byWeek '+
      '	,Green_Folder_Completed '+
      '	,planned_install_date '+
      '	,Installed '+
      '	,InstallCrew '+
      '	,lf_size_final '+
      '	,Driver '+
      '	,Reinstates.comments '+
      '	,delivery_comments '+
      '	,jobsitecomments '+
      '	,Incomplete_Delivery '+
      '	,Incomplete_Delivery_Comments '+
      '	,InstallComments '+
      '	,ProjectSuper '+
      '	,OfficePhone '+
      '	,CellPhone '+
      '	,sales_Initial '+
      '	,Region '+
      '	,Finish_type '+
      '	,Shipped '+
      '	,StreetAdress '+
      '	,Construction_Type '+
      '	,Miles_From_Shop '+
      '	,Full_Address '+
      '	,Finalized_Sales '+
      '	,Finalized_Sales_Amount '+
      '	,Committed_Delivery_Date '+
      '	,Site_Ready_Date '+
      '	,Wood_Type_Final '+
      '	,street_num '+
      '	,street_name '+
      '	,SuitePOBox '+
      '	,MasterSchedule_Comment '+
      '	,Orig_InstallCrew '+
      '	,Installed '+
      '	,PreBill_Sent '+
      '	,Reinstates.JobID '+
      '	,MfgStage '+
      '	,Mfg_Start '+
      '	,Mfg_Days '+
      '	,Mfg_Complete '+
      '	,pd_DaysStartCommit '+
      '	,Committed_Delivery_Qualifier '+
      '	,Delivery_Missing_LoggedInBy '+
      '	,Delivery_Missing_LoggedInDate '+
      '	,Shipped_Complete '+
      '	,Missing_Items '+
      '	,Missing_Comments '+
      '	,Closed_by_Delivery '+
      '	,Delivery_Complete '+
      '	,Closed_by_Mfg '+
      '	,DelInst_SentToCS '+
      '	,Committed_CabInstall '+
      '	,DeliveryStage '+
      '	,CabPL_Missing_Comments '+
      '	,Punch_Del_Complete '+
      '	,Punch_Del_CompleteDate '+
      '	,ComDel_Confirmed '+
      '	,Three_Week_Call '+
      '	,Two_Week_Call '+
      '	,One_Week_Call '+
      '	,Two_Day_Call '+
      '	,Email '+
      '	,tr_CKatDel '+
      '	,tr_Driver '+
      '	,CabMfg_Missing_Comments '+
      '	,Completed '+
      '	,Services '+
      '	,ClosureLoggedInDate '+
      '	,ClosureLoggedInBy '+
      '	,JobSiteClosed '+
      '	,ClosureComments '+
      '	,ClosurePriority '+
      '	,NULL AS EarliestDelvDate '+
      '	,NULL AS MarketingName '+
      '	,NULL AS ProjectName '+
      '	,NULL AS [Plan] '+
      '	,NULL AS [#ofCabs] '+
      'FROM Reinstates '+
      'LEFT OUTER JOIN ( '+
      '	SELECT ID '+
      '		,JobID '+
      '		,LoggedInDate AS ClosureLoggedInDate '+
      '		,LoggedInBy AS ClosureLoggedInBy '+
      '		,JobSiteClosed '+
      '		,Comments AS ClosureComments '+
      '		,Priority AS ClosurePriority '+
      '	FROM dbo.ChangeLog_JobSiteClosures AS MI '+
      '	WHERE ( '+
      '			ID = ( '+
      '				SELECT MAX(ID) AS MaxID '+
      '				FROM dbo.ChangeLog_JobSiteClosures AS M '+
      '				WHERE (JobID = MI.JobID) '+
      '				) '+
      '			) '+
      '	) AS ChangeLog_JobSiteClosures ON ChangeLog_JobSiteClosures.JobID = Reinstates.JobID '+
      'WHERE JobNum <> 888 AND Sales_Class <> ''RT'' '+
      '	AND Committed_Delivery_Date >= @DATE ' +
      {$endregion}

      //WORKORDER SCHEDULE REQUESTS
      {$region 'SQL - Workorder Schedule Request'}
      'UNION ALL '+
      ' '+
      'SELECT Reinstates.ID '+
      '	,jobnum '+
      '	,part '+
      '	,wonum '+
      '	,sales_class '+
      '	,contractor '+
      '	,job_name '+
      '	,job_location '+
      '	,Committed_Delivery_Date AS planned_ship_Date_byWeek '+
      '	,Green_Folder_Completed '+
      '	,planned_install_date '+
      '	,Installed '+
      '	,InstallCrew '+
      '	,lf_size_final '+
      '	,Driver '+
      '	,Reinstates.comments '+
      '	,delivery_comments '+
      '	,jobsitecomments '+
      '	,Incomplete_Delivery '+
      '	,Incomplete_Delivery_Comments '+
      '	,InstallComments '+
      '	,ProjectSuper '+
      '	,OfficePhone '+
      '	,CellPhone '+
      '	,sales_Initial '+
      '	,Region '+
      '	,Finish_type '+
      '	,Shipped '+
      '	,StreetAdress '+
      '	,Construction_Type '+
      '	,Miles_From_Shop '+
      '	,Full_Address '+
      '	,Finalized_Sales '+
      '	,Finalized_Sales_Amount '+
      '	,Committed_Delivery_Date '+
      '	,Site_Ready_Date '+
      '	,Wood_Type_Final '+
      '	,street_num '+
      '	,street_name '+
      '	,SuitePOBox '+
      '	,MasterSchedule_Comment '+
      '	,Orig_InstallCrew '+
      '	,Installed '+
      '	,PreBill_Sent '+
      '	,Reinstates.JobID '+
      '	,MfgStage '+
      '	,Mfg_Start '+
      '	,Mfg_Days '+
      '	,Mfg_Complete '+
      '	,pd_DaysStartCommit '+
      '	,Committed_Delivery_Qualifier '+
      '	,Delivery_Missing_LoggedInBy '+
      '	,Delivery_Missing_LoggedInDate '+
      '	,Shipped_Complete '+
      '	,Missing_Items '+
      '	,Missing_Comments '+
      '	,Closed_by_Delivery '+
      '	,Delivery_Complete '+
      '	,Closed_by_Mfg '+
      '	,DelInst_SentToCS '+
      '	,Committed_CabInstall '+
      '	,DeliveryStage '+
      '	,CabPL_Missing_Comments '+
      '	,Punch_Del_Complete '+
      '	,Punch_Del_CompleteDate '+
      '	,ComDel_Confirmed '+
      '	,Three_Week_Call '+
      '	,Two_Week_Call '+
      '	,One_Week_Call '+
      '	,Two_Day_Call '+
      '	,Email '+
      '	,tr_CKatDel '+
      '	,tr_Driver '+
      '	,CabMfg_Missing_Comments '+
      '	,Completed '+
      '	,Services '+
      '	,ClosureLoggedInDate '+
      '	,ClosureLoggedInBy '+
      '	,JobSiteClosed '+
      '	,ClosureComments '+
      '	,ClosurePriority '+
      '	,NULL AS EarliestDelvDate '+
      '	,NULL AS MarketingName '+
      '	,NULL AS ProjectName '+
      '	,NULL AS [Plan] '+
      '	,NULL AS [#ofCabs] '+
      'FROM Reinstates '+
      'LEFT OUTER JOIN ( '+
      '	SELECT ID '+
      '		,JobID '+
      '		,LoggedInDate AS ClosureLoggedInDate '+
      '		,LoggedInBy AS ClosureLoggedInBy '+
      '		,JobSiteClosed '+
      '		,Comments AS ClosureComments '+
      '		,Priority AS ClosurePriority '+
      '	FROM dbo.ChangeLog_JobSiteClosures AS MI '+
      '	WHERE ( '+
      '			ID = ( '+
      '				SELECT MAX(ID) AS MaxID '+
      '				FROM dbo.ChangeLog_JobSiteClosures AS M '+
      '				WHERE (JobID = MI.JobID) '+
      '				) '+
      '			) '+
      '	) AS ChangeLog_JobSiteClosures ON ChangeLog_JobSiteClosures.JobID = Reinstates.JobID '+
      'WHERE JobNum <> 888 AND (Sales_Class <> ''RT'') '+
      '	AND (schedulerequestapproved IS NULL) '+
      '	AND (ScheduleRequestDate IS NOT NULL) '+
      {$endregion}

      //RETURN TRIP RECORDS
      {$region 'SQL - Return Trip Records'}
      'UNION ALL '+
      ' '+
      'SELECT Reinstates_View.ID '+
      '	,jobnum '+
      '	,part '+
      '	,wonum '+
      '	,sales_class '+
      '	,contractor '+
      '	,job_name '+
      '	,job_location '+
      '	,Committed_Delivery_Date AS planned_ship_Date_byWeek '+
      '	,Green_Folder_Completed '+
      '	,planned_install_date '+
      '	,Installed '+
      '	,InstallCrew '+
      '	,lf_size_final '+
      '	,Driver '+
      '	,Reinstates_View.comments '+
      '	,delivery_comments '+
      '	,jobsitecomments '+
      '	,Incomplete_Delivery '+
      '	,Incomplete_Delivery_Comments '+
      '	,InstallComments '+
      '	,ProjectSuper '+
      '	,OfficePhone '+
      '	,CellPhone '+
      '	,sales_Initial '+
      '	,Region '+
      '	,Finish_type '+
      '	,Shipped '+
      '	,StreetAdress '+
      '	,Construction_Type '+
      '	,Miles_From_Shop '+
      '	,Full_Address '+
      '	,Finalized_Sales '+
      '	,Finalized_Sales_Amount '+
      '	,Committed_Delivery_Date '+
      '	,Site_Ready_Date '+
      '	,Wood_Type_Final '+
      '	,street_num '+
      '	,street_name '+
      '	,SuitePOBox '+
      '	,MasterSchedule_Comment '+
      '	,Orig_InstallCrew '+
      '	,Installed '+
      '	,PreBill_Sent '+
      '	,Reinstates_View.JobID '+
      '	,MfgStage '+
      '	,Mfg_Start '+
      '	,Mfg_Days '+
      '	,Mfg_Complete '+
      '	,pd_DaysStartCommit '+
      '	,Committed_Delivery_Qualifier '+
      '	,Delivery_Missing_LoggedInBy '+
      '	,Delivery_Missing_LoggedInDate '+
      '	,Shipped_Complete '+
      '	,Missing_Items '+
      '	,Missing_Comments '+
      '	,Closed_by_Delivery '+
      '	,Delivery_Complete '+
      '	,Closed_by_Mfg '+
      '	,DelInst_SentToCS '+
      '	,Committed_CabInstall '+
      '	,DeliveryStage '+
      '	,CabPL_Missing_Comments '+
      '	,Punch_Del_Complete '+
      '	,Punch_Del_CompleteDate '+
      '	,ComDel_Confirmed '+
      '	,Three_Week_Call '+
      '	,Two_Week_Call '+
      '	,One_Week_Call '+
      '	,Two_Day_Call '+
      '	,Email '+
      '	,tr_CKatDel '+
      '	,tr_Driver '+
      '	,CabMfg_Missing_Comments '+
      '	,Completed '+
      '	,Services '+
      '	,ClosureLoggedInDate '+
      '	,ClosureLoggedInBy '+
      '	,JobSiteClosed '+
      '	,ClosureComments '+
      '	,ClosurePriority '+
      '	,NULL AS EarliestDelvDate '+
      '	,NULL AS MarketingName '+
      '	,NULL AS ProjectName '+
      '	,NULL AS [Plan] '+
      '	,NULL AS [#ofCabs] '+
      'FROM Reinstates_View '+
      'LEFT OUTER JOIN ( '+
      '	SELECT ID '+
      '		,JobID '+
      '		,LoggedInDate AS ClosureLoggedInDate '+
      '		,LoggedInBy AS ClosureLoggedInBy '+
      '		,JobSiteClosed '+
      '		,Comments AS ClosureComments '+
      '		,Priority AS ClosurePriority '+
      '	FROM dbo.ChangeLog_JobSiteClosures AS MI '+
      '	WHERE ( '+
      '			ID = ( '+
      '				SELECT MAX(ID) AS MaxID '+
      '				FROM dbo.ChangeLog_JobSiteClosures AS M '+
      '				WHERE (JobID = MI.JobID) '+
      '				) '+
      '			) '+
      '	) AS ChangeLog_JobSiteClosures ON ChangeLog_JobSiteClosures.JobID = Reinstates_View.JobID '+
      'WHERE JobNum <> 888 AND Committed_Delivery_Date >= @DATE ');
      {$endregion}

      Open;
    end;

    tvDeliveryplanned_ship_Date_byWeek.GroupIndex := 0;                                                  // Added on 10/29/2015
    tvDeliveryCommitted_Delivery_Date.GroupIndex  := 1;                                                  // Added on 10/29/2015
    tvDeliveryDeliveryStage.GroupIndex            := -1;                                                 // Added on 10/30/2015

    // query, add filters, show grid.
    with tvDelivery.DataController.Filter do
    begin
      BeginUpdate;
      try
        Active := False;
        Root.Clear;
        Root.BoolOperatorKind := fboAND;
//        Root.AddItem(tvDeliveryClosed_by_Delivery, foEqual,    NULL, 'NULL');
        Root.AddItem(tvDeliveryShipped, foEqual, NULL, 'NULL');
        Root.AddItem(tvDeliveryCommitted_Delivery_Date, foNotEqual, '1/1/1900', '1/1/1900');
        Root.AddItem(tvDeliverySales_Class, foNotEqual, 'CC', 'CC');
//        Root.AddItem(tvDeliveryJobNum, foNotEqual, '888', '888');
      finally
        Active := True;
        EndUpdate;
      end;
    end;

    SaveGridToRegistry(tvDelivery);
  end;
  {$endregion}

  {$region 'Tab - 1: Delivery Workorders'}
  if cxTabControl1.TabIndex = 1 then
  begin
    lvSchedule.GridView := tvDelivery;
    dxComponentPrinter1Link1.ReportTitle.Text := 'Delivery Workorders';
    dxComponentPrinter1.CurrentLink.PrinterPage.DMPaper := 1;
    GroupBox1.Visible := False;
    cbJobType.Visible := False;

    tvDeliverywonum.Visible := False;
    tvDeliveryCompleted.Visible := True;
    tvDeliveryThree_Week_Call.Visible := False;
    tvDeliveryTwo_Week_Call.Visible := False;
    tvDeliveryOne_Week_Call.Visible := False;
    tvDeliveryTwo_Day_Call.Visible := False;
    tvDeliveryRegion.Visible := False;
    tvDeliveryDriver.Visible := False;
    tvDeliveryOrig_InstallCrew.Visible := True;
    tvDeliverylf_size_final.Visible := False;
    tvDeliveryMasterSchedule_Comment.Visible := False;
    tvDeliveryCabMfg_Missing_Comments.Visible := False;
    tvDeliveryMissing_Comments.Visible := True;
    tvDeliverydelivery_comments.Visible := False;
    tvDeliveryCheck.Visible := False;
    tvDeliveryEmail.Visible := False;
    tvDeliveryDeliveryStage.Visible := False;
    tvDeliveryClosed_by_Delivery.Visible := False;
    tvDeliveryPunch_Del_CommitDate.Visible := False;
    tvDeliveryFull_Address.Visible := True;
    tvDeliveryStreet_Num.Visible := False;
    tvDeliveryStreet_Name.Visible := False;
    tvDeliveryJob_Location.Visible := False;
    tvDeliveryComDel_Confirmed.Visible := False;
    tvDeliveryCabMfg_Missing_Comments.Visible := False;
    tvDeliverytr_CKatDel.Visible := False;
    tvDeliveryScheduledTemplateDate.Visible := False;

    with qryGrid do
    begin
      Close;
      sql.Clear;
      //Delivery Scorecards
      {$region 'SQL - Delivery Scorecards'}
      sql.Add(
        'SELECT ID '+
        '	,jobnum '+
        '	,part '+
        '	,wonum '+
        '	,sales_class '+
        '	,contractor '+
        '	,job_name '+
        '	,job_location '+
        '	,Committed_Delivery_Date AS planned_ship_Date_byWeek '+
        '	,planned_install_date '+
        '	,Installed '+
        '	,InstallCrew '+
        '	,lf_size_final '+
        '	,Driver '+
        '	,comments '+
        '	,delivery_comments '+
        '	,jobsitecomments '+
        '	,Incomplete_Delivery '+
        '	,Incomplete_Delivery_Comments '+
        '	,InstallComments '+
        '	,ProjectSuper '+
        '	,OfficePhone '+
        '	,CellPhone '+
        '	,sales_Initial '+
        '	,Region '+
        '	,Finish_type '+
        '	,Shipped '+
        '	,StreetAdress '+
        '	,Construction_Type '+
        '	,Miles_From_Shop '+
        '	,Full_Address '+
        '	,Finalized_Sales '+
        '	,Finalized_Sales_Amount '+
        '	,Committed_Delivery_Date '+
        '	,Site_Ready_Date '+
        '	,Wood_Type_Final '+
        '	,street_num '+
        '	,street_name '+
        '	,SuitePOBox '+
        '	,MasterSchedule_Comment '+
        '	,Orig_InstallCrew '+
        '	,Installed '+
        '	,PreBill_Sent '+
        '	,JobID '+
        '	,MfgStage '+
        '	,Mfg_Start '+
        '	,Mfg_Days '+
        '	,Mfg_Complete '+
        '	,pd_DaysStartCommit '+
        '	,Committed_Delivery_Qualifier '+
        '	,Delivery_Missing_LoggedInBy '+
        '	,Delivery_Missing_LoggedInDate '+
        '	,Shipped_Complete '+
        '	,Missing_Items '+
        '	,Missing_Comments '+
        '	,Closed_by_Delivery '+
        '	,Delivery_Complete '+
        '	,Closed_by_Mfg '+
        '	,DelInst_SentToCS '+
        '	,Committed_CabInstall '+
        '	,DeliveryStage '+
        '	,CabPL_Missing_Comments '+
        '	,Punch_Del_Complete '+
        '	,Punch_Del_CompleteDate '+
        '	,ComDel_Confirmed '+
        '	,Three_Week_Call '+
        '	,Two_Week_Call '+
        '	,One_Week_Call '+
        '	,Two_Day_Call '+
        '	,Email '+
        '	,tr_CKatDel '+
        '	,tr_Driver '+
        '	,CabMfg_Missing_Comments '+
        '	,Completed '+
        '	,Services '+
        'FROM Workorders_Del_View '+
        'WHERE JobNum <> 888 AND Closed_By_Delivery IS NULL '+
        'ORDER BY Committed_Delivery_Date '+
        '	,jobnum ');
      {$endregion}
      Open;
    end;

    tvDeliveryplanned_ship_Date_byWeek.GroupIndex := -1;                                                   // Added on 10/29/2015
    tvDeliveryCommitted_Delivery_Date.GroupIndex  := 0;                                                   // Added on 10/29/2015
    tvDeliveryDeliveryStage.GroupIndex            := -1;                                                 // Added on 10/30/2015

    // query, add filters, show grid.
    with tvDelivery.DataController.Filter do
    begin
      BeginUpdate;
      try
        Active := False;
        Root.Clear;
        Root.BoolOperatorKind := fboAND;
        Root.AddItem(tvDeliveryClosed_by_Delivery, foEqual,    NULL, 'NULL');
        Root.AddItem(tvDeliveryCommitted_Delivery_Date, foNotEqual, '1/1/1900', '1/1/1900');
      finally
        Active := True;
        EndUpdate;
      end;
    end;

    SaveGridToRegistry(tvDelivery);
  end;
  {$endregion}

  {$region 'Tab - 2: Call Schedule'}
  if cxTabControl1.TabIndex = 2 then
  begin
    lvSchedule.GridView := tvDelivery;
    tvDelivery.BeginUpdate;
    dxComponentPrinter1Link1.ReportTitle.Text := 'Call Schedule';
    dxComponentPrinter1.CurrentLink.PrinterPage.DMPaper := 5;
    GroupBox1.Visible := True;
    cbJobType.Visible := False;

    tvDeliverywonum.Visible := True;
    tvDeliveryCompleted.Visible := False;
    tvDeliveryMissing_Comments.Visible := False;
    tvDeliveryThree_Week_Call.Visible := True;
    tvDeliveryTwo_Week_Call.Visible := True;
    tvDeliveryOne_Week_Call.Visible := True;
    tvDeliveryTwo_Day_Call.Visible := True;
    tvDeliveryRegion.Visible := False;
    tvDeliveryEmail.Visible := True;
    tvDeliveryDeliveryStage.Visible := False;
    tvDeliveryClosed_by_Delivery.Visible := False;
    tvDeliveryPunch_Del_CommitDate.Visible := False;
    tvDeliveryFull_Address.Visible := True;
    tvDeliveryStreet_Num.Visible := False;
    tvDeliveryStreet_Name.Visible := False;
    tvDeliveryJob_Location.Visible := False;
    tvDeliveryComDel_Confirmed.Visible := False;
    tvDeliveryCabMfg_Missing_Comments.Visible := False;
    tvDeliveryScheduledTemplateDate.Visible := True;


    sToday := DateToStr(Now);

    with qryGrid do
    begin
      Close;
      sql.Clear;
      //ORIGINAL JOBS
      {$region 'SQL - Original Jobs'}
      sql.Add(
        'SELECT DelInstView.ID '+
        '	,DelInstView.jobnum '+
        '	,DelInstView.part '+
        '	,wonum '+
        '	,sales_class '+
        '	,contractor '+
        '	,job_name '+
        '	,job_location '+
        '	,Committed_Delivery_Date AS planned_ship_Date_byWeek '+
        '	,FFM_Export '+
        '	,planned_install_date '+
        '	,Installed '+
        '	,InstallCrew '+
        '	,lf_size_final '+
        '	,Driver '+
        '	,DelInstView.comments '+
        '	,delivery_comments '+
        '	,jobsitecomments '+
        '	,Incomplete_Delivery '+
        '	,Incomplete_Delivery_Comments '+
        '	,InstallComments '+
        '	,ProjectSuper '+
        '	,OfficePhone '+
        '	,CellPhone '+
        '	,sales_Initial '+
        '	,Region '+
        '	,Finish_type '+
        '	,Shipped '+
        '	,StreetAdress '+
        '	,Construction_Type '+
        '	,Miles_From_Shop '+
        '	,Full_Address '+
        '	,Finalized_Sales '+
        '	,Finalized_Sales_Amount '+
        '	,Committed_Delivery_Date '+
        '	,Site_Ready_Date '+
        '	,Wood_Type_Final '+
        '	,street_num '+
        '	,street_name '+
        '	,SuitePOBox '+
        '	,MasterSchedule_Comment '+
        '	,Orig_InstallCrew '+
        '	,Installed '+
        '	,PreBill_Sent '+
        '	,DelInstView.JobID '+
        '	,MfgStage '+
        '	,Mfg_Start '+
        '	,Mfg_Days '+
        '	,Mfg_Complete '+
        '	,pd_DaysStartCommit '+
        '	,Committed_Delivery_Qualifier '+
        '	,Delivery_Missing_LoggedInBy '+
        '	,Delivery_Missing_LoggedInDate '+
        '	,Shipped_Complete '+
        '	,Missing_Items '+
        '	,Missing_Comments '+
        '	,Closed_by_Delivery '+
        '	,Delivery_Complete '+
        '	,Closed_by_Mfg '+
        '	,DelInst_SentToCS '+
        '	,Committed_CabInstall '+
        '	,DeliveryStage '+
        '	,CabPL_Missing_Comments '+
        '	,Punch_Del_Complete '+
        '	,Punch_Del_CompleteDate '+
        '	,ComDel_Confirmed '+
        '	,Three_Week_Call '+
        '	,Two_Week_Call '+
        '	,One_Week_Call '+
        '	,Two_Day_Call '+
        '	,Email '+
        '	,tr_CKatDel '+
        '	,tr_Driver '+
        '	,CabMfg_Missing_Comments '+
        '	,Completed '+
        '	,Services '+
        '	,nextfollowup '+
        '	,CASE  '+
        '		WHEN Mfg_7_DaysOut > Site_Ready_Date '+
        '			THEN Mfg_7_DaysOut '+
        '		ELSE Site_Ready_Date '+
        '		END AS EarliestDelvDate '+
        '	,(SELECT ScheduledTemplateDate FROM CounterTop_Jobs WHERE JobID = DelInstView.JobID) AS ScheduledTemplateDate '+
        ',CASE '+
        '  WHEN Punch_Del_CommitDate <= GETDATE() AND Committed_CabInstall IS NOT NULL AND InstallScorecardDate IS NULL AND Punch_Del_CompleteDate IS NULL AND CabInstall_Complete LIKE ''No'' THEN ''5 - Punchlist to Ship'' '+
        '  WHEN Committed_Delivery_Date <= GETDATE() AND shipped IS NULL THEN ''5 - Jobs/Workorders to Ship'' '+
        '  WHEN Committed_Delivery_Date <= (SELECT MAX(CalendarDays) FROM (SELECT TOP 2 CalendarDays FROM Calendar WHERE OfficeWorkdays = ''Workday'' AND Calendardays >= GETDATE()) AS C) THEN ''4 - Two Days Prior To Committed Delivery Date'' '+
        '  WHEN DATEDIFF(week, GETDATE(), Committed_Delivery_Date) = 3 THEN ''1 - Three Weeks Prior To Committed Delivery Date'' '+
        '  WHEN DATEDIFF(week, GETDATE(), Committed_Delivery_Date) = 2 THEN ''2 - Two Weeks Prior To Committed Delivery Date'' '+
        '  WHEN DATEDIFF(week, GETDATE(), Committed_Delivery_Date) < 2 THEN ''3 - One Week Prior To Committed Delivery Date'' '+
        'END AS DeliveryStageCalc '+
        ' ,P.MarketingName '+
        ' ,P.ProjectName '+
        ' ,PP.[Plan] '+
        ' ,NC.[#ofCabs] '+
        'FROM DelInstView '+
        ' LEFT OUTER JOIN ProductProjects P ON P.ID = DelInstView.ProjectID '+
        ' LEFT OUTER JOIN PCProductionData PD ON PD.JobID = DelInstView.JobID '+
        ' LEFT OUTER JOIN ProjectPlans PP ON PP.ProjectID = DelInstView.ProjectID AND PP.ID = PD.PlanID '+
        ' LEFT OUTER JOIN dbo._vMfgNoOfCabs AS NC ON NC.JobID = DelInstView.JobID '+
        'WHERE  DelInstView.JobNum <> 888 AND '+
        ' CASE '+
        '   WHEN Punch_Del_CommitDate <= GETDATE() AND Committed_CabInstall IS NOT NULL AND InstallScorecardDate IS NULL AND Punch_Del_CompleteDate IS NULL AND CabInstall_Complete LIKE ''No'' THEN ''5 - Punchlist to Ship'' '+
        '   WHEN Committed_Delivery_Date <= GETDATE() AND shipped IS NULL THEN ''5 - Jobs/Workorders to Ship'' '+
        '   WHEN Committed_Delivery_Date <= (SELECT MAX(CalendarDays) FROM (SELECT TOP 2 CalendarDays FROM Calendar WHERE OfficeWorkdays = ''Workday'' AND Calendardays >= GETDATE()) AS C) THEN ''4 - Two Days Prior To Committed Delivery Date'' '+
        '   WHEN DATEDIFF(week, GETDATE(), Committed_Delivery_Date) = 3 THEN ''1 - Three Weeks Prior To Committed Delivery Date'' '+
        '   WHEN DATEDIFF(week, GETDATE(), Committed_Delivery_Date) = 2 THEN ''2 - Two Weeks Prior To Committed Delivery Date'' '+
        '   WHEN DATEDIFF(week, GETDATE(), Committed_Delivery_Date) < 2 THEN ''3 - One Week Prior To Committed Delivery Date'' '+
        ' END IS NOT NULL AND '+
        '	Closed_By_Delivery IS NULL '+
      {$endregion}

      //REINSTATES
      {$region 'SQL - ReInstates'}
        'UNION ALL '+
        ' '+
        'SELECT ID '+
        '	,jobnum '+
        '	,part '+
        '	,wonum '+
        '	,sales_class '+
        '	,contractor '+
        '	,job_name '+
        '	,job_location '+
        '	,Committed_Delivery_Date AS planned_ship_Date_byWeek '+
        '	,FFM_Export '+
        '	,planned_install_date '+
        '	,Installed '+
        '	,InstallCrew '+
        '	,lf_size_final '+
        '	,Driver '+
        '	,comments '+
        '	,delivery_comments '+
        '	,jobsitecomments '+
        '	,Incomplete_Delivery '+
        '	,Incomplete_Delivery_Comments '+
        '	,InstallComments '+
        '	,ProjectSuper '+
        '	,OfficePhone '+
        '	,CellPhone '+
        '	,sales_Initial '+
        '	,Region '+
        '	,Finish_type '+
        '	,Shipped '+
        '	,StreetAdress '+
        '	,Construction_Type '+
        '	,Miles_From_Shop '+
        '	,Full_Address '+
        '	,Finalized_Sales '+
        '	,'''' AS Finalized_Sales_Amount '+
        '	,Committed_Delivery_Date '+
        '	,Site_Ready_Date '+
        '	,Wood_Type_Final '+
        '	,street_num '+
        '	,street_name '+
        '	,SuitePOBox '+
        '	,MasterSchedule_Comment '+
        '	,Orig_InstallCrew '+
        '	,Installed '+
        '	,PreBill_Sent '+
        '	,JobID '+
        '	,MfgStage '+
        '	,'''' AS Mfg_Start '+
        '	,'''' AS Mfg_Days '+
        '	,'''' AS Mfg_Complete '+
        '	,'''' AS pd_DaysStartCommit '+
        '	,Committed_Delivery_Qualifier '+
        '	,Delivery_Missing_LoggedInBy '+
        '	,Delivery_Missing_LoggedInDate '+
        '	,Shipped_Complete '+
        '	,Missing_Items '+
        '	,Missing_Comments '+
        '	,Closed_by_Delivery '+
        '	,Delivery_Complete '+
        '	,Closed_by_Mfg '+
        '	,DelInst_SentToCS '+
        '	,Committed_CabInstall '+
        '	,DeliveryStage '+
        '	,CabPL_Missing_Comments '+
        '	,Punch_Del_Complete '+
        '	,Punch_Del_CompleteDate '+
        '	,ComDel_Confirmed '+
        '	,Three_Week_Call '+
        '	,Two_Week_Call '+
        '	,One_Week_Call '+
        '	,Two_Day_Call '+
        '	,Email '+
        '	,tr_CKatDel '+
        '	,tr_Driver '+
        '	,CabMfg_Missing_Comments '+
        '	,Completed '+
        '	,Services '+
        '	,'''' AS nextfollowup '+
        '	,NULL AS EarliestDelvDate '+
        '	,(SELECT ScheduledTemplateDate FROM CounterTop_Jobs WHERE JobID = REINSTATES.JobID) AS ScheduledTemplateDate '+
        ' ,CASE '+
        '    WHEN Sales_Class LIKE ''RE'' AND ScheduleRequestApproved IS NULL AND Closed_by_Delivery IS NULL THEN ''0 - Need To Process'' '+
        '    WHEN DATEDIFF(week, GETDATE(), Committed_Delivery_Date) = 3 THEN ''1 - Three Weeks Prior To Committed Delivery Date'' '+
        '    WHEN DATEDIFF(week, GETDATE(), Committed_Delivery_Date) = 2 THEN ''2 - Two Weeks Prior To Committed Delivery Date'' '+
        '    WHEN DATEDIFF(week, GETDATE(), Committed_Delivery_Date) < 2 THEN ''3 - One Week Prior To Committed Delivery Date'' '+
        '    WHEN Committed_Delivery_Date <= (SELECT MAX(CalendarDays) FROM (SELECT TOP 2 CalendarDays FROM Calendar WHERE OfficeWorkdays = ''Workday'' AND Calendardays >= GETDATE()) AS C) THEN ''4 - Two Days Prior To Committed Delivery Date'' '+
        '    WHEN Committed_Delivery_Date <= GETDATE() AND shipped IS NULL THEN ''5 - Jobs/Workorders to Ship'' '+
        '  END AS DeliveryStageCalc '+
        ' ,NULL AS MarketingName '+
        ' ,NULL AS ProjectName '+
        ' ,NULL AS [Plan] '+
        ' ,NULL AS [#ofCabs] '+
        'FROM REINSTATES '+
        'WHERE JobNum <> 888 AND '+
        ' CASE '+
        '   WHEN Punch_Del_CommitDate <= GETDATE() AND Committed_CabInstall IS NOT NULL AND InstallScorecardDate IS NULL AND Punch_Del_CompleteDate IS NULL AND CabInstall_Complete LIKE ''No'' THEN ''5 - Punchlist to Ship'' '+
        '   WHEN Committed_Delivery_Date <= GETDATE() AND shipped IS NULL THEN ''5 - Jobs/Workorders to Ship'' '+
        '   WHEN Committed_Delivery_Date <= (SELECT MAX(CalendarDays) FROM (SELECT TOP 2 CalendarDays FROM Calendar WHERE OfficeWorkdays = ''Workday'' AND Calendardays >= GETDATE()) AS C) THEN ''4 - Two Days Prior To Committed Delivery Date'' '+
        '   WHEN DATEDIFF(week, GETDATE(), Committed_Delivery_Date) = 3 THEN ''1 - Three Weeks Prior To Committed Delivery Date'' '+
        '   WHEN DATEDIFF(week, GETDATE(), Committed_Delivery_Date) = 2 THEN ''2 - Two Weeks Prior To Committed Delivery Date'' '+
        '   WHEN DATEDIFF(week, GETDATE(), Committed_Delivery_Date) < 2 THEN ''3 - One Week Prior To Committed Delivery Date'' '+
        ' END IS NOT NULL AND '+
        '	Closed_By_Delivery IS NULL '+
      {$endregion}

      //RETURN TRIP RECORDS
      {$region 'SQL - Return Trip Records'}
        'UNION ALL '+
        ' '+
        'SELECT ID '+
        '	,jobnum '+
        '	,part '+
        '	,wonum '+
        '	,sales_class '+
        '	,contractor '+
        '	,job_name '+
        '	,job_location '+
        '	,Committed_Delivery_Date AS planned_ship_Date_byWeek '+
        '	,FFM_Export '+
        '	,planned_install_date '+
        '	,Installed '+
        '	,InstallCrew '+
        '	,lf_size_final '+
        '	,Driver '+
        '	,comments '+
        '	,delivery_comments '+
        '	,jobsitecomments '+
        '	,Incomplete_Delivery '+
        '	,Incomplete_Delivery_Comments '+
        '	,InstallComments '+
        '	,ProjectSuper '+
        '	,OfficePhone '+
        '	,CellPhone '+
        '	,sales_Initial '+
        '	,Region '+
        '	,Finish_type '+
        '	,Shipped '+
        '	,StreetAdress '+
        '	,Construction_Type '+
        '	,Miles_From_Shop '+
        '	,Full_Address '+
        '	,Finalized_Sales '+
        '	,Finalized_Sales_Amount '+
        '	,Committed_Delivery_Date '+
        '	,Site_Ready_Date '+
        '	,Wood_Type_Final '+
        '	,street_num '+
        '	,street_name '+
        '	,SuitePOBox '+
        '	,MasterSchedule_Comment '+
        '	,Orig_InstallCrew '+
        '	,Installed '+
        '	,PreBill_Sent '+
        '	,JobID '+
        '	,MfgStage '+
        '	,Mfg_Start '+
        '	,Mfg_Days '+
        '	,Mfg_Complete '+
        '	,pd_DaysStartCommit '+
        '	,Committed_Delivery_Qualifier '+
        '	,Delivery_Missing_LoggedInBy '+
        '	,Delivery_Missing_LoggedInDate '+
        '	,Shipped_Complete '+
        '	,Missing_Items '+
        '	,Missing_Comments '+
        '	,Closed_by_Delivery '+
        '	,Delivery_Complete '+
        '	,Closed_by_Mfg '+
        '	,DelInst_SentToCS '+
        '	,Committed_CabInstall '+
        '	,DeliveryStage '+
        '	,CabPL_Missing_Comments '+
        '	,Punch_Del_Complete '+
        '	,Punch_Del_CompleteDate '+
        '	,ComDel_Confirmed '+
        '	,Three_Week_Call '+
        '	,Two_Week_Call '+
        '	,One_Week_Call '+
        '	,Two_Day_Call '+
        '	,Email '+
        '	,tr_CKatDel '+
        '	,tr_Driver '+
        '	,CabMfg_Missing_Comments '+
        '	,Completed '+
        '	,Services '+
        '	,nextfollowup '+
        '	,NULL AS EarliestDelvDate '+
        '	,(SELECT ScheduledTemplateDate FROM CounterTop_Jobs WHERE JobID = Reinstates_View.JobID) AS ScheduledTemplateDate '+
        ' ,CASE '+
        '    WHEN Sales_Class LIKE ''RE'' AND ScheduleRequestApproved IS NULL AND Closed_by_Delivery IS NULL THEN ''0 - Need To Process'' '+
        '    WHEN DATEDIFF(week, GETDATE(), Committed_Delivery_Date) = 3 THEN ''1 - Three Weeks Prior To Committed Delivery Date'' '+
        '    WHEN DATEDIFF(week, GETDATE(), Committed_Delivery_Date) = 2 THEN ''2 - Two Weeks Prior To Committed Delivery Date'' '+
        '    WHEN DATEDIFF(week, GETDATE(), Committed_Delivery_Date) < 2 THEN ''3 - One Week Prior To Committed Delivery Date'' '+
        '    WHEN Committed_Delivery_Date <= (SELECT MAX(CalendarDays) FROM (SELECT TOP 2 CalendarDays FROM Calendar WHERE OfficeWorkdays = ''Workday'' AND Calendardays >= GETDATE()) AS C) THEN ''4 - Two Days Prior To Committed Delivery Date'' '+
        '    WHEN Committed_Delivery_Date <= GETDATE() AND shipped IS NULL THEN ''5 - Jobs/Workorders to Ship'' '+
        '  END AS DeliveryStageCalc '+
        ' ,NULL AS MarketingName '+
        ' ,NULL AS ProjectName '+
        ' ,NULL AS [Plan] '+
        ' ,NULL AS [#ofCabs] '+
        'FROM Reinstates_View '+
        'WHERE JobNum <> 888 AND '+
        ' CASE '+
        '   WHEN Punch_Del_CommitDate <= GETDATE() AND Committed_CabInstall IS NOT NULL AND InstallScorecardDate IS NULL AND Punch_Del_CompleteDate IS NULL AND CabInstall_Complete LIKE ''No'' THEN ''5 - Punchlist to Ship'' '+
        '   WHEN Committed_Delivery_Date <= GETDATE() AND shipped IS NULL THEN ''5 - Jobs/Workorders to Ship'' '+
        '   WHEN Committed_Delivery_Date <= (SELECT MAX(CalendarDays) FROM (SELECT TOP 2 CalendarDays FROM Calendar WHERE OfficeWorkdays = ''Workday'' AND Calendardays >= GETDATE()) AS C) THEN ''4 - Two Days Prior To Committed Delivery Date'' '+
        '   WHEN DATEDIFF(week, GETDATE(), Committed_Delivery_Date) = 3 THEN ''1 - Three Weeks Prior To Committed Delivery Date'' '+
        '   WHEN DATEDIFF(week, GETDATE(), Committed_Delivery_Date) = 2 THEN ''2 - Two Weeks Prior To Committed Delivery Date'' '+
        '   WHEN DATEDIFF(week, GETDATE(), Committed_Delivery_Date) < 2 THEN ''3 - One Week Prior To Committed Delivery Date'' '+
        ' END IS NOT NULL AND '+
        '	Closed_By_Delivery IS NULL '+
      {$endregion}

      //Delivery Scorecards
      {$region 'SQL - Delivery Scorecards'}
      'UNION ALL '+
      ' '+
      'SELECT ID '+
      '	,jobnum '+
      '	,part '+
      '	,wonum '+
      '	,sales_class '+
      '	,contractor '+
      '	,job_name '+
      '	,job_location '+
      '	,Committed_Delivery_Date AS planned_ship_Date_byWeek '+
      '	,FFM_Export '+
      '	,planned_install_date '+
      '	,Installed '+
      '	,InstallCrew '+
      '	,lf_size_final '+
      '	,Driver '+
      '	,comments '+
      '	,delivery_comments '+
      '	,jobsitecomments '+
      '	,Incomplete_Delivery '+
      '	,Incomplete_Delivery_Comments '+
      '	,InstallComments '+
      '	,ProjectSuper '+
      '	,OfficePhone '+
      '	,CellPhone '+
      '	,sales_Initial '+
      '	,Region '+
      '	,Finish_type '+
      '	,Shipped '+
      '	,StreetAdress '+
      '	,Construction_Type '+
      '	,Miles_From_Shop '+
      '	,Full_Address '+
      '	,Finalized_Sales '+
      '	,Finalized_Sales_Amount '+
      '	,Committed_Delivery_Date '+
      '	,Site_Ready_Date '+
      '	,Wood_Type_Final '+
      '	,street_num '+
      '	,street_name '+
      '	,SuitePOBox '+
      '	,MasterSchedule_Comment '+
      '	,Orig_InstallCrew '+
      '	,Installed '+
      '	,PreBill_Sent '+
      '	,JobID '+
      '	,MfgStage '+
      '	,Mfg_Start '+
      '	,Mfg_Days '+
      '	,Mfg_Complete '+
      '	,pd_DaysStartCommit '+
      '	,Committed_Delivery_Qualifier '+
      '	,Delivery_Missing_LoggedInBy '+
      '	,Delivery_Missing_LoggedInDate '+
      '	,Shipped_Complete '+
      '	,Missing_Items '+
      '	,Missing_Comments '+
      '	,Closed_by_Delivery '+
      '	,Delivery_Complete '+
      '	,Closed_by_Mfg '+
      '	,DelInst_SentToCS '+
      '	,Committed_CabInstall '+
      '	,DeliveryStage '+
      '	,CabPL_Missing_Comments '+
      '	,Punch_Del_Complete '+
      '	,Punch_Del_CompleteDate '+
      '	,ComDel_Confirmed '+
      '	,Three_Week_Call '+
      '	,Two_Week_Call '+
      '	,One_Week_Call '+
      '	,Two_Day_Call '+
      '	,Email '+
      '	,tr_CKatDel '+
      '	,tr_Driver '+
      '	,CabMfg_Missing_Comments '+
      '	,Completed '+
      '	,Services '+
      '	,nextfollowup '+
      '	,NULL AS EarliestDelvDate '+
      '	,(SELECT ScheduledTemplateDate FROM CounterTop_Jobs WHERE JobID = Workorders_Del_View.JobID) AS ScheduledTemplateDate '+
      '	,DeliveryStage AS DeliveryStageCalc '+
      ' ,NULL AS MarketingName '+
      ' ,NULL AS ProjectName '+
      ' ,NULL AS [Plan] '+
      ' ,NULL AS [#ofCabs] '+
      'FROM Workorders_Del_View '+
      'WHERE JobNum <> 888 AND Closed_By_Delivery IS NULL ');
      {$endregion}
      Open;
    end;

    tvDeliveryDeliveryStage.GroupIndex            := 0;
    tvDeliveryCommitted_Delivery_Date.GroupIndex  := -1;
    tvDeliveryPlanned_Ship_Date_byWeek.GroupIndex := -1;

    SaveGridToRegistry(tvDelivery);
    tvDelivery.EndUpdate;
    RadioButton5.OnClick(Self);
    PCTRefreshButton1.Click;
  end;
  {$endregion}

  {$region 'Tab - 3: Truck Schedule'}
  if cxTabControl1.TabIndex = 3 then
  begin
    sTwoWeeksAgo := DateToStr(Now - 14);
    lvSchedule.GridView := tvTruckSchedule;
    dxComponentPrinter1Link1.ReportTitle.Text := 'Truck Schedule';
    dxComponentPrinter1.CurrentLink.PrinterPage.DMPaper := 5;
    GroupBox1.Visible := False;
    cbJobType.Visible := False;
    tvTruckScheduleTruckSchedID.Visible := False;
    tvDeliveryScheduledTemplateDate.Visible := False;

    qryTruckSched.Close;
    qryTruckSched.Open;

    tvTruckSchedule.DataController.Filter.BeginUpdate;
    try
      tvTruckSchedule.DataController.Filter.Root.Clear;
      AItemList := tvTruckSchedule.DataController.Filter.Root.AddItemList(fboOr);
      AItemList.AddItem(tvTruckScheduleShipped, foGreaterEqual, sTwoWeeksAgo, sTwoWeeksAgo);
      AItemList.AddItem(tvTruckScheduleShipped, foEqual, NULL, 'NULL');
      AItemList := tvTruckSchedule.DataController.Filter.Root.AddItemList(fboAnd);
      AItemList.AddItem(tvTruckScheduleSales_Class, foNotEqual, 'CC', 'CC');
    finally
      tvTruckSchedule.DataController.Filter.Active := True;
      tvTruckSchedule.DataController.Filter.EndUpdate;
    end;

    SaveGridToRegistry(tvTruckSchedule);
  end;
  {$endregion}

  {$region 'Tab - 4: Field Measure Schedule'}
  if cxTabControl1.TabIndex = 4 then
  begin
    lvSchedule.GridView := tvFieldMeasure;
    GroupBox1.Visible := False;
    cbJobType.Visible := False;
    btnUploadDocs.Visible := True;

    if not(datFieldMeasures.Active) then
    begin
      qryAssignedTo.Close;
      qryAssignedTo.Open;

      datFieldMeasures.Close;
      datFieldMeasures.Open;
    end;
    tvFieldMeasure.DataController.Groups.FullExpand;
  end;
  {$endregion}

  TotalTime:= SecondsBetween(StartTime, Now);
  Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
  Screen.Cursor := crDefault;
end;

procedure TfrmDeliverySchedule.datFieldMeasuresBeforePost(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('ReadyForMeasureBy').AsString := gasBinder.UserID;

  if DataSet.FieldByName('FirstMeasureCompletedDateOriginal').IsNull and
    not(DataSet.FieldByName('FirstMeasureCompletedDate').IsNull) then
    SendMeasureCompleteEmail(
      DataSet.FieldByName('JobNumPart').AsString,
       DataSet.FieldByName('Job_Name').AsString,
        DataSet.FieldByName('Sales_Initial').AsString
      ) ;
end;

procedure TfrmDeliverySchedule.datFieldMeasuresNewRecord(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmDeliverySchedule.LoadData;
var sToday : String;
begin
  Screen.Cursor := crSQLWait;

  if bDelivery then begin
    lvSchedule.GridView := tvDelivery;
    tvDelivery.BeginUpdate;

    tvDeliveryThree_Week_Call.Visible := False;
    tvDeliveryTwo_Week_Call.Visible := False;
    tvDeliveryOne_Week_Call.Visible := False;
    tvDeliveryTwo_Day_Call.Visible := False;
    tvDeliveryRegion.Visible := False;
    tvDeliveryEmail.Visible := True;
    tvDeliveryDeliveryStage.Visible := False;
    tvDeliveryClosed_by_Delivery.Visible := False;
    tvDeliveryPunch_Del_CommitDate.Visible := False;
    tvDeliveryComDel_Confirmed.Visible := False;
    tvDeliveryCabMfg_Missing_Comments.Visible := False;

    sToday := DateToStr(Now);

    with qryGrid do begin
      Close;
      sql.Clear;
      //ORIGINAL JOBS
      {$region 'SQL - Original Jobs'}
      sql.Add(
        'DECLARE @DATE DATETIME '+
        ' '+
        'SET @DATE = DATEADD(dd, - 120, GETDATE()) '+
        ' '+
        'SELECT ID '+
        '	,jobnum '+
        '	,part '+
        '	,wonum '+
        '	,sales_class '+
        '	,contractor '+
        '	,job_name '+
        '	,job_location '+
        '	,Committed_Delivery_Date AS planned_ship_Date_byWeek '+
        '	,FFM_Export '+
        '	,planned_install_date '+
        '	,Installed '+
        '	,InstallCrew '+
        '	,lf_size_final '+
        '	,Driver '+
        '	,comments '+
        '	,delivery_comments '+
        '	,jobsitecomments '+
        '	,Incomplete_Delivery '+
        '	,Incomplete_Delivery_Comments '+
        '	,InstallComments '+
        '	,ProjectSuper '+
        '	,OfficePhone '+
        '	,CellPhone '+
        '	,sales_Initial '+
        '	,Region '+
        '	,Finish_type '+
        '	,Shipped '+
        '	,StreetAdress '+
        '	,Construction_Type '+
        '	,Miles_From_Shop '+
        '	,Finalized_Sales '+
        '	,Finalized_Sales_Amount '+
        '	,Committed_Delivery_Date '+
        '	,Site_Ready_Date '+
        '	,Wood_Type_Final '+
        '	,street_num '+
        '	,street_name '+
        '	,SuitePOBox '+
        '	,MasterSchedule_Comment '+
        '	,Orig_InstallCrew '+
        '	,Installed '+
        '	,PreBill_Sent '+
        '	,JobID '+
        '	,MfgStage '+
        '	,Mfg_Start '+
        '	,Mfg_Days '+
        '	,Mfg_Complete '+
        '	,pd_DaysStartCommit '+
        '	,Committed_Delivery_Qualifier '+
        '	,Delivery_Missing_LoggedInBy '+
        '	,Delivery_Missing_LoggedInDate '+
        '	,Shipped_Complete '+
        '	,Missing_Items '+
        '	,Missing_Comments '+
        '	,Closed_by_Delivery '+
        '	,Delivery_Complete '+
        '	,Closed_by_Mfg '+
        '	,DelInst_SentToCS '+
        '	,Committed_CabInstall '+
        '	,DeliveryStage '+
        '	,CabPL_Missing_Comments '+
        '	,Punch_Del_Complete '+
        '	,Punch_Del_CompleteDate '+
        '	,ComDel_Confirmed '+
        '	,Three_Week_Call '+
        '	,Two_Week_Call '+
        '	,One_Week_Call '+
        '	,Two_Day_Call '+
        '	,Email '+
        '	,tr_CKatDel '+
        '	,tr_Driver '+
        '	,CabMfg_Missing_Comments '+
        '	,Completed '+
        '	,CASE  '+
        '		WHEN Mfg_7_DaysOut > Site_Ready_Date '+
        '			THEN Mfg_7_DaysOut '+
        '		ELSE Site_Ready_Date '+
        '		END AS EarliestDelvDate '+
        'FROM DelInstView '+
        'WHERE JobNum <> 888 AND DeliveryStage IS NOT NULL '+
        '	AND Punch_Del_CommitDate IS NULL '+
        '	AND Committed_Delivery_Date >= @DATE ');
      {$endregion}
      Open;
    end;
  end;

  if bPunchList then
  begin
    lvSchedule.GridView := tvDelivery;
    tvDelivery.BeginUpdate;

    tvDeliveryThree_Week_Call.Visible := False;
    tvDeliveryTwo_Week_Call.Visible := False;
    tvDeliveryOne_Week_Call.Visible := False;
    tvDeliveryTwo_Day_Call.Visible := False;
    tvDeliveryRegion.Visible := False;
    tvDeliveryEmail.Visible := True;
    tvDeliveryDeliveryStage.Visible := False;
    tvDeliveryClosed_by_Delivery.Visible := False;
    tvDeliveryPunch_Del_CommitDate.Visible := False;
    tvDeliveryComDel_Confirmed.Visible := False;
    tvDeliveryCabMfg_Missing_Comments.Visible := False;

    sToday := DateToStr(Now);

    with qryGrid do
    begin
      Close;
      Sql.Clear;
      //PUNCH LIST JOBS
      {$region 'SQL - Punchlist Jobs}
      sql.Add(
        'DECLARE @DATE DATETIME '+
        ' '+
        'SET @DATE = DATEADD(dd, - 120, GETDATE()) '+
        ' '+
        'SELECT ID '+
        '	,jobnum '+
        '	,part '+
        '	,wonum '+
        '	,sales_class '+
        '	,contractor '+
        '	,job_name '+
        '	,job_location '+
        '	,Committed_Delivery_Date AS planned_ship_Date_byWeek '+
        '	,FFM_Export '+
        '	,planned_install_date '+
        '	,Installed '+
        '	,InstallCrew '+
        '	,lf_size_final '+
        '	,Driver '+
        '	,comments '+
        '	,delivery_comments '+
        '	,jobsitecomments '+
        '	,Incomplete_Delivery '+
        '	,Incomplete_Delivery_Comments '+
        '	,InstallComments '+
        '	,ProjectSuper '+
        '	,OfficePhone '+
        '	,CellPhone '+
        '	,sales_Initial '+
        '	,Region '+
        '	,Finish_type '+
        '	,Shipped '+
        '	,StreetAdress '+
        '	,Construction_Type '+
        '	,Miles_From_Shop '+
        '	,Finalized_Sales '+
        '	,Finalized_Sales_Amount '+
        '	,Committed_Delivery_Date '+
        '	,Site_Ready_Date '+
        '	,Wood_Type_Final '+
        '	,street_num '+
        '	,street_name '+
        '	,SuitePOBox '+
        '	,MasterSchedule_Comment '+
        '	,Orig_InstallCrew '+
        '	,Installed '+
        '	,PreBill_Sent '+
        '	,JobID '+
        '	,MfgStage '+
        '	,Mfg_Start '+
        '	,Mfg_Days '+
        '	,Mfg_Complete '+
        '	,pd_DaysStartCommit '+
        '	,Committed_Delivery_Qualifier '+
        '	,Delivery_Missing_LoggedInBy '+
        '	,Delivery_Missing_LoggedInDate '+
        '	,Shipped_Complete '+
        '	,Missing_Items '+
        '	,Missing_Comments '+
        '	,Closed_by_Delivery '+
        '	,Delivery_Complete '+
        '	,Closed_by_Mfg '+
        '	,DelInst_SentToCS '+
        '	,Committed_CabInstall '+
        '	,DeliveryStage '+
        '	,CabPL_Missing_Comments '+
        '	,Punch_Del_Complete '+
        '	,Punch_Del_CompleteDate '+
        '	,ComDel_Confirmed '+
        '	,Three_Week_Call '+
        '	,Two_Week_Call '+
        '	,One_Week_Call '+
        '	,Two_Day_Call '+
        '	,Email '+
        '	,tr_CKatDel '+
        '	,tr_Driver '+
        '	,CabMfg_Missing_Comments '+
        '	,Completed '+
        '	,CASE  '+
        '		WHEN Mfg_7_DaysOut > Site_Ready_Date '+
        '			THEN Mfg_7_DaysOut '+
        '		ELSE Site_Ready_Date '+
        '		END AS EarliestDelvDate '+
        'FROM DelInstView '+
        'WHERE JobNum <> 888 AND DeliveryStage IS NOT NULL '+
        '	AND Closed_By_Delivery IS NULL '+
        '	AND Punch_Del_CommitDate >= @DATE ');

      {$endregion}
    end;
  end;

  tvDeliveryDeliveryStage.GroupIndex            := 0;
  tvDeliveryCommitted_Delivery_Date.GroupIndex  := -1;
  tvDeliveryPlanned_Ship_Date_byWeek.GroupIndex := -1;

  SaveGridToRegistry(tvDelivery);
  tvDelivery.EndUpdate;
  RadioButton5.OnClick(Self);
  PCTRefreshButton1.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmDeliverySchedule.DoorOrders1Click(Sender: TObject);
var
  frmShippedReport: TfrmShippedReport;
begin
  inherited;
  frmShippedReport := TfrmShippedReport.Create(Self);
  try
    frmShippedReport.sCaller := 'DELIVERY';
    frmShippedReport.ShowModal;
  finally
    frmShippedReport.Release;
  end;
end;

end.

