unit ufrmProjectPlansAmendments;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.AppEvnts, cxCurrencyEdit,
  cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, cxGridExportLink,
  Data.Win.ADODB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu, System.ImageList,
  Vcl.ImgList, cxImageList, cxDateUtils, System.DateUtils, cxVariants,
  System.Types, dxUIAClasses, System.Actions, Vcl.ActnList, cxContainer, cxPC,
  cxHyperLinkEdit, cxDBEdit, cxDropDownEdit, cxMaskEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, System.UITypes, dxPScxDBEditorLnks, dxPSTextLnk, cxMemo,
  cxImageComboBox, cxCheckBox;

type
  TfrmProjectPlansAmendments = class(TForm)
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    SaveDialog1: TSaveDialog;
    MainMenu1: TMainMenu;
    datProductProjects: TFDQuery;
    dsProductProjects: TDataSource;
    qryBuilders: TFDQuery;
    dsBuilders: TDataSource;
    qryFieldMeasure: TFDQuery;
    dsFieldRequired: TDataSource;
    qryLocations: TFDQuery;
    dsLocations: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlProject: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    edtProjectName: TcxDBTextEdit;
    cbBuilderID: TcxDBLookupComboBox;
    edtProjectType: TcxDBComboBox;
    cbStatus: TcxDBComboBox;
    edtStatusLoggedDate: TcxDBDateEdit;
    edtStatusLoggedBy: TcxDBTextEdit;
    cbProjectLocation: TcxDBLookupComboBox;
    edtMarketingName: TcxDBTextEdit;
    grdAmendments: TcxGrid;
    lvApprovedDrawings: TcxGridLevel;
    tvApprovedDrawings: TcxGridDBTableView;
    tvApprovedDrawingsID: TcxGridDBColumn;
    tvApprovedDrawingsProjectID: TcxGridDBColumn;
    tvApprovedDrawingsVersion: TcxGridDBColumn;
    tvApprovedDrawingsComments: TcxGridDBColumn;
    tvApprovedDrawingsLoggedDate: TcxGridDBColumn;
    tvApprovedDrawingsLoggedBy: TcxGridDBColumn;
    tvApprovedDrawingsVersionComments: TcxGridDBColumn;
    tvApprovedDrawingsPlan: TcxGridDBColumn;
    tvApprovedDrawingsPlanName: TcxGridDBColumn;
    tvApprovedDrawingsApprovedDrawingsID: TcxGridDBColumn;
    tvApprovedDrawingsSortOrder: TcxGridDBColumn;
    tvApprovedDrawingsPCOStatus: TcxGridDBColumn;
    tvApprovedDrawingsStatusNotes: TcxGridDBColumn;
    lvAPCSpecifications: TcxGridLevel;
    tvAPCSpecifications: TcxGridDBTableView;
    tvAPCSpecificationsID: TcxGridDBColumn;
    tvAPCSpecificationsProjectID: TcxGridDBColumn;
    tvAPCSpecificationsRevision: TcxGridDBColumn;
    tvAPCSpecificationsComments: TcxGridDBColumn;
    tvAPCSpecificationsLoggedDate: TcxGridDBColumn;
    tvAPCSpecificationsLoggedBy: TcxGridDBColumn;
    tvAPCSpecificationsRevisionComments: TcxGridDBColumn;
    tvAPCSpecificationsPlan: TcxGridDBColumn;
    tvAPCSpecificationsPlanName: TcxGridDBColumn;
    tvAPCSpecificationsAPCSpecificationsID: TcxGridDBColumn;
    lvBuyerOptionsProgram: TcxGridLevel;
    tvBuyerOptionsProgram: TcxGridDBTableView;
    tvBuyerOptionsProgramID: TcxGridDBColumn;
    tvBuyerOptionsProgramProjectID: TcxGridDBColumn;
    tvBuyerOptionsProgramRevision: TcxGridDBColumn;
    tvBuyerOptionsProgramComments: TcxGridDBColumn;
    tvBuyerOptionsProgramLoggedDate: TcxGridDBColumn;
    tvBuyerOptionsProgramLoggedBy: TcxGridDBColumn;
    tvBuyerOptionsProgramRevisionComments: TcxGridDBColumn;
    tvBuyerOptionsProgramPlan: TcxGridDBColumn;
    tvBuyerOptionsProgramPlanName: TcxGridDBColumn;
    tvBuyerOptionsProgramBuyerOptionsProgramID: TcxGridDBColumn;
    lvMasterCabinetFile: TcxGridLevel;
    tvMasterCabinetFile: TcxGridDBTableView;
    tvMasterCabinetFileID: TcxGridDBColumn;
    tvMasterCabinetFileProjectID: TcxGridDBColumn;
    tvMasterCabinetFileVersion: TcxGridDBColumn;
    tvMasterCabinetFileComments: TcxGridDBColumn;
    tvMasterCabinetFileLoggedDate: TcxGridDBColumn;
    tvMasterCabinetFileLoggedBy: TcxGridDBColumn;
    tvMasterCabinetFileVersionComments: TcxGridDBColumn;
    tvMasterCabinetFilePlan: TcxGridDBColumn;
    tvMasterCabinetFilePlanName: TcxGridDBColumn;
    tvMasterCabinetFileMasterCabinetFileID: TcxGridDBColumn;
    lvMasterContract: TcxGridLevel;
    tvMasterContract: TcxGridDBTableView;
    tvMasterContractID: TcxGridDBColumn;
    tvMasterContractProjectID: TcxGridDBColumn;
    tvMasterContractRevision: TcxGridDBColumn;
    tvMasterContractComments: TcxGridDBColumn;
    tvMasterContractLoggedDate: TcxGridDBColumn;
    tvMasterContractLoggedBy: TcxGridDBColumn;
    tvMasterContractRevisionComments: TcxGridDBColumn;
    tvMasterContractPlan: TcxGridDBColumn;
    tvMasterContractPlanName: TcxGridDBColumn;
    tvMasterContractMasterContractID: TcxGridDBColumn;
    lvFieldMeasureBooks: TcxGridLevel;
    tvFieldMeasureBooks: TcxGridDBTableView;
    tvFieldMeasureBooksID: TcxGridDBColumn;
    tvFieldMeasureBooksProjectID: TcxGridDBColumn;
    tvFieldMeasureBooksRevision: TcxGridDBColumn;
    tvFieldMeasureBooksComments: TcxGridDBColumn;
    tvFieldMeasureBooksLoggedDate: TcxGridDBColumn;
    tvFieldMeasureBooksLoggedBy: TcxGridDBColumn;
    tvFieldMeasureBooksRevisionComments: TcxGridDBColumn;
    tvFieldMeasureBooksPlan: TcxGridDBColumn;
    tvFieldMeasureBooksPlanName: TcxGridDBColumn;
    tvFieldMeasureBooksFieldMeasureBooksID: TcxGridDBColumn;
    qryApprovedDrawings: TFDQuery;
    dsApprovedDrawings: TDataSource;
    qryAPCSpecifications: TFDQuery;
    dsAPCSpecifications: TDataSource;
    qryBuyerOptionsProgram: TFDQuery;
    dsBuyerOptionsProgram: TDataSource;
    qryMasterCabinetFile: TFDQuery;
    dsMasterCabinetFile: TDataSource;
    qryMasterContract: TFDQuery;
    dsMasterContract: TDataSource;
    qryFieldMeasureBooks: TFDQuery;
    dsFieldMeasureBooks: TDataSource;
    qryProjectNameExists: TFDQuery;
    btnAdd: TButton;
    btnProjectPCO: TButton;
    lvContractAddendum: TcxGridLevel;
    tvContractAddendum: TcxGridDBTableView;
    qryContractAddendum: TFDQuery;
    dsContractAddendum: TDataSource;
    tvContractAddendumID: TcxGridDBColumn;
    tvContractAddendumProjectID: TcxGridDBColumn;
    tvContractAddendumPlanID: TcxGridDBColumn;
    tvContractAddendumContractAddendumID: TcxGridDBColumn;
    tvContractAddendumNotes: TcxGridDBColumn;
    tvContractAddendumLoggedBy: TcxGridDBColumn;
    tvContractAddendumLoggedDate: TcxGridDBColumn;
    tvContractAddendumPlan: TcxGridDBColumn;
    tvContractAddendumPlanName: TcxGridDBColumn;
    tvContractAddendumAddendum: TcxGridDBColumn;
    tvContractAddendumVersionComments: TcxGridDBColumn;
    tvContractAddendumOldAmount: TcxGridDBColumn;
    tvContractAddendumBaseHouseAmount: TcxGridDBColumn;
    tvContractAddendumNetChange: TcxGridDBColumn;
    Label32: TLabel;
    Label9: TLabel;
    cbOptionsProgramID: TcxDBLookupComboBox;
    qryOptionsProgram: TFDQuery;
    dsOptionsProgram: TDataSource;
    btnBuilderFinishes: TButton;
    btnSelectBuilderProgram: TButton;
    btnProjectOptionsProgram: TButton;
    lvOptionsPricing: TcxGridLevel;
    tvOptionsPricing: TcxGridDBTableView;
    qryOptionsPricing: TFDQuery;
    dsOptionsPricing: TDataSource;
    qryHasPricing: TFDQuery;
    tvOptionsPricingProjectID: TcxGridDBColumn;
    tvOptionsPricingProjectOptionsPricingID: TcxGridDBColumn;
    tvOptionsPricingVersion: TcxGridDBColumn;
    tvOptionsPricingVersionComments: TcxGridDBColumn;
    tvOptionsPricingLoggedDate: TcxGridDBColumn;
    tvOptionsPricingLoggedBy: TcxGridDBColumn;
    lvPlans: TcxGridLevel;
    tvPlans: TcxGridDBTableView;
    tvPlansID: TcxGridDBColumn;
    tvPlansDescription: TcxGridDBColumn;
    tvPlansProjectID: TcxGridDBColumn;
    tvPlansPlan: TcxGridDBColumn;
    tvPlansComments: TcxGridDBColumn;
    tvPlansStandardGarageLocation: TcxGridDBColumn;
    tvPlansReverseGarageLocation: TcxGridDBColumn;
    tvPlansDiscontinuedDate: TcxGridDBColumn;
    tvPlansDiscontinuedBy: TcxGridDBColumn;
    tvPlansLoggedDate: TcxGridDBColumn;
    tvPlansLoggedBy: TcxGridDBColumn;
    datPlans: TFDQuery;
    dsPlans: TDataSource;
    Label11: TLabel;
    edtMarkUp: TcxDBCurrencyEdit;
    Label12: TLabel;
    cbManagedSelfManaged: TcxDBComboBox;
    tvPlansSortOrder: TcxGridDBColumn;
    tvContractAddendumSortOrder: TcxGridDBColumn;
    tvAPCSpecificationsSortOrder: TcxGridDBColumn;
    tvBuyerOptionsProgramSortOrder: TcxGridDBColumn;
    tvMasterCabinetFileSortOrder: TcxGridDBColumn;
    tvMasterContractSortOrder: TcxGridDBColumn;
    tvFieldMeasureBooksSortOrder: TcxGridDBColumn;
    pnlToolBar2: TPanel;
    ToolBar2: TToolBar;
    ToolButton2: TToolButton;
    ToolButton5: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    tvContractAddendumOCIPAmount: TcxGridDBColumn;
    mOCIPNotes: TcxDBMemo;
    Label10: TLabel;
    cbOCIPRequired: TcxDBImageComboBox;
    qryAllowProjectSetup: TFDQuery;
    ToolButton3: TToolButton;
    btnAdmin: TToolButton;
    cmdMeetingRequired: TFDCommand;
    Modules1: TMenuItem;
    ProjectRooms1: TMenuItem;
    tvContractAddendumPCOStatus: TcxGridDBColumn;
    tvOptionsPricingPCOStatus: TcxGridDBColumn;
    tvOptionsPricingStatusNotes: TcxGridDBColumn;
    tvAPCSpecificationsPCOStatus: TcxGridDBColumn;
    tvAPCSpecificationsStatusNotes: TcxGridDBColumn;
    tvBuyerOptionsProgramPCOStatus: TcxGridDBColumn;
    tvBuyerOptionsProgramStatusNotes: TcxGridDBColumn;
    tvFieldMeasureBooksPCOStatus: TcxGridDBColumn;
    tvFieldMeasureBooksStatusNotes: TcxGridDBColumn;
    tvMasterCabinetFilePCOStatus: TcxGridDBColumn;
    tvMasterCabinetFileStatusNotes: TcxGridDBColumn;
    tvMasterContractPCOStatus: TcxGridDBColumn;
    tvMasterContractStatusNotes: TcxGridDBColumn;
    PCOProjectStatus1: TMenuItem;
    tvOptionsPricingPlanID: TcxGridDBColumn;
    tvOptionsPricingPlan: TcxGridDBColumn;
    tvContractAddendumCancelledDate: TcxGridDBColumn;
    pmRooms: TPopupMenu;
    Rooms1: TMenuItem;
    Label13: TLabel;
    edtCompleteDate: TcxDBDateEdit;
    Label14: TLabel;
    edtCompleteBy: TcxDBTextEdit;
    Label15: TLabel;
    edtProjectFolderLink: TcxDBHyperLinkEdit;
    lvMerchandisingDrawings: TcxGridLevel;
    tvMerchandisingDrawings: TcxGridDBTableView;
    tvMerchandisingDrawingsID: TcxGridDBColumn;
    tvMerchandisingDrawingsProjectID: TcxGridDBColumn;
    tvMerchandisingDrawingsVersion: TcxGridDBColumn;
    tvMerchandisingDrawingsComments: TcxGridDBColumn;
    tvMerchandisingDrawingsLoggedDate: TcxGridDBColumn;
    tvMerchandisingDrawingsLoggedBy: TcxGridDBColumn;
    tvMerchandisingDrawingsVersionComments: TcxGridDBColumn;
    tvMerchandisingDrawingsPlan: TcxGridDBColumn;
    tvMerchandisingDrawingsPlanName: TcxGridDBColumn;
    tvMerchandisingDrawingsMerchandisingDrawingsID: TcxGridDBColumn;
    tvMerchandisingDrawingsSortOrder: TcxGridDBColumn;
    tvMerchandisingDrawingsPCOStatus: TcxGridDBColumn;
    tvMerchandisingDrawingsStatusNotes: TcxGridDBColumn;
    qryMerchandisingDrawings: TFDQuery;
    dsMerchandisingDrawings: TDataSource;
    Label16: TLabel;
    edtJobNumStart: TcxDBCurrencyEdit;
    Label17: TLabel;
    edtJobNumEnd: TcxDBCurrencyEdit;
    qryCheckJobNumRange: TFDQuery;
    Label18: TLabel;
    cbIncludeStructuralPriceinPO: TcxDBImageComboBox;
    tvContractAddendumCOCancelledDate: TcxGridDBColumn;
    tvContractAddendumCOID: TcxGridDBColumn;
    tvContractAddendumCOVersion: TcxGridDBColumn;
    Label19: TLabel;
    Label20: TLabel;
    cbJobBillingProfileID: TcxDBLookupComboBox;
    cbWorkOrderBillingProfileID: TcxDBLookupComboBox;
    qryBillingProfiles: TFDQuery;
    dsBillingProfiles: TDataSource;
    Label21: TLabel;
    edtBuilderBillingProfileID: TcxDBTextEdit;
    tvContractAddendumOldLF: TcxGridDBColumn;
    tvContractAddendumBaseHouseAmountNetChange: TcxGridDBColumn;
    tvContractAddendumBaseHouseLF: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnNewClick(Sender: TObject);
    procedure datProductProjectsBeforePost(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure grdAmendmentsActiveTabChanged(Sender: TcxCustomGrid;
      ALevel: TcxGridLevel);
    procedure btnAddClick(Sender: TObject);
    procedure tvApprovedDrawingsDblClick(Sender: TObject);
    procedure tvAPCSpecificationsDblClick(Sender: TObject);
    procedure tvBuyerOptionsProgramDblClick(Sender: TObject);
    procedure tvMasterCabinetFileDblClick(Sender: TObject);
    procedure tvMasterContractDblClick(Sender: TObject);
    procedure tvFieldMeasureBooksDblClick(Sender: TObject);
    procedure tvContractAddendumDblClick(Sender: TObject);
    procedure qryContractAddendumAfterOpen(DataSet: TDataSet);
    procedure qryApprovedDrawingsAfterOpen(DataSet: TDataSet);
    procedure qryAPCSpecificationsAfterOpen(DataSet: TDataSet);
    procedure qryBuyerOptionsProgramAfterOpen(DataSet: TDataSet);
    procedure qryMasterCabinetFileAfterOpen(DataSet: TDataSet);
    procedure qryMasterContractAfterOpen(DataSet: TDataSet);
    procedure qryFieldMeasureBooksAfterOpen(DataSet: TDataSet);
    procedure qryFieldMeasureAfterOpen(DataSet: TDataSet);
    procedure btnBuilderFinishesClick(Sender: TObject);
    procedure btnSelectBuilderProgramClick(Sender: TObject);
    procedure btnProjectOptionsProgramClick(Sender: TObject);
    procedure tvOptionsPricingDblClick(Sender: TObject);
    procedure tvPlansDblClick(Sender: TObject);
    procedure datProductProjectsAfterOpen(DataSet: TDataSet);
    procedure edtMarkUpExit(Sender: TObject);
    procedure btnProjectPCOClick(Sender: TObject);
    procedure tvArchitecturalPlanPlanDateDescriptionGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvPlansEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvContractAddendumEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnAdminClick(Sender: TObject);
    procedure datProductProjectsAfterPost(DataSet: TDataSet);
    procedure ProjectRooms1Click(Sender: TObject);
    procedure PCOProjectStatus1Click(Sender: TObject);
    procedure qryOptionsPricingAfterOpen(DataSet: TDataSet);
    procedure Rooms1Click(Sender: TObject);
    procedure edtCompleteDatePropertiesCloseUp(Sender: TObject);
    procedure qryMerchandisingDrawingsAfterOpen(DataSet: TDataSet);
    procedure tvMerchandisingDrawingsDblClick(Sender: TObject);
    procedure edtJobNumEndPropertiesEditValueChanged(Sender: TObject);
    procedure edtJobNumStartPropertiesEditValueChanged(Sender: TObject);
    procedure tvPlansCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure cbBuilderIDPropertiesChange(Sender: TObject);
  private
    FProjectID: integer;
    FUserID: string;
    FTab: String;
    procedure GetData;
    function NameExists(const aProjectName: string): boolean;
    function HasPricing(const aProjectID: integer): boolean;
    procedure RefreshData;
    function IsDate(const sDate: String): Boolean;
    function AllowProjectSetup(const aUserID: String): Boolean;
    function GoodJobNumRange(const aProjectID, aStart, aEnd: integer): boolean;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
    property UserID: string read FUserID write FUserID;
    property Tab: String read FTab write FTab;
  end;

var
  frmProjectPlansAmendments: TfrmProjectPlansAmendments;

implementation

uses uGasBinder, udmProjectPlansAmendments, ufrmAmendmentPlanInfo, ufrmProjectPlans,
  ufrmOptionsPriceDEF, ufrmBuilderWoodFinishDoorStyleDEF, ufrmContractAddendumDEF,
  ufrmApprovedDrawingsDEF, ufrmAPCSpecificationsDEF, ufrmBuyerOptionsProgramDEF,
  ufrmMasterCabinetFileDEF, ufrmMasterContractDEF, ufrmFieldMeasureBooksDEF,
  ufrmBuilderProgram, ufrmOptionsPricingProgramDEF, ufrmPlanDEF, ufrmProjectPCOs,
  ufrmProjectRoomsDEF, ufrmPCOStatus, ufrmPlanOptionsPricingDEF, ufrmPlanRooms,
  ufrmCabinetOptionsProgramDEF, ufrmMerchandisingDrawingsDEF;

{$R *.dfm}

procedure TfrmProjectPlansAmendments.acCancelExecute(Sender: TObject);
begin
  datProductProjects.Cancel;
  datPlans.Cancel;
end;

procedure TfrmProjectPlansAmendments.acNewExecute(Sender: TObject);
begin
  if datProductProjects.State in [dsEdit, dsInsert] then datProductProjects.Post;
  if datPlans.State in [dsEdit, dsInsert] then datPlans.Post;
  FProjectID := 0;
  GetData;
  datProductProjects.Insert;
  ToolBar1.SetFocus;
end;

procedure TfrmProjectPlansAmendments.acSaveExecute(Sender: TObject);
begin
  if datProductProjects.State in [dsEdit, dsInsert] then datProductProjects.Post;
  if datPlans.State in [dsEdit, dsInsert] then datPlans.Post;
end;

procedure TfrmProjectPlansAmendments.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datProductProjects.Active and (datProductProjects.State in [dsEdit, dsinsert])) or
    (datPlans.Active and (datPlans.State in [dsEdit, dsinsert]));
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

