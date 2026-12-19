unit ufrmWindowCoveringTracking;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, Data.DB, cxDBData, cxTextEdit, cxCalendar, cxCurrencyEdit,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, PCTExpandAll, PCTCollapseAll, dxPSCore,
  dxPScxCommon, cxClasses, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxGridCustomView, cxGrid, cxMemo,
  cxHyperLinkEdit, uGridOperations, dxScrollbarAnnotations,
  cxGridCustomPopupMenu, cxGridPopupMenu, dxPScxDBEditorLnks, dxPSTextLnk,
  JvCreateProcess, Vcl.StdCtrls, System.UITypes, ShellAPI, cxCheckBox,
  cxDBLookupComboBox, System.ImageList, Vcl.ImgList, cxImageList,
  System.DateUtils, cxDateUtils, System.Types, cxVariants, cxImageComboBox,
  cxDropDownEdit, cxEditRepositoryItems, Data.Win.ADODB, dxPScxExtDBEditorLnks,
  dxPSPrVwAdv, dxPSPrVwRibbon, dxBarBuiltInMenu, dxSpellCheckerCore,
  dxSpellChecker, Vcl.AppEvnts, cxGridExportLink, dxUIAClasses;

type
  TfrmWindowCoveringTracking = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    tvSalesLog: TcxGridDBTableView;
    lvSalesLog: TcxGridLevel;
    grdWindowCovering: TcxGrid;
    tvSalesLogJobID: TcxGridDBColumn;
    tvSalesLogJobNum: TcxGridDBColumn;
    tvSalesLogPart: TcxGridDBColumn;
    tvSalesLogJob_Name: TcxGridDBColumn;
    tvSalesLogSales_Initial: TcxGridDBColumn;
    tvSalesLogWindowID: TcxGridDBColumn;
    tvSalesLogSold_Date: TcxGridDBColumn;
    tvSalesLogSold_Amount: TcxGridDBColumn;
    tvSalesLogFinalized_Date: TcxGridDBColumn;
    tvSalesLogFinalized_Amount: TcxGridDBColumn;
    tvSalesLogDeposit_Received: TcxGridDBColumn;
    tvSalesLogDeposit_Amount: TcxGridDBColumn;
    tvSalesLogOrdered_Date: TcxGridDBColumn;
    tvSalesLogOrderConfirmed_Date: TcxGridDBColumn;
    tvSalesLogInstallQuote_Sent: TcxGridDBColumn;
    tvSalesLogInstallQuote_Received: TcxGridDBColumn;
    tvSalesLogSiteInspection_Scheduled: TcxGridDBColumn;
    tvSalesLogSiteInspection_Complete: TcxGridDBColumn;
    tvSalesLogSiteIssues_Count: TcxGridDBColumn;
    tvSalesLogSiteIssues_Sent: TcxGridDBColumn;
    tvSalesLogSiteIssues_Complete: TcxGridDBColumn;
    tvSalesLogDeliveryInstall_Scheduled: TcxGridDBColumn;
    tvSalesLogDeliveryInstall_Complete: TcxGridDBColumn;
    tvSalesLogInstallInspected_Scheduled: TcxGridDBColumn;
    tvSalesLogInstallInspected_Complete: TcxGridDBColumn;
    tvSalesLogSentToContractor: TcxGridDBColumn;
    tvSalesLogReceivedByContractor: TcxGridDBColumn;
    tvSalesLogLostBid_Date: TcxGridDBColumn;
    tvSalesLogLostBid_Reason: TcxGridDBColumn;
    tvSalesLogLostBid_Detail: TcxGridDBColumn;
    tvSalesLogLostBid_AwardedTo: TcxGridDBColumn;
    tvSalesLogLostBid_Comments: TcxGridDBColumn;
    tvSalesLogJobFolderLink: TcxGridDBColumn;
    tvSalesLogStage: TcxGridDBColumn;
    tvSalesLogContractor: TcxGridDBColumn;
    tvSalesLogJob_Location: TcxGridDBColumn;
    tvSalesLogCurrentPrice: TcxGridDBColumn;
    tvSalesLogComments: TcxGridDBColumn;
    tvSalesLogTargetDelivery: TcxGridDBColumn;
    tvSalesLogNextFollowup: TcxGridDBColumn;
    tvSalesLogLoggedIn_By: TcxGridDBColumn;
    tvSalesLogLoggedIn_Date: TcxGridDBColumn;
    tvSalesLogReviewPM_Date: TcxGridDBColumn;
    tvSalesLogPaySent_Date: TcxGridDBColumn;
    tvSalesLogPaySent_Closed: TcxGridDBColumn;
    tvSalesLogPayReceived_Date: TcxGridDBColumn;
    tvSalesLogPayReceived_Closed: TcxGridDBColumn;
    tvSalesLogCabinetJobStage: TcxGridDBColumn;
    tvSalesLogPDSSalesRep: TcxGridDBColumn;
    tvSalesLogCurrentDate: TcxGridDBColumn;
    tvSalesLogPDSContractorRep: TcxGridDBColumn;
    tvSalesLogPDSJobRep: TcxGridDBColumn;
    tvSalesLogPCTContractorRep: TcxGridDBColumn;
    tvSalesLogPCTJobRep: TcxGridDBColumn;
    tvSalesLogCommitted_Delivery_Date: TcxGridDBColumn;
    tvSalesLogMaterials_Delivered: TcxGridDBColumn;
    tvSalesLogClosed_By_Payment: TcxGridDBColumn;
    tvSalesLogClosedByPaymentUser: TcxGridDBColumn;
    tvSalesLogClosedByPaymentDate: TcxGridDBColumn;
    tvSalesLogFirstMeeting: TcxGridDBColumn;
    tvSalesLogMeetingCount: TcxGridDBColumn;
    tvSalesLogDescription: TcxGridDBColumn;
    tvSalesLogCustomerJobStatus: TcxGridDBColumn;
    tvSalesLogCabinetJobStageDate: TcxGridDBColumn;
    tvSalesLogCabinetJobStageAmount: TcxGridDBColumn;
    tvSalesLogRequested_By: TcxGridDBColumn;
    tvSalesLogRequested_Date: TcxGridDBColumn;
    tvSalesLogComplete_By: TcxGridDBColumn;
    tvSalesLogComplete_Date: TcxGridDBColumn;
    tvSalesLogBidSent_By: TcxGridDBColumn;
    tvSalesLogBidSent_Date: TcxGridDBColumn;
    tvSalesLogBidSent_Amount: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton4: TToolButton;
    btnAddNew: TToolButton;
    cxLookAndFeelController1: TcxLookAndFeelController;
    ToolButton5: TToolButton;
    cxGridPopupMenu1: TcxGridPopupMenu;
    MainMenu1: TMainMenu;
    Reports1: TMenuItem;
    WindowCoveringOverviewReport1: TMenuItem;
    JvCreateProcess: TJvCreateProcess;
    gbJobSearch: TGroupBox;
    edtJobSearch: TEdit;
    LostWindowCoveringBids1: TMenuItem;
    lvContractor: TcxGridLevel;
    tvContractor: TcxGridDBTableView;
    tvContractorName: TcxGridDBColumn;
    tvContractorOwner: TcxGridDBColumn;
    tvContractorOffice_Location: TcxGridDBColumn;
    tvContractorSales_Person: TcxGridDBColumn;
    tvContractorNext_Follow_Up: TcxGridDBColumn;
    tvContractorRanking: TcxGridDBColumn;
    tvContractorStatus: TcxGridDBColumn;
    tvContractorLoggedInBy: TcxGridDBColumn;
    tvContractorLogInDate: TcxGridDBColumn;
    tvContractorLastChangedBy: TcxGridDBColumn;
    tvContractorLastChangeDate: TcxGridDBColumn;
    tvContractorNotesToAdmin: TcxGridDBColumn;
    tvContractorLicenseNumber: TcxGridDBColumn;
    tvContractorBilling_Terms: TcxGridDBColumn;
    tvContractorStatusDetail: TcxGridDBColumn;
    tvContractorID: TcxGridDBColumn;
    tvContractorCustomer_Type: TcxGridDBColumn;
    tvContractorJob_Site_Signs_Approved: TcxGridDBColumn;
    tvContractorLast_12_Mo_Finalized_Sales: TcxGridDBColumn;
    tvContractorLast_24_mo_Finalized_Sales: TcxGridDBColumn;
    tvContractorActiveBidAmount: TcxGridDBColumn;
    tvContractorActiveSalesAmount: TcxGridDBColumn;
    tvContractorFirstFinalizedSalesDate: TcxGridDBColumn;
    tvContractorTotalBidAmount: TcxGridDBColumn;
    tvContractorTotalSalesAmount: TcxGridDBColumn;
    tvContractorProject_Coord: TcxGridDBColumn;
    tvContractorTotalFinalizedAmount: TcxGridDBColumn;
    tvContractorStatus_Note: TcxGridDBColumn;
    tvContractorArea_Region: TcxGridDBColumn;
    tvContractorStage_Last_Change_DT: TcxGridDBColumn;
    tvContractorLastAssignedDate: TcxGridDBColumn;
    tvContractorPriority: TcxGridDBColumn;
    tvContractorStreet_Number: TcxGridDBColumn;
    tvContractorStreet_Name: TcxGridDBColumn;
    tvContractorAddress2: TcxGridDBColumn;
    tvContractorState: TcxGridDBColumn;
    tvContractorZip: TcxGridDBColumn;
    tvContractorPhone: TcxGridDBColumn;
    tvContractorRegion: TcxGridDBColumn;
    tvContractorSales_Person_Last_Assigned: TcxGridDBColumn;
    tvContractorBusinessProfile: TcxGridDBColumn;
    tvContractorLast_Posted_Status: TcxGridDBColumn;
    tvContractorLast_Posted_Stage: TcxGridDBColumn;
    tvContractorLast_Edit_Date: TcxGridDBColumn;
    tvContractorTotalLostBidAmount: TcxGridDBColumn;
    tvContractorLast_Status_Comment: TcxGridDBColumn;
    tvContractorLast_Status_Date: TcxGridDBColumn;
    tvContractorPrimary_Const_Type: TcxGridDBColumn;
    tvContractorAreas: TcxGridDBColumn;
    tvContractorProjectValues: TcxGridDBColumn;
    tvContractorProjectsPerYear: TcxGridDBColumn;
    tvContractorUsesDesigner: TcxGridDBColumn;
    tvContractorCompanyFit: TcxGridDBColumn;
    tvContractorBuyingProfile_Comments: TcxGridDBColumn;
    tvContractorPrimaryContactID: TcxGridDBColumn;
    tvContractorSubmit_Proposal_To: TcxGridDBColumn;
    tvContractorPrevious_Cabinet_Suppliers: TcxGridDBColumn;
    tvContractorYearsInBusiness: TcxGridDBColumn;
    tvContractorShowroomVisit: TcxGridDBColumn;
    tvContractorAvgCabCost: TcxGridDBColumn;
    tvContractorUsesCabs: TcxGridDBColumn;
    tvContractorUsesSelections: TcxGridDBColumn;
    tvContractorUsesCounters: TcxGridDBColumn;
    tvContractorUsesFlooring: TcxGridDBColumn;
    tvContractorUsesAppliances: TcxGridDBColumn;
    tvContractorUsesWindowCovers: TcxGridDBColumn;
    tvContractorServiceComments: TcxGridDBColumn;
    tvContractorPDSTargetCustomer: TcxGridDBColumn;
    tvContractorPrivateTourDate: TcxGridDBColumn;
    tvContractorLastFollowupComment: TcxGridDBColumn;
    tvContractorBusinessFolderLink: TcxGridDBColumn;
    tvContractorDocsAvailable: TcxGridDBColumn;
    tvContractorJobCount: TcxGridDBColumn;
    tvContractorFirstFinalizedDate: TcxGridDBColumn;
    tvContractorPastTwoYearsVolume: TcxGridDBColumn;
    tvContractorClosedRatio: TcxGridDBColumn;
    tvContractorSalesRep: TcxGridDBColumn;
    tvContractorNotes: TcxGridDBColumn;
    lvDeliveryLog: TcxGridLevel;
    tvDeliveryLog: TcxGridDBTableView;
    tvDeliveryLogID: TcxGridDBColumn;
    tvDeliveryLogJobNum: TcxGridDBColumn;
    tvDeliveryLogPart: TcxGridDBColumn;
    tvDeliveryLogContractor: TcxGridDBColumn;
    tvDeliveryLogJob_Name: TcxGridDBColumn;
    tvDeliveryLogJob_Location: TcxGridDBColumn;
    tvDeliveryLogSales_Initial: TcxGridDBColumn;
    tvDeliveryLogApproved_Sales: TcxGridDBColumn;
    tvDeliveryLogloggedin: TcxGridDBColumn;
    tvDeliveryLogbidsubmitted: TcxGridDBColumn;
    tvDeliveryLognextfollowupdate: TcxGridDBColumn;
    tvDeliveryLogbidresult: TcxGridDBColumn;
    tvDeliveryLogbidamount: TcxGridDBColumn;
    tvDeliveryLogbidresultdate: TcxGridDBColumn;
    tvDeliveryLogawardedto: TcxGridDBColumn;
    tvDeliveryLogawardreason: TcxGridDBColumn;
    tvDeliveryLogLost_Sales_Date: TcxGridDBColumn;
    tvDeliveryLogFinalized_Date: TcxGridDBColumn;
    tvDeliveryLogLoggedInBy: TcxGridDBColumn;
    tvDeliveryLogClose_Detail_ID: TcxGridDBColumn;
    tvDeliveryLogGreenFolderLink: TcxGridDBColumn;
    tvDeliveryLogCommitted_Delivery_Date: TcxGridDBColumn;
    tvDeliveryLogJobStage: TcxGridDBColumn;
    tvDeliveryLogLF_SIZE: TcxGridDBColumn;
    tvDeliveryLogSales_Amount: TcxGridDBColumn;
    tvDeliveryLogFinalized_Amount: TcxGridDBColumn;
    tvDeliveryLogGreen_Folder_Completed: TcxGridDBColumn;
    tvDeliveryLogQualifying_Close_Date: TcxGridDBColumn;
    tvDeliveryLogCustomer_Expected_Delivery: TcxGridDBColumn;
    tvDeliveryLogMfg_Start: TcxGridDBColumn;
    tvDeliveryLogPlanned_Install_Date: TcxGridDBColumn;
    tvDeliveryLogLast_FollowedUp_On: TcxGridDBColumn;
    tvDeliveryLogDelComments: TcxGridDBColumn;
    tvDeliveryLogLFbid: TcxGridDBColumn;
    tvDeliveryLogShipped: TcxGridDBColumn;
    tvDeliveryLogCommittedDeliveryWeeks: TcxGridDBColumn;
    tvDeliveryLogDelivery_Comments: TcxGridDBColumn;
    tvDeliveryLogRecordType: TcxGridDBColumn;
    tvDeliveryLogWindowID: TcxGridDBColumn;
    tvDeliveryLogGreenFolder_Complete: TcxGridDBColumn;
    tvDeliveryLogOrdered_Date: TcxGridDBColumn;
    tvDeliveryLogSiteInspection_Complete: TcxGridDBColumn;
    tvDeliveryLogDeliveryInstall_Scheduled: TcxGridDBColumn;
    tvDeliveryLogInstallInspected_Complete: TcxGridDBColumn;
    tvDeliveryLogFinalized_Sales: TcxGridDBColumn;
    tvDeliveryLogJobSiteShutdown: TcxGridDBColumn;
    tvDeliveryLogWindowStage: TcxGridDBColumn;
    tvDeliveryLogOrderPO_Num: TcxGridDBColumn;
    tvDeliveryLogJobFolderLink: TcxGridDBColumn;
    popChangeSortingFormat: TPopupMenu;
    GroupThisColumnByDay1: TMenuItem;
    GroupThisColumnByWeek1: TMenuItem;
    GroupThisColumnByMonth1: TMenuItem;
    GroupByQuarter1: TMenuItem;
    GroupThisColumnByYear1: TMenuItem;
    cxEditRepository1: TcxEditRepository;
    cxEditRepository1ImageComboBoxItem1: TcxEditRepositoryImageComboBoxItem;
    ilePLreport1: TMenuItem;
    ileMarginReport1: TMenuItem;
    ileFollowupReport1: TMenuItem;
    ilePOReport1: TMenuItem;
    lvCustomerService: TcxGridLevel;
    tvCustomerService: TcxGridDBTableView;
    tvCustomerServiceJobID: TcxGridDBColumn;
    tvCustomerServiceJobNum: TcxGridDBColumn;
    tvCustomerServicePart: TcxGridDBColumn;
    tvCustomerServiceContractor: TcxGridDBColumn;
    tvCustomerServiceJob_Name: TcxGridDBColumn;
    tvCustomerServiceJob_Location: TcxGridDBColumn;
    tvCustomerServiceSales_Initial: TcxGridDBColumn;
    tvCustomerServiceJobStage: TcxGridDBColumn;
    tvCustomerServiceWindowCoveringCommittedDeliveryDate: TcxGridDBColumn;
    tvCustomerServiceMfg_Start: TcxGridDBColumn;
    tvCustomerServiceCabinetShippedDate: TcxGridDBColumn;
    tvCustomerServiceWindowID: TcxGridDBColumn;
    tvCustomerServiceWindowCoveringInstallComletedDate: TcxGridDBColumn;
    tvCustomerServiceWindowStage: TcxGridDBColumn;
    tvCustomerServiceJobFolderLink: TcxGridDBColumn;
    tvCustomerServiceCustomerServiceID: TcxGridDBColumn;
    tvCustomerServiceCSLoginBy: TcxGridDBColumn;
    tvCustomerServiceCSLoginDate: TcxGridDBColumn;
    tvCustomerServiceCSType: TcxGridDBColumn;
    tvCustomerServiceCSFollowUpDate: TcxGridDBColumn;
    tvCustomerServiceCSComments: TcxGridDBColumn;
    tvCustomerServiceDeliveryInstall_Complete: TcxGridDBColumn;
    tvCustomerServiceCSClosedDate: TcxGridDBColumn;
    tvCustomerServiceCSClosedBy: TcxGridDBColumn;
    tvCustomerServiceCSAssignedTo: TcxGridDBColumn;
    tvCustomerServiceCabinetCommittedDeliveryDate: TcxGridDBColumn;
    tvCustomerServiceFollowUpNotes: TcxGridDBColumn;
    GroupBox1: TGroupBox;
    edtCSJobNum: TEdit;
    qryFindCS: TADODataSet;
    tvDeliveryLogTilSalesRep: TcxGridDBColumn;
    tvCustomerServiceTiLSalesRep: TcxGridDBColumn;
    Panel1: TPanel;
    tvSalesLogProductCost: TcxGridDBColumn;
    tvSalesLogProductPOCount: TcxGridDBColumn;
    tvSalesLogInstallCost: TcxGridDBColumn;
    tvSalesLogInstallPOCount: TcxGridDBColumn;
    tvSalesLogSalesProbability: TcxGridDBColumn;
    tvSalesLogPriceSchedule: TcxGridDBColumn;
    Modules1: TMenuItem;
    PriceSchedule1: TMenuItem;
    WindowCoveringActivityReport1: TMenuItem;
    dxSpellChecker1: TdxSpellChecker;
    tvDeliveryLogJobSuperContact: TcxGridDBColumn;
    tvDeliveryLogOwnerContact: TcxGridDBColumn;
    btnExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    tvSalesLogClosedBidDetail: TcxGridDBColumn;
    tvSalesLogClosedSaleDetail: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvSalesLogDblClick(Sender: TObject);
    procedure btnAddNewClick(Sender: TObject);
    procedure tvSalesLogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure WindowCoveringOverviewReport1Click(Sender: TObject);
    procedure edtJobSearchKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure LostWindowCoveringBids1Click(Sender: TObject);
    procedure grdWindowCoveringActiveTabChanged(Sender: TcxCustomGrid;
      ALevel: TcxGridLevel);
    procedure tvContractorCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvContractorCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvContractorMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure tvContractorNext_Follow_UpStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvContractorPermitRanking1GetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvContractorActiveBidAmountGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvDeliveryLogCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvDeliveryLogDblClick(Sender: TObject);
    procedure tvDeliveryLogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvDeliveryLogJobSiteShutdownStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure ileFollowupReport1Click(Sender: TObject);
    procedure ilePOReport1Click(Sender: TObject);
    procedure ilePLreport1Click(Sender: TObject);
    procedure ileMarginReport1Click(Sender: TObject);
    procedure edtCSJobNumKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvCustomerServiceDblClick(Sender: TObject);
    procedure tvCustomerServiceEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvSalesLogCustomerJobStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvSalesLogWindowActionNeededStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure PriceSchedule1Click(Sender: TObject);
    procedure WindowCoveringActivityReport1Click(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);

  private
    { Private declarations }
    HitColumn: Integer;
    procedure ExecuteApp(sAppName, sPath: String);
    procedure GetLatestAppVersion(sSentAppName: String);
    procedure JobSearch(const aSearch: String);
    procedure LaunchReports(const sFile: string);
    procedure CSSearch(const aJobNum: String);
  public
    { Public declarations }
  end;

