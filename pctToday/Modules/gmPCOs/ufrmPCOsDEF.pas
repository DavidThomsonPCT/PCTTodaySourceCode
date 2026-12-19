unit ufrmPCOsDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  System.UITypes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxUIAClasses, cxLabel, cxCurrencyEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxCheckBox, dxCore, cxDateUtils, cxHyperLinkEdit,
  cxVariants, cxDataUtils, cxDBLabel, winapi.ShellAPI, JvCreateProcess,
  Vcl.Grids, Vcl.DBGrids, cxButtonEdit, cxDBEditRepository,
  cxGridBandedTableView, cxGridDBBandedTableView, JvLabel, JvDBControls;

type
  TfrmPCOsDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsPCO: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlPCOs: TJvCaptionPanel;
    datPCO: TFDQuery;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel5: TcxLabel;
    cxLabel7: TcxLabel;
    cxLabel8: TcxLabel;
    edtBuilder: TcxDBTextEdit;
    edtRequestCompleteDate: TcxDBDateEdit;
    edtPCONumber: TcxDBCurrencyEdit;
    mDescription: TcxDBMemo;
    qryProject: TFDQuery;
    dsProject: TDataSource;
    updProjectCategories: TFDCommand;
    qryNextPCONumber: TFDQuery;
    edtFolderLink: TcxDBHyperLinkEdit;
    cbProjectID: TcxDBLookupComboBox;
    qryProjects: TFDQuery;
    dsProjects: TDataSource;
    btnLots: TButton;
    btnProjectSetup: TButton;
    JvCreateProcess1: TJvCreateProcess;
    Panel2: TPanel;
    qryHasSelections: TFDQuery;
    datStatus: TFDQuery;
    dsStatus: TDataSource;
    qryPCOStatus: TFDQuery;
    cxStyleRepository1: TcxStyleRepository;
    styPCOStatus: TcxStyle;
    pnlCategories: TJvCaptionPanel;
    grdCategories: TcxGrid;
    datCategories: TFDQuery;
    dsCategories: TDataSource;
    qryVersions: TFDQuery;
    dsVersions: TDataSource;
    insStakeHolder: TFDCommand;
    pmRooms: TPopupMenu;
    Rooms1: TMenuItem;
    qryCategoryVersions: TFDQuery;
    dsCategoryVersions: TDataSource;
    cxLabel9: TcxLabel;
    edtLotsAffected: TcxDBTextEdit;
    btnLotsAffected: TButton;
    btnProjectFolderLink: TButton;
    lvCategories: TcxGridLevel;
    btvCategories: TcxGridDBBandedTableView;
    btvCategoriesProjectID: TcxGridDBBandedColumn;
    btvCategoriesPCOID: TcxGridDBBandedColumn;
    btvCategoriesPCONumber: TcxGridDBBandedColumn;
    btvCategoriesContractAddendumID: TcxGridDBBandedColumn;
    btvCategoriesContractAddendumVersion: TcxGridDBBandedColumn;
    btvCategoriesContractAddendumStatus: TcxGridDBBandedColumn;
    btvCategoriesContractAddendumVersionStatus: TcxGridDBBandedColumn;
    btvCategoriesOptionsPricingID: TcxGridDBBandedColumn;
    btvCategoriesOptionsPricingVersion: TcxGridDBBandedColumn;
    btvCategoriesOptionsPricingStatus: TcxGridDBBandedColumn;
    btvCategoriesOptionsPricingVersionStatus: TcxGridDBBandedColumn;
    btvCategoriesApprovedDrawingsID: TcxGridDBBandedColumn;
    btvCategoriesApprovedDrawingsVersion: TcxGridDBBandedColumn;
    btvCategoriesApprovedDrawingsStatus: TcxGridDBBandedColumn;
    btvCategoriesApprovedDrawingsVersionStatus: TcxGridDBBandedColumn;
    btvCategoriesMerchandisingDrawingsID: TcxGridDBBandedColumn;
    btvCategoriesMerchandisingDrawingsVersion: TcxGridDBBandedColumn;
    btvCategoriesMerchandisingDrawingsStatus: TcxGridDBBandedColumn;
    btvCategoriesMerchandisingDrawingsVersionStatus: TcxGridDBBandedColumn;
    btvCategoriesAPCSpecificationsID: TcxGridDBBandedColumn;
    btvCategoriesAPCSpecificationsVersion: TcxGridDBBandedColumn;
    btvCategoriesAPCSpecificationsStatus: TcxGridDBBandedColumn;
    btvCategoriesAPCSpecificationsVersionStatus: TcxGridDBBandedColumn;
    btvCategoriesBuyerOptionsProgramID: TcxGridDBBandedColumn;
    btvCategoriesBuyerOptionsProgramVersion: TcxGridDBBandedColumn;
    btvCategoriesBuyerOptionsStatus: TcxGridDBBandedColumn;
    btvCategoriesBuyerOptionsVersionStatus: TcxGridDBBandedColumn;
    btvCategoriesMasterCabinetFileID: TcxGridDBBandedColumn;
    btvCategoriesMasterCabinetFileVersion: TcxGridDBBandedColumn;
    btvCategoriesMasterCabinetFileStatus: TcxGridDBBandedColumn;
    btvCategoriesMasterCabinetFileVersionStatus: TcxGridDBBandedColumn;
    btvCategoriesMasterContractID: TcxGridDBBandedColumn;
    btvCategoriesMasterContractVersion: TcxGridDBBandedColumn;
    btvCategoriesMasterContractStatus: TcxGridDBBandedColumn;
    btvCategoriesMasterContractVersionStatus: TcxGridDBBandedColumn;
    btvCategoriesFieldMeasureBooksID: TcxGridDBBandedColumn;
    btvCategoriesFieldMeasureBooksVersion: TcxGridDBBandedColumn;
    btvCategoriesFieldMeasureBooksStatus: TcxGridDBBandedColumn;
    btvCategoriesFieldMeasureBooksVersionStatus: TcxGridDBBandedColumn;
    btvCategoriesStage: TcxGridDBBandedColumn;
    stylesCateories: TcxStyleRepository;
    styApproved: TcxStyle;
    styRequested: TcxStyle;
    styComplete: TcxStyle;
    JvCaptionPanel1: TJvCaptionPanel;
    grdStatus: TcxGrid;
    tvStatus: TcxGridDBTableView;
    tvStatusRowID: TcxGridDBColumn;
    tvStatusPCOID: TcxGridDBColumn;
    tvStatusProjectID: TcxGridDBColumn;
    tvStatusPlanID: TcxGridDBColumn;
    tvStatusProjectName: TcxGridDBColumn;
    tvStatusPCONumber: TcxGridDBColumn;
    tvStatusPlan: TcxGridDBColumn;
    tvStatusPCOStatusID: TcxGridDBColumn;
    tvStatusPCOStatus: TcxGridDBColumn;
    tvStatusContractAddendum: TcxGridDBColumn;
    tvStatusApprovedDrawings: TcxGridDBColumn;
    tvStatusMerchandisingDrawings: TcxGridDBColumn;
    tvStatusAPCSpecifications: TcxGridDBColumn;
    tvStatusOptionsPricing: TcxGridDBColumn;
    tvStatusBuyerOptions: TcxGridDBColumn;
    tvStatusMasterCabinetFiles: TcxGridDBColumn;
    tvStatusMasterContract: TcxGridDBColumn;
    tvStatusFieldMeasureBooks: TcxGridDBColumn;
    tvStatusContractAddendumID: TcxGridDBColumn;
    tvStatusPlanContractAddendumID: TcxGridDBColumn;
    tvStatusCancelledDate: TcxGridDBColumn;
    tvStatusApprovedDrawingsID: TcxGridDBColumn;
    tvStatusPlanApprovedDrawingsID: TcxGridDBColumn;
    tvStatusMerchandisingDrawingsID: TcxGridDBColumn;
    tvStatusPlanMerchandisingDrawingsID: TcxGridDBColumn;
    tvStatusAPCSpecificationsID: TcxGridDBColumn;
    tvStatusPlanAPCSpecificationsID: TcxGridDBColumn;
    tvStatusOptionsPricingID: TcxGridDBColumn;
    tvStatusPlanOptionsPricingID: TcxGridDBColumn;
    tvStatusBuyerOptionsProgramID: TcxGridDBColumn;
    tvStatusPlanBuyerOptionsProgramID: TcxGridDBColumn;
    tvStatusMasterCabinetFileID: TcxGridDBColumn;
    tvStatusPlanMasterCabinetFileID: TcxGridDBColumn;
    tvStatusMasterContractID: TcxGridDBColumn;
    tvStatusPlanMasterContractID: TcxGridDBColumn;
    tvStatusFieldMeasureBooksID: TcxGridDBColumn;
    tvStatusPlanFieldMeasureBooksID: TcxGridDBColumn;
    lvStatus: TcxGridLevel;
    lvVersions: TcxGridLevel;
    grdVersions: TcxGrid;
    btvVersions: TcxGridDBBandedTableView;
    btvVersionsProjectID: TcxGridDBBandedColumn;
    btvVersionsPCOID: TcxGridDBBandedColumn;
    btvVersionsPCONumber: TcxGridDBBandedColumn;
    btvVersionsContractAddendumVersionStatus: TcxGridDBBandedColumn;
    btvVersionsOptionsPricingVersionStatus: TcxGridDBBandedColumn;
    btvVersionsApprovedDrawingsVersionStatus: TcxGridDBBandedColumn;
    btvVersionsMerchandisingDrawingsVersionStatus: TcxGridDBBandedColumn;
    btvVersionsAPCSpecificationsVersionStatus: TcxGridDBBandedColumn;
    btvVersionsBuyerOptionsVersionStatus: TcxGridDBBandedColumn;
    btvVersionsMasterCabinetFileVersionStatus: TcxGridDBBandedColumn;
    btvVersionsMasterContractVersionStatus: TcxGridDBBandedColumn;
    btvVersionsFieldMeasureBooksVersionStatus: TcxGridDBBandedColumn;
    btvVersionsStage: TcxGridDBBandedColumn;
    pmReassign: TPopupMenu;
    Reassign1: TMenuItem;
    cmdVersionStatus: TFDCommand;
    cmdNewStakeHolder: TFDCommand;
    styBold: TcxStyle;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datPCOAfterOpen(DataSet: TDataSet);
    procedure datPCOBeforePost(DataSet: TDataSet);
    procedure datPCONewRecord(DataSet: TDataSet);
    procedure btnLotsClick(Sender: TObject);
    procedure cbProjectIDPropertiesChange(Sender: TObject);
    procedure btnProjectFolderLinkClick(Sender: TObject);
    procedure btnProjectSetupClick(Sender: TObject);
    procedure tvStatusPCOStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvStatusEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvStatusCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvStatusCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvCategoriesNewCustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure datCategoriesCalcFields(DataSet: TDataSet);
    procedure Rooms1Click(Sender: TObject);
    procedure btnLotsAffectedClick(Sender: TObject);
    procedure btvCategoriesContractAddendumVersionStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure btvCategoriesCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure btvCategoriesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure datCategoriesAfterOpen(DataSet: TDataSet);
    procedure Reassign1Click(Sender: TObject);
    procedure datPCOAfterPost(DataSet: TDataSet);
    procedure datCategoriesAfterPost(DataSet: TDataSet);
    procedure btvVersionsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btvVersionsContractAddendumVersionStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    FPCOID, FNextPCONumber, FProjectID: integer;
    FUserID, sVersion, FReassignColumn: String;
    procedure CreatePCOCategories(const aPCOID: integer);
    function NextPCONumber(const aProjectID: integer): integer;
    procedure GetLatestAppVersion(sSentAppName: String);
    function HasSelections(const aProjectID, aOptionPricingID: integer): boolean;
    procedure GetStatus;
    function GetStatusColor(const aDescription: String): integer;
    procedure GetCateGories;
    procedure GetPCO(const aPCOID: Integer);
    procedure GetVersions;
    { Private declarations }
  public
    { Public declarations }
    property PCOID: integer read FPCOID write FPCOID;
    property UserID: String read FUserID write FUserID;
    property ProjectID: integer read FProjectID write FProjectID;
  end;

