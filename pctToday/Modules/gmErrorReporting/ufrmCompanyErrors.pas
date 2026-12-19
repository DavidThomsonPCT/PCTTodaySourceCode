unit ufrmCompanyErrors;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, dxPSCore, dxPScxCommon, ImgList, DB, ADODB, cxDateUtils,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxPC, ComCtrls, ToolWin,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxControls, cxGridCustomView, cxGrid, DateUtils, cxCustomData,
  cxVariants, cxCalendar, cxGraphics, cxContainer,  cxEdit, cxLabel,
  cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxFilter, cxData, cxDataStorage,
  cxDBData, cxCurrencyEdit, cxCalc, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, ugasBinder, upctSecureForm, cxTextEdit, cxGridExportLink,
  ExtCtrls, Menus, JvMenus, JvComponentBase, JvSystemPopup, JvExControls,
  JvGradient, uGridOperations, cxMemo, cxDBLookupComboBox, cxHyperLinkEdit,
  cxCheckBox, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, System.ImageList, dxPScxDBEditorLnks, dxPSTextLnk,
  System.UITypes, dxScrollbarAnnotations, dxPSImgLnk, Vcl.StdCtrls,
  System.StrUtils, PCTResetGrid, PCTRefreshButton, PCTExpandAll, PCTCollapseAll,
  dxPScxExtDBEditorLnks, dxBarBuiltInMenu, dxPSPrVwAdv, dxPSPrVwRibbon,
  Vcl.AppEvnts, dxUIAClasses, cxMaskEdit, cxDropDownEdit;