var
  frmWindowCoveringTracking: TfrmWindowCoveringTracking;
  LOCAL_APP_FOLDER:   String;
  SHARED_APP_FOLDER:  String;
  SHARED_ROOT_FOLDER: String;

implementation

uses uGasBinder, udmWindowCoveringTracking, ufrmWindowCoveringJobSelect,
  udmProductLines, ufrmProductLines, ufrmProgress, udmGASBinder,
  uAssocExec, ufrmFindWindowCoveringJob, ufrmLeadsDataEntry, ufrmWindowCoveringCustomerService,
  ufrmWindowCoveringCustomerServiceDEF, ufrmWindowCoveringPriceSchedule;

{$R *.dfm}

procedure TfrmWindowCoveringTracking.WindowCoveringActivityReport1Click(
  Sender: TObject);
begin
  inherited;
  LaunchReports('gmWindowActivityReport.exe');
end;

procedure TfrmWindowCoveringTracking.WindowCoveringOverviewReport1Click(
  Sender: TObject);
begin
  inherited;
  LaunchReports('gmWindowOverviewReport.exe');
end;

procedure TfrmWindowCoveringTracking.btnExcelClick(Sender: TObject);
begin
  inherited;
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdWindowCovering, False, True, True, 'xls');
  end;
end;