var
  frmPCOsDEF: TfrmPCOsDEF;
  LOCAL_APP_FOLDER:   String;
  SHARED_APP_FOLDER:  String;
  SHARED_ROOT_FOLDER: String;

implementation

uses udmPCOs, ufrmLots, ufrmProjectSetup, ufrmProgress, udmGASBinder,
  ufrmProjectPlansAmendments, ufrmChangeLogProjectPlanOverallStatus,
  ufrmChangeLogPCOStatus, ufrmContractAddendumDEF, ufrmOptionsPricingProgramDEF,
  ufrmApprovedDrawingsDEF, ufrmAPCSpecificationsDEF, ufrmBuyerOptionsProgramDEF,
  ufrmMasterCabinetFileDEF, ufrmMasterContractDEF, ufrmFieldMeasureBooksDEF,
  ufrmCategoryPCOStatusDEF, ufrmPlanRooms, ufrmBaseHousePCOStatusDEF,
  ufrmMerchandisingDrawingsDEF, ufrmPlanOptionsPricingDEF, ufrmReassign;

{$R *.dfm}

procedure TfrmPCOsDEF.acCancelExecute(Sender: TObject);
begin
  datPCO.Cancel;

  if FPCOID = 0 then
    Close
  else
  begin
    GetPCO(FPCOID);
  end;
end;

procedure TfrmPCOsDEF.acNewExecute(Sender: TObject);
begin
  if datPCO.State in dsEditModes then datPCO.Post;
  if datCategories.State in dsEditModes then datCategories.Post;

  GetPCO(-1);
end;