function TfrmProjectPlansAmendments.AllowProjectSetup(
  const aUserID: String): Boolean;
begin
  Result := False;
  qryAllowProjectSetup.Close;
  qryAllowProjectSetup.ParamByName('UserID').AsString := aUserID;
  qryAllowProjectSetup.Open();
  if qryAllowProjectSetup.RecordCount = 1 then
    Result := qryAllowProjectSetup.FieldByName('AllowProjectSetup').AsBoolean;
  qryAllowProjectSetup.Close;
end;

procedure TfrmProjectPlansAmendments.btnAddClick(Sender: TObject);
var
  frmPlanDEF: TfrmPlanDEF;
  frmContractAddendumDEF :TfrmContractAddendumDEF;
  frmApprovedDrawingsDEF: TfrmApprovedDrawingsDEF;
  frmAPCSpecificationsDEF :TfrmAPCSpecificationsDEF;
  frmBuyerOptionsProgramDEF :TfrmBuyerOptionsProgramDEF;
  frmMasterCabinetFileDEF: TfrmMasterCabinetFileDEF;
  frmMasterContractDEF :TfrmMasterContractDEF;
  frmFieldMeasureBooksDEF :TfrmFieldMeasureBooksDEF;
  frmOptionsPricingProgramDEF :TfrmOptionsPricingProgramDEF;
  frmMerchandisingDrawingsDEF: TfrmMerchandisingDrawingsDEF;