procedure TfrmWindowCoveringTracking.CSSearch(const aJobNum: String);
var
  FWindowID, FJobID: Integer;
  frmWindowCoveringCustomerService: TfrmWindowCoveringCustomerService;
begin
  Screen.Cursor := crSQLWait;
  if FindWindowCoveringJob(edtCSJobNum.Text, FWindowID, FJobID) then
  begin
    frmWindowCoveringCustomerService := TfrmWindowCoveringCustomerService.Create(Self);
    try
      frmWindowCoveringCustomerService.JobID := FJobID;
      frmWindowCoveringCustomerService.WindowID := FWindowID;
      frmWindowCoveringCustomerService.UserID := gasBinder.UserID;
      frmWindowCoveringCustomerService.ShowModal;
    finally
      frmWindowCoveringCustomerService.Release;
      btnRefreshGrid.Click;
    end;
  end;
  Screen.Cursor := crDefault;
  btnRefreshGrid.Click;
end;

procedure TfrmWindowCoveringTracking.edtCSJobNumKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then
  begin
    if (Length(edtCSJobNum.Text) > 0) then CSSearch(edtCSJobNum.Text);
    edtCSJobNum.Clear;
  end;
end;

procedure TfrmWindowCoveringTracking.edtJobSearchKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then
  begin
    if (Length(edtJobSearch.Text) > 0) then JobSearch(edtJobSearch.Text);
  end;