procedure TfrmPCOsDEF.acSaveExecute(Sender: TObject);
begin
  if datPCO.State in dsEditModes then datPCO.Post;
  if datCategories.State in dsEditModes then datCategories.Post;

//  if datVersions.RecordCount > 0 then
//  begin
//    insStakeHolder.ParamByName('ProjectID').AsInteger := FProjectID;
//    insStakeHolder.ParamByName('PCOID').AsInteger := FPCOID;
//    insStakeHolder.ParamByName('UserID').AsString := FUserID;
//    insStakeHolder.ParamByName('ContractAddendumYN').AsString := datVersions.FieldByName('ContractAddendumVersionStatus').AsString;
//    insStakeHolder.ParamByName('OptionsPricingYN').AsString := datVersions.FieldByName('OptionsPricingVersionStatus').AsString;
//    insStakeHolder.ParamByName('ApprovedDrawingsYN').AsString := datVersions.FieldByName('ApprovedDrawingsVersionStatus').AsString;
//    insStakeHolder.ParamByName('MerchandisingDrawingsYN').AsString := datVersions.FieldByName('MerchandisingDrawingsVersionStatus').AsString;
//    insStakeHolder.ParamByName('APCspecificationsYN').AsString := datVersions.FieldByName('APCSpecificationsVersionStatus').AsString;
//    insStakeHolder.ParamByName('BuyerOptionsProgramYN').AsString := datVersions.FieldByName('BuyerOptionsVersionStatus').AsString;
//    insStakeHolder.ParamByName('MasterCabinetFileYN').AsString := datVersions.FieldByName('MasterCabinetFileVersionStatus').AsString;
//    insStakeHolder.ParamByName('MasterContractYN').AsString := datVersions.FieldByName('MasterContractVersionStatus').AsString;
//    insStakeHolder.ParamByName('FieldMeasureBooksYN').AsString := datVersions.FieldByName('FieldMeasureBooksVersionStatus').AsString;
//    insStakeHolder.Execute();
//  end
//  else
//  begin
//    insStakeHolder.ParamByName('ProjectID').AsInteger := FProjectID;
//    insStakeHolder.ParamByName('PCOID').AsInteger := FPCOID;
//    insStakeHolder.ParamByName('UserID').AsString := FUserID;
//    insStakeHolder.ParamByName('ContractAddendumYN').AsString := 'No';
//    insStakeHolder.ParamByName('OptionsPricingYN').AsString := 'No';
//    insStakeHolder.ParamByName('ApprovedDrawingsYN').AsString := 'No';
//    insStakeHolder.ParamByName('MerchandisingDrawingsYN').AsString := 'No';
//    insStakeHolder.ParamByName('APCspecificationsYN').AsString := 'No';
//    insStakeHolder.ParamByName('BuyerOptionsProgramYN').AsString := 'No';
//    insStakeHolder.ParamByName('MasterCabinetFileYN').AsString := 'No';
//    insStakeHolder.ParamByName('MasterContractYN').AsString := 'No';
//    insStakeHolder.ParamByName('FieldMeasureBooksYN').AsString := 'No';
//    insStakeHolder.Execute();
//  end;

  GetPCO(FPCOID);
  GetCategories;
  GetVersions;
end;

procedure TfrmPCOsDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datPCO.Active and (datPCO.State in dsEditModes)) or
        (datCategories.Active and (datCategories.State in dsEditModes));
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmPCOsDEF.btnLotsAffectedClick(Sender: TObject);
var
  frmLots: TfrmLots;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  frmLots := TfrmLots.Create(self);
  try
    frmLots.ProjectID := FProjectID;
    frmLots.PCOID := FPCOID;
    frmLots.UserID := FUserID;
    frmLots.PCONumber := StrToIntDef(edtPCONumber.Text,0);
    frmLots.ShowModal;
  finally
    frmLots.Release;
  end;
end;

procedure TfrmPCOsDEF.btnLotsClick(Sender: TObject);
var
  frmLots: TfrmLots;
begin
  frmLots := TfrmLots.Create(self);
  try
    frmLots.ProjectID := FProjectID;
    frmLots.PCOID := FPCOID;
    frmLots.UserID := FUserID;
    frmLots.PCONumber := StrToIntDef(edtPCONumber.Text,0);
    frmLots.AllowAssign := True;
    frmLots.ShowModal;
  finally
    frmLots.Release;
  end;
end;

