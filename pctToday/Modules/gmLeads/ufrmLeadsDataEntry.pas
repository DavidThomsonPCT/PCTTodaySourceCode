unit ufrmLeadsDataEntry;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, ToolWin, DB, StdCtrls, System.UITypes,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  ImgList, Mask, DBCtrls, cxMemo, cxGroupBox, cxDBEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, StrUtils, ADODB, JvComponent,
  JvComputerInfoEx, DateUtils, cxCurrencyEdit, Menus, JvMenus, udmLeads,
  uPCTSecureForm, ExtCtrls, cxLabel, cxGraphics, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxDBData, cxCalendar, cxCheckBox,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, dxSkinsCore,
  dxSkinscxPCPainter, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSCore, dxPSContainerLnk, cxLookAndFeelPainters, cxButtons,
  cxHyperLinkEdit, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxGridCustomPopupMenu, cxGridPopupMenu,
  PCTExpandAll, PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint,
  dxPScxCommon, PCTResetGrid, PCTRefreshButton, cxLookAndFeels, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxDBEditorLnks, dxPSTextLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, cxPC, dxPScxExtDBEditorLnks,
  dxScrollbarAnnotations, IOUtils, Types, ShellAPI, cxImage, cxDBLabel,
  cxTimeEdit, dxPSPrVwAdv, dxPSPrVwRibbon, dxBarBuiltInMenu, cxDBEditRepository,
  dxUIAClasses;