end;

procedure TfrmWindowCoveringTracking.ExecuteApp(sAppName, sPath: String);
var
  sAppName1: String;
begin
  try
    AppLog.Msg := '  Enter Execute App: [' + sAppName+', '+ sPath + ']';

    with frmProgress do
    begin
      frmProgress := TfrmProgress.Create(application);
      frmProgress.lblCaption.Caption := 'Executing... ';
      frmProgress.lblStatement.Caption := '';
      frmProgress.ProgressBar.Visible := false;
      frmProgress.btnCancel.Visible := False;
      frmProgress.Update;
      AppLog.Msg := 'Executing: ' + sAppName;
    end;
    Application.ProcessMessages;

    if Pos('.exe',sAppName) > 0 then
      sAppName1:= LeftStr(sAppName, Pos('.exe', sAppName) + 3);

    ShowStatusMsg(GetCurrentDir);
    if (not FileExists(sAppName1)) then
    begin
      frmProgress.lblCaption.Caption:= 'Application not found!';
      frmProgress.lblStatement.Caption:= 'Getting latest version of ' + sAppName1;
      frmProgress.Show;
      GetLatestAppVersion(sAppName);
      AppLog.Msg := '  Update required for ' + ExtractFileName(sAppName1);
      exit;
    end;
    frmProgress.Update;
    Application.ProcessMessages;

    with jvCreateProcess do
    begin
      frmProgress.Update;
      Application.ProcessMessages;
      AppLog.Msg := '  Executing: ['+ sAppName + ']';
      Commandline  := sAppName;
      CurrentDirectory := sPath;
      WaitForTerminate := False;
      Run;
      Application.ProcessMessages;
      frmProgress.Update;
    end;

    Application.ProcessMessages;
    frmProgress.Update;
  finally
    frmProgress.Close;
    FreeAndNil(frmProgress);
    AppLog.Msg := '  EXIT ExecuteApp';
  end;