procedure TfrmPCOsDEF.btnProjectFolderLinkClick(Sender: TObject);
begin
  if Length(qryProject.FieldByName('ProjectFolderLink').AsString) = 0 then
    MessageDlg('No Project Folder Link', mtError, [mbOK],0)
  else
    ShellExecute(Handle, 'open', PChar(qryProject.FieldByName('ProjectFolderLink').AsString), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmPCOsDEF.btnProjectSetupClick(Sender: TObject);
var
  frmProjectPlansAmendments: TfrmProjectPlansAmendments;
begin
  inherited;
  frmProjectPlansAmendments := TfrmProjectPlansAmendments.Create(Self);
  try
    frmProjectPlansAmendments.ProjectID := FProjectID;
    frmProjectPlansAmendments.UserID := FUserID;
    frmProjectPlansAmendments.ShowModal;
  finally
    frmProjectPlansAmendments.Release;
  end;
end;

procedure TfrmPCOsDEF.btvCategoriesCellClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
  frmContractAddendumDEF: TfrmContractAddendumDEF;
  frmPlanOptionsPricingDEF: TfrmPlanOptionsPricingDEF;
  frmApprovedDrawingsDEF: TfrmApprovedDrawingsDEF;
  frmMerchandisingDrawingsDEF: TfrmMerchandisingDrawingsDEF;
  frmAPCSpecificationsDEF: TfrmAPCSpecificationsDEF;
  frmBuyerOptionsProgramDEF: TfrmBuyerOptionsProgramDEF;
  frmMasterCabinetFileDEF: TfrmMasterCabinetFileDEF;
  frmMasterContractDEF: TfrmMasterContractDEF;
  frmFieldMeasureBooksDEF: TfrmFieldMeasureBooksDEF;
begin
  if btvCategories.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := btvCategories.Controller.SelectedRecords[0].RecordIndex;
  case AButton of
    mbRight:
    begin
      FReassignColumn := (ACellViewInfo.Item as TcxGridDBBandedColumn).DataBinding.FieldName;
      exit;
    end;
  end;

  if ACellViewInfo.Item is TcxGridDBBandedColumn then
  begin
    {$region 'Contract Addendum'}
    if ContainsText((ACellViewInfo.Item as TcxGridDBBandedColumn).DataBinding.FieldName, 'Addendum') then
    begin
      frmContractAddendumDEF := TfrmContractAddendumDEF.Create(Self);
      try
        frmContractAddendumDEF.ProjectID := FProjectID;
        frmContractAddendumDEF.ContractAddendumID :=
          StrToIntDef(VarToStr(btvCategories.DataController.GetValue(iRecordID, btvCategoriesContractAddendumID.Index)),0);
        frmContractAddendumDEF.UserID := FUserID;
        frmContractAddendumDEF.ShowModal;
      finally
        frmContractAddendumDEF.Release;
        GetPCO(FPCOID);
        GetCategories;
        GetVersions;
      end;
    end
    else
    {$endregion}

    {$region 'Options Pricing'}
    if ContainsText((ACellViewInfo.Item as TcxGridDBBandedColumn).DataBinding.FieldName, 'Pricing') then
    begin
      frmPlanOptionsPricingDEF := TfrmPlanOptionsPricingDEF.Create(Self);
      try
        frmPlanOptionsPricingDEF.ProjectID := FProjectID;
        frmPlanOptionsPricingDEF.OptionsPricingID :=
          StrToIntDef(VarToStr(btvCategories.DataController.GetValue(iRecordID, btvCategoriesOptionsPricingID.Index)),0);
        frmPlanOptionsPricingDEF.UserID := FUserID;
        frmPlanOptionsPricingDEF.ShowModal;
      finally
        frmPlanOptionsPricingDEF.Release;
        GetPCO(FPCOID);
        GetCategories;
        GetVersions;
      end;
    end
    else
    {$endregion}

    {$region 'Approved Drawings'}
    if ContainsText((ACellViewInfo.Item as TcxGridDBBandedColumn).DataBinding.FieldName, 'Approved') then
    begin
      frmApprovedDrawingsDEF := TfrmApprovedDrawingsDEF.Create(Self);
      try
        frmApprovedDrawingsDEF.ProjectID := FProjectID;
        frmApprovedDrawingsDEF.ApprovedDrawingsID :=
          StrToIntDef(VarToStr(btvCategories.DataController.GetValue(iRecordID, btvCategoriesApprovedDrawingsID.Index)),0);
        frmApprovedDrawingsDEF.UserID := FUserID;
        frmApprovedDrawingsDEF.ShowModal;
      finally
        frmApprovedDrawingsDEF.Release;
        GetPCO(FPCOID);
        GetCategories;
        GetVersions;
      end;
    end
    else
    {$endregion}

    {$region 'Merchandising Drawings'}
    if ContainsText((ACellViewInfo.Item as TcxGridDBBandedColumn).DataBinding.FieldName, 'Merchandising') then
    begin
      frmMerchandisingDrawingsDEF := TfrmMerchandisingDrawingsDEF.Create(Self);
      try
        frmMerchandisingDrawingsDEF.ProjectID := FProjectID;
        frmMerchandisingDrawingsDEF.MerchandisingDrawingsID :=
          StrToIntDef(VarToStr(btvCategories.DataController.GetValue(iRecordID, btvCategoriesMerchandisingDrawingsID.Index)),0);
        frmMerchandisingDrawingsDEF.UserID := FUserID;
        frmMerchandisingDrawingsDEF.ShowModal;
      finally
        frmMerchandisingDrawingsDEF.Release;
        GetPCO(FPCOID);
        GetCategories;
        GetVersions;
      end;
    end
    else
    {$endregion}

    {$region 'APC Specifications'}
    if ContainsText((ACellViewInfo.Item as TcxGridDBBandedColumn).DataBinding.FieldName, 'APC') then
    begin
      frmAPCSpecificationsDEF := TfrmAPCSpecificationsDEF.Create(Self);
      try
        frmAPCSpecificationsDEF.ProjectID := FProjectID;
        frmAPCSpecificationsDEF.APCSpecificationsID :=
          StrToIntDef(VarToStr(btvCategories.DataController.GetValue(iRecordID, btvCategoriesAPCSpecificationsID.Index)),0);
        frmAPCSpecificationsDEF.UserID := FUserID;
        frmAPCSpecificationsDEF.ShowModal;
      finally
        frmAPCSpecificationsDEF.Release;
        GetPCO(FPCOID);
        GetCategories;
        GetVersions;
      end;
    end
    else
    {$endregion}

    {$region 'Buyer Options Program'}
    if ContainsText((ACellViewInfo.Item as TcxGridDBBandedColumn).DataBinding.FieldName, 'Buyer') then
    begin
      frmBuyerOptionsProgramDEF := TfrmBuyerOptionsProgramDEF.Create(Self);
      try
        frmBuyerOptionsProgramDEF.ProjectID := FProjectID;
        frmBuyerOptionsProgramDEF.BuyerOptionsProgramID :=
          StrToIntDef(VarToStr(btvCategories.DataController.GetValue(iRecordID, btvCategoriesBuyerOptionsProgramID.Index)),0);
        frmBuyerOptionsProgramDEF.UserID := FUserID;
        frmBuyerOptionsProgramDEF.ShowModal;
      finally
        frmBuyerOptionsProgramDEF.Release;
        GetPCO(FPCOID);
        GetCategories;
        GetVersions;
      end;
    end
    else
    {$endregion}

    {$region 'Master Cabinet File'}
    if ContainsText((ACellViewInfo.Item as TcxGridDBBandedColumn).DataBinding.FieldName, 'Cabinet') then
    begin
      frmMasterCabinetFileDEF := TfrmMasterCabinetFileDEF.Create(Self);
      try
        frmMasterCabinetFileDEF.ProjectID := FProjectID;
        frmMasterCabinetFileDEF.MasterCabinetFileID :=
          StrToIntDef(VarToStr(btvCategories.DataController.GetValue(iRecordID, btvCategoriesMasterCabinetFileID.Index)),0);
        frmMasterCabinetFileDEF.UserID := FUserID;
        frmMasterCabinetFileDEF.ShowModal;
      finally
        frmMasterCabinetFileDEF.Free;
        GetPCO(FPCOID);
        GetCategories;
        GetVersions;
      end;
    end
    else
    {$endregion}

    {$region 'Master Contract'}
    if ContainsText((ACellViewInfo.Item as TcxGridDBBandedColumn).DataBinding.FieldName, 'Cabinet') then
    begin
      frmMasterContractDEF := TfrmMasterContractDEF.Create(Self);
      try
        frmMasterContractDEF.ProjectID := FProjectID;
        frmMasterContractDEF.MasterContractID :=
          StrToIntDef(VarToStr(btvCategories.DataController.GetValue(iRecordID, btvCategoriesMasterContractID.Index)),0);
        frmMasterContractDEF.UserID := FUserID;
        frmMasterContractDEF.ShowModal;
      finally
        frmMasterContractDEF.Release;
        GetPCO(FPCOID);
        GetCategories;
        GetVersions;
      end;
    end
    else
    {$endregion}

    {$region 'Field Measure Books'}
    if ContainsText((ACellViewInfo.Item as TcxGridDBBandedColumn).DataBinding.FieldName, 'Field') then
    begin
      frmFieldMeasureBooksDEF := TfrmFieldMeasureBooksDEF.Create(Self);
      try
        frmFieldMeasureBooksDEF.ProjectID := FProjectID;
        frmFieldMeasureBooksDEF.FieldMeasureBooksID :=
          StrToIntDef(VarToStr(btvCategories.DataController.GetValue(iRecordID, btvCategoriesFieldMeasureBooksID.Index)),0);
        frmFieldMeasureBooksDEF.UserID := FUserID;
        frmFieldMeasureBooksDEF.ShowModal;
      finally
        frmFieldMeasureBooksDEF.Release;
        GetPCO(FPCOID);
        GetCategories;
        GetVersions;
      end;
    end
    {$endregion}
  end;
end;

procedure TfrmPCOsDEF.btvCategoriesContractAddendumVersionStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  var cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if ContainsText(cellValue, 'Requ') then aStyle := styRequested
  else
  if ContainsText(cellValue, 'Appr') then aStyle := styApproved
  else
  if ContainsText(cellValue, 'Comp') then aStyle := styComplete
end;

procedure TfrmPCOsDEF.btvCategoriesEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = btvCategoriesStage) then AAllow := True;
end;

