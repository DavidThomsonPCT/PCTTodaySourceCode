unit ufrmSalesEngineering;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  cxStyles, cxCustomData, cxGraphics, System.Types,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit,
  cxCalendar, cxButtonEdit, cxCurrencyEdit, cxCheckBox, cxMemo,
  dxSkinscxPCPainter, cxPC, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls,
  cxGridCustomView, cxGrid, PCTPrintPreview, PCTPageSetup, PCTPrint,
  ToolWin, uGridOperations, PCTExpandAll, PCTCollapseAll, uExecuteApp,
  ADODB, StrUtils, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSCore, dxPScxCommon, cxVariants, cxHint, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges, System.UITypes,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxScreenTip, dxCustomHint, dxPScxDBEditorLnks,
  dxPSTextLnk, dxPSLbxLnk, dxScrollbarAnnotations, cxImageComboBox, Vcl.StdCtrls,
  cxHyperLinkEdit, PCTResetGrid, PCTRefreshButton, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxSpellCheckerCore, dxSpellChecker, Vcl.AppEvnts, dxBarBuiltInMenu,
  cxGridCustomPopupMenu, cxGridPopupMenu, System.ImageList, Vcl.ImgList,
  cxImageList, System.DateUtils, cxDateUtils, dxUIAClasses, cxButtons;