end;

procedure TfrmWindowCoveringTracking.FormCreate(Sender: TObject);
begin
  FormRev := '2.0o';
  inherited;
  TdxVisualRefinements.Reset;
  //used for running standalone report apps
  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';
end;

procedure TfrmWindowCoveringTracking.FormShow(Sender: TObject);
var
  SalesFilter, DeliveryFilter: TcxFilterCriteriaItemList;
begin
  inherited;
  with tvContractor.DataController.Filter do
  begin
    BeginUpdate;
    Clear;
    tvContractor.DataController.Filter.AddItem(Root,tvContractorStatus, foNotLike, '%Closed%', 'Closed');
    Active := True;
    EndUpdate;
  end;

  tvSalesLog.DataController.Filter.BeginUpdate;
  try
    tvSalesLog.DataController.Filter.Root.Clear;
    SalesFilter := tvSalesLog.DataController.Filter.Root.AddItemList(fboOr);
    SalesFilter.AddItem(tvSalesLogStage, foEqual, '01 - Qualified', '01 - Qualified');
    SalesFilter.AddItem(tvSalesLogStage, foEqual, '02 - Bid', '02 - Bid');
    SalesFilter.AddItem(tvSalesLogStage, foEqual, '03 - Sold', '03 - Sold');
  finally
    tvSalesLog.DataController.Filter.Active := True;
    tvSalesLog.DataController.Filter.EndUpdate;
  end;

  tvDeliveryLog.DataController.Filter.BeginUpdate;
  try
    tvDeliveryLog.DataController.Filter.Root.Clear;
    DeliveryFilter := tvDeliveryLog.DataController.Filter.Root.AddItemList(fboOr);
    DeliveryFilter.AddItem(tvDeliveryLogWindowStage, foEqual, '04 - Finalized', '04 - Finalized');
    DeliveryFilter.AddItem(tvDeliveryLogWindowStage, foEqual, '05 - Material Ordered', '05 - Material Ordered');
    DeliveryFilter.AddItem(tvDeliveryLogWindowStage, foEqual, '06 - Material Received', '06 - Material Received');
  finally
    tvDeliveryLog.DataController.Filter.Active := True;
    tvDeliveryLog.DataController.Filter.EndUpdate;
  end;

  tvCustomerService.DataController.Filter.BeginUpdate;
  try
    tvCustomerService.DataController.Filter.Root.Clear;
    tvCustomerService.DataController.Filter.Root.AddItem
          (tvCustomerServiceCSClosedDate, foEqual, NULL ,'Not Closed');
  finally
    tvCustomerService.DataController.Filter.Active := True;
    tvCustomerService.DataController.Filter.EndUpdate;
  end;

  grdWindowCovering.ActiveLevel := lvSalesLog;
  SaveGridToRegistry(tvContractor);
  SaveGridToRegistry(tvSalesLog);
  SaveGridToRegistry(tvDeliveryLog);
  SaveGridToRegistry(tvCustomerService);