type
  TfrmCompanyErrors = class(TPCTSecureForm)
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    cxGridPopupMenu1: TcxGridPopupMenu;
    imgLstButtonGlyphs: TImageList;
    cxTabControl1: TcxTabControl;
    lvCompanyErrors: TcxGridLevel;
    SaveDialog1: TSaveDialog;
    grdCompanyErrors: TcxGrid;
    tvCompanyErrors: TcxGridDBTableView;
    tvCompanyErrorsID: TcxGridDBColumn;
    tvCompanyErrorswonum: TcxGridDBColumn;
    tvCompanyErrorsMainDepartment: TcxGridDBColumn;
    tvCompanyErrorsMainItem: TcxGridDBColumn;
    tvCompanyErrorsSpecificItem: TcxGridDBColumn;
    tvCompanyErrorsMainError: TcxGridDBColumn;
    tvCompanyErrorsErrorCost: TcxGridDBColumn;
    tvCompanyErrorsErrorDocLink: TcxGridDBColumn;
    tvCompanyErrorsLoginDate: TcxGridDBColumn;
    tvCompanyErrorsLoginBy: TcxGridDBColumn;
    tvCompanyErrorsLastChangeDate: TcxGridDBColumn;
    tvCompanyErrorsLastChangeBy: TcxGridDBColumn;
    tvCompanyErrorsjobnum: TcxGridDBColumn;
    tvCompanyErrorspart: TcxGridDBColumn;
    tvCompanyErrorsRptdByDept: TcxGridDBColumn;
    tvCompanyErrorsRptdBySubDept: TcxGridDBColumn;
    tvCompanyErrorsContractor: TcxGridDBColumn;
    tvCompanyErrorsSales_Initial: TcxGridDBColumn;
    tvCompanyErrorsJob_Location: TcxGridDBColumn;
    tvCompanyErrorsJob_Name: TcxGridDBColumn;
    tvCompanyErrorsworkorderDocLink: TcxGridDBColumn;
    tvCompanyErrorsGreenFolderDocLink: TcxGridDBColumn;
    tvCompanyErrorsReviewCompleteDate: TcxGridDBColumn;
    tvCompanyErrorsErrorEntryCompleteDate: TcxGridDBColumn;
    tvCompanyErrorsSubDept: TcxGridDBColumn;
    tvCompanyErrorsJobsDocLink: TcxGridDBColumn;
    tvCompanyErrorspcJobDataID: TcxGridDBColumn;
    tvCompanyErrorsStage: TcxGridDBColumn;
    tvCompanyErrorsErrorEntryCompletedBy: TcxGridDBColumn;
    tvCompanyErrorsSubDeptCompleteDate: TcxGridDBColumn;
    tvCompanyErrorsReviewCompletedBy: TcxGridDBColumn;
    tvCompanyErrorsErrorCompleteDate: TcxGridDBColumn;
    tvCompanyErrorsErrorCompletedBy: TcxGridDBColumn;
    tvCompanyErrorsVendorName: TcxGridDBColumn;
    tvCompanyErrorsVendorCommonCause: TcxGridDBColumn;
    tvCompanyErrorsAwarenessCompleteby: TcxGridDBColumn;
    tvCompanyErrorsAwarnessCompleteDate: TcxGridDBColumn;
    tvCompanyErrorswoRegion: TcxGridDBColumn;
    tvCompanyErrorsDepartment: TcxGridDBColumn;
    tvCompanyErrorsErrorComments: TcxGridDBColumn;
    tvCompanyErrorsFinalized_Sales: TcxGridDBColumn;
    tvCompanyErrorsFinalized_Sales_Amount: TcxGridDBColumn;
    tvCompanyErrorsActionTaken: TcxGridDBColumn;
    tvCompanyErrorsTheStoryComments: TcxGridDBColumn;
    tvCompanyErrorsMfg_Start: TcxGridDBColumn;
    tvCompanyErrorsOwner: TcxGridDBColumn;
    tvCompanyErrorsSlsAdmin: TcxGridDBColumn;
    tvCompanyErrorsSlsMaterials: TcxGridDBColumn;
    tvCompanyErrorsSlsSubTot: TcxGridDBColumn;
    tvCompanyErrorsMfgAdmin: TcxGridDBColumn;
    tvCompanyErrorsMfgMaterials: TcxGridDBColumn;
    tvCompanyErrorsMfgLabor: TcxGridDBColumn;
    tvCompanyErrorsMfgFinish: TcxGridDBColumn;
    tvCompanyErrorsMfgSubTot: TcxGridDBColumn;
    tvCompanyErrorsOSAdmin: TcxGridDBColumn;
    tvCompanyErrorsOSMaterials: TcxGridDBColumn;
    tvCompanyErrorsOSLabor: TcxGridDBColumn;
    tvCompanyErrorsOSFinish: TcxGridDBColumn;
    tvCompanyErrorsOSDelivery: TcxGridDBColumn;
    tvCompanyErrorsOSInstall: TcxGridDBColumn;
    tvCompanyErrorsOSSubTot: TcxGridDBColumn;
    tvCompanyErrorsErrorTotal: TcxGridDBColumn;
    tvCompanyErrorsLastUpDate: TcxGridDBColumn;
    tvCompanyErrorsLastUpDateBy: TcxGridDBColumn;
    tvCompanyErrorsCommitted_Delivery_Date: TcxGridDBColumn;
    tvCompanyErrorswoclass: TcxGridDBColumn;
    tvCompanyErrorsManager: TcxGridDBColumn;
    tvCompanyErrorsPunchList: TcxGridDBColumn;
    tvCompanyErrorsFinish_Type: TcxGridDBColumn;
    tvCompanyErrorsAwareness: TcxGridDBColumn;
    tvCompanyErrorsEmployeeID: TcxGridDBColumn;
    tvCompanyErrorsTeamReview: TcxGridDBColumn;
    tvCompanyErrorsReassigned: TcxGridDBColumn;
    tvCompanyErrorsTaskName: TcxGridDBColumn;
    tvCompanyErrorsInstallCrew: TcxGridDBColumn;
    tvCompanyErrorsInstallComments: TcxGridDBColumn;
    tvCompanyErrorsLoginErrorEntryDays: TcxGridDBColumn;
    tvCompanyErrorsErrorEntrySubDeptDays: TcxGridDBColumn;
    tvCompanyErrorsSubDeptReviewDays: TcxGridDBColumn;
    tvCompanyErrorsReviewAwarenessDays: TcxGridDBColumn;
    tvCompanyErrorsJobWOCount: TcxGridDBColumn;
    gvDeletedRecords: TcxGridDBTableView;
    gvDeletedRecordsErrorID: TcxGridDBColumn;
    gvDeletedRecordsJobnum: TcxGridDBColumn;
    gvDeletedRecordsPart: TcxGridDBColumn;
    gvDeletedRecordsWonum: TcxGridDBColumn;
    gvDeletedRecordsMainDept: TcxGridDBColumn;
    gvDeletedRecordsErrorCost: TcxGridDBColumn;
    gvDeletedRecordsErrorComments: TcxGridDBColumn;
    gvDeletedRecordsSubDept: TcxGridDBColumn;
    gvDeletedRecordsDeleteDate: TcxGridDBColumn;
    gvDeletedRecordsDeletedBy: TcxGridDBColumn;
    gvDeletedRecordsDeleteComments: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    updErrorStage: TADOCommand;
    pnlToolBar: TPanel;
    gbSearch: TGroupBox;
    qryJobFound: TADODataSet;
    Label1: TLabel;
    Label2: TLabel;
    ErrorID: TLabel;
    PCTCollapseAll1: TPCTCollapseAll;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton3: TToolButton;
    btnPrint: TToolButton;
    btnPreview: TToolButton;
    btnConfigureReport: TToolButton;
    btnPageSetup: TToolButton;
    ToolButton4: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExport: TToolButton;
    btnDateRange: TToolButton;
    lblDateRange: TcxLabel;
    ToolButton6: TToolButton;
    btnViewDeleted: TToolButton;
    ToolButton5: TToolButton;
    btnPrePaid: TToolButton;
    ToolButton7: TToolButton;
    btnProcessSteps: TToolButton;
    btnProChangelog: TToolButton;
    ToolButton8: TToolButton;
    qryFindError: TADODataSet;
    edtWONum: TcxCurrencyEdit;
    edtErrorID: TcxCurrencyEdit;
    btnRefreshGrid: TToolButton;
    btnResetGrid: TToolButton;
    tvProcessView: TcxGridDBTableView;
    tvProcessViewID: TcxGridDBColumn;
    tvProcessViewwonum: TcxGridDBColumn;
    tvProcessViewMainDepartment: TcxGridDBColumn;
    tvProcessViewMainItem: TcxGridDBColumn;
    tvProcessViewSpecificItem: TcxGridDBColumn;
    tvProcessViewMainError: TcxGridDBColumn;
    tvProcessViewErrorCost: TcxGridDBColumn;
    tvProcessViewErrorDocLink: TcxGridDBColumn;
    tvProcessViewLoginDate: TcxGridDBColumn;
    tvProcessViewLoginBy: TcxGridDBColumn;
    tvProcessViewLastChangeDate: TcxGridDBColumn;
    tvProcessViewLastChangeBy: TcxGridDBColumn;
    tvProcessViewjobnum: TcxGridDBColumn;
    tvProcessViewpart: TcxGridDBColumn;
    tvProcessViewRptdByDept: TcxGridDBColumn;
    tvProcessViewRptdBySubDept: TcxGridDBColumn;
    tvProcessViewContractor: TcxGridDBColumn;
    tvProcessViewSales_Initial: TcxGridDBColumn;
    tvProcessViewJob_Location: TcxGridDBColumn;
    tvProcessViewJob_Name: TcxGridDBColumn;
    tvProcessViewworkorderDocLink: TcxGridDBColumn;
    tvProcessViewGreenFolderDocLink: TcxGridDBColumn;
    tvProcessViewReviewCompleteDate: TcxGridDBColumn;
    tvProcessViewErrorEntryCompleteDate: TcxGridDBColumn;
    tvProcessViewSubDept: TcxGridDBColumn;
    tvProcessViewJobsDocLink: TcxGridDBColumn;
    tvProcessViewpcJobDataID: TcxGridDBColumn;
    tvProcessViewStage: TcxGridDBColumn;
    tvProcessViewErrorEntryCompletedBy: TcxGridDBColumn;
    tvProcessViewSubDeptCompleteDate: TcxGridDBColumn;
    tvProcessViewReviewCompletedBy: TcxGridDBColumn;
    tvProcessViewErrorCompleteDate: TcxGridDBColumn;
    tvProcessViewErrorCompletedBy: TcxGridDBColumn;
    tvProcessViewVendorName: TcxGridDBColumn;
    tvProcessViewVendorCommonCause: TcxGridDBColumn;
    tvProcessViewAwarenessCompleteby: TcxGridDBColumn;
    tvProcessViewAwarnessCompleteDate: TcxGridDBColumn;
    tvProcessViewwoRegion: TcxGridDBColumn;
    tvProcessViewDepartment: TcxGridDBColumn;
    tvProcessViewErrorComments: TcxGridDBColumn;
    tvProcessViewFinalized_Sales: TcxGridDBColumn;
    tvProcessViewFinalized_Sales_Amount: TcxGridDBColumn;
    tvProcessViewActionTaken: TcxGridDBColumn;
    tvProcessViewTheStoryComments: TcxGridDBColumn;
    tvProcessViewMfg_Start: TcxGridDBColumn;
    tvProcessViewOwner: TcxGridDBColumn;
    tvProcessViewSlsAdmin: TcxGridDBColumn;
    tvProcessViewSlsMaterials: TcxGridDBColumn;
    tvProcessViewSlsSubTot: TcxGridDBColumn;
    tvProcessViewMfgAdmin: TcxGridDBColumn;
    tvProcessViewMfgMaterials: TcxGridDBColumn;
    tvProcessViewMfgLabor: TcxGridDBColumn;
    tvProcessViewMfgFinish: TcxGridDBColumn;
    tvProcessViewMfgSubTot: TcxGridDBColumn;
    tvProcessViewOSAdmin: TcxGridDBColumn;
    tvProcessViewOSMaterials: TcxGridDBColumn;
    tvProcessViewOSLabor: TcxGridDBColumn;
    tvProcessViewOSFinish: TcxGridDBColumn;
    tvProcessViewOSDelivery: TcxGridDBColumn;
    tvProcessViewOSInstall: TcxGridDBColumn;
    tvProcessViewOSSubTot: TcxGridDBColumn;
    tvProcessViewErrorTotal: TcxGridDBColumn;
    tvProcessViewLastUpDate: TcxGridDBColumn;
    tvProcessViewLastUpDateBy: TcxGridDBColumn;
    tvProcessViewCommitted_Delivery_Date: TcxGridDBColumn;
    tvProcessViewwoclass: TcxGridDBColumn;
    tvProcessViewManager: TcxGridDBColumn;
    tvProcessViewPunchList: TcxGridDBColumn;
    tvProcessViewFinish_Type: TcxGridDBColumn;
    tvProcessViewAwareness: TcxGridDBColumn;
    tvProcessViewEmployeeID: TcxGridDBColumn;
    tvProcessViewTeamReview: TcxGridDBColumn;
    tvProcessViewReassigned: TcxGridDBColumn;
    tvProcessViewTaskName: TcxGridDBColumn;
    tvProcessViewInstallCrew: TcxGridDBColumn;
    tvProcessViewInstallComments: TcxGridDBColumn;
    tvProcessViewLoginErrorEntryDays: TcxGridDBColumn;
    tvProcessViewErrorEntrySubDeptDays: TcxGridDBColumn;
    tvProcessViewSubDeptReviewDays: TcxGridDBColumn;
    tvProcessViewReviewAwarenessDays: TcxGridDBColumn;
    tvProcessViewJobWOCount: TcxGridDBColumn;
    qryProcessView: TADODataSet;
    dsProcessView: TDataSource;
    MainMenu1: TMainMenu;
    Reports1: TMenuItem;
    ErrorReportingReport1: TMenuItem;
    qryFindJob: TADODataSet;
    qryFindWO: TADODataSet;
    edtJobNum: TcxTextEdit;
    btnNewCompanyError: TToolButton;
    qryJobInfo: TADODataSet;
    tvProcessViewCADTool: TcxGridDBColumn;
    tvCompanyErrorsCADTool: TcxGridDBColumn;
    tvCompanyErrorsProjectName: TcxGridDBColumn;
    tvCompanyErrorsPlan: TcxGridDBColumn;
    tvCompanyErrorsDeltaNumber: TcxGridDBColumn;
    tvCompanyErrorsLot_Num: TcxGridDBColumn;
    tvCompanyErrorsBuildingNumber: TcxGridDBColumn;
    tvCompanyErrorspd_pctPM: TcxGridDBColumn;
    tvProcessViewpd_pctPM: TcxGridDBColumn;
    Module1: TMenuItem;
    ProcessImprovementTasks1: TMenuItem;
    tvCompanyErrorsRoomNum: TcxGridDBColumn;
    tvCompanyErrorsRoomName: TcxGridDBColumn;
    tvCompanyErrorsGreen_Folder_Completed: TcxGridDBColumn;
    Label3: TLabel;
    cbGridView: TcxComboBox;
    DeptErrorByRevenueReport1: TMenuItem;
    ErrorGoalReport1: TMenuItem;
    tvCompanyErrorsErrorEntryCompleteSortDate: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure DataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvCompanyErrorsCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure CustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure tvCompanyErrorsDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure btnDateRangeClick(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure btnPreviewClick(Sender: TObject);
    procedure btnConfigureReportClick(Sender: TObject);
    procedure btnPageSetupClick(Sender: TObject);
    procedure tvCompanyErrorsLinkToPDFGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure tvCompanyErrorsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure grdCompanyErrorsLastWeekErrorDocLinkGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure grdCompanyErrorsLastWeekErrorDocLinkPropertiesStartClick(
      Sender: TObject);
    procedure tvCompanyErrorsGreenFolderDocLinkPropertiesStartClick(
      Sender: TObject);
    procedure tvCompanyErrorsJobsDocLinkPropertiesStartClick(
      Sender: TObject);
    procedure btnViewDeletedClick(Sender: TObject);
    procedure gvDeletedRecordsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvDeletedRecordsDblClick(Sender: TObject);
    procedure btnPrePaidClick(Sender: TObject);
    procedure tvCompanyErrorswoLinktoRFAPropertiesStartClick(
      Sender: TObject);
    procedure btnProcessStepsClick(Sender: TObject);
    procedure btnProChangelogClick(Sender: TObject);
    procedure tvCompanyErrorsIDStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure edtJobNumKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnResetGridClick(Sender: TObject);
    procedure btnRefreshGridClick(Sender: TObject);
    procedure tvCompanyErrorsCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvProcessViewIDStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvProcessViewEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvProcessViewCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure ErrorReportingReport1Click(Sender: TObject);
    procedure edtWONumKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtErrorIDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnNewCompanyErrorClick(Sender: TObject);
    procedure ProcessImprovementTasks1Click(Sender: TObject);
    procedure cbGridViewPropertiesChange(Sender: TObject);
    procedure DeptErrorByRevenueReport1Click(Sender: TObject);
    procedure ErrorGoalReport1Click(Sender: TObject);
    procedure tvCompanyErrorsErrorEntryCompleteDateHeaderClick(Sender: TObject);
  private
    { Private declarations }
    procedure OpenLookupResources;
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure SetReportName;
    procedure UpdateErrorStage;
    procedure GetJobErrorList(const aJobID: integer);
    procedure GetWOErrorList(const aWONum, aJobID: integer);
    procedure GetErrorDataEntry(const aErrorID: integer); overload;
    procedure GetErrorDataEntry(const aErrorID, aWONum: integer); overload;
    procedure LaunchReports(const sFile: string);
    procedure CompactView;
  public
    { Public declarations }
    YearBeginning,
    YearEnding: TDateTime;
    vSearchValue: Variant;
  end;

const
  // grouping constants
  cGroupByWeek        = 2;
  cGroupByMonth       = 3;
  cGroupByQuarter     = 4;
  cGroupByYear        = 5;
  cGroupByDepartment  = 6;
  cGroupByProcess     = 7;
  cGroupByVendor      = 8;

var
  frmCompanyErrors: TfrmCompanyErrors;

implementation

uses
  ufrmDateRange, uAssocExec, uVersioning, udmErrors, ufrmJobErrorsList,
  ufrmAbout, ufrmDocumentViewer, ufrmCommonCauses, uExecuteApp,
  ufrmProcessChangelog, udmGasBinder, ufrmErrorDataEntry1,
  ufrmProcessSteps, ufrmFindJob, ufrmAssignWOtoCE, ufrmCEJobSelect;

{$R *.dfm}

procedure TfrmCompanyErrors.FormCreate(Sender: TObject);
begin
  FormRev := '2.4z';
  inherited;
  TdxVisualRefinements.Reset;
  if dmErrors = nil then
    dmErrors := TdmErrors.Create(Application);
  WindowState := wsMaximized;
  OpenLookupResources;
end;

procedure TfrmCompanyErrors.FormShow(Sender: TObject);
begin
  inherited;

  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding    := StrToDate('12/31/' + IntToStr(YearOf(Now)));

  lblDateRange.Caption :=
    'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 +
    'End Date: 12/31/' + IntToStr(YearOf(Now));

  tvCompanyErrors.OptionsData.Editing := True;
//  tvCompanyErrors.OptionsData.Inserting  := True;
//  tvCompanyErrors.OptionsData.Appending  := True;
//  tvCompanyErrorsErrorDocLink.Properties.ReadOnly       := False;
//  tvCompanyErrorsWorkorderDocLink.Properties.ReadOnly   := False;
//  tvCompanyErrorsGreenFolderDocLink.Properties.ReadOnly := False;
//  tvCompanyErrorsJobsDocLink.Properties.ReadOnly        := False;

  SaveGridToRegistry(tvCompanyErrors);
  SaveGridToRegistry(tvProcessView);

  CompactView;
  btnExport.Visible := True; //overwrites gasBinder settings, always visible
  cxTabControl1.Visible := True;
  cxTabControl1Change(Self);  // show default grid (from tabcontrol
  btnExpandAll.Click;
end;

// open table resources
procedure TfrmCompanyErrors.OpenLookupResources;
begin
  // open lookup tables
  with dmErrors do
  begin
    with qryWORegions do
    begin
      sql.Clear;
      sql.Add('Select * from WORegions');
      Open;
    end;

    with qryCityRegions do
    begin
      sql.Clear;
      sql.Add('select ID, City from Cities');
      Open;
    end;

    tblErrorDepartment.Open;

    with qryErrorItems do
    begin
      sql.Clear;
      sql.Add('Select Description, ItemID from ErrorItems');
      Open;
    end;

    with qrySpecificItem do
    begin
      sql.Clear;
      sql.Add('Select Description, SpecificItemID, ItemID from ErrorSpecificItem');
      Open;
    end;

    with qryMainError do
    begin
      sql.Clear;
      sql.Add('Select Description, MainErrorID, MainDeptID from ErrorsMain');
      Open;
    end;

    tblRptByDept.Open;

    with qrySubDept do
    begin
      sql.Clear;
      sql.Add('Select Description, SubDeptID, DeptID from ErrorSubDepartments');
      Open;
    end;

    with qrySpecificError do
    begin
      sql.Clear;
      sql.Add('Select Description, SpecificErrorID, SubDeptID from ErrorsSpecific');
      Open;
    end;

    with qryErrorCause do
    begin
      sql.Clear;
      sql.Add('Select * from ErrorCauses');
      Open;
    end;

    with qryVendors do
    begin
      sql.Clear;
      sql.Add('Select * from Vendors');
      Open;
    end;

    with qryVendorCommonCause do
    begin
      sql.Clear;
      sql.Add('Select * from ErrorVendorCommonCauses');
      Open;
    end;
  end;
end;

procedure TfrmCompanyErrors.ProcessImprovementTasks1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmProcessImprovementTasks.exe');
end;

procedure TfrmCompanyErrors.edtErrorIDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (Length(edtErrorID.Text) > 0) then
  begin
    qryFindError.Close;
    qryFindError.Parameters.ParamByName('ErrorID').Value := edtErrorID.Text;
    qryFindError.Open;
    if qryFindError.RecordCount = 0 then
      MessageDlg('No Error found.', mtConfirmation, [mbOK], 0)
    else
      GetErrorDataEntry(qryFindError.FieldByName('ErrorID').AsInteger);
  end;
end;

procedure TfrmCompanyErrors.edtJobNumKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (Length(edtJobNum.Text) > 0) then
  begin
    qryFindJob.Close;
    qryFindJob.Parameters.ParamByName('JobNum').Value := edtJobNum.Text;
    qryFindJob.Open;
    if qryFindJob.RecordCount = 0 then
      MessageDlg('No Job# not found.', mtInformation, [mbOK], 0)
    else
      GetJobErrorList(qryFindJob.FieldByName('ID').AsInteger);

    qryFindJob.Close;
  end;
end;

procedure TfrmCompanyErrors.edtWONumKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (Length(edtWONum.Text) > 0) then
  begin
    qryFindWO.Close;
    qryFindWO.Parameters.ParamByName('WONum').Value := edtWONum.Text;
    qryFindWO.Open;
    if qryFindWO.RecordCount = 0 then
      MessageDlg('No WO# not found.', mtInformation, [mbOK], 0)
    else
      GetWOErrorList(
        qryFindWO.FieldByName('WONum').AsInteger,
        qryFindWO.FieldByName('JobID').AsInteger);
    qryFindJob.Close;
  end;
end;

procedure TfrmCompanyErrors.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding, dtStartTime, dtStopTime: TDateTime;
  i, j: Integer;
begin
  inherited;
  btnDateRange.Enabled := False;
  Screen.Cursor := crSQLWait;
  btnViewDeleted.Down := False;

  if cxTabControl1.TabIndex = 7 then
    lvCompanyErrors.GridView := tvProcessView
  else
    lvCompanyErrors.GridView := tvCompanyErrors;

  {$region 'Tab 0 - Current Week'}
  if cxTabControl1.TabIndex = 0 then
  begin
    tvCompanyErrors.DateTimeHandling.Grouping := dtgByDate;
    tvCompanyErrorsErrorEntryCompleteDate.Tag := 0;

    dtStartTime := Time;
    ShowStatusMsg('Loading grid...');
    WeekBeginning := (DateOf(Now));  // date in this week
    WeekEnding    := (DateOf(Now));  //       "
    i:= 0; j:= 0;
    //move forward to sunday
    while DayOfTheWeek(WeekEnding + i ) <> 7 do inc(i);
    //move backward to last sunday.
    while DayOfTheWeek(WeekBeginning - j) <> 7 do Inc(j);

    lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning - j) + #10#13 + 'End Date: ' + DateToStr(WeekEnding + i);

    // execute query
    with dmErrors.qryAllErrors do
    begin
      Close;
      SQL.Clear;
      SQL.Add(
      'DECLARE @STARTDATE DATETIME = '+QuotedStr(DateToStr(WeekBeginning - j))+' '+
      'DECLARE @ENDDATE   DATETIME = '+QuotedStr(DateToStr(WeekEnding + i))+' '+
      'SELECT *, ErrorEntryCompleteDate AS ErrorEntryCompleteSortDate '+
      'FROM CompanyErrorsViewNEW '+
      'WHERE CONVERT(VARCHAR(10),ErrorEntryCompleteDate,120) BETWEEN @STARTDATE AND @ENDDATE ');
      Open;
    end;
  end
  {$endregion}
  else
  {$region 'Tab 1 - Last Week'}
  if cxTabControl1.TabIndex = 1 then
  begin
    tvCompanyErrors.DateTimeHandling.Grouping := dtgByDateAndTime;
    tvCompanyErrorsErrorEntryCompleteDate.Tag := cGroupByWeek;
    dtStartTime := Time;
    ShowStatusMsg('Loading grid...');
    WeekBeginning := (DateOf(Now - 7));   // somewhere in last week.
    WeekEnding    := (DateOf(Now - 7));   //           "
    i:= 0;
    j:= 0;
    //move forward to sunday
    while DayOfTheWeek(WeekEnding + i ) <> 7 do inc(i); //move forward to sunday
    //move backward to last sunday.
    while DayOfTheWeek(WeekBeginning - j) <> 7 do Inc(j); //move backward to sunday.

    lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning - j) + #10#13 + 'End Date: ' + DateToStr(WeekEnding + i);

    with dmErrors.qryAllErrors do
    begin
      Close;
      SQL.Clear;
      SQL.Add(
        'DECLARE @STARTDATE DATETIME = '+QuotedStr(DateToStr(WeekBeginning - j))+' '+
        'DECLARE @ENDDATE   DATETIME = '+QuotedStr(DateToStr(WeekEnding + i))+' '+
        'SELECT *, ErrorEntryCompleteDate AS ErrorEntryCompleteSortDate '+
        'FROM CompanyErrorsViewNEW '+
        'WHERE CONVERT(VARCHAR(10),ErrorEntryCompleteDate,120) BETWEEN @STARTDATE AND @ENDDATE ');
      Open;
    end;
  end // end last week view
  {$endregion}
  else
  {$region 'Tab 2 thru 6 - Last week/By week/Month/Quarter/Year/Dept'}
  if (cxTabControl1.TabIndex >= 2) and (cxTabControl1.TabIndex <= 6) then
  begin
    tvCompanyErrors.DateTimeHandling.Grouping := dtgByDateAndTime;
    dmErrors.qryAllErrors.Close;

    dtStartTime := Time;
    ShowStatusMsg('Loading grid...');
    btnDateRange.Enabled := True;

    if cxTabControl1.TabIndex = 2 then tvCompanyErrorsErrorEntryCompleteDate.Tag := cGroupByWeek
    else
    if cxTabControl1.TabIndex = 3 then tvCompanyErrorsErrorEntryCompleteDate.Tag := cGroupByMonth
    else
    if cxTabControl1.TabIndex = 4 then tvCompanyErrorsErrorEntryCompleteDate.Tag := cGroupByQuarter
    else
    if cxTabControl1.TabIndex = 5 then tvCompanyErrorsErrorEntryCompleteDate.Tag := cGroupByYear
    else
    if cxTabControl1.TabIndex = 6 then
    begin
      tvCompanyErrorsMainDepartment.Tag := cGroupByDepartment;
      tvCompanyErrorsErrorEntryCompleteDate.GroupIndex := -1;
    end;

    UpdateErrorStage;

    lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);

    dmErrors.qryAllErrors.SQL.Clear;
    dmErrors.qryAllErrors.SQL.Add(
      'DECLARE @STARTDATE DATETIME = '+QuotedStr(DateToStr(YearBeginning))+' '+
      'DECLARE @ENDDATE   DATETIME = '+QuotedStr(DateToStr(YearEnding))+' '+
      'SELECT *, ErrorEntryCompleteDate AS ErrorEntryCompleteSortDate '+
      'FROM CompanyErrorsViewNEW '+
      'WHERE CONVERT(VARCHAR(10),ErrorEntryCompleteDate,120) BETWEEN @STARTDATE AND @ENDDATE ');
    dmErrors.qryAllErrors.Open;
  end
  {$endregion}
  else
  {$region 'Tab 7 - Process View'}
  if cxTabControl1.tabIndex = 7 then
  begin
    UpdateErrorStage;
    btnDateRange.Enabled := True;
    qryProcessView.Close;

    lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);

    qryProcessView.CommandText :=
      'DECLARE @STARTDATE DATETIME = '+QuotedStr(DateToStr(YearBeginning))+' '+
      'DECLARE @ENDDATE   DATETIME = '+QuotedStr(DateToStr(YearEnding))+' '+
      'SELECT * '+
      'FROM CompanyErrorsViewNEW '+
      'WHERE CONVERT(VARCHAR(10),LoginDate,120) BETWEEN @STARTDATE AND @ENDDATE ' +
      '  AND ((SubDept NOT LIKE ''PrePaid'') OR (SubDept IS NULL)) ';

    qryProcessView.Open;
  end
  {$endregion}
  else
  {$region 'Tab 8 - Common Cause'}
  if cxTabControl1.TabIndex = 8 then
  begin
    frmCommonCauses := TfrmCommonCauses.Create(Self);
    frmCommonCauses.ShowModal;
    FreeAndNil(frmCommonCauses);
    cxtabControl1.TabIndex := 7;
  end
  {$endregion}
  else
  {$region 'Tab 9 - Vendors'}
  if cxTabControl1.TabIndex = 9 then
  begin
    tvCompanyErrorsStage.Tag := 0;
    tvCompanyErrorsStage.GroupIndex := -1;
    tvCompanyErrorsVendorName.Tag := cGroupByVendor;
    tvCompanyErrorsLoginDate.GroupIndex := -1;
    tvCompanyErrorsMainDepartment.GroupIndex := -1;
    tvCompanyErrorsVendorName.GroupIndex := 0;
    tvCompanyErrorsErrorCost.SortIndex   := 0;
    tvCompanyErrorsErrorCost.SortOrder   := TcxDataSortOrder.soDescending;

    tvCompanyErrorsStage.Visible := False;
    with dmErrors.qryAllErrors do
    begin
      Close;
      SQL.Clear;
      SQL.Add(
      {$region 'SQL'}
        'SELECT ErrorID '+
        '  ,Jobnum '+
        '  ,Part '+
        '  ,Wonum '+
        '  ,contractor '+
        '  ,LoginDate '+
        '  ,LoginBy '+
        '  ,MainDept '+
        '  ,MainItem '+
        '  ,SpecificItem '+
        '  ,MainError '+
        '  ,ErrorCost '+
        '  ,Quantity '+
        '  ,UnitOfMeasure '+
        '  ,ErrorDocLink '+
        '  ,ErrorComments '+
        '  ,ActionTaken '+
        '  ,RootCauseComments '+
        '  ,SubDept '+
        '  ,SpecificError '+
        '  ,CauseOfError '+
        '  ,RptdByDept '+
        '  ,RptdBySubDept '+
        '  ,DeptComments '+
        '  ,ErrorEntryCompleteDate '+
        '  ,ErrorEntryCompletedBy '+
        '  ,SubDeptCompleteDate '+
        '  ,ReviewCompleteDate '+
        '  ,ReviewCompletedBy '+
        '  ,SolutionsAcceptedDate '+
        '  ,SolutionsAcceptedBy '+
        '  ,ErrorCompleteDate '+
        '  ,ErrorCompletedBy '+
        '  ,ErrorCompleted '+
        '  ,LastChangeDate '+
        '  ,LastChangeBy '+
        '  ,pcJobDataID '+
        '  ,Contractor '+
        '  ,sales_initial '+
        '  ,job_location '+
        '  ,job_name '+
        '  ,VendorName '+
        '  ,VendorCommonCause '+
        '  ,WorkorderDocLink '+
        '  ,GreenfolderDocLink '+
        '  ,JobsDocLink '+
        '  ,AwarenessCompleteBy '+
        '  ,AwarnessCompleteDate '+
        '  ,DeleteDate '+
        '  ,ShopIncomplete '+
        '  ,ShippedIncomplete '+
        '  ,Department '+
        '  ,TaskName '+
        'FROM CompanyErrorsViewNEW '+
        'WHERE (ErrorEntryCompleteDate IS NOT NULL) '+
        '  AND (SubDeptCompleteDate IS NOT NULL) '+
        '  AND (ReviewCompleteDate IS NOT NULL) '+
        '  AND (VendorName IS NOT NULL) '+
        'ORDER BY VendorName');
      {$endregion}
      Open;
    end;
  end;
  {$endregion}

  tvCompanyErrors.DataController.Groups.FullCollapse;
  dtStopTime := Time;
  ShowStatusMsg('View generated in ' + FormatDateTime('s.z', dtStopTime - dtStartTime) + ' seconds.');
  Screen.Cursor := crDefault;