procedure TfrmPCOsDEF.btvVersionsContractAddendumVersionStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  var cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if ContainsText(cellValue, 'Yes') then aStyle := styBold;
end;

procedure TfrmPCOsDEF.btvVersionsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmPCOsDEF.cbProjectIDPropertiesChange(Sender: TObject);
var
  FProjectID: integer;
begin
  FProjectID := StrToIntDef(VarToStr(TcxDBLookupComboBox(Sender).EditValue),0);
  qryProject.Close;
  qryProject.ParamByName('ProjectID').AsInteger := FProjectID;
  qryProject.Open();

  if datPCO.State in [dsInsert] then datPCO.FieldByName('PCONumber').AsInteger := NextPCONumber(FProjectID);
end;

procedure TfrmPCOsDEF.CreatePCOCategories(const aPCOID: integer);
begin
  updProjectCategories.ParamByName('PCOID').AsInteger := aPCOID;
  updProjectCategories.Execute();
end;

procedure TfrmPCOsDEF.datCategoriesAfterOpen(DataSet: TDataSet);
begin
  GetVersions;
end;

procedure TfrmPCOsDEF.datCategoriesAfterPost(DataSet: TDataSet);
begin
  //update PCO
  datPCO.Edit;
  datPCO.FieldByName('Stage').AsString := DataSet.FieldByName('Stage').AsString;
  datPCO.Post;
end;

procedure TfrmPCOsDEF.datCategoriesCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('TheRealID').AsInteger :=
    StrToIntDef(ReverseString((LeftStr(ReverseString(DataSet.FieldByName('VersionID').AsString),6))),-1);
end;

procedure TfrmPCOsDEF.datPCOAfterOpen(DataSet: TDataSet);
begin
  if DataSet.RecordCount = 1 then
  begin
    cbProjectID.Enabled := False;
    FProjectID := DataSet.FieldByName('ProjectID').AsInteger;

    qryProject.Close;
    qryProject.ParamByName('ProjectID').AsInteger := FProjectID;
    qryProject.Open();
  end
  else
  begin
    if FProjectID <> 0 then
    begin
      cbProjectID.Enabled := False;
      FNextPCONumber := NextPCONumber(FProjectID);
      DataSet.Insert;
      ToolBar1.SetFocus;
      //mDescription.SetFocus;

      qryProject.Close;
      qryProject.ParamByName('ProjectID').AsInteger := FProjectID;
      qryProject.Open();

      CreatePCOCategories(-1);
    end
    else
    begin
      cbProjectID.Enabled := True;
    end;
  end;
end;

procedure TfrmPCOsDEF.datPCOAfterPost(DataSet: TDataSet);
begin
  FPCOID := DataSet.FieldByName('ID').AsInteger;
  cmdNewStakeHolder.ParamByName('ProjectID').AsInteger := FProjectID;
  cmdNewStakeHolder.ParamByName('PCOID').AsInteger := FPCOID;
  cmdNewStakeHolder.Execute();
end;

procedure TfrmPCOsDEF.datPCOBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('ProjectID').IsNull then
  begin
    MessageDlg('Please Select a Project.', mtError, [mbOK], 0);
    Abort;
  end;

  if DataSet.FieldByName('ProjectID').IsNull then DataSet.FieldByName('ProjectID').AsInteger := FProjectID;
  if DataSet.FieldByName('PCONumber').IsNull then DataSet.FieldByName('PCONumber').AsInteger := FNextPCONumber;
end;

procedure TfrmPCOsDEF.datPCONewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProjectID').AsInteger := FProjectID;
  DataSet.FieldByName('PCONumber').AsInteger := FNextPCONumber;
  DataSet.FieldByName('RequestDate').AsDateTime := Now;
  DataSet.FieldByName('RequestBy').AsString := FUserID;
end;

procedure TfrmPCOsDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datPCO.State in dsEditModes) or (datCategories.State in dsEditModes) then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datPCO.State in [dsEdit, dsinsert] then datPCO.Post;
      if datCategories.State in [dsEdit, dsinsert] then datCategories.Post;
    end
    else
    begin
      datPCO.Cancel;
      datCategories.Cancel;
    end;
  end;
end;

procedure TfrmPCOsDEF.FormShow(Sender: TObject);
var
  I: Integer;
begin
  qryProjects.Close;
  qryProjects.Open();

  for I := 0 to Componentcount - 1 do
  begin
    if (components[i] is TFDQuery) then
    begin
      if TFDQuery(components[i]).Tag = 1 then
      begin
        TFDQuery(components[i]).ParamByName('ProjectID').AsInteger := FProjectID;
        TFDQuery(components[i]).Open();
      end;
    end;
  end;

  GetPCO(FPCOID);

  qryPCOStatus.Close;
  qryPCOStatus.Open();

  GetStatus;
  GetCategories;
  GetVersions;

  tvStatus.DataController.Filter.BeginUpdate;
  try
    tvStatus.DataController.Filter.Root.Clear;
    tvStatus.DataController.Filter.Root.AddItem(tvStatusCancelledDate, foEqual,NULL, 'Not Cancelled');
  finally
    tvStatus.DataController.Filter.Active := True;
    tvStatus.DataController.Filter.EndUpdate;
  end;

  grdCategories.Height := 53 + (24 * datCategories.RecordCount);

  tvStatus.OptionsView.Header := False;
end;

procedure TfrmPCOsDEF.GetCateGories;
begin
  datCategories.Close;
  datCategories.ParamByName('ProjectID').AsInteger := FProjectID;
  datCategories.ParamByName('PCOID').AsInteger := FPCOID;
  datCategories.Open();
end;

procedure TfrmPCOsDEF.GetLatestAppVersion(sSentAppName: String);
var
  sAppName,
  sAppParams,
  sWorkingDirectory,
  sAppVer,
  sDBServer,
  sCommandLine: String;
  bWaitForTerminate: Boolean;