end;

procedure TfrmWindowCoveringTracking.GetLatestAppVersion(sSentAppName: String);
var
  sAppName,
  sAppParams,
  sWorkingDirectory,
  sAppVer,
  sDBServer,
  sCommandLine: String;
  bWaitForTerminate: Boolean;
begin
  AppLog.Msg := '    Enter GetLatestAppVersion: [' + sSentAppName + ']';

  sAppParams:= 'AppParams="' + RightStr(sSentAppName, Length(sSentAppName) - Pos('.exe', sSentAppName) - 4) + '"';
  sAppName:= LeftStr(sSentAppName, Pos('.exe', sSentAppName) + 3);
  sWorkingDirectory:=  GetCurrentDir;
  sWorkingDirectory := 'C:\pcttoday\modules';
  if pos('.\', sWorkingDirectory) = 1 then
  begin
    sWorkingDirectory:= RightStr(sWorkingDirectory, Length(sWorkingDirectory) - 2);
    sWorkingDirectory:= ExtractFilePath(Application.ExeName) + sWorkingDirectory;
  end;

  sAppName:= ExtractFileName(sAppName);
  sDBServer:= 'dbServer=' + dmgasBinder.sServer;
  AppLog.Msg := '    Searching for Active App: ' + sAppName;
  with dmGASBinder.qrySearch do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM gasApps WHERE AppID = ''' + sAppName + ''' AND Active = 1');
    Open;
    if not Eof then
    begin
      sAppVer:= FieldByName('CurrentVersion').AsString;
      AppLog.Msg := '    APP Version FOUND';
    end
    else
    begin
      MessageDlg('Cannot find a current version of ' + sAppName + '. Please notify IT',
                 mtError, [mbOK], 0);
      AppLog.Msg := '      Could not find an active version of ' + sAppName;
      AppLog.Msg := '    Exit GetLatestAppVersion: [' + sSentAppName + ']';
      exit;
    end;
  end;

  sCommandLine :=
    SHARED_APP_FOLDER + 'gasGUM.EXE AppID=' + sAppName +
      ' AppVer=' + sAppVer + ' AppDir=' + sWorkingDirectory +
      ' AutoUpdate=True ' + sDBServer + ' ' + sAppParams;

  AppLog.Msg := 'CommandLine = ' + sCommandLine;
  Applog.Msg := 'Current Directory = ' + GetCurrentDir;
  Applog.Msg := '    Working Directory = ' + sWorkingDirectory;
  Applog.Msg := 'Calling gasGUM: ' + sCommandline;

  with JvCreateProcess do
  begin
    CommandLine:= sCommandLine;
    CurrentDirectory:= '';
    bWaitForTerminate:= WaitForTerminate;
    WaitForTerminate:= True;
    Run;
    while state = psWaiting do
    begin
      Sleep(100);
      Application.ProcessMessages;
    end;
    WaitForTerminate:= bWaitForTerminate;
  end;

  AppLog.Msg := '    Exit GetLatestAppVersion: [' + sSentAppName + ']';
end;

procedure TfrmWindowCoveringTracking.grdWindowCoveringActiveTabChanged(
  Sender: TcxCustomGrid; ALevel: TcxGridLevel);
begin
  inherited;
  Screen.Cursor := crSQLWait;

  if (ALevel = lvContractor) and not(dmWindowCoveringTracking.qryContractor.Active) then
  begin
    dmWindowCoveringTracking.qryContractor.Close;
    dmWindowCoveringTracking.qryContractor.Open;
  end;

  if (ALevel = lvSalesLog) and not(dmWindowCoveringTracking.qrySalesLog.Active) then
  begin
    dmWindowCoveringTracking.qrySalesLog.Close;
    dmWindowCoveringTracking.qrySalesLog.Open;
  end;

  if (ALevel = lvDeliveryLog) and not(dmWindowCoveringTracking.qryDeliveryLog.Active) then
  begin
    dmWindowCoveringTracking.qryDeliveryLog.Close;
    dmWindowCoveringTracking.qryDeliveryLog.Open;
  end;

  if (ALevel = lvCustomerService) and not(dmWindowCoveringTracking.qryCustomerService.Active) then
  begin
    dmWindowCoveringTracking.qryCustomerService.Close;
    dmWindowCoveringTracking.qryCustomerService.Open;
  end;

  Screen.Cursor := crDefault;
end;

procedure TfrmWindowCoveringTracking.ileFollowupReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmWindowFollwUpReport.exe');
end;

procedure TfrmWindowCoveringTracking.ileMarginReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmWindowMarginReport.exe');
end;

procedure TfrmWindowCoveringTracking.ilePLreport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmWindowPLReport.exe');
end;

procedure TfrmWindowCoveringTracking.ilePOReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmWindowPOReport.exe');
end;

procedure TfrmWindowCoveringTracking.JobSearch(const aSearch: String);
var
  FWindowID, FJobID: Integer;
  frmProductLines: TfrmProductLines;
begin
  Screen.Cursor := crSQLWait;
  if FindWindowCoveringJob(edtJobSearch.Text, FWindowID, FJobID) then
  begin
    frmProductLines := TfrmProductLines.Create(Self);
    try
      frmProductLines.JobID := FJobID;
      frmProductLines.UserID := gasBinder.UserID;
      frmProductLines.ShowAppliance := False;
      frmProductLines.ShowDesign := False;
      frmProductLines.ShowWindow := True;
      frmProductLines.ShowCounterTop := False;
      frmProductLines.ShowFloor := False;
      frmProductLines.ShowModal;
    finally
      frmProductLines.Release;
    end;
  end;
  Screen.Cursor := crDefault;
  btnRefreshGrid.Click;
end;

procedure TfrmWindowCoveringTracking.LaunchReports(const sFile: string);
begin
  Screen.Cursor := crHourGlass;

  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + gasBinder.UserID
     + ' AutoUpdate=True',
     ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

procedure TfrmWindowCoveringTracking.LostWindowCoveringBids1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmLostWindowBidsReport.exe');
end;

procedure TfrmWindowCoveringTracking.PriceSchedule1Click(Sender: TObject);
var
  frmWindowCoveringPriceSchedule: TfrmWindowCoveringPriceSchedule;
begin
  inherited;
  frmWindowCoveringPriceSchedule := TfrmWindowCoveringPriceSchedule.Create(self);
  try
    frmWindowCoveringPriceSchedule.UserID := gasBinder.UserID;
    frmWindowCoveringPriceSchedule.ShowModal;
  finally
    frmWindowCoveringPriceSchedule.Release;
  end;
end;

procedure TfrmWindowCoveringTracking.tvContractorActiveBidAmountGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText = '$0' then AText := '';
end;

procedure TfrmWindowCoveringTracking.tvContractorCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID, iContractorID : Integer;
  sFolderName, sContractor : String;
  SelectedContractor: String;
//  frmLeadsDataEntry: TfrmLeadsDataEntry;
begin
  inherited;
  if tvContractor.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crSQLWait;
  if ACellViewInfo.Item.Name = 'tvContractorBusinessFolderLink' then
  begin
    iRecordID := tvContractor.Controller.SelectedRecords[0].RecordIndex;
    sFolderName := VarToStr(tvContractor.DataController.GetValue(iRecordID, tvContractorBusinessFolderLink.Index));
    if (Length(sFolderName) > 0) and (DirectoryExists(sFolderName)) then
    begin
      ShellExecute(Application.Handle, 'open', 'explorer.exe',
          PChar('/open,"' + sFolderName+'"'), nil, SW_NORMAL);
    end;
  end
  else
  begin
    iRecordID:= tvContractor.Controller.SelectedRecords[0].RecordIndex;
    SelectedContractor:= tvContractor.DataController.GetValue(iRecordID, tvContractorName.Index);
    iContractorID := tvContractor.DataController.GetValue(iRecordID, tvContractorID.Index);
    sContractor := tvContractor.DataController.GetValue(iRecordID, tvContractorName.Index);
    try
      if frmLeadsDataEntry = nil then
        frmLeadsDataEntry := TfrmLeadsDataEntry.Create(Self);

      frmLeadsDataEntry.SelectedContractor := SelectedContractor;
      frmLeadsDataEntry.iContractorID := iContractorID;
      frmLeadsDataEntry.sContractor := sContractor;
      frmLeadsDataEntry.ProductLine := 'Window Covering';
      frmLeadsDataEntry.AsBusiness := 'Contractor';
      frmLeadsDataEntry.ShowModal;
    finally
//      frmLeadsDataEntry.Release;
    end;
    btnRefreshGrid.Click;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmWindowCoveringTracking.tvContractorCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmWindowCoveringTracking.tvContractorMouseDown(Sender: TObject;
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
        popChangeSortingFormat.Popup(APoint.X,Apoint.Y)
      end;
    end
  end;
end;

procedure TfrmWindowCoveringTracking.tvContractorNext_Follow_UpStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ARecord.Values[AItem.Index] < Date then AStyle := dmWindowCoveringTracking.styRed;
  if ARecord.Values[AItem.Index] = Date then AStyle := dmWindowCoveringTracking.styGreen;
end;

procedure TfrmWindowCoveringTracking.tvContractorPermitRanking1GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText = '0' then AText := '';
end;

procedure TfrmWindowCoveringTracking.tvCustomerServiceDblClick(Sender: TObject);
var
  Site: TcxGridSite;
  p: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  iRecordID, FCSID, FJobID, FWindowID : integer;
  frmWindowCoveringCustomerServiceDEF: TfrmWindowCoveringCustomerServiceDEF;
begin
  Screen.Cursor := crSQLWait;
  Site := Sender as TcxGridSite;
  p := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(p);

  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvCustomerService.Controller.SelectedRecords[0].RecordIndex;
      FJobID := tvCustomerService.DataController.GetValue(iRecordID, tvCustomerServiceJobID.Index);
      FWindowID := tvCustomerService.DataController.GetValue(iRecordID, tvCustomerServiceWindowID.Index);
      FCSID := tvCustomerService.DataController.GetValue(iRecordID, tvCustomerServiceCustomerServiceID.Index);
      frmWindowCoveringCustomerServiceDEF := TfrmWindowCoveringCustomerServiceDEF.Create(Self);
      try
        frmWindowCoveringCustomerServiceDEF.CSID := FCSID;
        frmWindowCoveringCustomerServiceDEF.WindowID := FWindowID;
        frmWindowCoveringCustomerServiceDEF.UserID := gasBinder.UserID;
        frmWindowCoveringCustomerServiceDEF.JobID := FJobID;
        frmWindowCoveringCustomerServiceDEF.ShowModal;
      finally
        frmWindowCoveringCustomerServiceDEF.Release;
        btnRefreshGrid.Click;
      end;
    end
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmWindowCoveringTracking.tvCustomerServiceEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if AItem = tvCustomerServiceJobFolderLink then AAllow := True else AAllow := False;
end;

procedure TfrmWindowCoveringTracking.tvDeliveryLogCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmWindowCoveringTracking.tvDeliveryLogDblClick(Sender: TObject);
var
  iRecordID : integer;
  frmProductLines: TfrmProductLines;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  iRecordID := tvDeliveryLog.Controller.SelectedRecords[0].RecordIndex;
  frmProductLines := TfrmProductLines.Create(Self);
  try
    frmProductLines.JobID := tvDeliveryLog.DataController.GetValue(iRecordID, tvDeliveryLogID.Index);
    frmProductLines.UserID := gasBinder.UserID;
    frmProductLines.ShowAppliance := False;
    frmProductLines.ShowDesign := False;
    frmProductLines.ShowWindow := True;
    frmProductLines.ShowCounterTop := False;
    frmProductLines.ShowFloor := False;
    frmProductLines.ShowModal;
  finally
    frmProductLines.Release;
  end;

  btnRefreshGrid.Click;
  Screen.Cursor := crArrow;
end;

procedure TfrmWindowCoveringTracking.tvDeliveryLogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvDeliveryLogJobFolderLink then AAllow := True;
end;

procedure TfrmWindowCoveringTracking.tvDeliveryLogJobSiteShutdownStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (UpperCase(VarToStr(ARecord.Values[AItem.Index])) = 'TRUE') then aStyle := dmWindowCoveringTracking.styClosed;
  if (UpperCase(VarToStr(ARecord.Values[AItem.Index])) = 'FALSE') then aStyle := dmWindowCoveringTracking.styOpen;
end;

procedure TfrmWindowCoveringTracking.tvSalesLogCustomerJobStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  aStyle := dmWindowCoveringTracking.styRed;

  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Not Awarded') then aStyle := dmWindowCoveringTracking.styRed
  else
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Awarded') then aStyle := dmWindowCoveringTracking.styGreen
  else
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Bidding') then aStyle := dmWindowCoveringTracking.styYellow;
end;

procedure TfrmWindowCoveringTracking.tvSalesLogDblClick(Sender: TObject);
var
  iRecordID : integer;
  frmProductLines: TfrmProductLines;
begin
  inherited;
  Screen.Cursor := crSQLWait;
    iRecordID := tvSalesLog.Controller.SelectedRecords[0].RecordIndex;
  frmProductLines := TfrmProductLines.Create(Self);
  try
    frmProductLines.JobID := tvSalesLog.DataController.GetValue(iRecordID, tvSalesLogJobID.Index);
    frmProductLines.UserID := gasBinder.UserID;
    frmProductLines.ShowAppliance := False;
    frmProductLines.ShowDesign := False;
    frmProductLines.ShowWindow := True;
    frmProductLines.ShowCounterTop := False;
    frmProductLines.ShowFloor := False;
    frmProductLines.ShowModal;
  finally
    frmProductLines.Release;
  end;

  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmWindowCoveringTracking.tvSalesLogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if AItem = tvSalesLogJobFolderLink then AAllow := True else AAllow := False;
end;

procedure TfrmWindowCoveringTracking.tvSalesLogWindowActionNeededStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  cellValue: String;
begin
  inherited;
   cellValue := VarToStr(ARecord.Values[Aitem.Index]);

  if (ContainsText(cellValue, 'Request')) or
      (ContainsText(cellValue, 'Send')) then aStyle := dmWindowCoveringTracking.styRed;

  if ContainsText(cellValue, 'Follow-Up') then aStyle := dmWindowCoveringTracking.styGreen;
end;

procedure TfrmWindowCoveringTracking.btnAddNewClick(Sender: TObject);
begin
  inherited;
   try
  if frmWindowCoveringJobSelect = nil then
    Application.CreateForm(TfrmWindowCoveringJobSelect, frmWindowCoveringJobSelect);
    frmWindowCoveringJobSelect.ShowModal;
  finally
    FreeAndNil(frmWindowCoveringJobSelect);
    btnRefreshGrid.Click;
  end;
end;

end.