end;

procedure TfrmCompanyErrors.CompactView;
begin
  if cxTabControl1.TabIndex <=5 then
  begin
    for var i := 0 to tvCompanyErrors.ColumnCount - 1 do
    begin
      tvCompanyErrors.Columns[i].Visible := False;
    end;
  end;

  tvCompanyErrorsErrorEntryCompleteSortDate.Visible := True;
  tvCompanyErrorsMainDepartment.Visible := True;
  tvCompanyErrorsjobnum.Visible := True;
  tvCompanyErrorspart.Visible := True;
  tvCompanyErrorsID.Visible := True;
  tvCompanyErrorswonum.Visible := True;
  tvCompanyErrorsContractor.Visible := True;
  tvCompanyErrorsSales_Initial.Visible := True;
  tvCompanyErrorsMainDepartment.Visible := True;
  tvCompanyErrorsSubDept.Visible := True;
  tvCompanyErrorsTaskName.Visible := True;
  tvCompanyErrorsTheStoryComments.Visible := True;
  tvCompanyErrorsErrorComments.Visible := True;
  tvCompanyErrorsActionTaken.Visible := True;
  tvCompanyErrorsErrorCost.Visible := True;
  tvCompanyErrorsMainItem.Visible := True;
  tvCompanyErrorsMainError.Visible := True;
  tvCompanyErrorsPunchList.Visible := True;