begin
  sAppParams:= 'AppParams="' + RightStr(sSentAppName, Length(sSentAppName) - Pos('.exe', sSentAppName) - 4) + '"';  //get parameter for app being called
  sAppName:= LeftStr(sSentAppName, Pos('.exe', sSentAppName) + 3);  //strip off parameters
  sWorkingDirectory:=  GetCurrentDir; //ExtractFileDir(sAppName);
  sWorkingDirectory := 'C:\pcttoday\modules';
  if pos('.\', sWorkingDirectory) = 1 then begin
    sWorkingDirectory:= RightStr(sWorkingDirectory, Length(sWorkingDirectory) - 2);
    sWorkingDirectory:= ExtractFilePath(Application.ExeName) + sWorkingDirectory;
  end;

  sAppName:= ExtractFileName(sAppName);                                          //strip off any blanks
  sDBServer:= 'dbServer=' + dmgasBinder.sServer;
  with dmGASBinder.qrySearch do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM gasApps WHERE AppID = ''' + sAppName + ''' AND Active = 1');
    Open;
    if not Eof then begin
      sAppVer:= FieldByName('CurrentVersion').AsString;
    end else begin
      MessageDlg('Cannot find a current version of ' + sAppName + '. Please notify IT',
                 mtError, [mbOK], 0);
      exit;
    end;
  end;    // with

  sCommandLine := SHARED_APP_FOLDER + 'gasGUM.EXE AppID=' + sAppName + //debug
                    ' AppVer=' + sAppVer + ' AppDir=' + sWorkingDirectory +
                    ' AutoUpdate=True ' + sDBServer + ' ' + sAppParams;

  with JvCreateProcess1 do begin
    CommandLine:= sCommandLine;
    CurrentDirectory:= '';
    bWaitForTerminate:= WaitForTerminate;  //save last wait state
    WaitForTerminate:= True;
    Run;
    while state = psWaiting do begin
      Sleep(100);
      Application.ProcessMessages;
    end;    // while
    WaitForTerminate:= bWaitForTerminate;  //restore previous wait state.
  end;    // with
end;

procedure TfrmPCOsDEF.GetPCO(const aPCOID: integer);
begin
  datPCO.Close;
  datPCO.ParamByName('PCOID').AsInteger := aPCOID;
  datPCO.Open;
end;

procedure TfrmPCOsDEF.GetStatus;
begin
  datStatus.Close;
  datStatus.ParamByName('PCOID').AsInteger := FPCOID;
  datStatus.ParamByName('ProjectID').AsInteger := FProjectID;
  datStatus.Open();
end;

function TfrmPCOsDEF.GetStatusColor(const aDescription: String): integer;
begin
  Result := clDefault;
  if qryPCOStatus.Locate('Description',aDescription,[]) then
    Result := StrToInt(qryPCOStatus.FieldByName('HexColor').AsString);
end;

function TfrmPCOsDEF.NextPCONumber(const aProjectID: integer): integer;
begin
  Result := -1;
  qryNextPCONumber.Close;
  qryNextPCONumber.ParamByName('ProjectID').AsInteger := aProjectID;
  qryNextPCONumber.Open();
  if qryNextPCONumber.RecordCount = 1 then
    Result := qryNextPCONumber.FieldByName('NextPCONumber').AsInteger;
  qryNextPCONumber.Close;
end;

procedure TfrmPCOsDEF.Reassign1Click(Sender: TObject);
var
  frmReassign : TfrmReassign;
begin
  frmReassign := TfrmReassign.Create(Self);
  try
    frmReassign.ProjectID := FProjectID;
    frmReassign.PCOID := PCOID;
    frmReassign.Category := FReassignColumn;
    frmReassign.UserID := FUserID;
    frmReassign.ShowModal;
  finally
    frmReassign.Release;
    GetCategories;
    GetVersions;
  end;
end;

procedure TfrmPCOsDEF.Rooms1Click(Sender: TObject);
var
  iRecordID : integer;
  sProjectID, sPlanID, sContractAddendumID, sPlanContractAddendumID: String;
  frmPlanRooms: TfrmPlanRooms;
begin
  if tvStatus.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crSQLWait;
  iRecordID := tvStatus.Controller.SelectedRecords[0].RecordIndex;
  sProjectID :=  VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusProjectID.Index));
  sPlanID :=  VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlanID.Index));
  sContractAddendumID :=  VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusContractAddendumID.Index));
  sPlanContractAddendumID :=  VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlanContractAddendumID.Index));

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
    GetStatus;
  end;
end;

procedure TfrmPCOsDEF.tvCategoriesNewCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  AViewInfo.EditViewInfo.Paint(ACanvas);
  ACanvas.Brush.Style := bsClear;
  ACanvas.Font.Color := AViewInfo.Params.Font.Color;
  ACanvas.DrawTexT(AViewInfo.Text, AViewInfo.EditBounds, taCenter, vaCenter, False, False);
  ACanvas.Brush.Style := bsSolid;
  ADone := True;
end;

procedure TfrmPCOsDEF.tvStatusCellClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
  sRowID, sProjectID, sPCOID, sPlanID, sPlan: String;
  frmChangeLogProjectPlanOverallStatus: TfrmChangeLogProjectPlanOverallStatus;
begin
  iRecordID := tvStatus.Controller.SelectedRecords[0].RecordIndex;

  Screen.Cursor := crSQLWait;
  try
    APoint := GetMouseCursorPos;
    APoint := Sender.Site.ScreenToClient((APoint));
    AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);

    if AHitTest is TcxGridRecordHitTest then
    begin
      AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;
      if AColumn.DataBinding.FieldName = 'PCOStatus' then
      begin
        sRowID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusRowID.Index));
        sProjectID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusProjectID.Index));
        sPCOID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPCOID.Index));
        sPlanID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlanID.Index));
        sPlan := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlan.Index));

        frmChangeLogProjectPlanOverallStatus := TfrmChangeLogProjectPlanOverallStatus.Create(Self);
        try
          frmChangeLogProjectPlanOverallStatus.ProjectID := StrToIntDef(sProjectID,0);
          frmChangeLogProjectPlanOverallStatus.PCOID := StrToIntDef(sPCOID,0);
          frmChangeLogProjectPlanOverallStatus.PlanID := StrToIntDef(sPlanID,0);
          frmChangeLogProjectPlanOverallStatus.Plan := sPlan;
          frmChangeLogProjectPlanOverallStatus.UserID := FUserID;
          frmChangeLogProjectPlanOverallStatus.ShowModal;
        finally
          frmChangeLogProjectPlanOverallStatus.Release;
          GetStatus;
        end;
        tvStatus.DataController.Search.Locate(tvStatusRowID.Index, sRowID);
        ToolBar1.SetFocus;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPCOsDEF.tvStatusCellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
  frmChangeLogPCOStatus: TfrmChangeLogPCOStatus;
  frmBaseHousePCOStatusDEF: TfrmBaseHousePCOStatusDEF;
  sID, sRowID, sProjectID, sPlanID, sPlan, sContractAddendumID, sPlanContractAddendumID: String;