type
  TfrmLeadsDataEntry = class(TPCTSecureForm)
    gbContractorData: TGroupBox;
    lblCompanyName: TLabel;
    lblOwner: TLabel;
    lblStreet_Name: TLabel;
    lblAddress2: TLabel;
    lblCity: TLabel;
    lblZip: TLabel;
    gbFollowup: TGroupBox;
    tvFollowUp: TcxGridDBTableView;
    lvFollowUp: TcxGridLevel;
    grdFollowUp: TcxGrid;
    tvFollowUpEntryDate: TcxGridDBColumn;
    tvFollowUpUserName: TcxGridDBColumn;
    tvFollowUpContact: TcxGridDBColumn;
    tvFollowUpComments: TcxGridDBColumn;
    tvFollowUpNextFollowUp: TcxGridDBColumn;
    tvFollowUpPurposeID: TcxGridDBColumn;
    tvFollowUpActionTaken: TcxGridDBColumn;
    tvFollowUpPriority: TcxGridDBColumn;
    tvFollowUpType: TcxGridDBColumn;
    tvFollowUpFollowUpSource: TcxGridDBColumn;
    lblStatus: TLabel;
    lblRanking: TLabel;
    lblStreetNumber: TLabel;
    edtStreetNumber: TcxDBMaskEdit;
    popContacts: TJvPopupMenu;
    DeleteSelectedRecord1: TMenuItem;
    EditContact1: TMenuItem;
    lblLicenseNumber: TLabel;
    edLicenseNumber: TcxDBMaskEdit;
    lblStatusDetail: TLabel;
    cbCustomerType: TcxDBComboBox;
    lblWebSite: TLabel;
    edtStreet_Name: TcxDBTextEdit;
    edtAddress2: TcxDBTextEdit;
    edtZip: TcxDBMaskEdit;
    lblState: TLabel;
    cbState: TcxDBComboBox;
    edtOwner: TcxDBTextEdit;
    edtSpecialLeadTimeRank: TcxDBTextEdit;
    dxComponentPrinter1: TdxComponentPrinter;
    btnEditContractor: TcxButton;
    edWebSite: TcxDBHyperLinkEdit;
    Label1: TLabel;
    btnPermitHistory: TButton;
    cxGridPopupMenu1: TcxGridPopupMenu;
    lblMainPhone: TLabel;
    edMainPhone: TcxDBTextEdit;
    cbTrade: TcxDBComboBox;
    Label2: TLabel;
    cxGridPopupMenu2: TcxGridPopupMenu;
    dxComponentPrinter2: TdxComponentPrinter;
    dxGridReportLink1: TdxGridReportLink;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    btnBuyerProfile: TButton;
    cbAcctStage: TcxDBComboBox;
    btnAssign: TButton;
    btnActivity: TButton;
    edtAcctStatus: TcxDBTextEdit;
    spUpdateBusinessLinks: TADOStoredProc;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    btnPrint: TToolButton;
    btnPreview: TToolButton;
    btnPageSetup: TToolButton;
    ToolButton6: TToolButton;
    btnSuperUser: TToolButton;
    ToolButton3: TToolButton;
    iLogo: TcxDBImage;
    qryLogo: TADODataSet;
    dsLogo: TDataSource;
    edCompanyName: TcxDBTextEdit;
    qryContractorProductLine: TADODataSet;
    dsContractorProductLine: TDataSource;
    srProductLines: TcxStyleRepository;
    btnLeadInfo: TButton;
    gbContractorReps: TGroupBox;
    tvReps: TcxGridDBTableView;
    lvReps: TcxGridLevel;
    grdReps: TcxGrid;
    qryContractorReps: TADODataSet;
    dsContractorReps: TDataSource;
    tvRepsContractorID: TcxGridDBColumn;
    tvRepsProductLine: TcxGridDBColumn;
    tvRepsSalesRep: TcxGridDBColumn;
    tvRepsLoggedDate: TcxGridDBColumn;
    pnlContactInfo: TPanel;
    gbContacts: TGroupBox;
    grdContact: TcxGrid;
    tvContacts: TcxGridDBTableView;
    tvContactsID: TcxGridDBColumn;
    tvContactsFirst_Name: TcxGridDBColumn;
    tvContactsLast_Name: TcxGridDBColumn;
    tvContactsTitle: TcxGridDBColumn;
    tvContactsPhone: TcxGridDBColumn;
    tvContactsCell: TcxGridDBColumn;
    tvContactsHomePhone: TcxGridDBColumn;
    tvContactsFax: TcxGridDBColumn;
    tvContactsEmail: TcxGridDBColumn;
    tvContactsLinkID: TcxGridDBColumn;
    tvContactsCloseDate: TcxGridDBColumn;
    tvContactsCloseBy: TcxGridDBColumn;
    lvContact: TcxGridLevel;
    Splitter1: TSplitter;
    Splitter2: TSplitter;
    tvContactsName: TcxGridDBColumn;
    qryCity: TADODataSet;
    dsCity: TDataSource;
    cbCity: TcxDBLookupComboBox;
    qryBillingTerms: TADODataSet;
    dsBillingTerms: TDataSource;
    btnRepsTerms: TToolButton;
    ToolButton4: TToolButton;
    tvContactsBillingContact: TcxGridDBColumn;
    qryGetContractorID: TADODataSet;
    edtLeadTimeRank: TcxDBCurrencyEdit;
    updContractorName: TADOCommand;
    qryAcctManager: TADODataSet;
    dsAcctManager: TDataSource;
    Label6: TLabel;
    btnBusinessLinkDocs: TButton;
    ckBClassLicense: TcxDBCheckBox;
    ckLicenseActive: TcxDBCheckBox;
    qryMasterlistExists: TADODataSet;
    qryContractorExists: TADODataSet;
    qryFollowupPurpose: TADODataSet;
    dsFollowupPurpose: TDataSource;
    tvRepsProductApproved: TcxGridDBColumn;
    tvRepsFinalizedSales: TcxGridDBColumn;
    btnCreditTerms: TButton;
    qryContactMethodBusiness: TADODataSet;
    qryContactMethodBusinessActive: TADODataSet;
    dsContactMethodBusiness: TDataSource;
    cxEditRepository1: TcxEditRepository;
    cxEditRepository1LookupComboBoxItem1: TcxEditRepositoryLookupComboBoxItem;
    dsContactMethodBusinessActive: TDataSource;
    qryFollowupPurposeActive: TADODataSet;
    dsFollowupPurposeActive: TDataSource;
    styAdmin: TcxStyle;
    Label3: TLabel;
    qryBusinessType: TADODataSet;
    dsBusinessType: TDataSource;
    mLicenseComments: TcxDBMemo;
    Label4: TLabel;
    qryOpenClosed: TADODataSet;
    dsOpenClosed: TDataSource;
    edtBusinessType: TcxTextEdit;
    Label7: TLabel;
    edtOpenClosed: TcxTextEdit;
    btnOtherBusinesses: TButton;
    qryOtherBusinessCount: TADODataSet;
    edtContractorStatus: TcxDBTextEdit;
    qryStatusStage: TADODataSet;
    dsStatusStage: TDataSource;
    edtContractorStage: TcxDBTextEdit;
    Label5: TLabel;
    edtBuilderInitials: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure edCompanyNameClick(Sender: TObject);
    procedure qryFollowUP_OLDBeforePost(DataSet: TDataSet);
    procedure qryFollowUP_OLDAfterPost(DataSet: TDataSet);
    procedure btnPostClick(Sender: TObject);
    procedure tvFollowUpEditing(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
      var AAllow: Boolean);
    procedure btnCancelClick(Sender: TObject);
    procedure edCompanyNameExit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnEditContractorOLDClick(Sender: TObject);
    procedure edCompanyNameEditing(Sender: TObject; var CanEdit: Boolean);
    procedure DeleteSelectedRecord1Click(Sender: TObject);
    procedure grdContactsDBTableView1DblClick(Sender: TObject);
    procedure EditContact1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure edLicenseNumberPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure btnPrintClick(Sender: TObject);
    procedure btnPreviewClick(Sender: TObject);
    procedure btnPageSetupClick(Sender: TObject);
    procedure btnPermitHistoryClick(Sender: TObject);
    procedure cbProjectCoordPropertiesInitPopup(Sender: TObject);
    procedure gvPermitHistoryEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnSuperUserClick(Sender: TObject);
    function VarNullToString(varValue: Variant):String;
    procedure tvFollowUpColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvFollowUpEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvActivitiesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure grdContactsDBTableView1CellDblClick(
      Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure grdContactsDBTableView1Editing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvContactsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvContactsCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure btnBuyerProfileClick(Sender: TObject);
    procedure cbAcctStagePropertiesPopup(Sender: TObject);
    procedure cbAcctStageEditing(Sender: TObject; var CanEdit: Boolean);
    procedure cbAcctStagePropertiesInitPopup(Sender: TObject);
    procedure btnAssignClick(Sender: TObject);
    procedure OpenStatusInfo(const aPCTorPDS: String);
    procedure btnActivityClick(Sender: TObject);
    procedure LoadContractorData;
    procedure gvPermitHistoryCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnBusinessLinkDocsClick(Sender: TObject);
    procedure btnLeadInfoClick(Sender: TObject);
    procedure tvRepsProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure edtAcctStatusEnter(Sender: TObject);
    procedure btnRepsTermsClick(Sender: TObject);
    procedure tvFollowUpCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure edLicenseNumberKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edLicenseNumberExit(Sender: TObject);
    procedure iLogoDblClick(Sender: TObject);
    procedure tvRepsCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure btnCreditTermsClick(Sender: TObject);
    procedure tvFollowUpActionTakenGetPropertiesForEdit(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AProperties: TcxCustomEditProperties);
    procedure tvFollowUpPurposeIDGetPropertiesForEdit(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AProperties: TcxCustomEditProperties);
    procedure tvFollowUpFollowUpSourceStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure edtBusinessTypeEnter(Sender: TObject);
    procedure edtOpenClosedEnter(Sender: TObject);
    procedure btnOtherBusinessesClick(Sender: TObject);

  private
    { Private declarations }
    bPostFollowUp,
    bPostContacts,
    bPostContractor: Boolean;
    bPostFromDataField: Boolean;
    sCaption: String;
    FAsBusiness: String;
    FProductLine: String;
    function GetBusinessDocCount(const aBusinessName: String): Integer;
    function GetOtherBusinessCount(const aBusinessID: Integer): Integer;
    function NeedToPost: Boolean;
    procedure ManageEditObjects;
    procedure SetAsBusiness(const Value: String);
    procedure SetProductLine(const Value: String);
    procedure GetContractorProductLine(const aContractorID: integer;
      const aProductLine: String);
    function GetContractorID(const aName: String): integer;
    function ContractorExists(const aLicenseNumber: String): boolean;
    function MasterlistExists(const aLicenseNumber: String): boolean;
    procedure ValidateLicenseNumber;
  public
    { Public declarations }
    bUserIsAdmin: Boolean;
    sSentContractor, sCaller, sContractor, sJobID, sTempJobID, SelectedContractor, sNJLContractor, sAllowCL, sContractorID : String;
    bDatabaseHasBeenUpdated: Boolean;
    bPostSuccessful: Boolean;
    CurrentContractor: String;
    bPostBtnClicked: Boolean;
    sEditMode: String;
    iContractorID : Integer;
    bAllow : Boolean;
    procedure ShowForm(SelectedContractor: String);
    procedure RefreshForm;
    property AsBusiness: String read FAsBusiness write SetAsBusiness;
    property ProductLine: String read FProductLine write SetProductLine;
  end;

var
  frmLeadsDataEntry: TfrmLeadsDataEntry;
  SimilarItems: TStringList;

implementation

uses
  uHandleQuotes, ufrmSimilarItems, uStrSimilar, ufrmChngSpelling, ufrmTPDataEntry,
  uGridOperations, uGasBinder, uTimers, ufrmStatusInfo, ufrmLeads, ufrmLeadsInformation,
  ufrmProjectCoordinatorHistory, ufrmBuyingProfile, ufrmContactDEF, udmContacts,
  ufrmSalesForm, ufrmNJLDataEntry, ufrmContractorProfileDEF,
  ufrmContractorJobActivity, ufrmPermitClosed, ufrmJobActivity, ufrmBusinessLogo,
  ufrmPermitHistory, ufrmSalesRepChangeLog, ufrmBillingTermsChangeLog,
  ufrmContractorRepCreditTerms, ufrmAcctManagerChangeLog, ufrmChangelogOpenClosed,
  ufrmChangelogBusinessType, ufrmOtherBusinesses;

{$R *.dfm}

procedure TfrmLeadsDataEntry.FormCreate(Sender: TObject);
begin
  FormRev:= '2.5v';
  inherited;
  sCaption := 'Customer Data Entry Form';
  Caption  := sCaption;
  bPostFromDataField := False;
  btnPost.Enabled := False;
end;

procedure TfrmLeadsDataEntry.FormShow(Sender: TObject);
var
  fltContacts, fltFollowUps : TcxFilterCriteriaItemList;
  fufilter : String;
begin
  inherited;

  LoadContractorData;

  if FProductLine = 'AccountManager' then
  begin
//    fufilter := 'Cab';
//    tvFollowUp.DataController.Filter.BeginUpdate;
//    try
//      tvFollowUp.DataController.Filter.Root.Clear;
//      fltFollowUps := tvFollowUp.DataController.Filter.Root.AddItemList(fboOr);
//
//      fltFollowUps.AddItem(tvFollowUpFollowUpSource, foEqual, 'AM', 'AM');
//      fltFollowUps.AddItem(tvFollowUpFollowUpSource, foEqual, 'Admin', 'Admin');
//    finally
//      tvFollowUp.DataController.Filter.Active := True;
//      tvFollowUp.DataController.Filter.EndUpdate;
//    end;
  end
  else  if FProductLine = 'Cabinets' then
  begin
//    fufilter := 'Cab';
//
//    tvFollowUp.DataController.Filter.BeginUpdate;
//    try
//      tvFollowUp.DataController.Filter.Root.Clear;
//      fltFollowUps := tvFollowUp.DataController.Filter.Root.AddItemList(fboOr);
//
//      fltFollowUps.AddItem(tvFollowUpFollowUpSource, foEqual, 'Cab', 'Cab');
//      fltFollowUps.AddItem(tvFollowUpFollowUpSource, foEqual, 'Admin', 'Admin');
//    finally
//      tvFollowUp.DataController.Filter.Active := True;
//      tvFollowUp.DataController.Filter.EndUpdate;
//    end;
  end
  else
  if FProductLine = 'Appliance' then
  begin
    fufilter := 'App';
    tvFollowUp.DataController.Filter.BeginUpdate;
    try
      tvFollowUp.DataController.Filter.Root.Clear;
      tvFollowUp.DataController.Filter.Root.AddItem
            (tvFollowUpFollowUpSource, foEqual, fufilter, fufilter);
    finally
      tvFollowUp.DataController.Filter.Active := True;
      tvFollowUp.DataController.Filter.EndUpdate;
    end;
  end
  else
  if FProductLine = 'Solid Surface' then
  begin
    fufilter := 'SS';
    tvFollowUp.DataController.Filter.BeginUpdate;
    try
      tvFollowUp.DataController.Filter.Root.Clear;
      tvFollowUp.DataController.Filter.Root.AddItem
            (tvFollowUpFollowUpSource, foEqual, fufilter, fufilter);
    finally
      tvFollowUp.DataController.Filter.Active := True;
      tvFollowUp.DataController.Filter.EndUpdate;
    end;
  end
  else
  if FProductLine = 'Flooring' then
  begin
    fufilter := 'CF';
    tvFollowUp.DataController.Filter.BeginUpdate;
    try
      tvFollowUp.DataController.Filter.Root.Clear;
      tvFollowUp.DataController.Filter.Root.AddItem
            (tvFollowUpFollowUpSource, foEqual, fufilter, fufilter);
    finally
      tvFollowUp.DataController.Filter.Active := True;
      tvFollowUp.DataController.Filter.EndUpdate;
    end;
  end
  else
  if FProductLine = 'Design Service' then
  begin
    fufilter := 'DS';
    tvFollowUp.DataController.Filter.BeginUpdate;
    try
      tvFollowUp.DataController.Filter.Root.Clear;
      tvFollowUp.DataController.Filter.Root.AddItem
            (tvFollowUpFollowUpSource, foEqual, fufilter, fufilter);
    finally
      tvFollowUp.DataController.Filter.Active := True;
      tvFollowUp.DataController.Filter.EndUpdate;
    end;
  end
  else
  if FProductLine = 'Window Covering' then
  begin
    fufilter := 'WC';
    tvFollowUp.DataController.Filter.BeginUpdate;
    try
      tvFollowUp.DataController.Filter.Root.Clear;
      tvFollowUp.DataController.Filter.Root.AddItem
            (tvFollowUpFollowUpSource, foEqual, fufilter, fufilter);
    finally
      tvFollowUp.DataController.Filter.Active := True;
      tvFollowUp.DataController.Filter.EndUpdate;
    end;
  end;

  edCompanyName.Properties.ReadOnly  := True;
  btnSuperUser.Visible := True;
  if btnSuperUser.Down = True then btnSuperUser.Click;
//  btnEditContractor.Visible := True;

  dmLeads.ProductLine := FProductLine;
  dmLeads.CurrentContractor := sSentContractor;
  dmLeads.ContractorID := iContractorID;

  dmLeads.qryContractorLookup.Close;
  dmLeads.qryContractorLookup.Open;

  if sCaller = 'BIDLOG' then
  begin
    SelectedContractor:= sSentContractor;
  end
  else
  begin
    edCompanyName.Text:= SelectedContractor;
    sSentContractor:= SelectedContractor;
  end;

  with dmLeads do
  begin
    tblContractorStatus.Open;
  end;

  bDatabaseHasBeenUpdated := False;
  // set admin mode appropriately
  if sEditMode = 'INSERT' then
  begin
    bUserIsAdmin := True;
    edCompanyName.Properties.ReadOnly  := False;
  end

  else
  begin
    bUserIsAdmin := False; // default for edits, btnSuuperUser handles this
    edCompanyName.Properties.ReadOnly  := True;
  end;

    //New Golden Key Method
  with dmLeads.qryAllowLeads do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM Users ');
    Sql.Add('WHERE UserID = '''+gasBinder.UserID+''' ');
    Open;
    sAllowCL := VarNullToString(FieldValues['AllowLeads']);
    if sAllowCL = 'True' then bAllow := True;
  end;

  // setup the form
  if bAllow then
  begin   // Is the user an admin?
    bAllow := True;
    Caption:= 'Data Entry - Administrator Mode';
  end;

  if bAllow then
  begin
    btnSuperUser.Hint := 'Disable Admin Mode';
  end;

  CurrentContractor := sSentContractor;
  RefreshForm;
  if sCaller = 'LEAD' then
    edCompanyName.Text := sNJLContractor
  else
    edCompanyName.Text := CurrentContractor;

  //  cbCompanyNameClick(self);

  // load the status detail table (stage)
  with dmLeads.qryContractorStatusDetail do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM ContractorStatusDetail WHERE StatusID='''+edtAcctStatus.Text + '''');
    Open;
  end;

  if not(dmLeads.qryFollowupActions.Active) then dmLeads.qryFollowupActions.Open;

  if bUserIsAdmin then ManageEditObjects;

  edWebsite.Enabled := True;
  edWebsite.Properties.ReadOnly := True;
  btnPost.Enabled := False;

  with tvContacts.DataController.Filter do
  begin
    Clear;
    Root.Clear;
    fltContacts := Root.AddItemList(fboAND);
    fltContacts.AddItem(tvContactsCloseDate, foLike, '', 'BLANK');

    Active := True;
    SaveGridToRegistry(tvContacts);
  end;

  GetContractorProductLine(iContractorID, FProductLine);

  qryContractorReps.Close;
  qryContractorReps.Parameters.ParamByName('ContractorID').Value := iContractorID;
  qryContractorReps.Open;

  if dmLeads.qryContractor.FieldByName('SpecialLeadTimeRank').IsNull then
  begin
    edtLeadTimeRank.Visible := True;
    edtSpecialLeadTimeRank.Visible := False;
  end
  else
  begin
    edtLeadTimeRank.Visible := False;
    edtSpecialLeadTimeRank.Visible := True;
  end;

  qryAcctManager.Close;
  qryAcctManager.Open;

  qryContactMethodBusiness.Close;
  qryContactMethodBusiness.Open;

  qryContactMethodBusinessActive.Close;
  qryContactMethodBusinessActive.Open;

  qryFollowupPurpose.Close;
  qryFollowupPurpose.Open;

  qryFollowupPurposeActive.Close;
  qryFollowupPurposeActive.Open;

  qryBusinessType.Close;
  qryBusinessType.Open;

  Toolbar1.SetFocus
end;

function TfrmLeadsDataEntry.GetBusinessDocCount(
  const aBusinessName: String): Integer;
var
  LList: TStringDynArray;
  I, FileCount: Integer;
  LSearchOption: TSearchOption;
  FolderName: String;
  Attributes: Word;
begin
  Result := 0;

  FolderName := gasBinder.BusinessFolderLink + aBusinessName + '\';
  if DirectoryExists(FolderName) then
  begin
    LSearchOption := TSearchOption.soAllDirectories;
    LList := TDirectory.GetFiles(FolderName, '*.*', LSearchOption);
    FileCount := 0;
    for I := 0 to Length(LList) - 1 do
    begin
      Attributes := SysUtils.FileGetAttr(LList[I]);
      if not((Attributes and faHidden) = faHidden) then Inc(FileCount);
    end;
    Result := FileCount;
  end;
end;

function TfrmLeadsDataEntry.GetContractorID(const aName: String): integer;
begin
  Result := -1;
  qryGetContractorID.Close;
  qryGetContractorID.Parameters.ParamByName('Name').Value := aName;
  qryGetContractorID.Open;
  if qryGetContractorID.RecordCount = 1 then
    Result := qryGetContractorID.FieldByName('ID').AsInteger;
  qryGetContractorID.Close;
end;

procedure TfrmLeadsDataEntry.GetContractorProductLine(const aContractorID:
  integer; const aProductLine: String);
begin
  qryContractorProductLine.Close;
  qryContractorProductLine.Parameters.ParamByName('ContractorID').Value := aContractorID;
  qryContractorProductLine.Parameters.ParamByName('ProductLine').Value := aProductLine;
  qryContractorProductLine.Open;

  qryBillingTerms.Close;
  qryBillingTerms.Parameters.ParamByName('ContractorID').Value := aContractorID;
  qryBillingTerms.Parameters.ParamByName('ProductLine').Value := aProductLine;
  qryBillingTerms.Open;
end;

function TfrmLeadsDataEntry.GetOtherBusinessCount(
  const aBusinessID: Integer): Integer;
begin
  Result := 0;
  qryOtherBusinessCount.Close;
  qryOtherBusinessCount.Parameters.ParamByName('ContractorID').Value := aBusinessID;
  qryOtherBusinessCount.Open;
  if qryOtherBusinessCount.RecordCount = 1 then
  begin
    Result := qryOtherBusinessCount.FieldByName('OtherCount').AsInteger;
  end;
  qryOtherBusinessCount.Close;
end;

//----------------------------------------------------------
// Open form for editing (only ADMIN's)
//----------------------------------------------------------
procedure TfrmLeadsDataEntry.ManageEditObjects;
var
  bIsPOBox: Boolean;
begin
  if bUserIsAdmin then
  begin
    cbCity.Properties.DropDownListStyle := lsEditList;
    // set edit on
    edCompanyName.Properties.ReadOnly := False;
    edtStreetNumber.Properties.ReadOnly := False;
    edtStreet_Name.Properties.ReadOnly  := False;
    edtAddress2.Properties.ReadOnly     := False;
    cbCity.Properties.AssignedValues.ReadOnly  := False;
    cbState.Properties.AssignedValues.ReadOnly := False;
    edtZip.Properties.ReadOnly          := False;
    edLicenseNumber.Properties.ReadOnly := False;
    cbCustomerType.Properties.AssignedValues.ReadOnly  := False;
    edtBusinessType.Properties.AssignedValues.ReadOnly  := False;
    edWebSite.Properties.ReadOnly := False;
    edMainPhone.Properties.ReadOnly := False;

    edtOwner.Properties.ReadOnly := False;
    edtAcctStatus.Properties.ReadOnly := False;
    cbAcctStage.Properties.AssignedValues.ReadOnly  := False;
    edtLeadTimeRank.Visible := False;
    edtSpecialLeadTimeRank.Visible := True;
    edtSpecialLeadTimeRank.Enabled := True;
    cbTrade.Properties.ReadOnly := False;
//    edtOpenClosed.Properties.ReadOnly := False;

    edCompanyName.Enabled := True;
    edtStreetNumber.Enabled := True;
    edtStreet_Name.Enabled := True;
    edtAddress2.Enabled := True;
    cbCity.Enabled := True;
    cbState.Enabled := True;
    edtZip.Enabled := True;
    edLicenseNumber.Enabled := True;
    cbCustomerType.Enabled := True;
    edtBusinessType.Enabled := True;
    edWebSite.Enabled := True;
    edtOwner.Enabled := True;
    edMainPhone.Enabled := True;
    edtAcctStatus.Enabled := True;
    cbAcctStage.Enabled := True;
    cbTrade.Enabled := True;
//    edtOpenClosed.Enabled := True;

    bIsPoBox := False;

    edCompanyName.Style.Color   := clWhite;
    edWebSite.Style.Color       := clWhite;
    edLicenseNumber.Style.Color := clWhite;
    edtOwner.Style.Color        := clWhite;
    cbAcctStage.Style.Color     := clWhite;
    edtSpecialLeadTimeRank.Style.Color := clWhite;
    edMainPhone.Style.Color     := clWhite;
  end
  else
  begin  // not admin, lockdown!
    // set edit Off
    edCompanyName.Enabled := False;
    edtStreetNumber.Enabled := False;
    edtStreet_Name.Enabled := False;
    edtAddress2.Enabled := False;
    cbCity.Enabled := False;
    cbState.Enabled := False;
    edtZip.Enabled := False;
    edLicenseNumber.Enabled := False;
    cbCustomerType.Enabled := False;
    edtBusinessType.Enabled := False;
    edWebSite.Enabled := True; //false MT
    edtOwner.Enabled := False;
    edMainPhone.Enabled := False;
    edtAcctStatus.Enabled := False;
    cbAcctStage.Enabled := False;
    cbTrade.Enabled := False;
    edtLeadTimeRank.Visible := True;
//    edtOpenClosed.Enabled := False;

    if dmLeads.qryContractor.FieldByName('SpecialLeadTimeRank').IsNull then
    begin
      edtLeadTimeRank.Visible := True;
      edtSpecialLeadTimeRank.Visible := False;
    end
    else
    begin
      edtLeadTimeRank.Visible := False;
      edtSpecialLeadTimeRank.Visible := True;
      edtSpecialLeadTimeRank.Enabled := False;
    end;

    edCompanyName.Style.Color   := clWhite;
    edWebSite.Style.Color       := clWhite;
    edLicenseNumber.Style.Color := clWhite;
    edtOwner.Style.Color        := clWhite;
    cbAcctStage.Style.Color  := clWhite;
    edtAcctStatus.Style.Color   := clWhite;
    cbCustomerType.Style.Color  := clWhite;
    edtBusinessType.Style.Color  := clWhite;
    edtZip.Style.Color          := clWhite;
    cbState.Style.Color         := clWhite;
    cbCity.Style.Color          := clWhite;
    edtStreetNumber.Style.Color := clWhite;
    edtStreet_Name.Style.Color  := clWhite;
    edtAddress2.Style.Color     := clWhite;
    edMainPhone.Style.Color     := clWhite;
//    edtOpenClosed.Style.Color   := clWhite;

    edtSpecialLeadTimeRank.Properties.ReadOnly := True;
  end;
  gbContractorData.Refresh;
end;


function TfrmLeadsDataEntry.MasterlistExists(
  const aLicenseNumber: String): boolean;
begin
  qryMasterlistExists.Close;
  qryMasterlistExists.Parameters.ParamByName('LicenseNumber').Value := aLicenseNumber;
  qryMasterlistExists.Open;
  Result :=  qryMasterlistExists.RecordCount = 1;
end;

(*******************************************************************************
Refresh Data objects
*******************************************************************************)
procedure TfrmLeadsDataEntry.RefreshForm;
begin
  inherited;

  with dmLeads.qryExtraQry do
  begin
    if not(qryCity.Active) then qryCity.Open;
  end;    // with
end;

procedure TfrmLeadsDataEntry.SetAsBusiness(const Value: String);
begin
  FAsBusiness := Value;
end;

procedure TfrmLeadsDataEntry.SetProductLine(const Value: String);
begin
  FProductLine := Value;
end;

procedure TfrmLeadsDataEntry.ShowForm(SelectedContractor: String);
begin
  inherited;
  sSentContractor:= SelectedContractor;
  ShowModal;
end;

procedure TfrmLeadsDataEntry.cbAcctStageEditing(Sender: TObject;
  var CanEdit: Boolean);
begin
  inherited;
  CanEdit:= False;
end;

procedure TfrmLeadsDataEntry.cbAcctStagePropertiesInitPopup(Sender: TObject);
begin
  inherited;
  OpenStatusInfo('PCT');
end;

procedure TfrmLeadsDataEntry.cbAcctStagePropertiesPopup(Sender: TObject);
begin
  inherited;
  if edCompanyName.Text = '' then
  begin // no contractor name ... user hasn't saved yet.
    MessageDlg('Company Name must be defined before'+#13+#10+'      assigning history information.', mtError, [mbOK], 0);
    Exit;
  end;

  if NeedToPost then begin
    if (MessageBox(0, 'All changes must be posted before changing any status information.'+#13+#10+'                Would you like to post your changes now?', 'Post Data Now?', MB_ICONQUESTION or MB_YESNO or MB_TOPMOST) = idYes) then begin
      bPostFromDataField := True;
      btnPost.Click;
      bPostFromDataField := False;
      if not bPostSuccessful then begin
        MessageDlg('All data on this form must be saved before changing this applicant''s status.  '+#13+#10+'                          Please correct any errors and try again.', mtWarning, [mbOK], 0);
        exit;
      end;
    end
    else
      exit;
  end;

  try
    if frmStatusInfo = nil then
    frmStatusInfo := TfrmStatusInfo.Create(Self);

    frmStatusInfo.sContractorID := IntToStr(dmLeads.dsQryContractor.DataSet.FieldByName('ID').AsInteger);
    frmStatusInfo.sOldStatus    := edtAcctStatus.Text;
    frmStatusInfo.sOldStage     := cbAcctStage.Text;
    frmStatusInfo.sOldRep       := dmLeads.QryContractor.FieldByName('Sales_Initail').AsString;
    frmStatusInfo.sCaller       := 'STATUS';
    frmStatusInfo.ShowModal;
  finally
    FreeAndNil(frmStatusInfo);
  end;
end;

procedure TfrmLeadsDataEntry.edCompanyNameClick(Sender: TObject);
begin
  inherited;
//  LoadContractorData;
  CurrentContractor:= Trim(edCompanyName.Text);
end;

procedure TfrmLeadsDataEntry.qryFollowUP_OLDBeforePost(DataSet: TDataSet);
var
  sStatement: String;
begin
  inherited;
  if bPostBtnClicked then begin
    if (DataSet.FieldValues['Contact'] = NULL) or (DataSet.FieldValues['Contact'] = '')then begin
      DataSet.FieldByName('Contact').Clear;
      messagedlg('Please enter a contact name.', mtError, [mbOK], 0);
      Abort;
    end else if (DataSet.FieldValues['Comments'] = NULL) or (DataSet.FieldValues['Comments'] = '') then begin
      DataSet.FieldByName('Comments').Clear;
      messagedlg('Please enter follow-up comments.', mtError, [mbOK], 0);
      Abort;
    end else if (DataSet.FieldValues['ActionTaken'] = NULL) or (DataSet.FieldValues['ActionTaken'] = '') then begin
      DataSet.FieldByName('ActionTaken').Clear;
      messagedlg('Please select your action taken.', mtError, [mbOK], 0);
      Abort;
    end else if DataSet.FieldValues['NextFollowUp'] < DateOf(Now) then begin
      DataSet.FieldByName('NextFollowUp').Clear;
      messagedlg('Please enter a follow-up date of today or later.', mtError, [mbOK], 0);
      Abort;

    end else begin

      with dmLeads.ADOCommand1 do begin //dbMPCS.Execute(sStatement, nil, False, Cursor);
        sStatement:= ('UPDATE Contractor SET Next_Follow_Up = ''' +
                      DataSet.FieldByName('NextFollowUp').AsString + ''' WHERE ' +
                      'ID = ''' + dmLeads.qryContractor.FieldByName('ID').AsString + '''');
        CommandText:= sStatement;
        Execute;
      end;

    end;
  end
  else
    Abort;
end;

procedure TfrmLeadsDataEntry.qryFollowUP_OLDAfterPost(DataSet: TDataSet);
begin
  inherited;
  with DataSet do begin
    Close;
    Open;
  end;    // with
  bPostFollowUp:= False;
end;

procedure TfrmLeadsDataEntry.btnPageSetupClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.PageSetup(nil);
end;

procedure TfrmLeadsDataEntry.btnPostClick(Sender: TObject);
var
  lstErrors: TStringList;
  sFieldList: String;
  i: Integer;
  bFocusSet: Boolean;
begin
  inherited;
  ToolBar1.SetFocus;
  tvFollowUp.OptionsView.DataRowHeight := 0;
  CurrentContractor := CurrentContractor;
  CurrentContractor:= Trim(edCompanyName.Text);
  //*********TRIM OUT ALL BLANKS FIRST****************************************
  edtOwner.Text:= Trim(edtOwner.Text);
  edtStreetNumber.Text:= Trim(edtStreetNumber.Text);
  edtStreet_Name.Text:= Trim(edtStreet_Name.Text);
  edtAddress2.Text:= Trim(edtAddress2.Text);
  cbCity.Text:= Trim(cbCity.Text);
  edtZip.Text:= Trim(edtZip.Text);
  edtAcctStatus.Text:= Trim(edtAcctStatus.Text);
  edtSpecialLeadTimeRank.Text:= Trim(edtSpecialLeadTimeRank.Text);

  if (Length(edtSpecialLeadTimeRank.Text) = 0) then edtSpecialLeadTimeRank.Clear;

  edWebSite.Text := Trim(edWebSite.Text);
  //*****************DONE TRIMMING BLANKS*************************************

  // validate entries for required fields
  lstErrors := TStringList.Create;
  bFocusSet := False;
  // new record
  if (dmLeads.qryContractor.State = dsInsert) {or (tblContractor.State = dsEdit)} then
  begin  //new contractor
    if edCompanyName.Text = '' then
    begin
      lstErrors.Add('Company Name');
      if not bFocusSet then begin
        edCompanyName.SetFocus;
        bFocusSet := True;
      end;
    end;
    if (edtStreetNumber.Text = '') and (edtAddress2.Text = '') then
    begin
      lstErrors.Add('Street Number');
      if not bFocusSet then
      begin
        edtStreetNumber.SetFocus;
        bFocusSet := True;
      end;
    end;
    if (edtStreet_Name.Text = '') and (edtAddress2.Text = '') then
    begin
      lstErrors.Add('Street Name');
      if not bFocusSet then
      begin
        edtStreet_Name.SetFocus;
        bFocusSet := True;
      end;
    end;
    if cbCity.Text = '' then
    begin
      lstErrors.Add('City');
      if not bFocusSet then
      begin
        cbCity.SetFocus;
        bFocusSet := True;
      end;
    end;
    if cbState.Text = '' then
    begin
      lstErrors.Add('State');
      cbState.SetFocus;
      bFocusSet := True;
    end;
    if edtZip.Text = '' then
    begin
      lstErrors.Add('Zip');
      if not bFocusSet then
      begin
        edtZip.SetFocus;
        bFocusSet := True;
      end;
    end;
    if edtZip.Text <> '' then
    begin
      if Length(edtZip.Text) < 5 then
      begin
        lstErrors.Add('Zip must be 5 numbers');
        if not bFocusSet then
        begin
          edtZip.SetFocus;
          bFocusSet := True;
        end;
        exit;
      end
    end;

    if cbCustomerType.Text = '' then
    begin
      lstErrors.Add('Customer Type');
      if not bFocusSet then
      begin
        cbCustomerType.SetFocus;
        bFocusSet := True
      end;
    end;

    if edtBusinessType.Text = '' then
    begin
      lstErrors.Add('Customer Type');
      if not bFocusSet then
      begin
        edtBusinessType.SetFocus;
        bFocusSet := True
      end;
    end;

    if edtAcctStatus.Text = '' then
    begin
      if NOT bPostFromDataField then
      begin
        lstErrors.Add('Status');
        if not bFocusSet then
        begin
          edtAcctStatus.SetFocus;
          bFocusSet := True;
        end;
      end;
    end;

    if (cbCustomerType.Text = 'Contractor') and (dmLeads.qryContractor.State in [dsInsert]) then
    begin
      if ContractorExists(edLicenseNumber.Text) then
      begin
        lstErrors.Add('License Number already Exists');
        if not bFocusSet then
        begin
          edLicenseNumber.SetFocus;
          bFocusSet := True;
        end;
      end;

      if ContractorExists(edLicenseNumber.Text) then
      begin
        lstErrors.Add('License Number already Exists');
        if not bFocusSet then
        begin
          edLicenseNumber.SetFocus;
          bFocusSet := True;
        end;
      end;
    end;

    if (edtBusinessType.Text = 'Contractor') and (dmLeads.qryContractor.State in [dsInsert, dsEdit]) then
    begin
      if ContractorExists(edLicenseNumber.Text) then
      begin
        lstErrors.Add('License Number already Exists');
        if not bFocusSet then
        begin
          edLicenseNumber.SetFocus;
          bFocusSet := True;
        end;
      end;
//
      if ContractorExists(edLicenseNumber.Text) then
      begin
        lstErrors.Add('License Number already Exists');
        if not bFocusSet then
        begin
          edLicenseNumber.SetFocus;
          bFocusSet := True;
        end;
      end;
    end;

    // if errors exits, display to user and return to data-entry
    sFieldList := '';
    if lstErrors.Count > 0 then
    begin
      // create the string to hold the invalid fields.
      for I := 0 to lstErrors.Count - 1 do
      begin
        if i = 0 then
          sFieldList := lstErrors[i]
        else
          sFieldList := sFieldList + ', ' + lstErrors[i];
      end;
      MessageDlg('The following fields are required, '+#13+#10+'      Please enter a value.'+#13+#10+''+#13+#10+sFieldList, mtWarning, [mbOK], 0);

      FreeAndNil(lstErrors);
      Exit;
    end
    else
      FreeAndNil(lstErrors);
    with dmLeads.qryContractor do
    begin
      if State in [dsInsert, dsEdit] then Post;
    end;
  end
  // edit record
  else
  begin
    bPostBtnClicked:= True;
    with dmLeads do
    begin
      with qryContractorFollowUp do
      begin
        if State in [dsInsert, dsEdit] then
        begin
          if not (qryContractor.State in [dsEdit, dsInsert]) then qryContractor.Edit;
          qryContractor.FieldByName('Next_Follow_Up').AsDateTime:= FieldByName('NextFollowUp').AsDateTime;
          qryContractor.FieldByName('Priority').AsWideString := FieldByName('Priority').AsWideString;
          qryContractor.FieldByName('LastUpdateBy').AsWideString:= FieldByName('UserName').AsWideString;
          qryContractor.FieldByName('LastUpdateOn').AsDateTime := FieldByName('EntryDate').AsDateTime;
//          qryContractor.FieldByName('ID').AsInteger := iContractorID;
          Post;
          qryContractor.Post;
        end;
      end;

      with qryContractor do
      begin
        if State in [dsInsert, dsEdit] then Post;
      end;
    end;
  end;

  iContractorID := dmLeads.qryContractor.FieldByName('ID').AsInteger;

  bPostBtnClicked:= False;
  btnPost.Enabled:= False;
  bDatabaseHasBeenUpdated:= True;
  bPostSuccessful := True;
//  RefreshForm;
  edCompanyName.Text:= CurrentContractor;
  LoadContractorData;

  if bUserIsAdmin then
  begin
//    btnEditContractor.Enabled:= True;
  end;

  if (dmLeads.qryContractor.Active) then
  begin
    btnBusinessLinkDocs.Caption := 'Docs Available '+ IntToStr(GetBusinessDocCount(dmLeads.qryContractor.FieldByName('Name').AsString));
    btnBusinessLinkDocs.Enabled := True;
  end
  else
  begin
    btnBusinessLinkDocs.Caption := 'Docs Available 0';
    btnBusinessLinkDocs.Enabled := False;
  end;

  if (dmLeads.qryContractor.Active) then
  begin
    btnOtherBusinesses.Caption := 'Other Businesses '+ IntToStr(GetOtherBusinessCount(dmLeads.qryContractor.FieldByName('ID').AsInteger));
    btnOtherBusinesses.Enabled := True;
  end
  else
  begin
    btnOtherBusinesses.Caption := 'Other Businesess 0';
    btnOtherBusinesses.Enabled := False;
  end;
end;


//----------------------------------------------------------
// print preview current view
//----------------------------------------------------------
procedure TfrmLeadsDataEntry.btnPreviewClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.Preview(true, nil);
end;


//----------------------------------------------------------
// print current view
//----------------------------------------------------------
procedure TfrmLeadsDataEntry.btnPrintClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.print(True,nil,nil);
end;

procedure TfrmLeadsDataEntry.btnRepsTermsClick(Sender: TObject);
var
  frmContractorRepCreditTerms: TfrmContractorRepCreditTerms;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmContractorRepCreditTerms := TfrmContractorRepCreditTerms.Create(Self);
  try
    frmContractorRepCreditTerms.ContractorID := dmLeads.qryContractor.FieldByName('ID').AsInteger;
    frmContractorRepCreditTerms.ShowModal;
  finally
    frmContractorRepCreditTerms.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmLeadsDataEntry.btnSuperUserClick(Sender: TObject);
begin
  inherited;
  try
    if Self.sEditMode = 'INSERT' then
    begin
      MessageDlg('You cannot exit Admin Mode'+#13+#10+'when inserting a new record.', mtInformation, [mbOK], 0);
      Abort;
    end;

    Screen.Cursor := crHourGlass;
    bUserIsAdmin  := not bUserIsAdmin;
    with TToolButton(Sender) do
    begin
      if bUserIsAdmin then
      begin
        Down := True;
        Hint := 'Disable Admin Mode';
        Self.Caption := sCaption + '  *** Admin Mode ***';
        ManageEditObjects;
      end
      else
      begin
        Down := False;
        Hint := 'Enable Admin Mode';
        Self.Caption:= sCaption;
        ManageEditObjects;
      end;
    end;
  finally
    Screen.Cursor:= crDefault;
  end;
end;

procedure TfrmLeadsDataEntry.btnOtherBusinessesClick(Sender: TObject);
var
  frmOtherBusinesses : TfrmOtherBusinesses;
begin
  inherited;
  frmOtherBusinesses := TfrmOtherBusinesses.Create(Self);
  try
    frmOtherBusinesses.ContractorID := iContractorID;
    frmOtherBusinesses.ShowModal;
  finally
    frmOtherBusinesses.Release;
  end;

  if (dmLeads.qryContractor.Active) then
  begin
    btnOtherBusinesses.Caption := 'Other Businesses '+ IntToStr(GetOtherBusinessCount(dmLeads.qryContractor.FieldByName('ID').AsInteger));
    btnOtherBusinesses.Enabled := True;
  end
  else
  begin
    btnOtherBusinesses.Caption := 'Other Businesess 0';
    btnOtherBusinesses.Enabled := False;
  end;
end;

procedure TfrmLeadsDataEntry.btnCreditTermsClick(Sender: TObject);
var
  frmBillingTermsChangeLog: TfrmBillingTermsChangeLog;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  if edCompanyName.Text = '' then
  begin // no contractor name ... user hasn't saved yet.
    MessageDlg('Company Name must be defined before'+#13+#10+'      assigning history information.', mtError, [mbOK], 0);
    Exit;
  end;

  if NeedToPost then
  begin
    if (MessageBox(0, 'All changes must be posted before changing any Credit Terms information.'+#13+#10+'                Would you like to post your changes now?', 'Post Data Now?', MB_ICONQUESTION or MB_YESNO or MB_TOPMOST) = idYes) then
    begin
      bPostFromDataField := True;
      btnPost.Click;
      bPostFromDataField := False;
      if not bPostSuccessful then
      begin
        MessageDlg('All data on this form must be saved before changing this Credit Terms.  '+#13+#10+
          '                          Please correct any errors and try again.', mtWarning, [mbOK], 0);
        exit;
      end;
    end
    else
      exit;
  end;

  frmBillingTermsChangeLog := TfrmBillingTermsChangeLog.Create(self);
  try
    frmBillingTermsChangeLog.ContractorID := iContractorID;
    frmBillingTermsChangeLog.ProductLine := FProductLine;
    frmBillingTermsChangeLog.UserID := gasBinder.UserID;
    frmBillingTermsChangeLog.ShowModal;
  finally
    frmBillingTermsChangeLog.Release;
  end;

  Toolbar1.Setfocus;
  GetContractorProductLine(iContractorID, FProductLine);
  Screen.Cursor := crDefault;
end;

procedure TfrmLeadsDataEntry.btnLeadInfoClick(Sender: TObject);
var
  frmLeadsInformation: TfrmLeadsInformation;
begin
  inherited;
  frmLeadsInformation := TfrmLeadsInformation.Create(Self);
  try
    frmLeadsInformation := TfrmLeadsInformation.Create(Self);
    frmLeadsInformation.IsAdmin := bUserIsAdmin;
    frmLeadsInformation.ContractorID := iContractorID;
    frmLeadsInformation.ShowModal;
  finally
    frmLeadsInformation.Release;
  end;
end;

(*******************************************************************************
Function: tvFollowUpEditing
  sets editing permissions for the FollowUP grid.
*******************************************************************************)
procedure TfrmLeadsDataEntry.tvFollowUpActionTakenGetPropertiesForEdit(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AProperties: TcxCustomEditProperties);
begin
  inherited;
  cxEditRepository1LookupComboBoxItem1.Properties.Assign(AProperties);
  cxEditRepository1LookupComboBoxItem1.Properties.ListSource := dsContactMethodBusinessActive;
  AProperties := cxEditRepository1LookupComboBoxItem1.Properties;
end;

procedure TfrmLeadsDataEntry.tvFollowUpColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmLeadsDataEntry.tvFollowUpCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmLeadsDataEntry.tvFollowUpEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  tvFollowUp.OptionsView.DataRowHeight := 0;
  if (tvFollowUp.Controller.SelectedRecordCount <> 0) and (not bUserIsAdmin) then AAllow:= False;

  if (tvFollowUp.Controller.SelectedRecordCount = 0) and (AItem = tvFollowUpComments) then
    tvFollowUp.OptionsView.DataRowHeight := 75;
end;

procedure TfrmLeadsDataEntry.tvFollowUpEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmLeadsDataEntry.tvFollowUpFollowUpSourceStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Team: String;
begin
  inherited;
  Team := VarToStr((ARecord.Values[Aitem.Index]));
  if (ContainsText(Team, 'PDS')) or
      (ContainsText(Team, 'ERR')) or
       (ContainsText(Team, 'PCT')) then
    exit
  else
  if (ContainsText(Team, 'Admin')) then aStyle := styAdmin
  else
  if (ContainsText(Team, 'AM')) then aStyle := gasBinder.styAccountManager
  else
  if (ContainsText(Team, 'App')) then aStyle := gasBinder.styAppliance
  else
  if (ContainsText(Team, 'Cab')) then aStyle := gasBinder.styCabinets
  else
  if (ContainsText(Team, 'DS')) then aStyle := gasBinder.styDesign
  else
  if (ContainsText(Team, 'SS')) then aStyle := gasBinder.stySolidSurface
  else
  if (ContainsText(Team, 'FL')) then aStyle := gasBinder.styFlooring
  else
  if (ContainsText(Team, 'WC')) then aStyle := gasBinder.styWindow;
end;

procedure TfrmLeadsDataEntry.tvFollowUpPurposeIDGetPropertiesForEdit(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AProperties: TcxCustomEditProperties);
begin
  inherited;
  cxEditRepository1LookupComboBoxItem1.Properties.Assign(AProperties);
  cxEditRepository1LookupComboBoxItem1.Properties.ListSource := dsFollowupPurposeActive;
  AProperties := cxEditRepository1LookupComboBoxItem1.Properties;
end;

procedure TfrmLeadsDataEntry.tvRepsCellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  APoint: TPoint;
  AHitTest: TcxCustomGridHitTest;
  iRecordID: Integer;
  frmAcctManagerChangeLog: TfrmAcctManagerChangeLog;
  frmSalesRepChangeLog: TfrmSalesRepChangeLog;
begin

  if edCompanyName.Text = '' then
  begin // no contractor name ... user hasn't saved yet.
    MessageDlg('Company Name must be defined before'+#13+#10+'      assigning history information.', mtError, [mbOK], 0);
    Exit;
  end;

  if NeedToPost then
  begin
    if (MessageBox(0, 'All changes must be posted before changing any Credit Terms information.'+#13+#10+'                Would you like to post your changes now?', 'Post Data Now?', MB_ICONQUESTION or MB_YESNO or MB_TOPMOST) = idYes) then
    begin
      bPostFromDataField := True;
      btnPost.Click;
      bPostFromDataField := False;
      if not bPostSuccessful then
      begin
        MessageDlg('All data on this form must be saved before changing this Credit Terms.  '+#13+#10+
          '                          Please correct any errors and try again.', mtWarning, [mbOK], 0);
        exit;
      end;
    end
    else
      exit;
  end;

  APoint := GetMouseCursorPos;
  APoint := Sender.Site.ScreenToClient((APoint));
  AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);
  if AHitTest is TcxGridRecordHitTest then
  begin
    iRecordID := tvReps.Controller.SelectedRecords[0].RecordIndex;
    FProductLine := tvReps.DataController.GetValue(iRecordID, tvRepsProductLine.Index);

    if ContainsText(FProductLine,'Acct') then
    begin
      Screen.Cursor := crSQLWait;
      try
        frmAcctManagerChangeLog := TfrmAcctManagerChangeLog.Create(self);
        frmAcctManagerChangeLog.ContractorID := iContractorID;
        frmAcctManagerChangeLog.UserID := gasBinder.UserID;
        frmAcctManagerChangeLog.IsAdmin := btnSuperUser.Down;
        frmAcctManagerChangeLog.JobID := -1;
        frmAcctManagerChangeLog.ProductLine := 'Cabinets';
        frmAcctManagerChangeLog.ShowModal;
      finally
        frmAcctManagerChangeLog.Release;
      end;
    end
    else
    if ContainsText(FProductLine,'Cabinets') then
    begin
      try
        frmSalesRepChangeLog := TfrmSalesRepChangeLog.Create(self);
        frmSalesRepChangeLog.ContractorID := iContractorID;
        frmSalesRepChangeLog.ProductLine := FProductLine;
        frmSalesRepChangeLog.UserID := gasBinder.UserID;
        frmSalesRepChangeLog.ShowModal;
      finally
        frmSalesRepChangeLog.Release;
      end;
      qryContractorReps.Close;
      qryContractorReps.Parameters.ParamByName('ContractorID').Value := iContractorID;
      qryContractorReps.Open;
    end;
  end;
  LoadContractorData;
  Screen.Cursor := crDefault;
end;

procedure TfrmLeadsDataEntry.tvRepsProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := (ARecord.Values[Aitem.Index]);
  if (ContainsText(ProductLine, 'Acct.')) then aStyle := gasBinder.styAccountManager;
  if (ContainsText(ProductLine, 'Design Service')) then aStyle := gasBinder.styDesign;
  if (ContainsText(ProductLine, 'Cabinet')) then aStyle := gasBinder.styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then aStyle := gasBinder.stySolidSurface;
  if (ContainsText(ProductLine, 'Counter / Floor')) then aStyle := gasBinder.styFlooring;
  if (ContainsText(ProductLine, 'Tile')) then aStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, 'Wood')) then aStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then aStyle := gasBinder.styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then aStyle := gasBinder.styAppliance;
  if (ContainsText(ProductLine, 'Window Covering')) then aStyle := gasBinder.styWindow;
end;

procedure TfrmLeadsDataEntry.gvActivitiesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmLeadsDataEntry.tvContactsCellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID: Integer;
begin
  inherited;
  AHandled:= True;
  Screen.Cursor := crSQLWait;

  if Sender.Controller.SelectedRecordCount = 0 then
  begin
    try
      if frmContactDEF = nil then Application.CreateForm(TfrmContactDEF, frmContactDEF);
      with frmContactDEF do
      begin
        sContactID      := '0';
        sCaller         := 'LEADS';
        sAction         := 'INSERT';
        sContactType    := 'Contractor';
        frmContactDEF.sContractor := edCompanyName.Text;
        frmContactDEF.ContractorID := iContractorID;
        frmContactDEF.ShowModal;
      end;
    finally
      FreeAndNil(frmContactDEF);
      dmLeads.qryContacts.Close;
      dmLeads.qryContacts.Open;
    end;
  end
  else
  begin
    try
      if frmContactDEF = nil then Application.CreateForm(TfrmContactDEF, frmContactDEF);
      with frmContactDEF do
      begin
        iRecordID       := tvContacts.Controller.SelectedRecords[0].RecordIndex;
        sContactID      := tvContacts.DataController.GetValue(iRecordID, tvContactsID.Index);
        sLinkID         := VarNullToString(tvContacts.DataController.GetValue(iRecordID, tvContactsLinkID.Index));
        sCaller         := 'LEADS';
        frmContactDEF.sContractor := edCompanyName.Text;
        frmContactDEF.ContractorID := iContractorID;
        frmContactDEF.ShowModal;
      end;
    finally
      FreeAndNil(frmContactDEF);
      dmLeads.qryContacts.Close;
      dmLeads.qryContacts.Open;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmLeadsDataEntry.tvContactsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if AItem = tvContactsEmail then AAllow := True else AAllow := False;
end;

procedure TfrmLeadsDataEntry.gvPermitHistoryCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
    if AViewInfo.Column.Filtered then
      ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmLeadsDataEntry.gvPermitHistoryEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmLeadsDataEntry.iLogoDblClick(Sender: TObject);
var
  frmBusinessLogo: TfrmBusinessLogo;
begin
  inherited;
  frmBusinessLogo := TfrmBusinessLogo.Create(Self);
  try
    frmBusinessLogo.BusinessID := iContractorID;
    frmBusinessLogo.IsAdmin := bAllow;
    frmBusinessLogo.ShowModal;
  finally
    frmBusinessLogo.Release;
    qryLogo.Close;
    qryLogo.Parameters.ParamByName('BusinessID').Value := iContractorID;
    qryLogo.Open;
  end;
end;

procedure TfrmLeadsDataEntry.btnPermitHistoryClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  if frmPermitHistory = nil then
    Application.CreateForm(TfrmPermitHistory, frmPermitHistory);

  try
    frmPermitHistory.CompanyName := edCompanyName.Text;
    frmPermitHistory.UserID := gasBinder.UserID;
    frmPermitHistory.ContractorID := dmLeads.dsQryContractor.DataSet.FieldByName('ID').AsInteger;
    frmPermitHistory.Show;
  finally
//    frmPermitHistory.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmLeadsDataEntry.btnActivityClick(Sender: TObject);
begin
  inherited;
  if frmContractorJobActivity = nil then
    frmContractorJobActivity := TfrmContractorJobActivity.Create(Self);
  try
    frmContractorJobActivity.iContractorID := self.iContractorID;
    frmContractorJobActivity.AsBusiness := FAsBusiness;
    frmContractorJobActivity.ProductLine := FProductLine;
    frmContractorJobActivity.UserID := gasBinder.UserID;
    frmContractorJobActivity.ShowModal;
  finally
    FreeAndNil(frmContractorJobActivity);
    LoadContractorData;
  end;
end;

procedure TfrmLeadsDataEntry.btnAssignClick(Sender: TObject);
begin
  inherited;
  if frmStatusInfo = nil then
    frmStatusInfo := TfrmStatusInfo.Create(Self);
  try
    frmStatusInfo.sContractorID := IntToStr(dmLeads.QryContractor.FieldByName('ID').AsInteger);
    frmStatusInfo.sOldStatus    := edtAcctStatus.Text;
    frmStatusInfo.sOldStage     := cbAcctStage.Text;
    frmStatusInfo.sOldRep       := dmLeads.QryContractor.FieldByName('Sales_Person').AsString;
    frmStatusInfo.sCaller       := 'HISTORY';
    frmStatusInfo.ShowModal;
  finally
    FreeAndNil(frmStatusInfo);
  end;
end;

procedure TfrmLeadsDataEntry.btnBusinessLinkDocsClick(Sender: TObject);
var
  FolderName : string;
begin
  inherited;
  FolderName :=
    gasBinder.BusinessFolderLink + dmLeads.qryContractor.FieldByName('Name').AsString;
  if DirectoryExists(FolderName) then
  begin
    ShellExecute(Application.Handle, 'open', 'explorer.exe',
      PChar('/open,"' + FolderName+'"'), nil, SW_NORMAL);
  end
  else
  begin
    if (MessageDlg('Folder does not exist.'+#13+#10+'Do you want to create it?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      ForceDirectories(FolderName);
      ShellExecute(Application.Handle, 'open', 'explorer.exe',
        PChar('/open,"' + FolderName+'"'), nil, SW_NORMAL);
    end;
  end;
  spUpdateBusinessLinks.ExecProc;
end;

procedure TfrmLeadsDataEntry.btnBuyerProfileClick(Sender: TObject);
var
  frmContractorProfileDEF: TfrmContractorProfileDEF;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    frmContractorProfileDEF := TfrmContractorProfileDEF.Create(Self);

    with frmContractorProfileDEF do
    begin
      frmContractorProfileDEF.ContractorID  := self.iContractorID;
      frmContractorProfileDEF.UserID := gasBinder.UserID;
      frmContractorProfileDEF.ShowModal;
    end;    // withlesForm.ShowModal;
  finally
    frmContractorProfileDEF.Release;
    LoadContractorData;

    qryContractorReps.Close;
    qryContractorReps.Parameters.ParamByName('ContractorID').Value := self.iContractorID;
    qryContractorReps.Open;

  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmLeadsDataEntry.btnCancelClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor:= crHourGlass;
  tvFollowUp.OptionsView.DataRowHeight := 0;

  if (dmLeads.qryContractorFollowUp.State = dsInsert) or (dmLeads.qryContractorFollowUp.State = dsEdit) then
  begin
    with dmLeads.qryContractorFollowUp do
    begin
      cancel;
      Close;
      Open;
    end;    // with
    //bPostFollowUp:= False;
  end;

  with dmLeads.qryContractor do
  begin
    if state = dsInsert then
    begin
      cancel;
      close;
      //RefreshForm;
      edCompanyName.Text:= '';
      edCompanyName.SetFocus;
    end
    else
    begin
      cancel;
      close;
      open;
      first;
      while not Eof do
      begin
        if FieldByName('Name').AsString = CurrentContractor then
        begin
//          cbCity.Text:= FieldByName('City').AsString;
          break;
        end
        else
          next;
      end;    // while
      if Eof then close;
    end;
  end; //with

  btnPost.Enabled:= False;
  if bUserIsAdmin then
  begin
    //btnEditContractor.Enabled:= True;
  end;

  Self.Refresh;
  ToolBar1.SetFocus;
  Screen.Cursor:= crDefault;
end;

//****************************************************************************
// Function: 
// Description: 
//
// Parameters:
//****************************************************************************
(*******************************************************************************
Function: cbCompanyNameExit
  checks to see if the text in cbCompanyName is in the contractor table. If so,
  data is populated normally, if not, we check to see if there is a similar
  contractor. If so, we present the user with a list of similar contractors to
  choose from.  The user may either choose a similar contractor, or continue
  creating the new contractor with the name entered.  If no similar names are
  found we continue creating the new contractor.
*******************************************************************************)
procedure TfrmLeadsDataEntry.edCompanyNameExit(Sender: TObject);
begin
  inherited;
  if Length(edCompanyName.Text) = 0 then exit;
  if CurrentContractor = edCompanyName.Text then exit;

  Screen.Cursor := crSQLWait;
//  cbCompanyNameClick(self);
  SimilarItems.Clear;
//  if dmLeads.qryContractor.Active = False then
  begin  // User has entered a new contractor
    with dmLeads.qryExtraQry do
    begin
      SQL.Clear;
      SQL.Add('SELECT Name FROM Contractor');
      Open;
      First;
      while not Eof do
      begin
        if SoundExCompare(FieldByName('Name').AsString, edCompanyName.Text) = 0 then //we have a phoenetic match
          SimilarItems.Add(FieldByName('Name').AsString)
        else if strSimilar(FieldByName('Name').AsString, edCompanyName.Text) > 70 then // >70% chance of match (fuzzy search)
          SimilarItems.Add(FieldByName('Name').AsString);
        Next;
      end;    // while
      Close;
    end;    // with

    if SimilarItems.Count > 0 then
    begin  //we have some matches
      if frmSimilarItems = nil then
        Application.CreateForm(TfrmSimilarItems, frmSimilarItems);

      frmSimilarItems.LoadForm(SimilarItems, @CurrentContractor, 'Contractor', 'Name');
      if frmSimilarItems.ShowModal = mrNo then
      begin
        with dmLeads.qryContractor do
        begin
          if (Active = False) and (bUserIsAdmin) then
          begin
            Open;
            Insert;
            FieldByName('LoggedInBy').Value:= GASBinder.UserID;
            FieldByName('LogInDate').Value:= Now;
          end;
        end;    // with
        edtStreetNumber.SetFocus;

        updContractorName.Parameters.ParamByName('OldName').Value := CurrentContractor;
        updContractorName.Parameters.ParamByName('NewName').Value := edCompanyName.Text;
        updContractorName.Execute;
      end
      else
      begin // modal resut is not mrNo, CurrentContractor will be set to user's contractor selection
        edCompanyName.Text:= CurrentContractor;
        iContractorID := GetContractorID(CurrentContractor);
        LoadContractorData;
//        edCompanyNameClick(self);
      end;
    end
    // if we have no matches, insert the new contractor
    else
    begin
      with dmLeads.qryContractor do
      begin
        if (Active = False) and (bUserIsAdmin) then
        begin
          Open;
          Insert;
          FieldByName('LoggedInBy').Value:= GASBinder.UserID;
          FieldByName('LogInDate').Value:= Now;
        end;
      end;    // with
    end;
    ManageEditObjects;
  end;
  Screen.Cursor := crDefault;
end;

(*******************************************************************************
Function: FormClose
  checks to see if there is any data that has changed, but not been posted to
  the database.  If so, the user is alerted and can either post the data, or
  cancel the post.  Also, if any changes to the database have been made, the
  contractors grid on the main form is refreshed.
*******************************************************************************)
procedure TfrmLeadsDataEntry.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if btnPost.Enabled = True then
  begin
    if messagedlg('You have new data that has not been posted to the database.' +
                  #10 + #13 + 'Do you want to post this data now?',
                  mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      btnPostClick(self);
  end
  else
  begin
    with dmLeads do
    begin
      qryContacts.Close;
      tblContractorStatus.Open;
      qryContractorFollowUp.Close;
      qryContractor.Close;
    end;

    btnPost.Enabled:= False;
    bPostFollowUp:= False;
    bPostContacts:= False;
    bPostContractor:= False;
  end;

  if bDatabaseHasBeenUpdated then
  begin
    Screen.Cursor:= crHourGlass;
    Screen.Cursor:= crDefault;
  end;

  dmLeads.tblContractorStatus.Close;
end;


(*******************************************************************************
Function: btnEditContractorClick
  Used to change the spelling of the selected contractor.  Calls
  frmChangeContSpelling with the selected contractor as a parameter.
*******************************************************************************)
procedure TfrmLeadsDataEntry.btnEditContractorOLDClick(Sender: TObject);
begin
  inherited;
    Screen.Cursor := crSQLWait;
  try
    if frmChangeContSpelling = nil then
      Application.CreateForm(TfrmChangeContSpelling, frmChangeContSpelling);

    CurrentContractor:= edCompanyName.Text;
    if CurrentContractor = '' then
      MessageDlg('Please select a contractor', mtError, [mbOK], 0)
    else
    begin
      frmChangeContSpelling.LoadForm(CurrentContractor, 'Name', 'Contractor',
                                     @CurrentContractor);
      if frmChangeContSpelling.ShowModal = mrOK then
      begin
        bDatabaseHasBeenUpdated:= True;
        RefreshForm;
        edCompanyName.Text:= Trim(CurrentContractor);
        edCompanyNameClick(self);
      end;
    end;
  finally
  	// free resources
    FreeAndNil(frmChangeContSpelling);
  end;  // try/finally
    Screen.Cursor := crDefault;
end;

(*******************************************************************************
Function: cbCompanyNameEditing
  Checks to see if the contractor table is in insert mode.  If so, the
  contractor table is closed and the post button is disabled.
*******************************************************************************)
procedure TfrmLeadsDataEntry.edCompanyNameEditing(Sender: TObject;
  var CanEdit: Boolean);
begin
  inherited;
  CanEdit := False;
  if bUserIsAdmin then
  begin
//    if sEditMode = 'INSERT' then CanEdit := True;
    CanEdit := True;
    exit;
  end;

  if dmLeads.qryContractor.State = dsInsert then
  begin
    dmLeads.qryContractor.Close;
    btnPost.Enabled := False;
  end;
end;

// dont allow the company name list to popup
procedure TfrmLeadsDataEntry.OpenStatusInfo(const aPCTorPDS: String);
begin
  inherited;
  if edCompanyName.Text = '' then
  begin // no contractor name ... user hasn't saved yet.
    MessageDlg('Company Name must be defined before'+#13+#10+'      assigning history information.', mtError, [mbOK], 0);
    Exit;
  end;

  if NeedToPost then
  begin
    if (MessageBox(0, 'All changes must be posted before changing any status information.'+#13+#10+'                Would you like to post your changes now?', 'Post Data Now?', MB_ICONQUESTION or MB_YESNO or MB_TOPMOST) = idYes) then
    begin
      bPostFromDataField := True;
      btnPost.Click;
      bPostFromDataField := False;
      if not bPostSuccessful then
      begin
        MessageDlg('All data on this form must be saved before changing this applicant''s status.  '+#13+#10+'                          Please correct any errors and try again.', mtWarning, [mbOK], 0);
        exit;
      end;
    end
    else
      exit;
  end;

  try
    if frmStatusInfo = nil then frmStatusInfo := TfrmStatusInfo.Create(Self);

    frmStatusInfo.sContractorID := IntToStr(dmLeads.QryContractor.FieldByName('ID').AsInteger);
    frmStatusInfo.sOldStatus := edtAcctStatus.Text;
    frmStatusInfo.sOldStage := cbAcctStage.Text;
    frmStatusInfo.sOldRep := dmLeads.QryContractor.FieldByName('Sales_Person').AsString;
    frmStatusInfo.PCTorPDS := aPCTorPDS;
    frmStatusInfo.ShowModal;
  finally
    FreeAndNil(frmStatusInfo);
  end;
  Toolbar1.Setfocus;
end;

procedure TfrmLeadsDataEntry.DeleteSelectedRecord1Click(Sender: TObject);
begin
  inherited;
  if bUserIsAdmin then
  begin
    with tvContacts do
    begin
      Controller.DeleteSelection;
    end;    // with
  end
  else
    MessageDlg('You do not have permisson to do this, please contact an administrator.',
                mtError, [mbOK],0);
end;

// edit contact
procedure TfrmLeadsDataEntry.grdContactsDBTableView1CellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID: Integer;
begin
  inherited;
  AHandled:= True;

  if Sender.Controller.SelectedRecordCount = 0 then
  begin
    try
      if frmContactDEF = nil then Application.CreateForm(TfrmContactDEF, frmContactDEF);
      with frmContactDEF do
      begin
        sContactID      := '0';
        sCaller         := 'LEADS';
        sAction         := 'INSERT';
        sContactType    := 'Contractor';
        frmContactDEF.sContractor := edCompanyName.Text;
        frmContactDEF.ContractorID := iContractorID;
        frmContactDEF.ShowModal;
      end;
    finally
      FreeAndNil(frmContactDEF);
      dmLeads.qryContacts.Close;
      dmLeads.qryContacts.Open;
    end;
  end
  else
  try
    if frmContactDEF = nil then Application.CreateForm(TfrmContactDEF, frmContactDEF);
    with frmContactDEF do
    begin
      iRecordID       := tvContacts.Controller.SelectedRecords[0].RecordIndex;
      sContactID      := tvContacts.DataController.GetValue(iRecordID, tvContactsID.Index);
      sLinkID         := VarNullToString(tvContacts.DataController.GetValue(iRecordID, tvContactsLinkID.Index));
      sCaller         := 'LEADS';
      frmContactDEF.sContractor     := edCompanyName.Text;
      frmContactDEF.ContractorID    := iContractorID;
      frmContactDEF.ShowModal;
    end;
  finally
    FreeAndNil(frmContactDEF);
    dmLeads.qryContacts.Close;
    dmLeads.qryContacts.Open;
  end;
end;

procedure TfrmLeadsDataEntry.grdContactsDBTableView1DblClick(Sender: TObject);
var
  iRecordID: Integer;
begin
  inherited;

  // edit existing record
  if tvContacts.Controller.SelectedRecordCount < 1 then
    exit;

  try
    if frmContactDEF = nil then
      Application.CreateForm(TfrmContactDEF, frmContactDEF);

    with frmContactDEF do
    begin
      iRecordID       := tvContacts.Controller.SelectedRecords[0].RecordIndex;
      sContactID      := tvContacts.DataController.GetValue(iRecordID, tvContactsID.Index);
      sLinkID         := VarNullToString(tvContacts.DataController.GetValue(iRecordID, tvContactsLinkID.Index));
      sCaller         := 'LEADS';
      frmContactDEF.sContractor     := edCompanyName.Text;
      frmContactDEF.ContractorID    := iContractorID;
      frmContactDEF.ShowModal;
    end;
  finally
    FreeAndNil(frmContactDEF);
    dmLeads.qryContacts.Close;
    dmLeads.qryContacts.Open;
  end;
end;

procedure TfrmLeadsDataEntry.grdContactsDBTableView1Editing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if AItem = tvContactsEmail then AAllow := True else AAllow := False;
//  AAllow := True;
end;

procedure TfrmLeadsDataEntry.ValidateLicenseNumber;
begin
  if ContractorExists(edLicenseNumber.Text) then
    MessageDlg('Contractor already exists with this License #.', mtError, [mbOK], 0)
  else
  begin
    if MasterlistExists(edLicenseNumber.Text) then
    begin
      if qryMasterlistExists.FieldByName('BClassLicense').AsBoolean then
      begin
        MessageDlg('Contractor found in State Masterlist.', mtInformation, [mbOK], 0);
//        dmLeads.QryContractor.FieldByName('Name').AsString := qryMasterlistExists.FieldByName('BusinessName').AsString;
//        dmLeads.QryContractor.FieldByName('Street_Name').AsString := qryMasterlistExists.FieldByName('MailingAddress').AsString;
//        dmLeads.QryContractor.FieldByName('City').AsString := qryMasterlistExists.FieldByName('City').AsString;
//        dmLeads.QryContractor.FieldByName('State').AsString := qryMasterlistExists.FieldByName('State').AsString;
//        dmLeads.QryContractor.FieldByName('Zip').AsString := qryMasterlistExists.FieldByName('Zipcode').AsString;
//        dmLeads.QryContractor.FieldByName('Phone').AsString := qryMasterlistExists.FieldByName('BusinessPhone').AsString;
        dmLeads.QryContractor.FieldByName('BClassLicense').AsBoolean:= qryMasterlistExists.FieldByName('BClassLicense').AsBoolean;
        dmLeads.QryContractor.FieldByName('LicenseActive').AsBoolean:= True;
      end
      else
      begin
        MessageDlg('Contractor is not B Classification.', mtInformation, [mbOK], 0);
        edLicenseNumber.SetFocus;
      end;
    end;
  end;
end;

function TfrmLeadsDataEntry.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;


//----------------------------------------------------------
// edit a contact entry
//----------------------------------------------------------
procedure TfrmLeadsDataEntry.EditContact1Click(Sender: TObject);
begin
  inherited;
  grdContactsDBTableView1DblClick(Self);
end;

//----------------------------------------------------------
// display changelog for project coordinator
//----------------------------------------------------------
procedure TfrmLeadsDataEntry.cbProjectCoordPropertiesInitPopup(Sender: TObject);
begin
  inherited;
end;
//----------------------------------------------------------
// display changelog for project coordinator
//----------------------------------------------------------
function TfrmLeadsDataEntry.ContractorExists(
  const aLicenseNumber: String): boolean;
begin
  qryContractorExists.Close;
  qryContractorExists.Parameters.ParamByName('LicenseNumber').Value := aLicenseNumber;
  qryContractorExists.Open;
  Result := qryContractorExists.RecordCount > 0;
  qryContractorExists.Close;
end;

procedure TfrmLeadsDataEntry.edtBusinessTypeEnter(Sender: TObject);
var
  frmChangelogBusinessType: TfrmChangelogBusinessType;
begin
  inherited;
  if edCompanyName.Text = '' then
  begin // no contractor name ... user hasn't saved yet.
    MessageDlg('Company Name must be defined before'+#13+#10+'      assigning history information.', mtError, [mbOK], 0);
    Exit;
  end;

  if NeedToPost then
  begin
    if (MessageBox(0, 'All changes must be posted before changing any status information.'+#13+#10+'                Would you like to post your changes now?', 'Post Data Now?', MB_ICONQUESTION or MB_YESNO or MB_TOPMOST) = idYes) then
    begin
      bPostFromDataField := True;
      btnPost.Click;
      bPostFromDataField := False;
      if not bPostSuccessful then
      begin
        MessageDlg('All data on this form must be saved before changing this applicant''s status.  '+#13+#10+'                          Please correct any errors and try again.', mtWarning, [mbOK], 0);
        exit;
      end;
    end
    else
      exit;
  end;

  frmChangelogBusinessType := TfrmChangelogBusinessType.Create(Self);
  try
    frmChangelogBusinessType.ContractorID := dmLeads.QryContractor.FieldByName('ID').AsInteger;
    frmChangelogBusinessType.UserID := gasBinder.UserID;
    frmChangelogBusinessType.ShowModal;
  finally
    FreeAndNil(frmChangelogBusinessType);
    LoadContractorData;
  end;
  Toolbar1.Setfocus;
end;

procedure TfrmLeadsDataEntry.edtOpenClosedEnter(Sender: TObject);
var
  frmChangelogOpenClosed: TfrmChangelogOpenClosed;
begin
  inherited;
  if edCompanyName.Text = '' then
  begin // no contractor name ... user hasn't saved yet.
    MessageDlg('Company Name must be defined before'+#13+#10+'      assigning history information.', mtError, [mbOK], 0);
    Exit;
  end;

  if NeedToPost then
  begin
    if (MessageBox(0, 'All changes must be posted before changing any status information.'+#13+#10+'                Would you like to post your changes now?', 'Post Data Now?', MB_ICONQUESTION or MB_YESNO or MB_TOPMOST) = idYes) then
    begin
      bPostFromDataField := True;
      btnPost.Click;
      bPostFromDataField := False;
      if not bPostSuccessful then
      begin
        MessageDlg('All data on this form must be saved before changing this applicant''s status.  '+#13+#10+'                          Please correct any errors and try again.', mtWarning, [mbOK], 0);
        exit;
      end;
    end
    else
      exit;
  end;

  frmChangelogOpenClosed := TfrmChangelogOpenClosed.Create(Self);
  try
    frmChangelogOpenClosed.ContractorID := dmLeads.QryContractor.FieldByName('ID').AsInteger;
    frmChangelogOpenClosed.UserID := gasBinder.UserID;
    frmChangelogOpenClosed.ShowModal;
  finally
    FreeAndNil(frmChangelogOpenClosed);
    LoadContractorData;
  end;
  Toolbar1.Setfocus;
end;

procedure TfrmLeadsDataEntry.edLicenseNumberExit(Sender: TObject);
begin
  inherited;
  if dmLeads.QryContractor.State in [dsEdit, dsInsert] then
  begin
    if Length(edLicenseNumber.Text) > 0 then ValidateLicenseNumber;
  end;
end;

procedure TfrmLeadsDataEntry.edLicenseNumberKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
//  if dmLeads.QryContractor.State in [dsEdit, dsInsert] then
//  begin
//    if Key = VK_RETURN then
//    begin
//      if Length(edLicenseNumber.Text) > 0 then ValidateLicenseNumber;
//    end;
//  end;
end;

procedure TfrmLeadsDataEntry.edLicenseNumberPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sText: String;
begin
  inherited;
  with edLicenseNumber do begin
    if (Length(Text) <> 0) and (Length(Text) <> 6) then begin
      MessageDlg('The license number field must be exactly 6 characters .', mtError, [mbOK], 0);
      sText:= Text;
      edLicenseNumber.SetFocus;
      Text:= sText;
      Abort;
    end;
  end;
end;

procedure TfrmLeadsDataEntry.edtAcctStatusEnter(Sender: TObject);
begin
  inherited;
  OpenStatusInfo('PDS');
end;

function TfrmLeadsDataEntry.NeedToPost: Boolean;
begin
  Result:= False;
  with dmLeads do begin
    with qryContractor do begin
      if (State = dsEdit) or (State = dsInsert) then
        Result:= True;
    end;
  end;
end;

procedure TfrmLeadsDataEntry.LoadContractorData;
begin
  inherited;
  Screen.Cursor:= crHourGlass;
  CurrentContractor:= Trim(edCompanyName.Text);
  with dmLeads.qryContractor do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM Contractor WHERE ID = ' + IntToStr(iContractorID));
    Open;
    if Eof then
    else
      ManageEditObjects;
  end;    // with

  // open contacts query
  with dmLeads.qryContacts do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM Leads_Contacts WHERE ContractorID = '+IntToStr(iContractorID)+  '');
    Open;
  end;
  // open followup query
  with dmLeads.qryContractorFollowUp do
  begin
    Close;
    SQL.Clear;
    SQL.Add(
      'SELECT * '+
      'FROM Leads_FollowUP '+
      'WHERE ContractorID = '+IntToStr(iContractorID)+' '+
      'ORDER BY EntryDate DESC ');
//    SQL.Add('SELECT * FROM Leads_FollowUP WHERE ContractorID = ''' +IntToStr(iContractorID)+''' OR Contractor LIKE '''+sContractor+'''  ORDER BY EntryDate DESC');
    Open;
  end;    // with

  if (dmLeads.qryContractor.Active) and (sEditMode <> 'INSERT')  then
  begin
    btnBusinessLinkDocs.Caption := 'Docs Available '+ IntToStr(GetBusinessDocCount(dmLeads.qryContractor.FieldByName('Name').AsString));
    btnBusinessLinkDocs.Enabled := True;
  end
  else
  begin
    btnBusinessLinkDocs.Caption := 'Docs Available 0';
    btnBusinessLinkDocs.Enabled := False;
  end;

  if (dmLeads.qryContractor.Active) then
  begin
    btnOtherBusinesses.Caption := 'Other Businesses '+ IntToStr(GetOtherBusinessCount(dmLeads.qryContractor.FieldByName('ID').AsInteger));
    btnOtherBusinesses.Enabled := True;
  end
  else
  begin
    btnOtherBusinesses.Caption := 'Other Businesess 0';
    btnOtherBusinesses.Enabled := False;
  end;

  qryLogo.Close;
  qryLogo.Parameters.ParamByName('BusinessID').Value := iContractorID;
  qryLogo.Open;

  qryOpenClosed.Close;
  qryOpenClosed.Parameters.ParamByName('OpenClosedID').Value := dmLeads.qryContractor.FieldByName('OpenClosedID').AsInteger;
  qryOpenClosed.Open;

  edtOpenClosed.Text :=
    Trim(qryOpenClosed.FieldByName('Status').AsString)+' - '+
      Trim(qryOpenClosed.FieldByName('Description').AsString);
  qryOpenClosed.Close;

  qryBusinessType.Close;
  qryBusinessType.Parameters.ParamByName('BusinessTypeID').Value := dmLeads.qryContractor.FieldByName('BusinessTypeID').AsInteger;
  qryBusinessType.Open;

  edtBusinessType.Text :=
    Trim(qryBusinessType.FieldByName('Description').AsString);
  qryBusinessType.Close;

  qryStatusStage.Close;
  qryStatusStage.Parameters.ParamByName('ContractorID').Value := iContractorID;
  qryStatusStage.Open;

  Screen.Cursor:= crDefault;
end;

initialization

  SimilarItems:= TStringList.Create;

finalization

  SimilarItems.Free;

end.