end;

procedure TfrmCompanyErrors.CustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCompanyErrors.grdCompanyErrorsLastWeekErrorDocLinkGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText <> NULL then
    AText := ExtractFilename(AText);
end;

// show the error documents
procedure TfrmCompanyErrors.grdCompanyErrorsLastWeekErrorDocLinkPropertiesStartClick(
  Sender: TObject);
var
  frmDocumentViewer: TfrmDocumentViewer;
begin
  inherited;
  if (VarIsNull(TcxGridDBTableView(lvCompanyErrors.GridView).DataController.DataSet.FieldValues['ErrorDocLink'] )) or
      (VartoStr(TcxGridDBTableView(lvCompanyErrors.GridView).DataController.DataSet.FieldValues['ErrorDocLink']) = '' ) then
    Abort;

  frmDocumentViewer:= TfrmDocumentViewer.Create(Self);
  try
    frmDocumentViewer.DefaultFolder := TcxGridDBTableView(lvCompanyErrors.GridView).DataController.DataSet.FieldValues['ErrorDocLink'];
    frmDocumentViewer.ShowModal;
  finally
    frmDocumentViewer.Release;
  end;

//  if (frmDocViewer = nil) OR (frmDocViewer.Name = '') then
//    frmDocViewer := TfrmDocViewer.Create(Self);
//  with frmDocViewer do begin
//    sSender := 'frmCompanyErrors';
//    frmDocViewer.sFolderToView := TcxGridDBTableView(lvCompanyErrors.GridView).DataController.DataSet.FieldValues['ErrorDocLink'];
//    Show;
//  end;
end;

// custom draw group cell
procedure TfrmCompanyErrors.tvCompanyErrorsCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID, FErrorID, FWONum : Integer;
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
  frmAssignWOtoCE: TfrmAssignWOtoCE;
begin
  inherited;
  if tvCompanyErrors.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvCompanyErrors.Controller.SelectedRecords[0].RecordIndex;

  Screen.Cursor := crSQLWait;
  try
    APoint := GetMouseCursorPos;
    APoint := Sender.Site.ScreenToClient((APoint));
    AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);

    if AHitTest is TcxGridRecordHitTest then
    begin
      AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;
      if AColumn.DataBinding.FieldName = 'JobWOCount' then
      begin
        try
          frmAssignWOtoCE := TfrmAssignWOtoCE.Create(Self);
          frmAssignWOtoCE.JobID := tvCompanyErrors.DataController.GetValue(iRecordID, tvCompanyErrorspcJobDataID.Index);
          frmAssignWOtoCE.ShowModal;
        finally
          frmAssignWOtoCE.Release;
        end;
      end
      else
      begin
        FErrorID := StrToIntDef(VarToStr(lvCompanyErrors.GridView.dataController.GetValue(iRecordID, tvCompanyErrorsID.Index)),0);
        FWONum := StrToIntDef(VarToStr(lvCompanyErrors.GridView.dataController.GetValue(iRecordID, tvCompanyErrorswonum.Index)),0);
        GetErrorDataEntry(FErrorID, FWONum);
        lvCompanyErrors.GridView.DataController.Search.Locate(tvCompanyErrorsID.Index, IntToStr(FErrorID));
      end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmCompanyErrors.tvCompanyErrorsCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I,j: Integer;
  AYear, AMonth, ADay: Word;
  sStage: String;