begin
  if tvStatus.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvStatus.Controller.SelectedRecords[0].RecordIndex;
  Screen.Cursor := crSQLWait;
  try
    APoint := GetMouseCursorPos;
    APoint := Sender.Site.ScreenToClient((APoint));
    AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);
    if AHitTest is TcxGridRecordHitTest then
    begin
      AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;

      {$region 'Base House Contracts'}
      if AColumn.DataBinding.FieldName = 'ContractAddendum' then
      begin
        sID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusContractAddendumID.Index));
        sRowID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusRowID.Index));
        sProjectID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusProjectID.Index));
        sPlanID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlanID.Index));
        sPlan := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlan.Index));
        sContractAddendumID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusContractAddendumID.Index));
        sPlanContractAddendumID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlanContractAddendumID.Index));

        if Length(sID) = 0 then
        begin
          MessageDlg('No Base House Contracts Available.', mtInformation, [mbOK], 0);
          Screen.Cursor := crDefault;
          Exit;
        end;

        frmBaseHousePCOStatusDEF := TfrmBaseHousePCOStatusDEF.Create(self);
        try
          frmBaseHousePCOStatusDEF.ProjectID := FProjectID;
          frmBaseHousePCOStatusDEF.PlanID := StrTointDef(sPlanID,0);
          frmBaseHousePCOStatusDEF.ContractAddendumID := StrTointDef(sContractAddendumID,0);
          frmBaseHousePCOStatusDEF.PlansContractAddendumID := StrTointDef(sPlanContractAddendumID,0);
          frmBaseHousePCOStatusDEF.UserID := FUserID;
          frmBaseHousePCOStatusDEF.ShowModal;
        finally
          frmBaseHousePCOStatusDEF.Release;
          GetStatus;
        end;
      end
      else
      {$endregion}

      {$region 'Base House Drawings'}
      if AColumn.DataBinding.FieldName = 'ApprovedDrawings' then
      begin
        sID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlanApprovedDrawingsID.Index));
        sRowID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusRowID.Index));
        sProjectID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusProjectID.Index));
        sPlanID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlanID.Index));
        sPlan := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlan.Index));

        if Length(sID) = 0 then
        begin
          MessageDlg('No Approved Drawings Available.', mtInformation, [mbOK], 0);
          Screen.Cursor := crDefault;
          Exit;
        end;

        frmChangeLogPCOStatus := TfrmChangeLogPCOStatus.Create(self);
        try
          frmChangeLogPCOStatus.Category := 'Approved Drawings';
          frmChangeLogPCOStatus.ID := StrToIntDef(sID,0);
          frmChangeLogPCOStatus.UserID := FUserID;
          frmChangeLogPCOStatus.PlanID := StrToIntDef(sPlanID,0);
          frmChangeLogPCOStatus.Plan := sPlan;
          frmChangeLogPCOStatus.ProjectID := FProjectID;
          frmChangeLogPCOStatus.PCOID := PCOID;
          frmChangeLogPCOStatus.ShowModal;
        finally
          frmChangeLogPCOStatus.Release;
          GetStatus;
        end;
      end
      else
      {$endregion}

      {$region 'Merchandising Drawings'}
      if AColumn.DataBinding.FieldName = 'MerchandisingDrawings' then
      begin
        sID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlanMerchandisingDrawingsID.Index));
        sRowID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusRowID.Index));
        sProjectID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusProjectID.Index));
        sPlanID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlanID.Index));
        sPlan := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlan.Index));

        if Length(sID) = 0 then
        begin
          MessageDlg('No Merchandising Drawings Available.', mtInformation, [mbOK], 0);
          Screen.Cursor := crDefault;
          Exit;
        end;

        frmChangeLogPCOStatus := TfrmChangeLogPCOStatus.Create(self);
        try
          frmChangeLogPCOStatus.Category := 'Merchandising Drawings';
          frmChangeLogPCOStatus.ID := StrToIntDef(sID,0);
          frmChangeLogPCOStatus.UserID := FUserID;
          frmChangeLogPCOStatus.PlanID := StrToIntDef(sPlanID,0);
          frmChangeLogPCOStatus.Plan := sPlan;
          frmChangeLogPCOStatus.ProjectID := FProjectID;
          frmChangeLogPCOStatus.PCOID := PCOID;
          frmChangeLogPCOStatus.ShowModal;
        finally
          frmChangeLogPCOStatus.Release;
          GetStatus;
        end;
      end
      else
      {$endregion}

      {$region 'APC Specifications}
      if AColumn.DataBinding.FieldName = 'APCSpecifications' then
      begin
        sID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlanAPCSpecificationsID.Index));
        sRowID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusRowID.Index));
        sProjectID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusProjectID.Index));
        sPlanID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlanID.Index));
        sPlan := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlan.Index));

        if Length(sID) = 0 then
        begin
          MessageDlg('APC Specifications Available.', mtInformation, [mbOK], 0);
          Screen.Cursor := crDefault;
          Exit;
        end;

        frmChangeLogPCOStatus := TfrmChangeLogPCOStatus.Create(self);
        try
          frmChangeLogPCOStatus.Category := 'APC Specifications';
          frmChangeLogPCOStatus.ID := StrToIntDef(sID,0);
          frmChangeLogPCOStatus.UserID := FUserID;
          frmChangeLogPCOStatus.PlanID := StrToIntDef(sPlanID,0);
          frmChangeLogPCOStatus.Plan := sPlan;
          frmChangeLogPCOStatus.ProjectID := FProjectID;
          frmChangeLogPCOStatus.PCOID := PCOID;
          frmChangeLogPCOStatus.ShowModal;
        finally
          frmChangeLogPCOStatus.Release;
          GetStatus;
        end;
      end
      else
      {$endregion}

      {$region 'Options Pricing'}
      if AColumn.DataBinding.FieldName = 'OptionsPricing' then
      begin
        sID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlanOptionsPricingID.Index));
        sRowID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusRowID.Index));
        sProjectID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusProjectID.Index));
        sPlanID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlanID.Index));
        sPlan := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlan.Index));

        if Length(sID) = 0 then
        begin
          MessageDlg('No Option Pricing Available.', mtInformation, [mbOK], 0);
          Screen.Cursor := crDefault;
          Exit;
        end;

        frmChangeLogPCOStatus := TfrmChangeLogPCOStatus.Create(self);
        try
          frmChangeLogPCOStatus.Category := 'Options Pricing';
          frmChangeLogPCOStatus.ID := StrToIntDef(sID,0);
          frmChangeLogPCOStatus.UserID := FUserID;
          frmChangeLogPCOStatus.PlanID := StrToIntDef(sPlanID,0);
          frmChangeLogPCOStatus.Plan := sPlan;
          frmChangeLogPCOStatus.ProjectID := FProjectID;
          frmChangeLogPCOStatus.PCOID := PCOID;
          frmChangeLogPCOStatus.ShowModal;
        finally
          frmChangeLogPCOStatus.Release;
          GetStatus;
        end;
      end
      else
      {$endregion}

      {$region 'Buyer Options'}
      if AColumn.DataBinding.FieldName = 'BuyerOptions' then
      begin
        sID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlanBuyerOptionsProgramID.Index));
        sRowID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusRowID.Index));
        sProjectID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusProjectID.Index));
        sPlanID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlanID.Index));
        sPlan := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlan.Index));

        if Length(sID) = 0 then
        begin
          MessageDlg('No Buyer Options Available.', mtInformation, [mbOK], 0);
          Screen.Cursor := crDefault;
          Exit;
        end;

        frmChangeLogPCOStatus := TfrmChangeLogPCOStatus.Create(self);
        try
          frmChangeLogPCOStatus.Category := 'Buyer Options Catalog';
          frmChangeLogPCOStatus.ID := StrToIntDef(sID,0);
          frmChangeLogPCOStatus.UserID := FUserID;
          frmChangeLogPCOStatus.PlanID := StrToIntDef(sPlanID,0);
          frmChangeLogPCOStatus.Plan := sPlan;
          frmChangeLogPCOStatus.ProjectID := FProjectID;
          frmChangeLogPCOStatus.PCOID := PCOID;
          frmChangeLogPCOStatus.ShowModal;
        finally
          frmChangeLogPCOStatus.Release;
          GetStatus;
        end;
      end
      else
      {$endregion}

      {$region 'Master Cabinet Files'}
      if AColumn.DataBinding.FieldName = 'MasterCabinetFiles' then
      begin
        sID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlanMasterCabinetFileID.Index));
        sRowID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusRowID.Index));
        sProjectID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusProjectID.Index));
        sPlanID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlanID.Index));
        sPlan := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlan.Index));

        if Length(sID) = 0 then
        begin
          MessageDlg('No Master Cabinet Files Available.', mtInformation, [mbOK], 0);
          Screen.Cursor := crDefault;
          Exit;
        end;

        frmChangeLogPCOStatus := TfrmChangeLogPCOStatus.Create(self);
        try
          frmChangeLogPCOStatus.Category := 'Master Cabinet File';
          frmChangeLogPCOStatus.ID := StrToIntDef(sID,0);
          frmChangeLogPCOStatus.UserID := FUserID;
          frmChangeLogPCOStatus.PlanID := StrToIntDef(sPlanID,0);
          frmChangeLogPCOStatus.Plan := sPlan;
          frmChangeLogPCOStatus.ProjectID := FProjectID;
          frmChangeLogPCOStatus.PCOID := PCOID;
          frmChangeLogPCOStatus.ShowModal;
        finally
          frmChangeLogPCOStatus.Release;
          GetStatus;
        end;
      end
      else      {$endregion}

      {$region 'Master Contact'}
      if AColumn.DataBinding.FieldName = 'MasterContract' then
      begin
        sID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlanMasterContractID.Index));
        sRowID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusRowID.Index));
        sProjectID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusProjectID.Index));
        sPlanID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlanID.Index));
        sPlan := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlan.Index));

        if Length(sID) = 0 then
        begin
          MessageDlg('No Master Contracts Available.', mtInformation, [mbOK], 0);
          Screen.Cursor := crDefault;
          Exit;
        end;

        frmChangeLogPCOStatus := TfrmChangeLogPCOStatus.Create(self);
        try
          frmChangeLogPCOStatus.Category := 'Master Contract';
          frmChangeLogPCOStatus.ID := StrToIntDef(sID,0);
          frmChangeLogPCOStatus.UserID := FUserID;
          frmChangeLogPCOStatus.PlanID := StrToIntDef(sPlanID,0);
          frmChangeLogPCOStatus.Plan := sPlan;
          frmChangeLogPCOStatus.ProjectID := FProjectID;
          frmChangeLogPCOStatus.PCOID := PCOID;
          frmChangeLogPCOStatus.ShowModal;
        finally
          frmChangeLogPCOStatus.Release;
          GetStatus;
        end;
      end
      else
      {$endregion}

      {$region ' Field Measure Books'}
      if AColumn.DataBinding.FieldName = 'FieldMeasureBooks' then
      begin
        sID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlanFieldMeasureBooksID.Index));
        sRowID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusRowID.Index));
        sProjectID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusProjectID.Index));
        sPlanID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlanID.Index));
        sPlan := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlan.Index));

        if Length(sID) = 0 then
        begin
          MessageDlg('No Field Measures Available.', mtInformation, [mbOK], 0);
          Screen.Cursor := crDefault;
          Exit;
        end;

        frmChangeLogPCOStatus := TfrmChangeLogPCOStatus.Create(self);
        try
          frmChangeLogPCOStatus.Category := 'Field Measure Books';
          frmChangeLogPCOStatus.ID := StrToIntDef(sID,0);
          frmChangeLogPCOStatus.UserID := FUserID;
          frmChangeLogPCOStatus.PlanID := StrToIntDef(sPlanID,0);
          frmChangeLogPCOStatus.Plan := sPlan;
          frmChangeLogPCOStatus.ProjectID := FProjectID;
          frmChangeLogPCOStatus.PCOID := PCOID;
          frmChangeLogPCOStatus.ShowModal;
        finally
          frmChangeLogPCOStatus.Release;
          GetStatus;
        end;
      end;
      {$endregion}

      tvStatus.DataController.Search.Locate(tvStatusRowID.Index, sRowID);
    end;
  finally
    GetPCO(FPCOID);
    GetCategories;
    GetVersions;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPCOsDEF.tvStatusEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvStatusPCOStatus then AAllow := True;