type
  TfrmSalesEngineering = class(TPCTSecureForm)
    grdSalesEngineering: TcxGrid;
    tvSalesEngineering: TcxGridDBTableView;
    tvSalesEngineeringPriority: TcxGridDBColumn;
    tvSalesEngineeringJobNum: TcxGridDBColumn;
    tvSalesEngineeringPart: TcxGridDBColumn;
    tvSalesEngineeringContractor: TcxGridDBColumn;
    tvSalesEngineeringJob_Name: TcxGridDBColumn;
    tvSalesEngineeringSales_Initial: TcxGridDBColumn;
    tvSalesEngineeringDeposit_Received: TcxGridDBColumn;
    tvSalesEngineeringSales_Field_Measure: TcxGridDBColumn;
    tvSalesEngineeringDesignerInitiated: TcxGridDBColumn;
    tvSalesEngineeringSales_Amount: TcxGridDBColumn;
    tvSalesEngineeringDBGreen_Folder_Completed: TcxGridDBColumn;
    tvSalesEngineeringDesign_Engineering: TcxGridDBColumn;
    tvSalesEngineeringConst_Engineering: TcxGridDBColumn;
    tvSalesEngineeringPreEngineered: TcxGridDBColumn;
    tvSalesEngineeringSalesEngReview: TcxGridDBColumn;
    tvSalesEngineeringSalesIssuesAnsw: TcxGridDBColumn;
    tvSalesEngineeringImplement_Sales_Issues: TcxGridDBColumn;
    tvSalesEngineeringPrepareJobForShopEng: TcxGridDBColumn;
    tvSalesEngineeringCAD: TcxGridDBColumn;
    tvSalesEngineeringDBFinalized_Sales: TcxGridDBColumn;
    tvSalesEngineeringFinalizedSalesAmount: TcxGridDBColumn;
    tvSalesEngineeringLF_Final: TcxGridDBColumn;
    tvSalesEngineeringDesignComments: TcxGridDBColumn;
    tvSalesEngineeringClosedBySalesEng: TcxGridDBColumn;
    tvSalesEngineeringCheckImplementation: TcxGridDBColumn;
    tvSalesEngineeringEngDesignReview: TcxGridDBColumn;
    tvSalesEngineeringEngineeringComp: TcxGridDBColumn;
    tvSalesEngineeringDBColumnID: TcxGridDBColumn;
    tvFieldMeasure: TcxGridDBTableView;
    tvFieldMeasureID: TcxGridDBColumn;
    tvFieldMeasureJobNum: TcxGridDBColumn;
    tvFieldMeasurePart: TcxGridDBColumn;
    tvFieldMeasureSales_Class: TcxGridDBColumn;
    tvFieldMeasureContractor: TcxGridDBColumn;
    tvFieldMeasureBuyer: TcxGridDBColumn;
    tvFieldMeasureOwner: TcxGridDBColumn;
    tvFieldMeasureJob_Name: TcxGridDBColumn;
    tvFieldMeasureJob_Location: TcxGridDBColumn;
    tvFieldMeasureLF_SIZE: TcxGridDBColumn;
    tvFieldMeasureApproved_Sales: TcxGridDBColumn;
    tvFieldMeasureSales_Amount: TcxGridDBColumn;
    tvFieldMeasureSales_Initial: TcxGridDBColumn;
    tvFieldMeasureScheduled_For_Measure: TcxGridDBColumn;
    tvFieldMeasureOne_time_measure: TcxGridDBColumn;
    tvFieldMeasureSales_Field_Measure: TcxGridDBColumn;
    tvFieldMeasureFinal_Field_Measure: TcxGridDBColumn;
    tvFieldMeasureScheduled_Final_Measure: TcxGridDBColumn;
    tvFieldMeasureComments: TcxGridDBColumn;
    tvFieldMeasureStreet_Address: TcxGridDBColumn;
    tvFieldMeasureFlaggedGreen2: TcxGridDBColumn;
    tvFieldMeasureSales_Field_Measure_Notes: TcxGridDBColumn;
    tvFieldMeasureScheduled_For_Measure_Notes: TcxGridDBColumn;
    tvFieldMeasureFinal_Field_Measure_Notes: TcxGridDBColumn;
    tvFieldMeasureFinal_Field_Measure_Target_Notes: TcxGridDBColumn;
    tvFieldMeasureJobSiteComments: TcxGridDBColumn;
    tvFieldMeasureStreet_Num: TcxGridDBColumn;
    tvFieldMeasureStreet_Name: TcxGridDBColumn;
    tvFieldMeasureState: TcxGridDBColumn;
    tvFieldMeasureSuitePOBox: TcxGridDBColumn;
    tvFieldMeasureZip: TcxGridDBColumn;
    lvSalesEngineering: TcxGridLevel;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    tvSalesEngineeringConst_Design_Eng: TcxGridDBColumn;
    tvSalesEngineeringSite_Ready_Date: TcxGridDBColumn;
    tvSalesEngineeringCustomer_Expected_Delivery: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    Yellow: TcxStyle;
    Red: TcxStyle;
    tvSalesEngineeringJobStage: TcxGridDBColumn;
    tvSalesEngineeringJobID: TcxGridDBColumn;
    JvMainMenu1: TJvMainMenu;
    mitmReports: TMenuItem;
    cxStyle1: TcxStyle;
    popColorCell: TPopupMenu;
    Highlight: TMenuItem;
    ClearHighlight: TMenuItem;
    cxStyle2: TcxStyle;
    cxStyle3: TcxStyle;
    tvSalesEngineeringHighlight_JobNum: TcxGridDBColumn;
    tvSalesEngineeringHighlight_DepositReceived: TcxGridDBColumn;
    tvSalesEngineeringHighlight_PreEng: TcxGridDBColumn;
    tvSalesEngineeringHighlight_DesConstr: TcxGridDBColumn;
    tvSalesEngineeringHighlight_SalesEngReview: TcxGridDBColumn;
    tvSalesEngineeringHighlight_SalesIssuesAnsw: TcxGridDBColumn;
    tvSalesEngineeringHighlight_SalesIssuesImpl: TcxGridDBColumn;
    tvSalesEngineeringHighlight_PrepEng: TcxGridDBColumn;
    tvSalesEngineeringHighlight_CAD: TcxGridDBColumn;
    tvSalesEngineeringHighlight_EngLogLF: TcxGridDBColumn;
    cxHintStyleController1: TcxHintStyleController;
    tvSalesEngineeringHighlight_DesignComments: TcxGridDBColumn;
    tvSalesEngineeringHighlight_LF_Size_Final: TcxGridDBColumn;
    tvSalesEngineeringEngReview_AssignedEng: TcxGridDBColumn;
    tvSalesEngineeringMfg_Start: TcxGridDBColumn;
    tvSalesEngineeringCommitted_Delivery_Date: TcxGridDBColumn;
    tvSalesEngineeringMTO_Started_Date: TcxGridDBColumn;
    tvSalesEngineeringHighlight_MTO: TcxGridDBColumn;
    tvSalesEngineeringMTO_Checked_Date: TcxGridDBColumn;
    tvSalesEngineeringDaysBetween_GF_CDD: TcxGridDBColumn;
    SalesEngTaskReport1: TMenuItem;
    tvFieldMeasureFinalized_Sales: TcxGridDBColumn;
    tvFieldMeasureSite_Ready_Date: TcxGridDBColumn;
    tvSalesEngineeringJobSiteClosed: TcxGridDBColumn;
    styClosed: TcxStyle;
    styOpen: TcxStyle;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnLoadAll: TToolButton;
    ToolButton4: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton2: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton3: TToolButton;
    btnMoveRecord: TToolButton;
    btnSalesIssues: TToolButton;
    btnTaskTracking: TToolButton;
    tvSalesEngineeringJobFolderLink: TcxGridDBColumn;
    tvSalesEngineeringBrandPurchaseComplete: TcxGridDBColumn;
    Modules1: TMenuItem;
    PickfromList1: TMenuItem;
    AppliancesandBrands1: TMenuItem;
    tvSalesEngineeringApplianceFinalizedDate: TcxGridDBColumn;
    lvFieldMeasure: TcxGridLevel;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    qryGetScheduleID: TADODataSet;
    dxSpellChecker1: TdxSpellChecker;
    qryHasMTO: TADODataSet;
    tvSalesEngineeringCADTool: TcxGridDBColumn;
    tvFieldMeasureCalcScheduledFieldMeasure: TcxGridDBColumn;
    RoomTypes1: TMenuItem;
    asks1: TMenuItem;
    UOM1: TMenuItem;
    lvInstallEstimate: TcxGridLevel;
    tvInstallEstimate: TcxGridDBTableView;
    qryInstallEstimate: TADODataSet;
    dsInstallEstimate: TDataSource;
    tvInstallEstimateID: TcxGridDBColumn;
    tvInstallEstimateJobNum: TcxGridDBColumn;
    tvInstallEstimatePart: TcxGridDBColumn;
    tvInstallEstimateContractor: TcxGridDBColumn;
    tvInstallEstimateJob_Name: TcxGridDBColumn;
    tvInstallEstimateCabSalesRep: TcxGridDBColumn;
    tvInstallEstimateCity: TcxGridDBColumn;
    tvInstallEstimateFinalized_Sales: TcxGridDBColumn;
    tvInstallEstimateFinalized_Sales_Amount: TcxGridDBColumn;
    tvInstallEstimateLF_Size_Final: TcxGridDBColumn;
    tvInstallEstimateMfg_Start: TcxGridDBColumn;
    tvInstallEstimateEstimateCompleteDate: TcxGridDBColumn;
    tvInstallEstimateRoomCount: TcxGridDBColumn;
    tvInstallEstimateTotalQty: TcxGridDBColumn;
    tvInstallEstimateTaskCount: TcxGridDBColumn;
    tvInstallEstimateTotalEstTime: TcxGridDBColumn;
    tvInstallEstimateJobFolderLink: TcxGridDBColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    pmPeriod: TPopupMenu;
    MenuItem1: TMenuItem;
    MenuItem2: TMenuItem;
    MenuItem3: TMenuItem;
    MenuItem4: TMenuItem;
    MenuItem5: TMenuItem;
    N2: TMenuItem;
    Clear2: TMenuItem;
    imgLstSortGlyphs: TcxImageList;
    pmEstimateQtys: TPopupMenu;
    InstallQtys1: TMenuItem;
    tvInstallEstimateSite_Ready_Date: TcxGridDBColumn;
    tvInstallEstimateCommitted_Delivery_Date: TcxGridDBColumn;
    tvInstallEstimatePlanned_Install_Date: TcxGridDBColumn;
    tvSalesEngineeringpd_POApproval: TcxGridDBColumn;
    tvSalesEngineeringDaysPOCOmpleteCommittedDelivery: TcxGridDBColumn;
    tvSalesEngineeringDaysBetweenGFCCommittedDelivery: TcxGridDBColumn;
    tvSalesEngineeringWeeksFromPOCompleteCommittedDelivery: TcxGridDBColumn;
    tvSalesEngineeringWeeksFromGFCCommittedDelivery: TcxGridDBColumn;
    tvInstallEstimateEstimateCompleteBy: TcxGridDBColumn;
    tvInstallEstimateConstruction_Type: TcxGridDBColumn;
    tvInstallEstimateFieldNumOfCabs: TcxGridDBColumn;
    tvInstallEstimateBaseQty: TcxGridDBColumn;
    tvInstallEstimateUpperQty: TcxGridDBColumn;
    tvInstallEstimateFTCQty: TcxGridDBColumn;
    tvInstallEstimateMiscCabinetQty: TcxGridDBColumn;
    tvInstallEstimateEstNoOfCabs: TcxGridDBColumn;
    tvSalesEngineeringLateChangeStatus: TcxGridDBColumn;
    ViewSalesIssues1: TMenuItem;
    tvSalesEngineeringStage: TcxGridDBColumn;
    qryJobActionNeeded: TADODataSet;
    qryErrorActionNeeded: TADODataSet;
    btnJobActionNeeded: TcxButton;
    btnErrorActionNeeded: TcxButton;
    tvFieldMeasureFirstMeasureCompletedDate: TcxGridDBColumn;
    tvFieldMeasureSecondMeasureCompletedDate: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnLoadAllClick(Sender: TObject);
    procedure btnMoveRecordClick(Sender: TObject);
    procedure tvSalesEngineeringDblClick(Sender: TObject);
    procedure btnSalesIssuesClick(Sender: TObject);
    procedure btnResetClick(Sender: TObject);
    procedure btnTaskTrackingClick(Sender: TObject);
    procedure tvSalesEngineeringEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvSalesEngineeringDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure OpenCustomAppsClick(Sender: TObject);
    procedure HighlightClick(Sender: TObject);
    procedure ClearHighlightClick(Sender: TObject);
    procedure tvSalesEngineeringLF_SIZEStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure tvFieldMeasureEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvSalesEngineeringMouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: Integer);
    procedure tvSalesEngineeringMouseDown(Sender: TObject;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure tvSalesEngineeringCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure tvSalesEngineeringSalesEngReviewGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure SalesEngTaskReport1Click(Sender: TObject);
    procedure tvSalesEngineeringJobNumStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvSalesEngineeringSite_Ready_DateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvSalesEngineeringMfg_StartStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvSalesEngineeringCustomer_Expected_DeliveryStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure Deposit_ReceivedStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvSalesEngineeringLF_FinalStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvSalesEngineeringDesign_EngineeringStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvSalesEngineeringPreEngineeredStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvSalesEngineeringConst_Design_EngStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvSalesEngineeringSalesEngReviewStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvSalesEngineeringSalesIssuesAnswStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvSalesEngineeringImplement_Sales_IssuesStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvSalesEngineeringPrepareJobForShopEngStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvSalesEngineeringMTO_Started_DateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvSalesEngineeringCADStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvSalesEngineeringDesignCommentsStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvSalesEngineeringJobSiteClosedStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvSalesEngineeringJobFolderLinkGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure AppliancesandBrands1Click(Sender: TObject);
    procedure grdSalesEngineeringActiveTabChanged(Sender: TcxCustomGrid;
      ALevel: TcxGridLevel);
    procedure tvFieldMeasureFinal_Field_MeasureStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure RoomTypes1Click(Sender: TObject);
    procedure asks1Click(Sender: TObject);
    procedure UOM1Click(Sender: TObject);
    procedure tvInstallEstimateEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure MenuItem1Click(Sender: TObject);
    procedure MenuItem2Click(Sender: TObject);
    procedure MenuItem3Click(Sender: TObject);
    procedure MenuItem4Click(Sender: TObject);
    procedure MenuItem5Click(Sender: TObject);
    procedure Clear2Click(Sender: TObject);
    procedure tvInstallEstimateDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvInstallEstimateCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure tvInstallEstimateMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure InstallQtys1Click(Sender: TObject);
    procedure tvInstallEstimateDblClick(Sender: TObject);
    procedure tvFieldMeasureMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure Button1Click(Sender: TObject);
    procedure tvSalesEngineeringDBGreen_Folder_CompletedStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvSalesEngineeringLateChangeStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure ViewSalesIssues1Click(Sender: TObject);
    procedure GetJobActionNeeded;
    procedure GetErrorActionNeeded;
    procedure btnJobActionNeededClick(Sender: TObject);
    procedure btnErrorActionNeededClick(Sender: TObject);
  private
    sButtonDown : Boolean;
    sColumn : TComponentName;
    BLoadingData : Boolean;
    HitColumn: Integer;
    FClosureJobID : String;
    function GetScheduleID(const aJobID, aTaskID: integer): integer;
    function HasMTO(const aJobID: integer): boolean;
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
  public
    sJobID, sDepartment, sTask, sCaller, sScheduleID, sStartDate, sCompleteDate : string;
    sJobNum, sPart, sJobName, sContractor : String;
  end;

const
  // grouping constants
  cGroupByWeek    = 2;
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;

var
  frmSalesEngineering: TfrmSalesEngineering;

implementation

uses
  udmSalesEngineering, udmTaskTracking, ufrmTaskTrackingDEF,
  ufrmSearchResultsForm, ufrmTaskTracking, ufrmSalesIssuesForm,
  ufrmSalesIssuesReport, udmMTO, ufrmMTOItems, ufrmSalesEngTaskReport, ugasBinder,
  ufrmJobApplianceBrands, ufrmRoomTypesDEF, ufrmTasksDEF, ufrmUOMDEF, ufrmAllTasks,
  ufrmAddRooms, ufrmLateChanges, ufrmEngineeringJobAudit, ufrmEngineeringErrorAudit;

{$R *.dfm}

procedure TfrmSalesEngineering.AppliancesandBrands1Click(Sender: TObject);
begin
  inherited;
    Screen.Cursor := crHourGlass;
    ExecuteApp('C:\pctToday\modules\gmApplianceBrands.exe'  + ' Key=pctToday'
         + ' User=' + gasBinder.UserID, 'C:\pctToday\modules\');
    Screen.Cursor := crDefault;
end;

procedure TfrmSalesEngineering.asks1Click(Sender: TObject);
var
  frmTasksDEF: TfrmTasksDEF;
begin
  inherited;
  frmTasksDEF := TfrmTasksDEF.Create(Self);
  try
    frmTasksDEF.UserID := GasBinder.UserID;
    frmTasksDEF.ShowModal;
  finally
    frmTasksDEF.Release;
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmSalesEngineering.btnErrorActionNeededClick(Sender: TObject);
var
  frmEngineeringErrorAudit : TfrmEngineeringErrorAudit;
begin
  inherited;
  frmEngineeringErrorAudit := TfrmEngineeringErrorAudit.Create(self);
  try
    frmEngineeringErrorAudit.Showmodal;
  finally
    frmEngineeringErrorAudit.Release;
  end;
end;

procedure TfrmSalesEngineering.btnJobActionNeededClick(Sender: TObject);
var
  frmEngineeringJobAudit : TfrmEngineeringJobAudit;
begin
  inherited;
  frmEngineeringJobAudit := TfrmEngineeringJobAudit.Create(self);
  try
    frmEngineeringJobAudit.Showmodal;
  finally
    frmEngineeringJobAudit.Release;
  end;
end;

procedure TfrmSalesEngineering.btnLoadAllClick(Sender: TObject);
begin
  inherited;
  try
    Screen.Cursor := crSQLWait;
    grdSalesEngineering.Hide;
    Refresh;
    Application.ProcessMessages;

    with dmSalesEngineering.qrySalesEngineering do
    begin
      if btnLoadAll.Down then
      begin //load all
        Close;
        SQL.Clear;
        SQL.Add('SELECT * FROM SalesEngineering_ViewALL');
        Open;
        btnLoadAll.Hint := 'Load Limited Data Set';
      end
      else
      begin  //load limited data set
        Close;
        SQL.Clear;
        Sql.Add('SELECT * FROM SalesEngineering_View ');
        Open;
        btnLoadAll.Hint:= 'Load All Records';
      end;
    end;    // with
  finally
    Screen.Cursor:= crDefault;
    grdSalesEngineering.Show;
  end;  // try/finally
end;

procedure TfrmSalesEngineering.btnMoveRecordClick(Sender: TObject);
begin
  inherited;
  if sButtonDown = False then
  begin
    tvSalesEngineering.OptionsSelection.CellMultiSelect := False;
    btnMoveRecord.Down := True;
    btnMoveRecord.Hint := 'Click to Lock Records in Place';
    sButtonDown := True;
  end
  else
  begin
    tvSalesEngineering.OptionsSelection.CellMultiSelect := True;
    btnMoveRecord.Down := False;
    btnMoveRecord.Hint := 'Click to Unlock Records';
    sButtonDown := False;
  end;
end;

procedure TfrmSalesEngineering.btnResetClick(Sender: TObject);
begin
  inherited;
  LoadGridFromRegistry(tvSalesEngineering);
  btnRefreshGrid.Click;
end;

procedure TfrmSalesEngineering.btnSalesIssuesClick(Sender: TObject);
var
  iRecordID : integer;
  frmSalesIssuesForm: TfrmSalesIssuesForm;
begin
  inherited;
  if tvSalesEngineering.Controller.SelectedRecordCount < 1 then exit;

  frmSalesIssuesForm := TfrmSalesIssuesForm.Create(Self);
  try
     with frmSalesIssuesForm do
     begin
       iRecordID  := tvSalesEngineering.Controller.SelectedRecords[0].RecordIndex;
       frmSalesIssuesForm.JobID := StrToIntDef(VarToStr(tvSalesEngineering.DataController.GetValue(iRecordID, tvSalesEngineeringJobID.Index)),0);
       frmSalesIssuesForm.ShowModal;
     end;
  finally
    frmSalesIssuesForm.Release;
  end;
end;

procedure TfrmSalesEngineering.btnTaskTrackingClick(Sender: TObject);
var
  iRecordID : Integer;
begin
  inherited;

  if tvSalesEngineering.Controller.SelectedRecordCount < 1 then exit;

  try
    if frmSearchResultsForm = nil then
      Application.CreateForm(TfrmSearchResultsForm, frmSearchResultsForm);

    with frmSearchResultsForm do
    begin
      iRecordID := tvSalesEngineering.Controller.SelectedRecords[0].RecordIndex;
      frmSearchResultsForm.JobID  := StrToIntDef(VarToStr(tvSalesEngineering.DataController.GetValue(iRecordID, tvSalesEngineeringJobID.Index)),0);
      frmSearchResultsForm.sCaller  := 'Sales Engineering';
      frmSearchResultsForm.ShowModal;
      end;    // withlesForm.ShowModal;
    finally
    FreeAndNil(frmSearchResultsForm);
  end;
end;

procedure TfrmSalesEngineering.Button1Click(Sender: TObject);
begin
  inherited;
  ShowMessage('ll');
end;

procedure TfrmSalesEngineering.Clear2Click(Sender: TObject);
var
  CurrentView: TcxGridDBTableView;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdSalesEngineering.ActiveView);
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByYear;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
end;

procedure TfrmSalesEngineering.ClearHighlightClick(Sender: TObject);
var
  iRecordID, iColumnID : Integer; sSql, sColumnName : String;
begin
  inherited;
  iRecordID   := tvSalesEngineering.Controller.SelectedRecords[0].RecordIndex;
  iColumnID   := tvSalesEngineering.Controller.SelectedColumns[0].Index;
  sColumnName := VarToStr(tvSalesEngineering.Columns[iColumnID].DataBinding.FieldName);
  sJobID      := VarToStr(tvSalesEngineering.DataController.GetValue(iRecordID, tvSalesEngineeringJobID.Index));

  //UPDATE Job Record to post to Mfg_PlannedShipFlag_Red
  sSql := 'UPDATE PCJobData SET Highlight_'+sColumnName+'  = 0 WHERE ID = '''+sJobID+''' ';
  dmSalesEngineering.ADOCommand1.CommandText := sSql;
  dmSalesEngineering.ADOCommand1.Execute;

  with tvSalesEngineering.DataController.DataSet do
  begin
    Close;
    Open;
  end;
  PCTExpandAll1.Click;
end;

function TfrmSalesEngineering.HasMTO(const aJobID: integer): boolean;
begin
  qryHasMTO.Close;
  qryHasMTO.Parameters.ParamByName('JobID').Value := aJobID;
  qryHasMTO.Open;
  Result := qryHasMTO.RecordCount > 0;
  qryHasMTO.Close;
end;

procedure TfrmSalesEngineering.HighlightClick(Sender: TObject);
var
  iRecordID, iColumnID : Integer;
  sSql, sColumnName : String;
begin
  inherited;
  iRecordID   := tvSalesEngineering.Controller.SelectedRecords[0].RecordIndex;
  iColumnID   := tvSalesEngineering.Controller.SelectedColumns[0].Index;
  sColumnName := VarToStr(tvSalesEngineering.Columns[iColumnID].DataBinding.FieldName);
  sJobID      := VarToStr(tvSalesEngineering.DataController.GetValue(iRecordID, tvSalesEngineeringJobID.Index));

  //UPDATE Job Record to post to Mfg_PlannedShipFlag_Red
  sSql := 'UPDATE PCJobData SET Highlight_'+sColumnName+'  = 1 WHERE ID = '''+sJobID+''' ';
  dmSalesEngineering.ADOCommand1.CommandText := sSql;
  dmSalesEngineering.ADOCommand1.Execute;

  with tvSalesEngineering.DataController.DataSet do
  begin
    Close;
    Open;
  end;
  PCTExpandAll1.Click;
end;

procedure TfrmSalesEngineering.InstallQtys1Click(Sender: TObject);
var
  iRecordID: Integer;
  iJobID: Integer;
  frmAllTasks: TfrmAllTasks;
begin
  if tvinstallEstimate.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvinstallEstimate.Controller.SelectedRecords[0].RecordIndex;
  iJobID := StrToIntDef(VarToStr(tvinstallEstimate.DataController.GetValue(iRecordID, tvinstallEstimateID.Index)),0);
  frmAllTasks := TfrmAllTasks.Create(Self);
  try
    frmAllTasks.JobID := iJobID;
    frmAllTasks.ShowModal;
  finally
    frmAllTasks.Release;
  end;
end;

procedure TfrmSalesEngineering.MenuItem1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdSalesEngineering.ActiveView);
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

procedure TfrmSalesEngineering.MenuItem2Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdSalesEngineering.ActiveView);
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

procedure TfrmSalesEngineering.MenuItem3Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdSalesEngineering.ActiveView);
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

procedure TfrmSalesEngineering.MenuItem4Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdSalesEngineering.ActiveView);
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

procedure TfrmSalesEngineering.MenuItem5Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdSalesEngineering.ActiveView);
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

procedure TfrmSalesEngineering.Deposit_ReceivedStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (VarToStr(ARecord.Values[tvSalesEngineeringHighlight_DepositReceived.Index]) = 'True') then
    AStyle := dmSalesEngineering.cxStyle1
end;

function TfrmSalesEngineering.EndDateOfQuarter(ADate: TDateTime;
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

procedure TfrmSalesEngineering.FormCreate(Sender: TObject);
begin
  FormRev := '1.4g';
  inherited;
  TdxVisualRefinements.Reset;
  WindowState := wsMaximized;
  BLoadingData := True;
  grdSalesEngineering.ShowHint := True;
  tvSalesEngineering.OptionsSelection.MultiSelect := True;
end;

procedure TfrmSalesEngineering.FormShow(Sender: TObject);
begin
  inherited;

  Screen.Cursor := crSQLWait;

  GetJobActionNeeded;
  GetErrorActionNeeded;

  tvFieldMeasureBuyer.Visible := False;
  tvFieldMeasureOwner.Visible := False;
  tvFieldMeasureSales_Amount.Visible := False;
  tvSalesEngineeringJobSiteClosed.Visible := False;

  //Create TList to hold records for flagged cells
  SaveGridToRegistry(tvFieldMeasure);
  SaveGridToRegistry(tvSalesEngineering);
  SaveGridToRegistry(tvInstallEstimate);
  // display the gridview

  dmSalesEngineering.ADOCommand1.CommandText:=
    'UPDATE PCJobData SET DaysBetween_GF_CDD = D.DaysBetween_GF_CDD '+
    'FROM PCJobData JD '+
    '	INNER JOIN '+
    '		( '+
    '		SELECT ID '+
		'    	,CASE '+
    '				WHEN DaysBetween_GF_CDD IS NOT NULL AND Green_Folder_Completed IS NULL THEN NULL '+
		'    		WHEN Green_Folder_Completed = Committed_Delivery_Date THEN 0 '+
		'		    WHEN Green_Folder_Completed < Committed_Delivery_Date THEN -(SELECT (COUNT(ID) - 1) FROM Calendar WHERE ((OfficeWorkdays = ''Workday'') AND (Weekdays <> ''Saturday'')) AND (CalendarDays BETWEEN Green_Folder_Completed AND Committed_Delivery_Date )) '+
    '			END AS DaysBetween_GF_CDD '+
 		'    FROM PCJobData '+
    '		WHERE Green_Folder_Completed >= ''1/1/2017'' '+
		'    	AND (Green_Folder_Completed <= Committed_Delivery_Date '+
    '			OR (DaysBetween_GF_CDD IS NOT NULL AND Green_Folder_Completed IS NULL)) '+
		'    ) D ON D.ID = JD.ID '+
    'WHERE JD.DaysBetween_GF_CDD <> D.DaysBetween_GF_CDD ';
  dmSalesEngineering.ADOCommand1.Execute;

  with tvFieldMeasure.DataController.Filter do
  begin
    Clear;
    AddItem(Root,tvFieldMeasureFinal_Field_Measure, foEqual, Null, '');
    AddItem(Root,tvFieldMeasureFinalized_Sales, foEqual, Null, '');
    Active := True;
  end;

  dmSalesEngineering.qrySalesEngineering.Close;
  dmSalesEngineering.qrySalesEngineering.Open;

  tvInstallEstimate.DataController.Filter.BeginUpdate;
  try
    tvInstallEstimate.DataController.Filter.Root.Clear;
    tvInstallEstimate.DataController.Filter.Root.AddItem(tvInstallEstimateEstimateCompleteDate, foEqual,NULL,'Not Complete');
  finally
    tvInstallEstimate.DataController.Filter.Active := True;
    tvInstallEstimate.DataController.Filter.EndUpdate;
  end;

  sButtonDown := False;
  btnSalesIssues.Visible := True;
  btnTaskTracking.Visible := True;
  Screen.Cursor := crDefault;
end;

function TfrmSalesEngineering.GetDateQuarterValue(ADate: TDateTime): String;
var
  sQtr, sYr: string;
  i, iQtr: integer;
begin
  sQtr := '';
  iQtr := -1;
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

procedure TfrmSalesEngineering.GetErrorActionNeeded;
begin
  qryErrorActionNeeded.Close;
  qryErrorActionNeeded.Open;
  if qryErrorActionNeeded.RecordCount > 0 then
    btnErrorActionNeeded.Caption := 'Error Action Needed ('+qryErrorActionNeeded.FieldByName('ActionNeeded').AsString+')';

  if qryErrorActionNeeded.FieldByName('ActionNeeded').AsString ='0' then
  begin
    btnErrorActionNeeded.Colors.Normal := clMoneyGreen;
  end
  else
  begin
    btnErrorActionNeeded.Colors.Normal := $008080FF;
  end;
  qryErrorActionNeeded.Close;
end;

procedure TfrmSalesEngineering.GetJobActionNeeded;
begin
  qryJobActionNeeded.Close;
  qryJobActionNeeded.Open;
  if qryJobActionNeeded.RecordCount > 0 then
    btnJobActionNeeded.Caption := 'Job Action Needed ('+qryJobActionNeeded.FieldByName('ActionNeeded').AsString+')';

  if qryJobActionNeeded.FieldByName('ActionNeeded').AsString ='0' then
  begin
    btnJobActionNeeded.Colors.Normal := clMoneyGreen;
  end
  else
  begin
    btnJobActionNeeded.Colors.Normal := $008080FF;
  end;
  qryJobActionNeeded.Close;
end;

function TfrmSalesEngineering.GetScheduleID(const aJobID,
  aTaskID: integer): integer;
begin
  Result := 0;
  qryGetScheduleID.Close;
  qryGetScheduleID.Parameters.ParamByName('JobID').Value := aJobID;
  qryGetScheduleID.Parameters.ParamByName('TaskID').Value := aTaskID;
  qryGetScheduleID.Open;
  if qryGetScheduleID.RecordCount = 1 then
    Result := qryGetscheduleID.FieldByName('ScheduleID').AsInteger;
  qryGetScheduleID.Close;
end;

procedure TfrmSalesEngineering.grdSalesEngineeringActiveTabChanged(
  Sender: TcxCustomGrid; ALevel: TcxGridLevel);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  if ALevel = lvSalesEngineering then
  begin
    if not(dmSalesEngineering.qrySalesEngineering.Active) then
    begin
      dmSalesEngineering.qrySalesEngineering.Close;
      dmSalesEngineering.qrySalesEngineering.Open;
    end;
  end
  else
  if ALevel = lvFieldMeasure then
  begin
    if not(dmSalesEngineering.qryFieldMeasure.Active) then
    begin
      dmSalesEngineering.qryFieldMeasure.Close;
      dmSalesEngineering.qryFieldMeasure.Open;
    end;
  end
  else
  if ALevel = lvInstallEstimate then
  begin
      if not(qryInstallEstimate.Active) then
      begin
        qryInstallEstimate.Close;
        qryInstallEstimate.Open;
      end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmSalesEngineering.tvFieldMeasureEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if (AItem.Index = tvFieldMeasureID.Index) OR
     (AItem.Index = tvFieldMeasureJobNum.Index) OR
      (AItem.Index = tvFieldMeasurePart.Index) OR
       (AItem.Index = tvFieldMeasureSales_Class.Index) OR
        (AItem.Index = tvFieldMeasureContractor.Index) OR
         (AItem.Index = tvFieldMeasureBuyer.Index) OR
          (AItem.Index = tvFieldMeasureOwner.Index) OR
           (AItem.Index = tvFieldMeasureJob_Name.Index) OR
            (AItem.Index = tvFieldMeasureJob_Location.Index) OR
             (AItem.Index = tvFieldMeasureLF_Size.Index) OR
             (AItem.Index = tvFieldMeasureApproved_Sales.Index) OR
              (AItem.Index = tvFieldMeasureSales_Amount.Index) OR
               (AItem.Index = tvFieldMeasureSales_Initial.Index) then
    AAllow := False
  else
    AAllow := True;
end;

procedure TfrmSalesEngineering.tvFieldMeasureFinal_Field_MeasureStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Column: TcxCustomGridTableItem;
  ScheduledFieldMeasure: String;
  FinalFieldMeasure: String;
  dtToday, dtScheduledFieldMeasure: String;
begin
  inherited;
  FinalFieldMeasure := VarToStr(ARecord.Values[Aitem.Index]);
  Column := (Sender as TcxGridDBTableView).GetColumnByFieldName('CalcScheduledFieldMeasure');
  ScheduledFieldMeasure := VarToStr(ARecord.Values[Column.Index]);

  if Length(FinalFieldMeasure) > 0 then exit;
  if Length(ScheduledFieldMeasure) = 0 then exit;

  dtToday := FormatDateTime('yyyymmdd',Now);
  dtScheduledFieldMeasure := FormatDateTime('yyyymmdd',StrToDate(ScheduledFieldMeasure));
  if dtScheduledFieldMeasure < dtToday then aStyle := dmSalesEngineering.cxStyle4
end;

procedure TfrmSalesEngineering.tvFieldMeasureMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  s: Integer;
begin
  inherited;
  if (Button = mbRight)  then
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

procedure TfrmSalesEngineering.tvInstallEstimateCustomDrawGroupCell(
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

procedure TfrmSalesEngineering.tvInstallEstimateDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
  if not(lvInstallEstimate.Visible) then exit;

  if (TcxGridDBTableView(grdSalesEngineering.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdSalesEngineering.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdSalesEngineering.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(grdSalesEngineering.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdSalesEngineering.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdSalesEngineering.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(grdSalesEngineering.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdSalesEngineering.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdSalesEngineering.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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
  if (TcxGridDBTableView(grdSalesEngineering.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdSalesEngineering.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByYear) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdSalesEngineering.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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
      Compare := 1
  end
  else
    if VarType(V2) = varNull then
      Compare := -1
    else
      Compare := VarCompare(V1, V2);
end;

procedure TfrmSalesEngineering.tvInstallEstimateDblClick(Sender: TObject);
var
  frmAddRooms: TfrmAddRooms;
  iRecordID : integer;
  sJobID: String;
begin
  inherited;
  if tvInstallEstimate.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvInstallEstimate.Controller.SelectedRecords[0].RecordIndex;
  sJobID := tvInstallEstimate.DataController.GetValue(iRecordID, tvInstallEstimateID.Index);
  frmAddRooms := TfrmAddRooms.Create(Self);
  try
    frmAddRooms.JobID := StrToIntDef(sJobID,0);
    frmAddRooms.UserID := GasBinder.UserID;
    frmAddRooms.ShowModal;
  finally
    frmAddRooms.Release;
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmSalesEngineering.tvInstallEstimateEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvInstallEstimateJobFolderLink then AAllow := True;
end;

procedure TfrmSalesEngineering.tvInstallEstimateMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  s: Integer;
begin
  inherited;
  if (Button = mbRight)  then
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
      pmEstimateQtys.Popup(APoint.X,Apoint.Y)
    end;
  end;
end;

procedure TfrmSalesEngineering.tvSalesEngineeringCADStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (VarToStr(ARecord.Values[tvSalesEngineeringHighlight_CAD.Index]) = 'True') then
    AStyle := dmSalesEngineering.cxStyle1
end;

procedure TfrmSalesEngineering.tvSalesEngineeringJobFolderLinkGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
var
  iRecordID: integer;
  sJobNum, sFolder: String;
begin
  inherited;
  iRecordID := ARecord.RecordIndex;
  sFolder := VarToStr(tvSalesEngineering.DataController.GetValue(iRecordID, tvSalesEngineeringJobFolderLink.Index));

  if Length(sFolder) > 0 then
  begin
  	sJobNum := VarToStr(tvSalesEngineering.DataController.GetValue(iRecordID, tvSalesEngineeringJobNum.Index));
  	AText := sJobNum;
  end;
end;

procedure TfrmSalesEngineering.tvSalesEngineeringConst_Design_EngStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (VarToStr(ARecord.Values[tvSalesEngineeringHighlight_DesConstr.Index]) = 'True') then
    AStyle := dmSalesEngineering.cxStyle1
end;

procedure TfrmSalesEngineering.tvSalesEngineeringCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmSalesEngineering.tvSalesEngineeringCustomer_Expected_DeliveryStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  EightWeeks, SevenWeeks, SixWeeks, FiveWeeks, NineWeeks : String;
begin
  inherited;
  NineWeeks   := DateTimeToStr(Date + 63);
  EightWeeks  := DateTimeToStr(Date + 56);
  SevenWeeks  := DateTimeToStr(Date + 49);
  SixWeeks    := DateTimeToStr(Date + 42);
  FiveWeeks   := DateTimeToStr(Date + 35);

  if (btnLoadAll.Down = False) then
  begin
    //GREEN FOLDER COMPLETE
    if ((VarToStr(ARecord.Values[tvSalesEngineeringJobStage.Index]) = '4 - Sales Engineering') and
         (StrToDate(VarToStr(ARecord.Values[tvSalesEngineeringCustomer_Expected_Delivery.Index])) < StrToDate(FiveWeeks))) then
      AStyle := Red;

    if ((VarToStr(ARecord.Values[tvSalesEngineeringJobStage.Index]) = '4 - Sales Engineering') and
        ((StrToDate(VarToStr(ARecord.Values[tvSalesEngineeringCustomer_Expected_Delivery.Index])) <= StrToDate(SixWeeks)) and
          (StrToDate(VarToStr(ARecord.Values[tvSalesEngineeringCustomer_Expected_Delivery.Index])) >= StrToDate(FiveWeeks)))) then
      AStyle := Yellow;
  end;
end;

procedure TfrmSalesEngineering.tvSalesEngineeringDataControllerCompare(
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

procedure TfrmSalesEngineering.tvSalesEngineeringDBGreen_Folder_CompletedStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Column: TcxCustomGridTableItem;
  Late: String;
begin
  inherited;
  Column := (Sender as TcxGridDBTableView).GetColumnByFieldName('LateChangeStatus');
  Late := VarToStr(ARecord.Values[Column.Index]);

  if Length(Late) = 0 then exit;
  if not(ContainsText(Late,'Complete')) then aStyle := dmSalesEngineering.cxStyle4;
end;

procedure TfrmSalesEngineering.tvSalesEngineeringDblClick(Sender: TObject);
var
  iRecordID: Integer;
  iTaskID: Integer;
  frmJobApplianceBrands: TfrmJobApplianceBrands;
  frmTaskTrackingDEF: TfrmTaskTrackingDEF;
  sTmpJobID, sLateStatus: String;
  frmMTOItems: TfrmMTOItems;
  frmLateChanges: TfrmLateChanges;
begin
  inherited;

  //allow dblclick only if one record is selected
  if tvSalesEngineering.Controller.SelectedRecordCount > 1 then exit;

  //Only activate dblclick on these columns
  if ((tvSalesEngineering.Controller.FocusedColumn.Name <> 'tvSalesEngineeringDesign_Engineering') and
       (tvSalesEngineering.Controller.FocusedColumn.Name <> 'tvSalesEngineeringConst_Design_Eng') and
        (tvSalesEngineering.Controller.FocusedColumn.Name <> 'tvSalesEngineeringSalesEngReview') and
         (tvSalesEngineering.Controller.FocusedColumn.Name <> 'tvSalesEngineeringImplement_Sales_Issues') and
          (tvSalesEngineering.Controller.FocusedColumn.Name <> 'tvSalesEngineeringMTO_Started_Date') and
           (tvSalesEngineering.Controller.FocusedColumn.Name <> 'tvSalesEngineeringPrepareJobForShopEng') and
            (tvSalesEngineering.Controller.FocusedColumn.Name <> 'tvSalesEngineeringCAD') and
             (tvSalesEngineering.Controller.FocusedColumn.Name <> 'tvSalesEngineeringBrandPurchaseComplete') and
              (tvSalesEngineering.Controller.FocusedColumn.Name <> 'tvSalesEngineeringLateChangeStatus')) then exit;

  iRecordID   := tvSalesEngineering.Controller.SelectedRecords[0].RecordIndex;
  sColumn     := tvSalesEngineering.Controller.FocusedColumn.Name;
  sTmpJobID   := VarToStr(tvSalesEngineering.DataController.GetValue(iRecordID, tvSalesEngineeringJobID.Index));
  sJobNum     := VarToStr(tvSalesEngineering.DataController.GetValue(iRecordID, tvSalesEngineeringJobNum.Index));
  sPart       := VarToStr(tvSalesEngineering.DataController.GetValue(iRecordID, tvSalesEngineeringPart.Index));
  sContractor := VarToStr(tvSalesEngineering.DataController.GetValue(iRecordID, tvSalesEngineeringContractor.Index));
  sJobName    := VarToStr(tvSalesEngineering.DataController.GetValue(iRecordID, tvSalesEngineeringJob_Name.Index));
  sLateStatus := VarToStr(tvSalesEngineering.DataController.GetValue(iRecordID, tvSalesEngineeringLateChangeStatus.Index));

  sTask := '';
  //Set the task depending on the column selected
  if sColumn = 'tvSalesEngineeringDesign_Engineering' then iTaskID := 213;
  if sColumn = 'tvSalesEngineeringConst_Design_Eng' then iTaskID := 212;
  if sColumn = 'tvSalesEngineeringSalesEngReview' then iTaskID := 215;
  if sColumn = 'tvSalesEngineeringImplement_Sales_Issues' then iTaskID := 214;
  if sColumn = 'tvSalesEngineeringPrepareJobForShopEng' then iTaskID := 216;
  if sColumn = 'tvSalesEngineeringCAD' then iTaskID := 211;
  if sColumn = 'tvSalesEngineeringMTO_Started_Date' then sTask := 'MTO';
  if sColumn = 'tvSalesEngineeringBrandPurchaseComplete' then sTask := 'Brand';
  if sColumn = 'tvSalesEngineeringLateChangeStatus' then sTask := 'Change';

  {$region 'MTO'}
  if sTask = 'MTO' then
  begin
    if not(HasMTO(StrToIntDef(sTmpJobID,0))) then
    begin
      if (MessageDlg('Do you want to create an MTO?', mtConfirmation, [mbYes, mbNo], 0) = mrNo) then exit;
    end;

    Screen.Cursor := crSQLWait;
    frmMTOItems := TfrmMTOItems.Create(Self);
    try
      frmMTOItems.JobID := StrToIntDef(sTmpJobID,0);
      frmMTOItems.Caller := 'SALESENG';
      frmMTOItems.UserID := gasBinder.UserID;
      frmMTOItems.ShowModal;
    finally
      frmMTOItems.Release;
      btnRefreshGrid.Click;
    end;
  end
  else
  {$endregion}

  {$region 'Brand'}
  if sTask = 'Brand' then
  begin
    try
      frmJobApplianceBrands := TfrmJobApplianceBrands.Create(Self);
      frmJobApplianceBrands.JobID := StrToIntDef(sTmpJobID,-1);
      frmJobApplianceBrands.UserID := gasBinder.UserID;
      frmJobApplianceBrands.ShowModal;
    finally
      frmJobApplianceBrands.Release;
      btnRefreshGrid.Click;
    end;
  end
  else
  {$endregion}

  {$region 'Late Changes'}
  if (sTask = 'Change') and (Length(sLateStatus) > 0) then
  begin
    Screen.Cursor := crSQLWait;

    frmLateChanges := TfrmLateChanges.Create(Self);
    try
      frmLateChanges.JobID := StrToIntDef(sTmpJobID,0);
      frmLateChanges.UserID := gasBinder.UserID;
      frmLateChanges.ShowModal;
    finally
      frmLateChanges.Release;
    end;
    Screen.Cursor := crDefault;
  end
  {$endregion}
  else
  begin
    frmTaskTrackingDEF := TfrmTaskTrackingDEF.Create(Self);
    try
      frmTaskTrackingDEF.JobID := StrToIntDef(sTmpJobID,0);
      frmTaskTrackingDEF.ScheduleID := GetScheduleID(StrToIntDef(sTmpJobID,0), iTaskID);
      frmTaskTrackingDEF.TaskID := iTaskID;
      frmTaskTrackingDEF.Action := 'EDIT';
      frmTaskTrackingDEF.UserID := gasBinder.UserID;
      frmtaskTrackingDEF.DepartmentID := 10;
      frmTaskTrackingDEF.ShowModal;
    finally
      frmTaskTrackingDEF.Release;
    end;
  end;
  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmSalesEngineering.tvSalesEngineeringDesignCommentsStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (VarToStr(ARecord.Values[tvSalesEngineeringHighlight_DesignComments.Index]) = 'True') then
    AStyle := dmSalesEngineering.cxStyle1
end;

procedure TfrmSalesEngineering.tvSalesEngineeringDesign_EngineeringStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (VarToStr(ARecord.Values[tvSalesEngineeringHighlight_PreEng.Index]) = 'True') then
    AStyle := dmSalesEngineering.cxStyle1
end;

procedure TfrmSalesEngineering.tvSalesEngineeringEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if (AItem = tvSalesEngineeringPriority) or
      (AItem = tvSalesEngineeringDesignComments) or
       (AItem = tvSalesEngineeringClosedBySalesEng) or
        (AItem = tvSalesEngineeringJobFolderLink) then
    AAllow := True
  else
    AAllow := False;
end;

procedure TfrmSalesEngineering.tvSalesEngineeringImplement_Sales_IssuesStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (VarToStr(ARecord.Values[tvSalesEngineeringHighlight_SalesIssuesImpl.Index]) = 'True') then
    AStyle := dmSalesEngineering.cxStyle1
end;

procedure TfrmSalesEngineering.tvSalesEngineeringJobNumStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (VarToStr(ARecord.Values[tvSalesEngineeringHighlight_JobNum.Index]) = 'True') then
    AStyle := dmSalesEngineering.cxStyle1
end;

procedure TfrmSalesEngineering.tvSalesEngineeringJobSiteClosedStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (UpperCase(VarToStr(ARecord.Values[AItem.Index])) = 'TRUE') then aStyle := styClosed;
  if (UpperCase(VarToStr(ARecord.Values[AItem.Index])) = 'FALSE') then aStyle := styOpen;
end;

procedure TfrmSalesEngineering.tvSalesEngineeringLateChangeStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  cellValue: String;
begin
  inherited;
  cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if (ContainsText(cellValue, 'Changes')) then  aStyle := dmSalesEngineering.cxStyle4;
end;

procedure TfrmSalesEngineering.tvSalesEngineeringLF_FinalStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
   if (VarToStr(ARecord.Values[tvSalesEngineeringHighlight_LF_Size_Final.Index]) = 'True') then
    AStyle := dmSalesEngineering.cxStyle1;
end;

procedure TfrmSalesEngineering.tvSalesEngineeringLF_SIZEStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  if (VarToStr(ARecord.Values[tvSalesEngineeringHighlight_EngLogLF.Index]) = 'True') then
    AStyle := dmSalesEngineering.cxStyle1;
end;

procedure TfrmSalesEngineering.tvSalesEngineeringMfg_StartStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sComm, sStart : String;
  dComm, dStart, dResult : TDateTime;
begin
  inherited;
  sComm := VarToStr(ARecord.Values[tvSalesEngineeringCommitted_Delivery_Date.Index]);
  sStart:= VarToStr(ARecord.Values[tvSalesEngineeringMfg_Start.Index]);

  if (sComm = '12:00:00 AM') or (sStart = '12:00:00 AM') then exit;

  if ((sComm <> '') and (sStart <> '')) then
  begin
    dComm := StrToDate(sComm);
    dStart:= StrToDate(sStart);
    dResult := dComm - dStart;
    if dResult < 7 then AStyle := dmSalesEngineering.cxStyle4;
  end;
end;

procedure TfrmSalesEngineering.tvSalesEngineeringMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  CellHit: TcxGridRecordCellHitTest;
  s: Integer;
  Column: TcxGridColumn;
begin
  inherited;
  if (Button = mbRight) then  //and (ssCtrl in Shift) then
  begin
    Site := Sender as TcxGridSite;
    HitTest := Site.GridView.ViewInfo.GetHitTest(X, Y);

    if (HitTest is TcxGridColumnHeaderHitTest) then
    begin
      s := TcxGridColumnHeaderHitTest(HitTest).Column.Index;
      if tvSalesEngineering.Items[s].Properties is TcxDateEditProperties then
      begin
        APoint := Point(X, Y);
        APoint := grdSalesEngineering.ClientToScreen(APoint);
        HitColumn := s;
      end;
    end
    else
    if (HitTest.HitTestCode = htCell) and
        (HitTest is TcxGridRecordCellHitTest) and
          Assigned(TcxGridRecordCellHitTest(HitTest).GridRecord) and
           TcxGridRecordCellHitTest(HitTest).GridRecord.IsData then
//          (tvSalesEngineering.Columns[s].Styles.Header = cxStyle1) then
    begin
      CellHit := TcxGridRecordCellHitTest(HitTest);
      Column := CellHit.Item as TcxGridColumn;
      if (tvSalesEngineering.Columns[Column.Index].Styles.Header = cxStyle1) then
      begin
        APoint := Point(X, Y);
        APoint := Site.ClientToScreen(APoint);
        popColorCell.Popup(APoint.X,Apoint.Y)     end
      else
        tvSalesEngineering.PopupMenu := NIL;
    end;

//   if (tvSalesEngineering.Columns[iColumnID].Styles.Header = cxStyle1) and (AButton = mbRight) then
//    tvSalesEngineering.PopupMenu := popColorCell
//  else
//    tvSalesEngineering.PopupMenu := NIL;

  end;
end;

procedure TfrmSalesEngineering.tvSalesEngineeringMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
var
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  Item: TcxCustomGridTableItem;
  I,RecIdx,ColIdx: Integer;
  Sum: Real;
begin
  inherited;

  Site := Sender as TcxGridSite;
  HitTest := Site.GridView.ViewInfo.GetHitTest(X, Y);

  if HitTest is TcxGridRecordCellHitTest then
  begin
    Item := TcxGridRecordCellHitTest(HitTest).Item;
    Sum := 0;
    Application.HintHidePause := 5000; //10000;
    // final sales amount hint
    if Item.Index = tvSalesEngineeringFinalizedSalesAmount.Index then
    begin
      for I := 0 to tvSalesEngineering.Controller.SelectedRecordCount -1 do
      begin
        RecIdx := tvSalesEngineering.Controller.SelectedRecords[i].RecordIndex;
        ColIdx := tvSalesEngineering.DataController.GetItemByFieldName('finalized_sales_amount').Index;
        if tvSalesEngineering.DataController.Values[RecIdx, ColIdx] <> Null then
          Sum := Sum + tvSalesEngineering.DataController.Values[RecIdx, ColIdx];
        grdSalesEngineering.Hint := SysUtils.Format('Sum = %m', [Sum]);

      end;
    end
    // lf size final hint
    else
    if Item.Index = tvSalesEngineeringLF_Final.Index then
    begin
      for I := 0 to tvSalesEngineering.Controller.SelectedRecordCount -1 do
      begin
        RecIdx := tvSalesEngineering.Controller.SelectedRecords[i].RecordIndex;
        ColIdx := tvSalesEngineering.DataController.GetItemByFieldName('lf_size_final').Index;
        if tvSalesEngineering.DataController.Values[RecIdx, ColIdx] <> Null then
          Sum := Sum + tvSalesEngineering.DataController.Values[RecIdx, ColIdx];
        grdSalesEngineering.Hint := SysUtils.Format('Sum = %f ft.', [Sum]);
      end;
    end

    // default: no hint
    else
      grdSalesEngineering.Hint := '';
  end
end;

procedure TfrmSalesEngineering.tvSalesEngineeringMTO_Started_DateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (VarToStr(ARecord.Values[tvSalesEngineeringHighlight_MTO.Index]) = 'True') then
    AStyle := dmSalesEngineering.cxStyle1;
  //NEED TO CHECK MTO


  if (VarToStr(ARecord.Values[tvSalesEngineeringMTO_Started_Date.Index]) <> '') and
       (VarToStr(ARecord.Values[tvSalesEngineeringMTO_Checked_Date.Index]) = '') then
    AStyle := dmSalesEngineering.cxOrange

//  if ((VarToStr(ARecord.Values[tvSalesEngineeringMTO_Started_Date.Index]) <> '') and
//       (VarToStr(ARecord.Values[tvSalesEngineeringConst_Design_Eng.Index]) <> '') and
//        (VarToStr(ARecord.Values[tvSalesEngineeringMTO_Checked_Date.Index]) = '')) then
//    AStyle := dmSalesEngineering.cxOrange
end;

procedure TfrmSalesEngineering.tvSalesEngineeringPreEngineeredStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (VarToStr(ARecord.Values[tvSalesEngineeringHighlight_PreEng.Index]) = 'True') then
    AStyle := dmSalesEngineering.cxStyle1;
end;

procedure TfrmSalesEngineering.tvSalesEngineeringPrepareJobForShopEngStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (VarToStr(ARecord.Values[tvSalesEngineeringHighlight_PrepEng.Index]) = 'True') then
    AStyle := dmSalesEngineering.cxStyle1
end;

procedure TfrmSalesEngineering.tvSalesEngineeringSalesEngReviewGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText = '' then AText := (VarToStr(ARecord.Values[tvSalesEngineeringEngReview_AssignedEng.Index]));
end;

procedure TfrmSalesEngineering.tvSalesEngineeringSalesEngReviewStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (VarToStr(ARecord.Values[tvSalesEngineeringHighlight_SalesEngReview.Index]) = 'True') then
    AStyle := dmSalesEngineering.cxStyle1
end;

procedure TfrmSalesEngineering.tvSalesEngineeringSalesIssuesAnswStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (VarToStr(ARecord.Values[tvSalesEngineeringHighlight_SalesIssuesAnsw.Index]) = 'True') then
    AStyle := dmSalesEngineering.cxStyle1
end;

procedure TfrmSalesEngineering.tvSalesEngineeringSite_Ready_DateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  EightWeeks, SevenWeeks, SixWeeks, FiveWeeks, NineWeeks : String;
begin
  inherited;
  NineWeeks   := DateTimeToStr(Date + 63);
  EightWeeks  := DateTimeToStr(Date + 56);
  SevenWeeks  := DateTimeToStr(Date + 49);
  SixWeeks    := DateTimeToStr(Date + 42);
  FiveWeeks   := DateTimeToStr(Date + 35);

  if (btnLoadAll.Down = False) then
  begin
    //GREEN FOLDER COMPLETE
    if ((VarToStr(ARecord.Values[tvSalesEngineeringJobStage.Index]) = '4 - Sales Engineering') and
        (VarToStr(ARecord.Values[tvSalesEngineeringSite_Ready_Date.Index]) <> '') and
          (StrToDate(VarToStr(ARecord.Values[tvSalesEngineeringSite_Ready_Date.Index])) < StrToDate(FiveWeeks))) then
      AStyle := Red;

    if ((VarToStr(ARecord.Values[tvSalesEngineeringJobStage.Index]) = '4 - Sales Engineering') and
        (VarToStr(ARecord.Values[tvSalesEngineeringSite_Ready_Date.Index]) <> '') and
         ((StrToDate(VarToStr(ARecord.Values[tvSalesEngineeringSite_Ready_Date.Index])) <= StrToDate(SixWeeks)) and
          (StrToDate(VarToStr(ARecord.Values[tvSalesEngineeringSite_Ready_Date.Index])) >= StrToDate(FiveWeeks)))) then
      AStyle := Yellow;
  end;
end;

procedure TfrmSalesEngineering.UOM1Click(Sender: TObject);
var
  frmUOMDEF: TfrmUOMDEF;
begin
  inherited;
  frmUOMDEF := TfrmUOMDEF.Create(Self);
  try
    frmUOMDEF.UserID := GasBinder.UserID;
    frmUOMDEF.ShowModal;
  finally
    frmUOMDEF.Release;
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmSalesEngineering.ViewSalesIssues1Click(Sender: TObject);
var
  iRecordID : integer;
  frmSalesIssuesForm: TfrmSalesIssuesForm;
begin
  inherited;
  if tvSalesEngineering.Controller.SelectedRecordCount < 1 then exit;

  frmSalesIssuesForm := TfrmSalesIssuesForm.Create(Self);
  try
     with frmSalesIssuesForm do
     begin
       iRecordID  := tvSalesEngineering.Controller.SelectedRecords[0].RecordIndex;
       frmSalesIssuesForm.JobID := StrToIntDef(VarToStr(tvSalesEngineering.DataController.GetValue(iRecordID, tvSalesEngineeringJobID.Index)),0);
       frmSalesIssuesForm.ShowModal;
     end;
  finally
    frmSalesIssuesForm.Release;
  end;
end;

procedure TfrmSalesEngineering.OpenCustomAppsClick(Sender: TObject);
var
  iRecordID : Integer;
  frmSearchResultsForm: TfrmSearchResultsForm;
  FJobID : Integer;
begin
  inherited;
  if tvSalesEngineering.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crSQLWait;
  frmSearchResultsForm :=TfrmSearchResultsForm.Create(Self);

  try
    iRecordID := tvSalesEngineering.Controller.SelectedRecords[0].RecordIndex;
    FJobID := StrToIntDef(VarToStr(tvSalesEngineering.DataController.GetValue(iRecordID, tvSalesEngineeringDBColumnID.Index)),0);

    frmSearchResultsForm.JobID   := FJobID;
    frmSearchResultsForm.sAction  := 'VIEW';
    frmSearchResultsForm.ShowModal;
  finally
    frmSearchResultsForm.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmSalesEngineering.RoomTypes1Click(Sender: TObject);
var
  frmRoomTypesDEF: TfrmRoomTypesDEF;
begin
  inherited;
  frmRoomTypesDEF := TfrmRoomTypesDEF.Create(Self);
  try
    frmRoomTypesDEF.UserID := GasBinder.UserID;
    frmRoomTypesDEF.ShowModal;
  finally
    frmRoomTypesDEF.Release;
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmSalesEngineering.SalesEngTaskReport1Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  try
    if frmSalesEngTaskReport = nil then Application.CreateForm(TfrmSalesEngTaskReport, frmSalesEngTaskReport);
    with frmSalesEngTaskReport do
    begin
      frmSalesEngTaskReport.Show;
    end;
  finally
  end;
  Screen.Cursor := crDefault;
end;

function TfrmSalesEngineering.StartMonthOfQuarter(
  const ADate: TDateTime): Integer;
var
  iMonth: Integer;
begin
  Result := -1;
  iMonth := dxGetDateElement(ADate, demonth);
  if (iMonth >= 1) and (iMonth <= 3 ) then Result := 1
  else
    if (iMonth >= 4) and (iMonth <= 6) then Result := 4
  else
    if (iMonth >= 7) and (iMonth <= 9) then Result := 7
  else
    if (iMonth >= 10) and (iMonth <= 12) then Result := 10
end;

end.