begin
  if grdAmendments.ActiveView = tvPlans then
  begin
    frmPlanDEF := TfrmPlanDEF.Create(Self);
    try
      frmPlanDEF.ProjectID := FProjectID;
      frmPlanDEF.PlanID := 0;
      frmPlanDEF.UserID := FUserID;
      frmPlanDEF.ShowModal;
    finally
      frmPlanDEF.Release;
      RefreshData;
    end;
  end
  else
  if grdAmendments.ActiveView = tvContractAddendum then
  begin
    frmContractAddendumDEF := TfrmContractAddendumDEF.Create(Self);   //Base House Contract
    try
      frmContractAddendumDEF.ProjectID := FProjectID;
      frmContractAddendumDEF.ContractAddendumID := 0;
      frmContractAddendumDEF.PlanID := 0;
      frmContractAddendumDEF.UserID := FUserID;
      frmContractAddendumDEF.ShowModal;
    finally
      frmContractAddendumDEF.Release;
    end;
  end
  else
  if grdAmendments.ActiveView = tvOptionsPricing then
  begin
    frmOptionsPricingProgramDEF := TfrmOptionsPricingProgramDEF.Create(Self);
    try
      frmOptionsPricingProgramDEF.ProjectID := FProjectID;
      frmOptionsPricingProgramDEF.OptionsPricingID := 0;
      frmOptionsPricingProgramDEF.UserID := FUserID;
      frmOptionsPricingProgramDEF.ShowModal;
    finally
      frmOptionsPricingProgramDEF.Release;
    end;
  end
  else
  if grdAmendments.ActiveView = tvApprovedDrawings then
  begin
    frmApprovedDrawingsDEF := TfrmApprovedDrawingsDEF.Create(Self);
    try
      frmApprovedDrawingsDEF.ProjectID := FProjectID;
      frmApprovedDrawingsDEF.ApprovedDrawingsID := 0;
      frmApprovedDrawingsDEF.UserID := FUserID;
      frmApprovedDrawingsDEF.ShowModal;
    finally
      frmApprovedDrawingsDEF.Release;
    end;
  end
  else
  if grdAmendments.ActiveView = tvMerchandisingDrawings then
  begin
    frmMerchandisingDrawingsDEF := TfrmMerchandisingDrawingsDEF.Create(Self);
    try
      frmMerchandisingDrawingsDEF.ProjectID := FProjectID;
      frmMerchandisingDrawingsDEF.MerchandisingDrawingsID := 0;
      frmMerchandisingDrawingsDEF.UserID := FUserID;
      frmMerchandisingDrawingsDEF.ShowModal;
    finally
      frmMerchandisingDrawingsDEF.Release;
    end;
  end
  else
  if grdAmendments.ActiveView = tvAPCSpecifications then
  begin
    frmAPCSpecificationsDEF := TfrmAPCSpecificationsDEF.Create(Self);
    try
      frmAPCSpecificationsDEF.ProjectID := FProjectID;
      frmAPCSpecificationsDEF.APCSpecificationsID := 0;
      frmAPCSpecificationsDEF.UserID := FUserID;
      frmAPCSpecificationsDEF.ShowModal;
    finally
      frmAPCSpecificationsDEF.Release;
    end;
  end
  else
  if grdAmendments.ActiveView = tvBuyerOptionsProgram then
  begin
    frmBuyerOptionsProgramDEF := TfrmBuyerOptionsProgramDEF.Create(Self);
    try
      frmBuyerOptionsProgramDEF.ProjectID := FProjectID;
      frmBuyerOptionsProgramDEF.BuyerOptionsProgramID := 0;
      frmBuyerOptionsProgramDEF.UserID := FUserID;
      frmBuyerOptionsProgramDEF.ShowModal;
    finally
      frmBuyerOptionsProgramDEF.Release;
    end;
  end
  else
  if grdAmendments.ActiveView = tvMasterCabinetFile then
  begin
    frmMasterCabinetFileDEF := TfrmMasterCabinetFileDEF.Create(Self);
    try
      frmMasterCabinetFileDEF.ProjectID := FProjectID;
      frmMasterCabinetFileDEF.MasterCabinetFileID := 0;
      frmMasterCabinetFileDEF.UserID := FUserID;
      frmMasterCabinetFileDEF.ShowModal;
    finally
      frmMasterCabinetFileDEF.Release;
    end;
  end
  else
  if grdAmendments.ActiveView = tvMasterContract then
  begin
    frmMasterContractDEF := TfrmMasterContractDEF.Create(Self);
    try
      frmMasterContractDEF.ProjectID := FProjectID;
      frmMasterContractDEF.MasterContractID := 0;
      frmMasterContractDEF.UserID := FUserID;
      frmMasterContractDEF.ShowModal;
    finally
      frmMasterContractDEF.Release;
    end;
  end
  else
  if grdAmendments.ActiveView = tvFieldMeasureBooks then
  begin
    frmFieldMeasureBooksDEF := TfrmFieldMeasureBooksDEF.Create(Self);
    try
      frmFieldMeasureBooksDEF.ProjectID := FProjectID;
      frmFieldMeasureBooksDEF.FieldMeasureBooksID := 0;
      frmFieldMeasureBooksDEF.UserID := FUserID;
      frmFieldMeasureBooksDEF.ShowModal;
    finally
      frmFieldMeasureBooksDEF.Release;
    end;
  end;
  RefreshData;