begin
  inherited;

  for I := 0 to TcxGridDBTableView(lvCompanyErrors.GridView).ItemCount - 1 do
  begin   // Iterate
    if I = 29 then
      j := Pos(TcxGridDBTableView(lvCompanyErrors.GridView).Items[I].Caption, AViewInfo.Text);
    // by week tag = 2
    if (Pos(TcxGridDBTableView(lvCompanyErrors.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
       (TcxGridDBTableView(lvCompanyErrors.GridView).Items[I].Tag = cGroupByWeek) then
       begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
      else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
    // by month tag = 3
    else
    if (Pos(TcxGridDBTableView(lvCompanyErrors.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(lvCompanyErrors.GridView).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
      else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=4
    else
    if (Pos(TcxGridDBTableView(lvCompanyErrors.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvCompanyErrors.GridView).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=5
    else
    if (Pos(TcxGridDBTableView(lvCompanyErrors.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvCompanyErrors.GridView).Items[I].Tag = cGroupByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
      else
        AViewInfo.Text := 'Year: (BLANK) ';
    end;
  end;    // for
end;

// on edit column cell
procedure TfrmCompanyErrors.tvCompanyErrorsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if (AItem.index = tvCompanyErrorsErrorDocLink.Index) OR
      (AItem.index = tvCompanyErrorsWorkorderDocLink.Index) OR
       (AItem.index = tvCompanyErrorsJobsDocLink.Index) OR
        (AItem.index = tvCompanyErrorsGreenFolderDocLink.Index) OR
         (AItem.index = tvCompanyErrorsTeamReview.Index) then
    AAllow := True
end;

procedure TfrmCompanyErrors.tvCompanyErrorsErrorEntryCompleteDateHeaderClick(
  Sender: TObject);
begin
  inherited;
  tvCompanyErrorsErrorEntryCompleteSortDate.SortOrder := tvCompanyErrorsErrorEntryCompleteDate.SortOrder;
end;

procedure TfrmCompanyErrors.tvCompanyErrorsGreenFolderDocLinkPropertiesStartClick(
  Sender: TObject);
var
  AE: TAssocExec;
begin
  inherited;
  AE := TAssocExec.Create(Self);
  AE.Filename := TcxGridDBTableView(Self.lvCompanyErrors.GridView).DataController.dataset.FieldValues['GreenFolderDocLink'];
  AE.Execute;
end;

procedure TfrmCompanyErrors.tvCompanyErrorsIDStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sOne, sTwo, sThree, sFour, sFive : String;
  sGray, sRed, sOrange, sYellow, sBlue, sToday : String;
begin
  inherited;
  sToday := DateToStr(Now);

  with dmErrors.qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add(
      'SELECT TOP(5) CalendarDays '+
      'FROM CALENDAR '+
      'WHERE ((CalendarDays < '''+sToday+''') '+
      '  AND (OfficeWorkdays = ''Workday'')) '+
      'ORDER BY CalendarDays DESC ');
    Open;
    First;
    sOne   := DateToStr(FieldValues['CalendarDays']);
    Next;
    sTwo   := DateToStr(FieldValues['CalendarDays']);
    Next;
    sThree := DateToStr(FieldValues['CalendarDays']);
    Next;
    sFour  := DateToStr(FieldValues['CalendarDays']);
    Next;
    sFive  := DateToStr(FieldValues['CalendarDays']);
  end;

  if (Length(VarToStr(ARecord.Values[tvCompanyErrorsLoginDate.Index])) > 0) then
  begin
    if (VarToStr(ARecord.Values[tvCompanyErrorsStage.Index]) = ' 1 - Incomplete Error Data Entry (Day 1)') and
        (VarToStr(ARecord.Values[tvCompanyErrorsLoginDate.Index]) <= sOne) then AStyle := dmErrors.cxRed;

    if (VarToStr(ARecord.Values[tvCompanyErrorsStage.Index]) = ' 2 - Incomplete Sub-Department Assignments (Day 2)') and
        (VarToStr(ARecord.Values[tvCompanyErrorsLoginDate.Index]) <= sTwo) then AStyle := dmErrors.cxRed;

    if (VarToStr(ARecord.Values[tvCompanyErrorsStage.Index]) = ' 3 - Incomplete Review and Cause Identification (Day 3)') and
        (VarToStr(ARecord.Values[tvCompanyErrorsLoginDate.Index]) <= sThree) then AStyle := dmErrors.cxRed;

    if (VarToStr(ARecord.Values[tvCompanyErrorsStage.Index]) = ' 4 - Incomplete Building Awareness (Day 4)') and
        (VarToStr(ARecord.Values[tvCompanyErrorsLoginDate.Index]) <= sFour) then AStyle := dmErrors.cxRed;
  end;
end;

// show job related documents
procedure TfrmCompanyErrors.tvCompanyErrorsJobsDocLinkPropertiesStartClick(
  Sender: TObject);
var
  AE: TAssocExec;
begin
  inherited;
  AE := TAssocExec.Create(Self);
  AE.Filename := TcxGridDBTableView(Self.lvCompanyErrors.GridView).DataController.dataset.FieldValues['JobsDocLink'];
  AE.Execute;
end;

procedure TfrmCompanyErrors.DataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
//  iCompare: Integer;
begin
  inherited;
    //group by week
  if (TcxGridDBTableView(lvCompanyErrors.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvCompanyErrors.GridView).Items[AItemIndex].Tag = cGroupByWeek){2} and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
         (TcxGridDBTableView(lvCompanyErrors.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(lvCompanyErrors.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvCompanyErrors.GridView).Items[AItemIndex].Tag = cGroupByMonth{3}) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(lvCompanyErrors.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(lvCompanyErrors.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvCompanyErrors.GridView).Items[AItemIndex].Tag = cGroupByQuarter{4}) and (VarType(V1) = VarType(V2)) and
       (VarType(V1) = varDate) and
        (TcxGridDBTableView(lvCompanyErrors.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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
  if (TcxGridDBTableView(lvCompanyErrors.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvCompanyErrors.GridView).Items[AItemIndex].Tag = cGroupByYear{5}) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(lvCompanyErrors.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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

procedure TfrmCompanyErrors.DeptErrorByRevenueReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmDeptErrorByRevenueReport.exe');
end;

procedure TfrmCompanyErrors.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do
  begin
    if Execute  then
      ExportGridToExcel(SaveDialog1.FileName, grdCompanyErrors, False, True, True, 'xls');
  end;
end;

procedure TfrmCompanyErrors.btnNewCompanyErrorClick(Sender: TObject);
var
  sErrorCost: String;
  sNewErrorWO: string;
  frmCEJobSelect: TfrmCEJobSelect;
  FJobID: integer;
begin
  inherited;

  // new error form
  Screen.Cursor := crSQLWait;
  frmCEJobSelect := TfrmCEJobSelect.Create(Self);
  try
    frmCEJobSelect.ShowModal;
  finally
    FJobID := frmCEJobSelect.JobID;
    frmCEJobSelect.Release;
  end;

  if FJobID <> 0 then
  begin
    qryJobInfo.Close;
    qryJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
    qryJobInfo.Open;
    frmErrorDataEntry1 := TfrmErrorDataEntry1.Create(Self);
    try
      frmErrorDataEntry1.sJobnum        := qryJobInfo.FieldByName('JobNum').AsString;
      frmErrorDataEntry1.sPart          := qryJobInfo.FieldByName('Part').AsString;
      frmErrorDataEntry1.sContractor    := qryJobInfo.FieldByName('Contractor').AsString;
      frmErrorDataEntry1.sSalesRep      := qryJobInfo.FieldByName('Sales_Initial').AsString;
      frmErrorDataEntry1.sJobName       := qryJobInfo.FieldByName('Job_Name').AsString;
      frmErrorDataEntry1.sJobLocation   := qryJobInfo.FieldByName('Job_Location').AsString;
      frmErrorDataEntry1.sOrderProcessPM:= qryJobInfo.FieldByName('pd_PCTPM').AsString;
      frmErrorDataEntry1.sErrorID       := '0';
      frmErrorDataEntry1.sWONum         := 0;
      frmErrorDataEntry1.sWORegion      := qryJobInfo.FieldByName('Region').AsString;
      frmErrorDataEntry1.spcJobDataID   := IntToStr(FJobID);
      frmErrorDataEntry1.sCaller        := 'Job';
      frmErrorDataEntry1.sDataEntryMode := 'INSERT';
      frmErrorDataEntry1.ShowModal;
    finally
      frmErrorDataEntry1.Release;
    end;
  end;
  qryJobInfo.Close;
  Screen.Cursor := crDefault;
end;

procedure TfrmCompanyErrors.btnConfigureReportClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.ShowCustomizeDlg;
end;

procedure TfrmCompanyErrors.btnPageSetupClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.PageSetup(nil);
end;

procedure TfrmCompanyErrors.btnPreviewClick(Sender: TObject);
begin
  inherited;
  SetReportName;
  dxComponentPrinter1.Preview(True,nil);
end;

procedure TfrmCompanyErrors.btnPrintClick(Sender: TObject);
begin
  inherited;
  SetReportName;
  dxComponentPrinter1.Print(True, nil, nil);
end;

// sets report name based on current view
procedure TfrmCompanyErrors.SetReportName;
var
  sText : String;
begin
  sText := 'Process Improvement - ';

  if cxTabControl1.TabIndex = 0 then
     dxComponentPrinter1.CurrentLink.ReportTitle.Text := sText + cxTabControl1.Tabs[0].Caption
  else if cxTabControl1.TabIndex = 1 then
    dxComponentPrinter1.CurrentLink.ReportTitle.Text := sText + cxTabControl1.Tabs[1].Caption
  else if cxTabControl1.TabIndex = 2 then
    dxComponentPrinter1.CurrentLink.ReportTitle.Text := sText + cxTabControl1.Tabs[2].Caption
  else if cxTabControl1.TabIndex = 3 then
     dxComponentPrinter1.CurrentLink.ReportTitle.Text := sText + cxTabControl1.Tabs[3].Caption
  else if cxTabControl1.TabIndex = 4 then
     dxComponentPrinter1.CurrentLink.ReportTitle.Text := sText + cxTabControl1.Tabs[4].Caption
  else if cxTabControl1.TabIndex = 5 then
    dxComponentPrinter1.CurrentLink.ReportTitle.Text := sText + cxTabControl1.Tabs[5].Caption
  else if cxTabControl1.TabIndex = 6 then
    dxComponentPrinter1.CurrentLink.ReportTitle.Text := sText + cxTabControl1.Tabs[6].Caption
  else if cxTabControl1.TabIndex = 7 then
     dxComponentPrinter1.CurrentLink.ReportTitle.Text := sText + cxTabControl1.Tabs[7].Caption
  else if cxTabControl1.TabIndex = 8 then
    dxComponentPrinter1.CurrentLink.ReportTitle.Text := sText + cxTabControl1.Tabs[8].Caption
  else if cxTabControl1.TabIndex = 9 then
    dxComponentPrinter1.CurrentLink.ReportTitle.Text := sText + cxTabControl1.Tabs[9].Caption
  else if cxTabControl1.TabIndex = 10 then
     dxComponentPrinter1.CurrentLink.ReportTitle.Text := sText + cxTabControl1.Tabs[10].Caption
  // deleted records view IS NOT PART OF TABCONTROL... accessed via speed button
  else if lvCompanyErrors.GridView = gvDeletedRecords then
    dxComponentPrinter1.CurrentLink.ReportTitle.Text := 'Process Improvement - Deleted Records';
end;

// custom calculate group and footer summaries
procedure TfrmCompanyErrors.tvCompanyErrorsDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
  // calc footer summaries
  procedure CalcFooterSummary;
  var
    V1, V2, AResult: Variant;
    ColCabCost, ColCompCost, ColFactor: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin
    ASummary := lvCompanyErrors.GridView.DataController.Summary;

    V1 := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColCabCost)];
    V2 := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColCompCost)];

    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then begin
      AResult := 0;
      if (V2 > 0) then
        AResult :=   Round((V1 / V2) * 100)/100;  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFactor)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFactor)] := strToFloat('0.0');
  end;
  // calc group summaries
  procedure CalcGropSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
        if lvCompanyErrors.GridView = tvCompanyErrors then Result := tvCompanyErrors.DataController.Groups end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, AResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
      ColCabCost, ColCompCost, ColFactor: TcxGridColumn;
    begin
      // current week view

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,
        ASummaryItems.IndexOfItemLink(colCabCost)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,
        ASummaryItems.IndexOfItemLink(colCompCost)];
      AResult := 0;
      if (V2 > 0) then
        AResult := (Round((V1 / V2) * 100))/100;
      ASender.GroupSummaryValues[ADataGroupIndex,
        ASummaryItems.IndexOfItemLink(ColFactor)] := AResult;
    end;

    // calc all groups
    procedure CalcGroupSummariesByDataGroupIndex(ADataGroupIndex: Integer);
    var
      I: Integer;
    begin
      if Groups.Level[ADataGroupIndex] >= Groups.GroupingItemCount - 1 then
        Exit;
      for I := 0 to Groups.ChildCount[ADataGroupIndex] - 1 do begin
        CalcGroupSummary(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
        CalcGroupSummariesByDataGroupIndex(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
      end;
    end;

  begin
    CalcGroupSummariesByDataGroupIndex(-1);
  end;

// perform the summary calculations.
begin
  CalcFooterSummary;
  CalcGropSummaries;
end;

// retrieve filename
procedure TfrmCompanyErrors.tvCompanyErrorsLinkToPDFGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if AText <> NULL then
    AText := ExtractFilename(AText);
end;

procedure TfrmCompanyErrors.tvCompanyErrorswoLinktoRFAPropertiesStartClick(
  Sender: TObject);
var AE: TAssocExec;
begin
  inherited;
  AE := TAssocExec.Create(Self);
  AE.Filename := TcxGridDBTableView(Self.lvCompanyErrors.GridView).DataController.dataset.FieldValues['woLinktoRFA'];
  AE.Execute;
end;

// show workorder related documents
procedure TfrmCompanyErrors.tvProcessViewCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID, FErrorID : Integer;
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
  frmAssignWOtoCE: TfrmAssignWOtoCE;
begin
  inherited;
  if tvProcessView.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvProcessView.Controller.SelectedRecords[0].RecordIndex;

  Screen.Cursor := crSQLWait;
  try
    APoint := GetMouseCursorPos;
    APoint := Sender.Site.ScreenToClient((APoint));
    AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);

    if AHitTest is TcxGridRecordHitTest then
    begin
      AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;
      if AColumn.DataBinding.FieldName = 'JobWOCount' then
      begin
        try
          frmAssignWOtoCE := TfrmAssignWOtoCE.Create(Self);
          frmAssignWOtoCE.JobID := tvProcessView.DataController.GetValue(iRecordID, tvProcessViewpcJobDataID.Index);
          frmAssignWOtoCE.ShowModal;
        finally
          frmAssignWOtoCE.Release;
        end;
      end
      else
      begin
        FErrorID := StrToIntDef(VarToStr(lvCompanyErrors.GridView.dataController.GetValue(iRecordID, tvProcessViewID.Index)),0);
        GetErrorDataEntry(FErrorID);
        lvCompanyErrors.GridView.DataController.Search.Locate(tvProcessViewID.Index, IntToStr(FErrorID));
      end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmCompanyErrors.tvProcessViewEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if (AItem.index = tvProcessViewErrorDocLink.Index) OR
      (AItem.index = tvProcessViewWorkorderDocLink.Index) OR
       (AItem.index = tvProcessViewJobsDocLink.Index) OR
        (AItem.index = tvProcessViewGreenFolderDocLink.Index) OR
         (AItem.index = tvProcessViewTeamReview.Index) then
    AAllow := True
end;

procedure TfrmCompanyErrors.tvProcessViewIDStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sOne, sTwo, sThree, sFour, sFive : String;
  sToday : String;
begin
  inherited;
  sToday := DateToStr(Now);

  with dmErrors.qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add(
      'SELECT TOP(5) CalendarDays '+
      'FROM CALENDAR '+
      'WHERE ((CalendarDays < '''+sToday+''') AND (OfficeWorkdays = ''Workday'')) '+
      'ORDER BY CalendarDays DESC ');
    Open;
    First;
    sOne   := DateToStr(FieldValues['CalendarDays']);
    Next;
    sTwo   := DateToStr(FieldValues['CalendarDays']);
    Next;
    sThree := DateToStr(FieldValues['CalendarDays']);
    Next;
    sFour  := DateToStr(FieldValues['CalendarDays']);
    Next;
    sFive  := DateToStr(FieldValues['CalendarDays']);
  end;

  if Length(VarToStr(ARecord.Values[tvProcessViewLoginDate.Index])) > 0 then
  begin
    if (ARecord.Values[tvProcessViewStage.Index] = ' 1 - Incomplete Error Data Entry (Day 1)') and
        (ARecord.Values[tvProcessViewLoginDate.Index] <= sOne) then
      AStyle := dmErrors.cxRed;

    if (ARecord.Values[tvProcessViewStage.Index] = ' 2 - Incomplete Sub-Department Assignments (Day 2)') and
        (ARecord.Values[tvProcessViewLoginDate.Index] <= sTwo) then
      AStyle := dmErrors.cxRed;

    if (ARecord.Values[tvProcessViewStage.Index] = ' 3 - Incomplete Review and Cause Identification (Day 3)') and
        (ARecord.Values[tvProcessViewLoginDate.Index] <= sThree) then
      AStyle := dmErrors.cxRed;

    if (ARecord.Values[tvProcessViewStage.Index] = ' 4 - Incomplete Building Awareness (Day 4)') and
        (ARecord.Values[tvProcessViewLoginDate.Index] <= sFour) then
      AStyle := dmErrors.cxRed;
  end;
end;

procedure TfrmCompanyErrors.gvDeletedRecordsDblClick(Sender: TObject);
var
  iRecID: Integer;
begin
  inherited;
  if gvDeletedRecords.Controller.SelectedRecordCount < 1 then begin
    MessageDlg('Please select a record to edit', mtError, [mbOK], 0);
    Abort;
  end;
  Screen.Cursor      := crSQLWait;   // cursor wait

  iRecId := gvDeletedRecords.Controller.SelectedRecords[0].RecordIndex;

  frmErrorDataEntry1 := TfrmErrorDataEntry1.Create(Self);
  with frmErrorDataEntry1 do
  begin
    sJobnum := gvDeletedRecords.DataController.Values[iRecId, gvDeletedRecords.DataController.GetItemByFieldName('Jobnum').Index];
    sPart  := gvDeletedRecords.DataController.Values[iRecId, gvDeletedRecords.DataController.GetItemByFieldName('Part').Index];
    sErrorID := gvDeletedRecords.DataController.Values[iRecId, gvDeletedRecords.DataController.GetItemByFieldName('ErrorID').Index];
    sCaller := 'GMERRORREPORTING';  // define the calling form
    sDataEntryMode := 'EDIT';
    ShowModal;
    Screen.Cursor := crDefault;
  end;
  FreeAndNil(frmErrorDataEntry1);
  gvDeletedRecords.DataController.RefreshExternalData;
end;

procedure TfrmCompanyErrors.gvDeletedRecordsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  Aallow := False;
end;

procedure TfrmCompanyErrors.LaunchReports(const sFile: string);
begin
  Screen.Cursor := crHourGlass;

  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + gasBinder.UserID
     + ' AutoUpdate=True',
     ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

// change date range
procedure TfrmCompanyErrors.btnDateRangeClick(Sender: TObject);
begin
  inherited;
    Screen.Cursor := crSQLWait;
  try
    if frmDateRange = nil then
      Application.CreateForm(TfrmDateRange, frmDateRange);

    frmDateRange.Top:= btnDateRange.Top + 20; //page header height = 20;
    frmDateRange.Left:= btnDateRange.Left + btnDateRange.Width;

    if frmDateRange.ShowModal = mrOK then
    begin //will set yearbeginning and yearending variables.
      YearBeginning := frmDateRange.dtStartDate;
      YearEnding    := frmDateRange.dtEndDate;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      cxTabControl1Change(cxTabControl1);
    end;
  finally
  	// free resources
    FreeAndNil(frmDateRange);
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmCompanyErrors.btnProChangelogClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSqlWait;

  if frmProcessChangeLog = nil then
    frmProcessChangeLog := TfrmProcessChangeLog.Create(Self);

  with frmProcessChangeLog do
  begin
    ShowModal;
  end;
  FreeandNil(frmProcessChangeLog);
  Screen.Cursor := crDefault;
end;

procedure TfrmCompanyErrors.btnRefreshGridClick(Sender: TObject);
begin
  inherited;
  cxTabControl1Change(self);
end;

procedure TfrmCompanyErrors.btnResetGridClick(Sender: TObject);
begin
  inherited;
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  LoadGridFromRegistry(TcxGridDBTableView(lvCompanyErrors.GridView));
  btnRefreshGrid.Click;
end;

// return the quarter a date is in
function TfrmCompanyErrors.GetDateQuarterValue(ADate: TDateTime): String;
var
  sqtr, sYr: string;
  i, iQtr: integer;
begin
  iQtr := 0;
  i := dxGetDateElement(ADate, demonth);
  if (i >= 1) and (i <= 3 ) then iQtr := 1
  else
  if (i >= 4) and (i <= 6) then iQtr := 2
  else
  if (i >= 7) and (i <= 9) then iQtr := 3
  else
  if (i >= 10) and (i <= 12) then iQtr := 4;

  sQtr := IntToStr(iQtr);
  i := dxGetDateElement(ADate, deYear);
  sYr := IntToStr(i);
  Result := sQtr + ': ' +sYr;
end;

procedure TfrmCompanyErrors.GetErrorDataEntry(const aErrorID, aWONum: integer);
begin
  inherited;
  qryJobFound.Close;
  qryJobFound.Parameters.ParamByName('ErrorID').Value := aErrorID;
  qryJobFound.Open;
  if qryJobFound.RecordCount = 1 then
  begin
    frmErrorDataEntry1 := TfrmErrorDataEntry1.Create(Self);
    with frmErrorDataEntry1 do
    begin
      sJobnum := qryJobFound.FieldByName('JobNum').AsString;
      sPart := qryJobFound.FieldByName('Part').AsString;
      spcJobDataID := qryJobFound.FieldByName('JobID').AsString;
      sErrorID := IntToStr(aErrorID);
      sWoNum := IntToStr(aWoNum);
      sCaller := 'GMERRORREPORTING';
      sDataEntryMode := 'EDIT';
      ShowModal;
      Screen.Cursor := crDefault;
    end;
    FreeAndNil(frmErrorDataEntry1);
  end;
  btnRefreshGrid.Click;
end;

procedure TfrmCompanyErrors.GetErrorDataEntry(const aErrorID: integer);
begin
  inherited;
  qryJobFound.Close;
  qryJobFound.Parameters.ParamByName('ErrorID').Value := aErrorID;
  qryJobFound.Open;
  if qryJobFound.RecordCount = 1 then
  begin
    frmErrorDataEntry1 := TfrmErrorDataEntry1.Create(Self);
    with frmErrorDataEntry1 do
    begin
      sJobnum := qryJobFound.FieldByName('JobNum').AsString;
      sPart := qryJobFound.FieldByName('Part').AsString;
      spcJobDataID := qryJobFound.FieldByName('JobID').AsString;
      sErrorID := IntToStr(aErrorID);
      sCaller := 'GMERRORREPORTING';
      sWONum :=  qryJobFound.FieldByName('WONum').AsString;
      sDataEntryMode := 'EDIT';
      ShowModal;
      Screen.Cursor := crDefault;
    end;
    FreeAndNil(frmErrorDataEntry1);
  end;
end;

procedure TfrmCompanyErrors.GetJobErrorList(const aJobID: integer);
var
  frmJobErrorsList : TfrmJobErrorsList;
begin
  frmJobErrorsList := TfrmJobErrorsList.Create(Self);
  try
    frmJobErrorsList.JobID := aJobID;
    frmJobErrorsList.WONum := 0;
    frmJobErrorsList.ErrorID := 0;
    frmJobErrorsList.Caller := 'Job';
    frmJobErrorsList.ShowModal;
  finally
    frmJobErrorsList.Release;
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmCompanyErrors.GetWOErrorList(const aWONum, aJobID: integer);
var
  frmJobErrorsList : TfrmJobErrorsList;
begin
  frmJobErrorsList := TfrmJobErrorsList.Create(Self);
  try
    frmJobErrorsList.JobID := aJobID;
    frmJobErrorsList.WONum := aWONum;

    frmJobErrorsList.Caller := 'WO';
    frmJobErrorsList.ShowModal;
  finally
    frmJobErrorsList.Release;
    btnRefreshGrid.Click;
  end;
end;

// return starting month of quarter
function TfrmCompanyErrors.StartMonthOfQuarter(const ADate: TDateTime): Integer;
var
  iMonth: Integer;
begin
  Result := 0;
  iMonth := dxGetDateElement(ADate, demonth);
  if (iMonth >= 1) and (iMonth <= 3 ) then
    Result := 1
  else if (iMonth >= 4) and (iMonth <= 6) then
    Result := 4
  else if (iMonth >= 7) and (iMonth <= 9) then
    Result := 7
  else if (iMonth >= 10) and (iMonth <= 12) then
    Result := 10
  {Result := dxGetDateElement(ADate, deMonth) div 4 * 3 + 1;}
end;

// return a dates ending quarter date
function TfrmCompanyErrors.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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

procedure TfrmCompanyErrors.ErrorGoalReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmErrorGoalReport.exe');
end;

procedure TfrmCompanyErrors.ErrorReportingReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmErrorReportingReport.exe');
end;

procedure TfrmCompanyErrors.btnProcessStepsClick(Sender: TObject);
var
  frmProcessSteps: TfrmProcessSteps;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmProcessSteps := TfrmProcessSteps.Create(Self);
  try
    frmProcessSteps.ShowModal;
  finally
    frmProcessSteps.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmCompanyErrors.UpdateErrorStage;
begin
  Screen.Cursor := crSQLWait;
  try
    updErrorStage.Execute;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmCompanyErrors.btnPrePaidClick(Sender: TObject);
var
  WeekBeginning, WeekEnding,dtStartTime, dtStopTime: TDateTime;
  i, j: Integer;
  sSQL: String;
  frmCommonCauses : TfrmCommonCauses;
begin
  inherited;

  Screen.Cursor := crSQLWait;
  // NOTE: Deleted records are filtered out in the adoQuery's Filter property
  sSQL := 'SELECT *,ErrorEntryCompleteDate AS ErrorEntryCompleteSortDate';

  {$region 'Tab 0 - Current Week'}
  if cxTabControl1.TabIndex = 0 then
  begin
    AppLog.Msg := ' ENTER cxTabControl1.TabIndex = 0 CurrentWeekGridView';
    dtStartTime := Time;
    ShowStatusMsg('Loading grid...');
    WeekBeginning := (DateOf(Now));  // date in this week
    WeekEnding    := (DateOf(Now));  //       "
    i:= 0;
    j:= 0;
    //move forward to sunday
    while DayOfTheWeek(WeekEnding + i ) <> 7 do inc(i);
    //move backward to last sunday.
    while DayOfTheWeek(WeekBeginning - j) <> 7 do Inc(j);

    // execute query
    with dmErrors.qryAllErrors do
    begin
      Close;
      SQL.Clear;
      SQL.Add(sSQL); // basic select
      SQL.ADD('FROM CompanyErrorsViewNEW');
      SQL.Add(' WHERE ((ErrorEntryCompleteDate >= ''' + DateToStr(WeekBeginning -j) + ''') ');
      SQL.Add(' AND    (ErrorEntryCompleteDate <= ''' + DateToStr(WeekEnding + i )  + ''')) ');
      Open;
    end;
    // custom settings
    tvCompanyErrorsLoginDate.Tag := 0;
    tvCompanyErrorsLoginDate.GroupIndex := -1;
    tvCompanyErrorsErrorCost.SortIndex  := 0;
    tvCompanyErrorsErrorCost.SortOrder  := TcxDataSortOrder.soDescending;
    // display grid
    lvCompanyErrors.GridView := tvCompanyErrors;
    AppLog.Msg := ' EXIT cxTabControl1.TabIndex = 0 CurrentWeekGridView';
  end // end current week view
  {$endregion}
  else
  {$region 'Tab 1 - Last Week'}
  if cxTabControl1.TabIndex = 1 then
  begin
    AppLog.Msg := ' ENTER cxTabControl1.TabIndex = 1 LastWeekGridView';
    dtStartTime := Time;
    ShowStatusMsg('Loading grid...');
    WeekBeginning := (DateOf(Now - 7));   // somewhere in last week.
    WeekEnding    := (DateOf(Now - 7));   //           "
    i:= 0;
    j:= 0;
    //move forward to sunday
    while DayOfTheWeek(WeekEnding + i ) <> 7 do inc(i); //move forward to sunday
    //move backward to last sunday.
    while DayOfTheWeek(WeekBeginning - j) <> 7 do Inc(j); //move backward to sunday.

    // execute query
    with dmErrors.qryAllErrors do
    begin
      Close;
      SQL.Clear;
      SQL.Add(sSQL); // basic select statement
      SQL.ADD('FROM CompanyErrorsViewNEW');
      SQL.Add(' WHERE  ((ErrorEntryCompleteDate >= ''' + DateToStr(WeekBeginning -j) + ''') ');// +
      SQL.Add(' AND    (ErrorEntryCompleteDate <= ''' + DateToStr(WeekEnding + i )  + ''')) ');// +
      Open;
    end;
    // custom settings
    tvCompanyErrorsLoginDate.Tag             := 0;
    tvCompanyErrorsLoginDate.GroupIndex      := -1;
    tvCompanyErrorsErrorCost.SortIndex       := 0;
    tvCompanyErrorsErrorCost.SortOrder       := TcxDataSortOrder.soDescending;
    // display grid
    lvCompanyErrors.GridView := tvCompanyErrors;
    AppLog.Msg := ' EXIT cxTabControl1.TabIndex = 1 LastWeekGridView';
  end // end last week view
  {$endregion}
  else
  {$region 'Tab 2 thru 7 - By Week/Month/Quarter/Year/Dept'}

  if (cxTabControl1.TabIndex >= 2) and (cxTabControl1.TabIndex <= 7) then
  begin
    AppLog.Msg := ' ENTER cxTabControl1.TabIndex = ' + IntToStr(cxTabControl1.TabIndex) + ' DateRange View';
    dtStartTime := Time;
    ShowStatusMsg('Loading grid...');
    btnDateRange.Enabled := True;
    // defaults
    tvCompanyErrorsLoginDate.GroupIndex := 0;
    tvCompanyErrorsMainDepartment.GroupIndex := 1;
    tvCompanyErrorsMainItem.GroupIndex := -1;
    tvCompanyErrorsStage.GroupIndex := -1;
    tvCompanyErrorsVendorName.GroupIndex := -1;
    tvCompanyErrorsErrorCost.SortIndex := -1;

    if cxTabControl1.TabIndex = 2 then
      tvCompanyErrorsErrorEntryCompleteDate.Tag := cGroupByWeek
    else
    if cxTabControl1.TabIndex = 3 then
      tvCompanyErrorsErrorEntryCompleteDate.Tag := cGroupByMonth
    else
    if cxTabControl1.TabIndex = 4 then
      tvCompanyErrorsLoginDate.Tag := cGroupByQuarter
    else
    if cxTabControl1.TabIndex = 5 then
      tvCompanyErrorsLoginDate.Tag := cGroupByYear
    else
    if cxTabControl1.TabIndex = 6 then
    begin
      tvCompanyErrorsMainDepartment.Tag := cGroupByDepartment;
      tvCompanyErrorsLoginDate.GroupIndex := -1;
    end
    else
    if cxTabControl1.TabIndex = 7 then
    begin
      tvCompanyErrorsStage.Visible := False;
      tvCompanyErrorsStage.Tag := cGroupByProcess;
      tvCompanyErrorsLoginDate.GroupIndex := -1;
      tvCompanyErrorsMainDepartment.GroupIndex := -1;
      tvCompanyErrorsStage.GroupIndex := 1;

      with dmErrors.qryAllErrors do
      begin
        Close;
        SQL.Clear;
        SQL.Add(
          'SELECT ErrorID, Jobnum, Part, Wonum, LoginDate, LoginBy '+
          '  ,MainDept, MainItem, SpecificItem, MainError, ErrorCost '+
          '  ,Quantity, UnitOfMeasure, ErrorDocLink, ErrorComments '+
          '  ,ActionTaken, TheStoryComments, RootCauseComments, SubDept '+
          '  ,SpecificError, CauseOfError, RptdByDept, RptdBySubDept '+
          '  ,DeptComments, Manager, ErrorEntryCompleteDate '+
          '  ,ErrorEntryCompletedBy, SubDeptCompleteDate, ReviewCompleteDate '+
          '  ,ReviewCompletedBy, SolutionsAcceptedDate, SolutionsAcceptedBy '+
          '  ,ErrorCompleteDate, ErrorCompletedBy, ErrorCompleted '+
          '  ,LastChangeDate, LastChangeBy, pcJobDataID, Contractor '+
          '  ,sales_initial, job_location, job_name, VendorName '+
          '  ,VendorCommonCause, WorkorderDocLink, GreenfolderDocLink '+
          '  ,JobsDocLink, AwarenessCompleteBy, AwarnessCompleteDate '+
          '  ,DeleteDate, woRegion, woClass, TeamSuggestion, ShopIncomplete '+
          '  ,ShippedIncomplete, Department, ErrorComments, TaskName, OWNER '+
          '  ,Mfg_Start, Reassigned, Committed_Delivery_Date, SlsAdmin '+
          '  ,SlsMaterials, SlsSubTot, MfgAdmin, MfgMaterials, MfgLabor '+
          '  ,MfgFinish, MfgSubTot, OSAdmin, OSMaterials, OSLabor, OSFinish '+
          '  ,OSDelivery, OSInstall, OSSubTot, ErrorTotal, LastUpdate, LastUpdateBy '+
          '  ,CASE '+
          '    WHEN (Reassigned IS NOT NULL) THEN 0 '+
          '    WHEN (ErrorEntryCompleteDate IS NULL) '+
          '      AND (SubDeptCompleteDate IS NULL) '+
          '      AND (ReviewCompleteDate IS NULL) '+
          '      AND (AwarnessCompleteDate IS NULL) '+
          '      AND (Reassigned IS NULL) THEN 1 '+
          '    WHEN (ErrorEntryCompleteDate IS NOT NULL) '+
          '      AND (SubDeptCompleteDate IS NULL) '+
          '      AND (ReviewCompleteDate IS NULL) '+
          '      AND (AwarnessCompleteDate IS NULL) '+
          '      AND (Reassigned IS NULL) THEN 2 '+
          '    WHEN (ErrorEntryCompleteDate IS NOT NULL) '+
          '      AND (SubDeptCompleteDate IS NOT NULL) '+
          '      AND (ReviewCompleteDate IS NULL) '+
          '      AND (AwarnessCompleteDate IS NULL) '+
          '      AND (Reassigned IS NULL) THEN 3 '+
          '    WHEN (SubDept NOT LIKE ''PrePaid'') '+
          '      AND (ErrorEntryCompleteDate IS NOT NULL) '+
          '      AND (SubDeptCompleteDate IS NOT NULL) '+
          '      AND (ReviewCompleteDate IS NOT NULL) '+
          '      AND (AwarnessCompleteDate IS NULL) '+
          '      AND (Reassigned IS NULL) THEN 4 '+
          '    WHEN (ErrorEntryCompleteDate IS NOT NULL) '+
          '      AND (SubDeptCompleteDate IS NOT NULL) '+
          '      AND (ReviewCompleteDate IS NOT NULL) '+
          '      AND (AwarnessCompleteDate IS NOT NULL) '+
          '      AND (Reassigned IS NULL) THEN 5 '+
          '   END AS Stage '+
          ' ,ErrorEntryCompleteDate AS ErrorEntryCompleteSortDate '+
          'FROM CompanyErrors_ProcessView ');
        Open;
      end;
    end
    else
    if (cxTabControl1.TabIndex >= 2) and (cxTabControl1.TabIndex <= 6) then
    begin
      with dmErrors.qryAllErrors do
      begin
        Close;
        SQL.Clear;
        SQL.ADD(
          'SELECT *, ErrorEntryCompleteDate AS ErrorEntryCompleteSortDate '+
          'FROM CompanyErrorsViewNEW '+
          'WHERE  ((LoginDate >= ''' + DateToStr(YearBeginning) + ''') '+
          '  AND  (LoginDate <= ''' + DateToStr(YearEnding)  + ''')) ');
        Open;
      end;
    end;
    lvCompanyErrors.GridView := tvCompanyErrors;
    AppLog.Msg := ' EXIT cxTabControl1.TabIndex = ' + IntToStr(cxTabControl1.TabIndex) + ' DateRange View';
    {$endregion}
  end
  else
  {$region 'Tab 8 - Commom Causes'}
  if cxTabControl1.TabIndex = 8 then
  begin
    frmCommonCauses := TfrmCommonCauses.Create(Self);
    try
      frmCommonCauses.ShowModal;
    finally
      frmCommonCauses.Release;
    end;
    cxtabControl1.TabIndex := 7;
  end
  {$endregion}
  else
  {$region 'Tab 9 - Vendors'}
  if cxTabControl1.TabIndex = 9 then
  begin
    tvCompanyErrorsStage.Tag := 0;
    tvCompanyErrorsStage.GroupIndex := -1;
    tvCompanyErrorsLoginDate.GroupIndex := -1;
    tvCompanyErrorsMainDepartment.GroupIndex := -1;
    tvCompanyErrorsVendorName.Tag := cGroupByVendor;
    tvCompanyErrorsVendorName.GroupIndex := 0;
    tvCompanyErrorsErrorCost.SortIndex   := 0;
    tvCompanyErrorsErrorCost.SortOrder   := TcxDataSortOrder.soDescending;
    tvCompanyErrorsStage.Visible := False;
    with dmErrors.qryAllErrors do
    begin
      Close;
      SQL.Clear;
      SQL.Add(
        'SELECT ErrorID '+
        '  ,Jobnum '+
        '  ,Part '+
        '  ,Wonum '+
        '  ,contractor '+
        '  ,LoginDate '+
        '  ,LoginBy '+
        '  ,MainDept '+
        '  ,MainItem '+
        '  ,SpecificItem '+
        '  ,MainError '+
        '  ,ErrorCost '+
        '  ,Quantity '+
        '  ,UnitOfMeasure '+
        '  ,ErrorDocLink '+
        '  ,ErrorComments '+
        '  ,ActionTaken '+
        '  ,RootCauseComments '+
        '  ,SubDept '+
        '  ,SpecificError '+
        '  ,CauseOfError '+
        '  ,RptdByDept '+
        '  ,RptdBySubDept '+
        '  ,DeptComments '+
        '  ,ErrorEntryCompleteDate '+
        '  ,ErrorEntryCompletedBy '+
        '  ,SubDeptCompleteDate '+
        '  ,ReviewCompleteDate '+
        '  ,ReviewCompletedBy '+
        '  ,SolutionsAcceptedDate '+
        '  ,SolutionsAcceptedBy '+
        '  ,ErrorCompleteDate '+
         ' ,ErrorCompletedBy '+
        '  ,ErrorCompleted '+
         ' ,LastChangeDate '+
        '  ,LastChangeBy '+
        '  ,pcJobDataID '+
        '  ,Contractor '+
        '  ,sales_initial '+
        '  ,job_location '+
        '  ,job_name '+
        '  ,VendorName '+
        '  ,VendorCommonCause '+
        '  ,WorkorderDocLink '+
        '  ,GreenfolderDocLink '+
        '  ,JobsDocLink '+
        '  ,AwarenessCompleteBy '+
        '  ,AwarnessCompleteDate '+
        '  ,DeleteDate '+
        '  ,ShopIncomplete '+
        '  ,ShippedIncomplete '+
        '  ,Department '+
        '  ,TaskName '+
        '  ,ErrorEntryCompleteDate AS ErrorEntryCompleteSortDate '+
        'FROM CompanyErrorsViewNEW '+
        'WHERE (ErrorEntryCompleteDate IS NOT NULL) '+
        '  AND (SubDeptCompleteDate IS NOT NULL) '+
        '  AND (ReviewCompleteDate IS NOT NULL) '+
        '  AND (VendorName IS NOT NULL) '+
        'ORDER BY VendorName');
      Open;
    end;
    lvCompanyErrors.GridView := tvCompanyErrors
  end;
  {$endregion}
  dtStopTime := Time;
  ShowStatusMsg('View generated in ' + FormatDateTime('s.z', dtStopTime - dtStartTime) + ' seconds.');
  Screen.Cursor := crDefault;
  AppLog.Msg := 'EXIT frmCompanyErrors.cxTabControl1Change()';
end;

procedure TfrmCompanyErrors.btnViewDeletedClick(Sender: TObject);
begin
  inherited;
  with dmErrors.qryWOErrors do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT ErrorID, Jobnum, Part, Wonum, DeleteDate, DeletedBy, DeleteComments, ');
    SQL.Add('MainDept, SubDept, ErrorComments, ErrorCost');
    SQL.Add('FROM CompanyErrors');
    SQL.Add('WHERE DeleteDate IS NOT NULL');
    SQL.ADD('ORDER BY DeleteDate');
    Open;
  end;
  lvCompanyErrors.GridView := gvDeletedRecords;
  cxTabControl1.TabIndex := -1;
  btnViewDeleted.Down := True;
end;

procedure TfrmCompanyErrors.cbGridViewPropertiesChange(Sender: TObject);
begin
  inherited;
  if cbGridView.ItemIndex = 0 then
    btnResetGrid.Click
  else
    CompactView;
end;

end.