end;

procedure TfrmPCOsDEF.tvStatusPCOStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  styPCOStatus.Color := GetStatusColor(VarToStr(ARecord.Values[Aitem.Index]));
  AStyle := styPCOStatus;
end;

procedure TfrmPCOsDEF.GetVersions;
begin
  cmdVersionStatus.ParamByName('ProjectID').AsInteger := FProjectID;
  cmdVersionStatus.ParamByName('PCOID').AsInteger := FPCOID;
  cmdVersionStatus.Execute();

  qryVersions.Close;
  qryVersions.ParamByName('ProjectID').AsInteger := FProjectID;
  qryVersions.ParamByName('PCOID').AsInteger := FPCOID;
  qryVersions.Open();

  btvCategories.OptionsView.Header := False;
  btvCategories.OptionsView.BandHeaders := False;
end;

function TfrmPCOsDEF.HasSelections(const aProjectID, aOptionPricingID: integer): boolean;
begin
  Result := False;
  qryHasSelections.Close;
  qryHasSelections.ParamByName('ProjectID').AsInteger;
  qryHasSelections.ParamByName('OptionPricingID').AsInteger;
  qryHasSelections.Open();
  if qryHasSelections.RecordCount = 0 then
  begin
    Result := qryHasSelections.FieldByName('SelectedCount').AsInteger > 0;
  end;
  qryHasSelections.Close;
end;

end.