end;

procedure TfrmProjectPlansAmendments.btnAdminClick(Sender: TObject);
begin
  cbOCIPrequired.Enabled := btnAdmin.Down;
  edtJobNumStart.Enabled := btnAdmin.Down;
  edtJobNumEnd.Enabled   := btnAdmin.Down;
end;

procedure TfrmProjectPlansAmendments.btnBuilderFinishesClick(Sender: TObject);
var
  frmBuilderWoodFinishDoorStyleDEF: TfrmBuilderWoodFinishDoorStyleDEF;
begin
  frmBuilderWoodFinishDoorStyleDEF := TfrmBuilderWoodFinishDoorStyleDEF.Create(self);
  try
    frmBuilderWoodFinishDoorStyleDEF.BuilderID := datProductProjects.FieldByName('BuilderID').AsInteger;
    frmBuilderWoodFinishDoorStyleDEF.ShowModal;
  finally
    frmBuilderWoodFinishDoorStyleDEF.Release;
    RefreshData;
  end;
end;

procedure TfrmProjectPlansAmendments.btnProjectPCOClick(Sender: TObject);
var
  frmProjectPCOs : TfrmProjectPCOs;
begin
  frmProjectPCOs := TfrmProjectPCOs.Create(self);
  try
    frmProjectPCOs.ProjectID := FProjectID;
    frmProjectPCOs.UserID := gasBinder.UserID;
    frmProjectPCOs.ShowModal;
  finally
    frmProjectPCOs.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProjectPlansAmendments.btnNewClick(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  Screen.Cursor := crDefault;
end;

procedure TfrmProjectPlansAmendments.btnProjectOptionsProgramClick(
  Sender: TObject);
var
  frmCabinetOptionsProgramDEF: TfrmCabinetOptionsProgramDEF;
begin
  frmCabinetOptionsProgramDEF := TfrmCabinetOptionsProgramDEF.Create(Self);
  try
    frmCabinetOptionsProgramDEF.ProjectID := FProjectID;
    frmCabinetOptionsProgramDEF.UserID := FUserID;
    frmCabinetOptionsProgramDEF.ShowModal;
  finally
    frmCabinetOptionsProgramDEF.Release;
    RefreshData;
  end;
end;

procedure TfrmProjectPlansAmendments.btnSelectBuilderProgramClick(
  Sender: TObject);
var
  frmBuilderProgram: TfrmBuilderProgram;
begin
  frmBuilderProgram := TfrmBuilderProgram.Create(Self);
  try
    frmBuilderProgram.BuilderID := datProductProjects.FieldByName('BuilderID').AsInteger;
    frmBuilderProgram.ShowModal;
  finally
    frmBuilderProgram.Release;
    RefreshData;
  end;
end;

procedure TfrmProjectPlansAmendments.cbBuilderIDPropertiesChange(
  Sender: TObject);
var
  FBuilderID : integer;
begin
  FBuilderID := StrToIntDef(VarToStr(TcxDBLookupComboBox(Sender).EditValue),0);

  qryBillingProfiles.Close;
  qryBillingProfiles.ParamByName('BuilderID').AsInteger := FBuilderID;
  qryBillingProfiles.Open();
end;

procedure TfrmProjectPlansAmendments.datProductProjectsAfterOpen(
  DataSet: TDataSet);
begin
  btnAdd.Enabled := DataSet.RecordCount <> 0;
  btnProjectPCO.Enabled := DataSet.RecordCount <> 0;
  btnBuilderFinishes.Enabled := DataSet.RecordCount <> 0;
  btnSelectBuilderProgram.Enabled := DataSet.RecordCount <> 0;
  btnProjectOptionsProgram.Enabled := DataSet.RecordCount <> 0;
  grdAmendments.Enabled := DataSet.RecordCount <> 0;
  cbOCIPRequired.Enabled := DataSet.FieldByName('OCIPRequired').IsNull;
  edtJobNumStart.Enabled :=  DataSet.FieldByName('JobNumStart').IsNull;
  edtJobNumEnd.Enabled :=  DataSet.FieldByName('JobNumEnd').IsNull;
end;

procedure TfrmProjectPlansAmendments.datProductProjectsAfterPost(
  DataSet: TDataSet);
begin
  cbOCIPRequired.Enabled := DataSet.FieldByName('OCIPRequired').IsNull;
  cmdMeetingRequired.ParamByName('ProjectID').AsInteger := DataSet.FieldByName('ID').AsInteger;
  cmdMeetingRequired.ParamByName('ManagedSelfManaged').AsString := DataSet.FieldByName('ManagedSelfManaged').AsString;
  cmdMeetingRequired.Execute();
end;

procedure TfrmProjectPlansAmendments.datProductProjectsBeforePost(
  DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('ProjectName').AsString) = 0 then
  begin
    MessageDlg('Project must have a name.', mtError, [mbOK], 0);
    Abort;
  end;

  if Length(DataSet.FieldByName('ProjectType').AsString) = 0 then
  begin
    MessageDlg('Project must have a Type.', mtError, [mbOK], 0);
    Abort;
  end;

  if (DataSet.FieldByName('JobNumStart').AsInteger <> 0 ) and (DataSet.FieldByName('JobNumEnd').AsInteger <> 0) then
  begin
    if DataSet.FieldByName('JobNumEnd').AsInteger < DataSet.FieldByName('JobNumStart').AsInteger then
    begin
      MessageDlg('End Range less than Start Range.', mtError, [mbOK], 0);
      Abort;
    end
    else
    begin
      if not((DataSet.FieldByName('JobNumStart').AsInteger = 0) and (DataSet.FieldByName('JobNumEnd').AsInteger = 0)) then
      begin
        if not(GoodJobNumRange(FProjectID,
                                DataSet.FieldByName('JobNumStart').AsInteger,
                                 DataSet.FieldByName('JobNumEnd').AsInteger)) then
        begin
          MessageDlg('Range conflict found.', mtError, [mbOK], 0);
          Abort;
        end;
      end;
    end;
  end;

end;

procedure TfrmProjectPlansAmendments.edtCompleteDatePropertiesCloseUp(
  Sender: TObject);
begin
  if TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(TcxDBDateEdit(Sender).Text) = 0 then
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('CompleteBy').Clear
    else
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('CompleteBy').AsString := FUserID;
  end;
end;

procedure TfrmProjectPlansAmendments.edtJobNumEndPropertiesEditValueChanged(
  Sender: TObject);
begin
  if (edtJobNumStart.Value <> 0 ) and (edtJobNumEnd.Value <> 0) then
  begin
    if edtJobNumEnd.Value < edtJobNumStart.Value then
    begin
      MessageDlg('End Range less than Start Range.', mtError, [mbOK], 0);
      edtJobNumEnd.SetFocus;
    end
    else
    begin
      if not((edtJobNumStart.Value = 0) and (edtJobNumEnd.Value = 0)) then
      begin
        if not(GoodJobNumRange(FProjectID, Round(edtJobNumStart.Value), Round(edtJobNumEnd.Value))) then
        begin
          MessageDlg('Range conflict found.', mtError, [mbOK], 0);
          edtJobNumEnd.SetFocus;
        end;
      end;
    end;
  end;
end;

procedure TfrmProjectPlansAmendments.edtJobNumStartPropertiesEditValueChanged(
  Sender: TObject);
begin
  if (edtJobNumStart.Value <> 0 ) and (edtJobNumEnd.Value <> 0) then
  begin
    if edtJobNumEnd.Value < edtJobNumStart.Value then
    begin
      MessageDlg('End Range less than Start Range.', mtError, [mbOK], 0);
      edtJobNumEnd.SetFocus;
    end
    else
    if not(GoodJobNumRange(FProjectID, Round(edtJobNumStart.Value), Round(edtJobNumEnd.Value))) then
    begin
      MessageDlg('Range conflict found.', mtError, [mbOK], 0);
      edtJobNumEnd.SetFocus;
    end;
  end;
end;

procedure TfrmProjectPlansAmendments.edtMarkUpExit(Sender: TObject);
begin
  if not(datProductProjects.State in [dsEdit, dsInsert]) then datProductProjects.Edit;

  if Length(edtMarkUp.Text) > 0 then
    datProductProjects.FieldByName('ManagedSelfManaged').AsString := 'Managed'
  else
    datProductProjects.FieldByName('ManagedSelfManaged').AsString := 'Self Managed';
end;

procedure TfrmProjectPlansAmendments.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datProductProjects.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datProductProjects.Post;
    end
    else
    begin
      datProductProjects.Cancel;
    end;
  end;
end;

procedure TfrmProjectPlansAmendments.FormCreate(Sender: TObject);
begin
  frmAmendmentPlanInfo := TfrmAmendmentPlanInfo.Create(Application);
  if FUserID = '' then FUserID := gasBinder.UserID;
end;

procedure TfrmProjectPlansAmendments.FormShow(Sender: TObject);
var
  i: Integer;
begin
  btnAdmin.Enabled := AllowProjectSetup(FUserID);

  grdAmendments.ActiveLevel := lvPlans;
  for i := 0 to ParamCount do
  begin
    if ContainsText(ParamStr(i),'ProjectID') then
    begin
      FProjectID := StrToIntDef(ReverseString(Copy(ReverseString(ParamStr(i)),1,Pos('=',ReverseString(ParamStr(i)))-1)) ,0);
    end;
    if ContainsText(ParamStr(i),'UserID') then
    begin
      FUserID := ReverseString(Copy(ReverseString(ParamStr(i)),1,Pos('=',ReverseString(ParamStr(i)))-1));
    end;
  end;
  GetData;

  if Length(FTab) > 0 then
  begin
    if FTab = 'ContractAddendum' then grdAmendments.ActiveLevel := lvContractAddendum;
    if FTab = 'ApprovedDrawings' then grdAmendments.ActiveLevel := lvApprovedDrawings;
    if FTab = 'APCSpecifications' then grdAmendments.ActiveLevel := lvAPCSpecifications;
    if FTab = 'OptionsPricing' then grdAmendments.ActiveLevel := lvOptionsPricing;
    if FTab = 'BuyerOptionsProgram' then grdAmendments.ActiveLevel := lvBuyerOptionsProgram;
    if FTab = 'MasterCabinetFile' then grdAmendments.ActiveLevel := lvMasterCabinetFile;
    if FTab = 'MasterContract' then grdAmendments.ActiveLevel := lvMasterContract;
    if FTab = 'FieldMeasureBooks' then grdAmendments.ActiveLevel := lvFieldMeasureBooks;
  end;

  tvPlans.DataController.Filter.BeginUpdate;
  try
    tvPlans.DataController.Filter.Root.Clear;
    tvPlans.DataController.Filter.Root.AddItem(tvPlansDiscontinuedDate, foEqual,NULL, 'Blank');
  finally
    tvPlans.DataController.Filter.Active := True;
    tvPlans.DataController.Filter.EndUpdate;
  end;

  tvContractAddendum.DataController.Filter.BeginUpdate;
  try
    tvContractAddendum.DataController.Filter.Root.Clear;
    tvContractAddendum.DataController.Filter.Root.AddItem(tvContractAddendumCOCancelledDate, foEqual,NULL, 'Not Cancelled');
  finally
    tvContractAddendum.DataController.Filter.Active := True;
    tvContractAddendum.DataController.Filter.EndUpdate;
  end;
end;

procedure TfrmProjectPlansAmendments.GetData;
begin
  qryBuilders.Close;
  qryBuilders.Open();

  qryFieldMeasure.Close;
  qryFieldMeasure.Open();

  qryLocations.Close;
  qryLocations.Open();

  datProductProjects.Close;
  datProductProjects.ParamByName('ProjectID').AsInteger := FProjectID;
  datProductProjects.Open();

  qryOptionsProgram.Close;
  qryOptionsProgram.ParamByName('BuilderID').AsInteger := datProductProjects.FieldByName('BuilderID').AsInteger;
  qryOptionsProgram.Open();

  qryBillingProfiles.Close;
  qryBillingProfiles.ParamByName('BuilderID').AsInteger := datProductProjects.FieldByName('BuilderID').AsInteger;
  qryBillingProfiles.Open();

  cbBuilderID.Enabled := datProductProjects.RecordCount = 0;

  datPlans.Close;
  datPlans.ParamByName('ProjectID').AsInteger := FProjectID;
  datPlans.Open();

  qryContractAddendum.Close;
  qryContractAddendum.ParamByName('ProjectID').AsInteger := FProjectID;
  qryContractAddendum.Open();

  qryOptionsPricing.Close;
  qryOptionsPricing.ParamByName('ProjectID').AsInteger := FProjectID;

  qryApprovedDrawings.Close;
  qryApprovedDrawings.ParamByName('ProjectID').AsInteger := FProjectID;

  qryMerchandisingDrawings.Close;
  qryMerchandisingDrawings.ParamByName('ProjectID').AsInteger := FProjectID;

  qryAPCSpecifications.Close;
  qryAPCSpecifications.ParamByName('ProjectID').AsInteger := FProjectID;

  qryBuyerOptionsProgram.Close;
  qryBuyerOptionsProgram.ParamByName('ProjectID').AsInteger := FProjectID;

  qryMasterCabinetFile.Close;
  qryMasterCabinetFile.ParamByName('ProjectID').AsInteger := FProjectID;

  qryMasterContract.Close;
  qryMasterContract.ParamByName('ProjectID').AsInteger := FProjectID;

  qryFieldMeasureBooks.Close;
  qryFieldMeasureBooks.ParamByName('ProjectID').AsInteger := FProjectID;
end;

function TfrmProjectPlansAmendments.GoodJobNumRange(const aProjectID, aStart,
  aEnd: integer): boolean;
begin
  Result := False;
  qryCheckJobNumRange.Close;
  qryCheckJobNumRange.ParamByName('StartJobNum').AsInteger := aStart;
  qryCheckJobNumRange.ParamByName('EndJobNum').AsInteger := aEnd;
  qryCheckJobNumRange.ParamByName('ProjectID').AsInteger := aProjectID;
  qryCheckJobNumRange.Open();
  Result := (qryCheckJobNumRange.RecordCount = 1) and (qryCheckJobNumRange.FieldByName('JobCount').AsInteger = 0);
  qryCheckJobNumRange.Close;
end;

procedure TfrmProjectPlansAmendments.grdAmendmentsActiveTabChanged(
  Sender: TcxCustomGrid; ALevel: TcxGridLevel);
begin
  btnAdd.Visible := True;
  if ALevel = lvPlans then
  begin
    if not(datPlans.Active) then datPlans.Open();
    btnAdd.Caption := 'Add Plans';
  end
  else
  if ALevel = lvContractAddendum then
  begin
    if not(qryContractAddendum.Active) then qryContractAddendum.Open();
    btnAdd.Caption := 'Add Base House Contract';
    tvContractAddendumOCIPAmount.Visible := datProductProjects.FieldByName('OCIPrequired').AsBoolean;
    btnAdd.Visible := False;
  end
  else
  if ALevel = lvOptionsPricing then
  begin
    if not(qryOptionsPricing.Active) then qryOptionsPricing.Open();
    btnAdd.Caption := 'Add Options Pricing';
  end
  else
  if ALevel = lvApprovedDrawings then
  begin
    if not(qryApprovedDrawings.Active) then qryApprovedDrawings.Open();
    btnAdd.Caption := 'Add Base House Drawings';
  end
  else
  if ALevel = lvMerchandisingDrawings then
  begin
    if not(qryMerchandisingDrawings.Active) then qryMerchandisingDrawings.Open();
    btnAdd.Caption := 'Add Merchandising Drawings';
  end
  else
  if ALevel = lvAPCSpecifications then
  begin
    if not(qryAPCSpecifications.Active) then qryAPCSpecifications.Open();
    btnAdd.Caption := 'Add APC Specifications';
  end
  else
  if ALevel = lvBuyerOptionsProgram then
  begin
    if not(qryBuyerOptionsProgram.Active) then qryBuyerOptionsProgram.Open();
    btnAdd.Caption := 'Add Buyer Options Catalog';
  end
  else
  if ALevel = lvMasterCabinetFile then
  begin
    if not(qryMasterCabinetFile.Active) then qryMasterCabinetFile.Open();
    btnAdd.Caption := 'Add Master Cabinet File';
  end
  else
  if ALevel = lvMasterContract then
  begin
    if not(qryMasterContract.Active) then qryMasterContract.Open();
    btnAdd.Caption := 'Add Master Contract';
  end
  else
  if ALevel = lvFieldMeasureBooks then
  begin
    if not(qryFieldMeasureBooks.Active) then qryFieldMeasureBooks.Open();
    btnAdd.Caption := 'Add Field Measure Books';
  end;
end;

function TfrmProjectPlansAmendments.HasPricing(
  const aProjectID: integer): boolean;
begin
  Result :=  False;
  qryHasPricing.Close;
  qryHasPricing.ParamByName('ProjectID').AsInteger := aProjectID;
  qryHasPricing.Open();
  if qryHasPricing.RecordCount = 1 then
  begin
    Result := qryHasPricing.FieldByName('OptionsCount').AsInteger > 0;
  end;
  qryHasPricing.Close;
end;

function TfrmProjectPlansAmendments.IsDate(const sDate: String): Boolean;
var
  dt: TDateTime;
begin
  Result := True;
  try
    dt := StrToDate(sDate);
  except
    Result := False;
  end;
end;

function TfrmProjectPlansAmendments.NameExists(
  const aProjectName: string): boolean;
begin
  qryProjectNameExists.Close;
  qryProjectNameExists.ParamByName('ProjectName').AsString := aProjectName;
  qryProjectNameExists.Open();
  Result :=
    (qryProjectNameExists.RecordCount = 1) and (qryProjectNameExists.FieldByName('Count').AsInteger <> 0);
  qryProjectNameExists.Close;
end;

procedure TfrmProjectPlansAmendments.PCOProjectStatus1Click(Sender: TObject);
var
  frmPCOStatus: TfrmPCOStatus;
begin
  frmPCOStatus := TfrmPCOStatus.Create(Self);
  try
    frmPCOStatus.ShowModal;
  finally
    frmPCOStatus.Release;
  end;

end;

procedure TfrmProjectPlansAmendments.ProjectRooms1Click(Sender: TObject);
var
  frmProjectRoomsDEF: TfrmProjectRoomsDEF;
begin
  frmProjectRoomsDEF := TfrmProjectRoomsDEF.Create(Self);
  try
    frmProjectRoomsDEF.ProjectID := FProjectID;
    frmProjectRoomsDEF.ShowModal;
  finally
    frmProjectRoomsDEF.Release;
  end;
end;

procedure TfrmProjectPlansAmendments.qryAPCSpecificationsAfterOpen(
  DataSet: TDataSet);
begin
  tvAPCSpecifications.DataController.Groups.FullExpand;
end;

procedure TfrmProjectPlansAmendments.qryApprovedDrawingsAfterOpen(
  DataSet: TDataSet);
begin
  tvApprovedDrawings.DataController.Groups.FullExpand;
end;

procedure TfrmProjectPlansAmendments.qryBuyerOptionsProgramAfterOpen(
  DataSet: TDataSet);
begin
  tvBuyerOptionsProgram.DataController.Groups.FullExpand;
end;

procedure TfrmProjectPlansAmendments.qryContractAddendumAfterOpen(
  DataSet: TDataSet);
begin
  tvContractAddendum.DataController.Groups.FullExpand;
end;

procedure TfrmProjectPlansAmendments.qryFieldMeasureAfterOpen(
  DataSet: TDataSet);
begin
  tvFieldMeasureBooks.DataController.Groups.FullExpand;
end;

procedure TfrmProjectPlansAmendments.qryFieldMeasureBooksAfterOpen(
  DataSet: TDataSet);
begin
  tvFieldMeasureBooks.DataController.Groups.FullExpand;
end;

procedure TfrmProjectPlansAmendments.qryMasterCabinetFileAfterOpen(
  DataSet: TDataSet);
begin
  tvMasterCabinetFile.DataController.Groups.FullExpand;
end;

procedure TfrmProjectPlansAmendments.qryMasterContractAfterOpen(
  DataSet: TDataSet);
begin
  tvMasterContract.DataController.Groups.FullExpand;
end;

procedure TfrmProjectPlansAmendments.qryMerchandisingDrawingsAfterOpen(
  DataSet: TDataSet);
begin
  tvMerchandisingDrawings.DataController.Groups.FullExpand;
end;

procedure TfrmProjectPlansAmendments.qryOptionsPricingAfterOpen(
  DataSet: TDataSet);
begin
  tvOptionsPricing.DataController.Groups.FullExpand;
end;

procedure TfrmProjectPlansAmendments.RefreshData;
var
  I: Integer;
  View : TcxCustomGridView;
begin
  for i := 0 to Componentcount - 1 do
  begin
    if (components[i] is TFDQuery) then
    begin
      if TFDQuery(components[i]).Tag = 1 then
      begin
        TFDQuery(components[i]).Close;
        TFDQuery(components[i]).Open();
      end;
    end;
  end;

  for I := 0 to grdAmendments.ViewCount - 1 do
  begin
    View := grdAmendments.Views[I];
    View.DataController.Groups.FullExpand;
  end;
end;

procedure TfrmProjectPlansAmendments.Rooms1Click(Sender: TObject);
var
  iRecordID : integer;
  sProjectID, sPlanID, sContractAddendumID, sPlanContractAddendumID: String;
  frmPlanRooms: TfrmPlanRooms;
begin
  if tvContractAddendum.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crSQLWait;
  iRecordID := tvContractAddendum.Controller.SelectedRecords[0].RecordIndex;
  sProjectID :=  VarToStr(tvContractAddendum.DataController.GetValue(iRecordID, tvContractAddendumProjectID.Index));
  sPlanID :=  VarToStr(tvContractAddendum.DataController.GetValue(iRecordID, tvContractAddendumPlanID.Index));
  sContractAddendumID :=  VarToStr(tvContractAddendum.DataController.GetValue(iRecordID, tvContractAddendumContractAddendumID.Index));
  sPlanContractAddendumID :=  VarToStr(tvContractAddendum.DataController.GetValue(iRecordID, tvContractAddendumID.Index));

  frmPlanRooms := TfrmPlanRooms.Create(self);
  try
    frmPlanRooms.ProjectID := StrToIntDef(sProjectID,0);
    frmPlanRooms.PlanID := StrTointDef(sPlanID,0);
    frmPlanRooms.ContractAddendumID := StrToIntDef(sContractAddendumID,0);
    frmPlanRooms.PlansContractAddendumID := StrToIntDef(sPlanContractAddendumID,0);
    frmPlanRooms.UserID := FUserID;
    frmPlanRooms.ShowModal;
  finally
    frmPlanRooms.Release;
    RefreshData;
  end;
end;

procedure TfrmProjectPlansAmendments.tvContractAddendumDblClick(
  Sender: TObject);
var
  iRecordID: Integer;
  sPlanID, sContractAddendumID, sPlanContractAddendumID: String;
  frmContractAddendumDEF: TfrmContractAddendumDEF;
begin
  if tvContractAddendum.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crHourGlass;
  iRecordID := tvContractAddendum.Controller.SelectedRecords[0].RecordIndex;
  sContractAddendumID := VarToStr(tvContractAddendum.DataController.GetValue(iRecordID, tvContractAddendumContractAddendumID.Index));
  sPlanID := VarToStr(tvContractAddendum.DataController.GetValue(iRecordID, tvContractAddendumPlanID.Index));
  sPlanContractAddendumID := VarToStr(tvContractAddendum.DataController.GetValue(iRecordID, tvContractAddendumContractAddendumID.Index));

  frmContractAddendumDEF := TfrmContractAddendumDEF.Create(Self);
  try
    frmContractAddendumDEF.ProjectID := FProjectID;
    frmContractAddendumDEF.ContractAddendumID := StrTointDef(sContractAddendumID,0);
    frmContractAddendumDEF.PlanID := StrTointDef(sPlanID,0);
    frmContractAddendumDEF.UserID := FUserID;
    frmContractAddendumDEF.ShowModal;
  finally
    frmContractAddendumDEF.Release;
    RefreshData;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProjectPlansAmendments.tvContractAddendumEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmProjectPlansAmendments.tvFieldMeasureBooksDblClick(
  Sender: TObject);
var
  frmFieldMeasureBooksDEF: TfrmFieldMeasureBooksDEF;
  iRecordID: Integer;
  sFieldMeasureBooksID: String;
begin
  if tvFieldMeasureBooks.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvFieldMeasureBooks.Controller.SelectedRecords[0].RecordIndex;
  sFieldMeasureBooksID := VarToStr(tvFieldMeasureBooks.DataController.GetValue(iRecordID, tvFieldMeasureBooksFieldMeasureBooksID.Index));

  frmFieldMeasureBooksDEF := TfrmFieldMeasureBooksDEF.Create(self);
  try
    frmFieldMeasureBooksDEF.FieldMeasureBooksID := StrToIntDef(sFieldMeasureBooksID,0);
    frmFieldMeasureBooksDEF.UserID := FUserID;
    frmFieldMeasureBooksDEF.ProjectID := FProjectID;
    frmFieldMeasureBooksDEF.ShowModal;
  finally
    frmFieldMeasureBooksDEF.Release;
    RefreshData;
  end;
end;

procedure TfrmProjectPlansAmendments.tvMasterCabinetFileDblClick(
  Sender: TObject);
var
  frmMasterCabinetFileDEF: TfrmMasterCabinetFileDEF;
  iRecordID: Integer;
  sMasterCabinetFileID: String;
begin
  if tvMasterCabinetFile.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvMasterCabinetFile.Controller.SelectedRecords[0].RecordIndex;
  sMasterCabinetFileID := VarToStr(tvMasterCabinetFile.DataController.GetValue(iRecordID, tvMasterCabinetFileMasterCabinetFileID.Index));

  frmMasterCabinetFileDEF := TfrmMasterCabinetFileDEF.Create(self);
  try
    frmMasterCabinetFileDEF.MasterCabinetFileID := StrToIntDef(sMasterCabinetFileID,0);
    frmMasterCabinetFileDEF.UserID := FUserID;
    frmMasterCabinetFileDEF.ProjectID := FProjectID;
    frmMasterCabinetFileDEF.ShowModal;
  finally
    frmMasterCabinetFileDEF.Release;
    RefreshData;
  end;
end;

procedure TfrmProjectPlansAmendments.tvMasterContractDblClick(Sender: TObject);
var
  frmMasterContractDEF: TfrmMasterContractDEF;
  iRecordID: Integer;
  sMasterContractID: String;
begin
  if tvMasterContract.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvMasterContract.Controller.SelectedRecords[0].RecordIndex;
  sMasterContractID := VarToStr(tvMasterContract.DataController.GetValue(iRecordID, tvMasterContractMasterContractID.Index));

  frmMasterContractDEF := TfrmMasterContractDEF.Create(self);
  try
    frmMasterContractDEF.MasterContractID := StrToIntDef(sMasterContractID,0);
    frmMasterContractDEF.UserID := FUserID;
    frmMasterContractDEF.ProjectID := FProjectID;
    frmMasterContractDEF.ShowModal;
  finally
    frmMasterContractDEF.Release;
    RefreshData;
  end;
end;

procedure TfrmProjectPlansAmendments.tvMerchandisingDrawingsDblClick(
  Sender: TObject);
var
  frmMerchandisingDrawingsDEF: TfrmMerchandisingDrawingsDEF;
  iRecordID: Integer;
  sMerchandisingDrawingsID: String;
begin
  if tvMerchandisingDrawings.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvMerchandisingDrawings.Controller.SelectedRecords[0].RecordIndex;
  sMerchandisingDrawingsID := VarToStr(tvMerchandisingDrawings.DataController.GetValue(iRecordID, tvMerchandisingDrawingsMerchandisingDrawingsID.Index));

  frmMerchandisingDrawingsDEF := TfrmMerchandisingDrawingsDEF.Create(self);
  try
    frmMerchandisingDrawingsDEF.MerchandisingDrawingsID := StrToIntDef(sMerchandisingDrawingsID,0);
    frmMerchandisingDrawingsDEF.UserID := FUserID;
    frmMerchandisingDrawingsDEF.ProjectID := FProjectID;
    frmMerchandisingDrawingsDEF.ShowModal;
  finally
    frmMerchandisingDrawingsDEF.Release;
    RefreshData;
  end;
end;

procedure TfrmProjectPlansAmendments.tvOptionsPricingDblClick(Sender: TObject);
var
  frmPlanOptionsPricingDEF: TfrmPlanOptionsPricingDEF;
  iRecordID: Integer;
  sOptionsPricingID: String;
begin
  if tvOptionsPricing.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;
  iRecordID := tvOptionsPricing.Controller.SelectedRecords[0].RecordIndex;
  sOptionsPricingID := VarToStr(tvOptionsPricing.DataController.GetValue(iRecordID, tvOptionsPricingProjectOptionsPricingID.Index));

  frmPlanOptionsPricingDEF := TfrmPlanOptionsPricingDEF.Create(self);
  try
    frmPlanOptionsPricingDEF.OptionsPricingID := StrToIntDef(sOptionsPricingID,0);
    frmPlanOptionsPricingDEF.UserID := FUserID;
    frmPlanOptionsPricingDEF.ProjectID := FProjectID;
    frmPlanOptionsPricingDEF.ShowModal;
  finally
    frmPlanOptionsPricingDEF.Release;
    RefreshData;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProjectPlansAmendments.tvPlansCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmProjectPlansAmendments.tvPlansDblClick(Sender: TObject);
var
  iRecordID: integer;
  sPlanID: String;
begin
  if datPlans.State in [dsEdit, dsinsert] then datPlans.Post;

  if tvPlans.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crHourGlass;
  iRecordID := tvPlans.Controller.SelectedRecords[0].RecordIndex;
  sPlanID := VarToStr(tvPlans.DataController.GetValue(iRecordID, tvPlansID.Index));

  frmPlanDEF := TfrmPlanDEF.Create(self);
  try
    frmPlanDEF.ProjectID := FProjectID;
    frmPlanDEF.PlanID := StrTointDef(sPlanID,0);
    frmPlanDEF.UserID := FUserID;
    frmPlanDEF.ShowModal;
  finally
    frmPlanDEF.Release;

    datPlans.Close;
    datPlans.ParamByName('ProjectID').Asinteger := FProjectID;
    datPlans.Open();
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProjectPlansAmendments.tvPlansEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if AItem =  tvPlansSortOrder then AAllow := True;
end;

procedure TfrmProjectPlansAmendments.tvAPCSpecificationsDblClick(
  Sender: TObject);
var
  frmAPCSpecificationsDEF: TfrmAPCSpecificationsDEF;
  iRecordID: Integer;
  sAPCSpecificationsID: String;
begin
  if tvAPCSpecifications.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvAPCSpecifications.Controller.SelectedRecords[0].RecordIndex;
  sAPCSpecificationsID := VarToStr(tvAPCSpecifications.DataController.GetValue(iRecordID, tvAPCSpecificationsAPCSpecificationsID.Index));

  frmAPCSpecificationsDEF := TfrmAPCSpecificationsDEF.Create(self);
  try
    frmAPCSpecificationsDEF.APCSpecificationsID := StrToIntDef(sAPCSpecificationsID,0);
    frmAPCSpecificationsDEF.UserID := FUserID;
    frmAPCSpecificationsDEF.ProjectID := FProjectID;
    frmAPCSpecificationsDEF.ShowModal;
  finally
    frmAPCSpecificationsDEF.Release;
    RefreshData;
  end;
end;

procedure TfrmProjectPlansAmendments.tvApprovedDrawingsDblClick(
  Sender: TObject);
var
  frmApprovedDrawingsDEF: TfrmApprovedDrawingsDEF;
  iRecordID: Integer;
  sApprovedDrawingsID: String;
begin
  if tvApprovedDrawings.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvApprovedDrawings.Controller.SelectedRecords[0].RecordIndex;
  sApprovedDrawingsID := VarToStr(tvApprovedDrawings.DataController.GetValue(iRecordID, tvApprovedDrawingsApprovedDrawingsID.Index));

  frmApprovedDrawingsDEF := TfrmApprovedDrawingsDEF.Create(self);
  try
    frmApprovedDrawingsDEF.ApprovedDrawingsID := StrToIntDef(sApprovedDrawingsID,0);
    frmApprovedDrawingsDEF.UserID := FUserID;
    frmApprovedDrawingsDEF.ProjectID := FProjectID;
    frmApprovedDrawingsDEF.ShowModal;
  finally
    frmApprovedDrawingsDEF.Release;
    RefreshData;
  end;
end;

procedure TfrmProjectPlansAmendments.tvArchitecturalPlanPlanDateDescriptionGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
var
  sDate : String;
  dtDate:TDateTime;
begin
  if ARecord.IsData then
  begin
    sDate := Copy(AText,1,10);
    sDate := Copy(sDate,6,2)+'/'+Copy(sDate,9,2)+'/'+Copy(sDate,1,4);
    if TryStrToDate(sDate, dtDate) then
    begin
      AText := FormatDateTime('mm/dd/yyyy',dtDate)+Copy(AText,11,Length(AText) - 10);
    end;
  end
  else
  begin
    sDate := Copy(AText,31,10);
    sDate := Copy(sDate,6,2)+'/'+Copy(sDate,9,2)+'/'+Copy(sDate,1,4);
    if TryStrToDate(sDate, dtDate) then
    begin
      AText := Copy(AText,1,30) + ' '+FormatDateTime('mm/dd/yyyy',dtDate)+Copy(AText,41,Length(AText) - 10);
    end;
  end;
end;

procedure TfrmProjectPlansAmendments.tvBuyerOptionsProgramDblClick(
  Sender: TObject);
var
  frmBuyerOptionsProgramDEF: TfrmBuyerOptionsProgramDEF;
  iRecordID: Integer;
  sBuyerOptionsProgramID: String;
begin
  if tvBuyerOptionsProgram.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvBuyerOptionsProgram.Controller.SelectedRecords[0].RecordIndex;
  sBuyerOptionsProgramID := VarToStr(tvBuyerOptionsProgram.DataController.GetValue(iRecordID, tvBuyerOptionsProgramBuyerOptionsProgramID.Index));

  frmBuyerOptionsProgramDEF := TfrmBuyerOptionsProgramDEF.Create(self);
  try
    frmBuyerOptionsProgramDEF.BuyerOptionsProgramID := StrToIntDef(sBuyerOptionsProgramID,0);
    frmBuyerOptionsProgramDEF.UserID := FUserID;
    frmBuyerOptionsProgramDEF.ProjectID := FProjectID;
    frmBuyerOptionsProgramDEF.ShowModal;
  finally
    frmBuyerOptionsProgramDEF.Release;
    RefreshData;
  end;
end;

end.

