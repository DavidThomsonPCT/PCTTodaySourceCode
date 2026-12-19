unit ufrmBidLogDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPSContainerLnk, PCTPrint,
  ToolWin, dxSkinsCore, cxGraphics, cxStyles, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit,
  cxHyperLinkEdit, cxLookAndFeelPainters, cxDropDownEdit, cxCalendar, cxDBEdit,
  cxGroupBox, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxControls, cxGridCustomView, cxGrid,
  cxMaskEdit, cxContainer, cxLabel, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxMemo, ADODB, cxLookAndFeels, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPScxDBEditorLnks, dxPSTextLnk, Vcl.StdCtrls,
  dxScrollbarAnnotations, System.StrUtils, System.Actions, Vcl.ActnList,
  cxDBLookupComboBox, cxLookupEdit, cxDBLookupEdit, ShellAPI, cxBlobEdit,
  dxPSPrVwAdv, dxPSPrVwRibbon, cxCurrencyEdit, cxEditRepositoryItems,
  System.UITypes, dxUIAClasses;

type
  TfrmBidLogDEF = class(TForm)
    spUpdateProductionStages: TADOStoredProc;
    dsProductLineSummary: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    qryActionTaken: TADOQuery;
    dsActionTaken: TDataSource;
    datFollowUp: TADODataSet;
    dsFollowUp: TDataSource;
    qryStages: TADODataSet;
    dsStages: TDataSource;
    datProductionProcess: TADODataSet;
    dsProductionProcess: TDataSource;
    datJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    datCustomTeamLog: TADODataSet;
    dsCustomTeamLog: TDataSource;
    spViewProductLines: TADOStoredProc;
    srProductLines: TcxStyleRepository;
    styDesignService: TcxStyle;
    styCabinets: TcxStyle;
    stySolidSurface: TcxStyle;
    styFloor: TcxStyle;
    styAppliances: TcxStyle;
    styWindow: TcxStyle;
    styAccountManager: TcxStyle;
    styAdmin: TcxStyle;
    styWood: TcxStyle;
    styCarpet: TcxStyle;
    styTile: TcxStyle;
    cxEditRepository1: TcxEditRepository;
    pnlRight: TPanel;
    pnlMain: TPanel;
    pnlFollowUp: TJvCaptionPanel;
    grdFollowUps: TcxGrid;
    tvFollowUps: TcxGridDBTableView;
    tvFollowUpsLogin_Date: TcxGridDBColumn;
    tvFollowUpsUser_Name: TcxGridDBColumn;
    tvFollowUpsFollowUpSource: TcxGridDBColumn;
    tvFollowUpsContact: TcxGridDBColumn;
    tvFollowUpsComments: TcxGridDBColumn;
    tvFollowUpsActionTaken: TcxGridDBColumn;
    tvFollowUpsFollowUp_Date: TcxGridDBColumn;
    lvFollowUps: TcxGridLevel;
    Splitter1: TSplitter;
    sbCabinets: TScrollBox;
    pnlCabinets: TJvCaptionPanel;
    qryJobContacts: TADODataSet;
    dsJobContacts: TDataSource;
    pnlContacts: TJvCaptionPanel;
    grdJobContacts: TcxGrid;
    tvJobContacts: TcxGridDBTableView;
    tvJobContactsJobID: TcxGridDBColumn;
    tvJobContactsID: TcxGridDBColumn;
    tvJobContactsRoleType: TcxGridDBColumn;
    tvJobContactsFirst_Name: TcxGridDBColumn;
    tvJobContactsLast_Name: TcxGridDBColumn;
    tvJobContactsPhone: TcxGridDBColumn;
    tvJobContactsCell: TcxGridDBColumn;
    tvJobContactsEmail: TcxGridDBColumn;
    tvJobContactsName: TcxGridDBColumn;
    tvJobContactsTitle: TcxGridDBColumn;
    tvJobContactsSort: TcxGridDBColumn;
    lvJobContacts: TcxGridLevel;
    pmClearContacts: TPopupMenu;
    Clear1: TMenuItem;
    updJobRole: TADOCommand;
    pnlProdCabBidProposal: TJvCaptionPanel;
    pnlTop: TPanel;
    pnlJobInfo: TJvCaptionPanel;
    lblJobnum: TcxLabel;
    edJobnum: TcxDBTextEdit;
    lblPart: TcxLabel;
    lblContractor: TcxLabel;
    edtContractor: TcxDBTextEdit;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    edPart: TcxDBTextEdit;
    cxLabel1: TcxLabel;
    edJobLocation: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    edNumUnits: TcxDBTextEdit;
    cxLabel4: TcxLabel;
    edNumPlans: TcxDBTextEdit;
    edNumModels: TcxDBTextEdit;
    cxLabel6: TcxLabel;
    dbModelHome: TcxDBDateEdit;
    cxLabel7: TcxLabel;
    cxLabel11: TcxLabel;
    edHomeRange: TcxDBTextEdit;
    cxLabel12: TcxLabel;
    edSalesRange: TcxDBTextEdit;
    cbProdSalesInitial: TcxDBComboBox;
    cxLabel14: TcxLabel;
    edtStage: TcxDBLookupComboBox;
    gbProductLines: TGroupBox;
    grdPLSummary: TcxGrid;
    tvPLSummary: TcxGridDBTableView;
    tvPLSummaryJobID: TcxGridDBColumn;
    tvPLSummaryProductLine: TcxGridDBColumn;
    tvPLSummaryProductSalesRep: TcxGridDBColumn;
    tvPLSummarySortOrder: TcxGridDBColumn;
    tvPLSummaryStageDate: TcxGridDBColumn;
    tvPLSummaryStage: TcxGridDBColumn;
    tvPLSummaryScheduledDeliveryDate: TcxGridDBColumn;
    lvPLSummary: TcxGridLevel;
    pnlCabJobDescription: TJvCaptionPanel;
    edtCabDescription: TcxDBMemo;
    datCabinets: TADODataSet;
    dsCabinets: TDataSource;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    btnAdmin: TToolButton;
    ToolButton2: TToolButton;
    btnContractor: TToolButton;
    ToolButton5: TToolButton;
    btnArcitect: TToolButton;
    ToolButton3: TToolButton;
    btnDesigner: TToolButton;
    btnJobFolderLink: TButton;
    Label4: TLabel;
    Label20: TLabel;
    btnCloseOut: TButton;
    qryProductLineRole: TADODataSet;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    qryProjectList: TADODataSet;
    dsProjectList: TDataSource;
    cxLabel40: TcxLabel;
    cbProjectID: TcxDBLookupComboBox;
    LabelProd45: TLabel;
    edtProdBidSubmitted: TcxDBDateEdit;
    LabelProd46: TLabel;
    edtProdBidAmount: TcxDBCurrencyEdit;
    LabelProd5: TLabel;
    edtProdBidLFbid: TcxDBCurrencyEdit;
    LabelProd6: TLabel;
    edtProdBidPricePerLF: TcxCurrencyEdit;
    LabelProd203: TLabel;
    edtProdCabBidBy: TcxDBTextEdit;
    qryArchitects: TADODataSet;
    dsArchitects: TDataSource;
    cbArchitectID: TcxDBLookupComboBox;
    qryDesigners: TADODataSet;
    dsDesigners: TDataSource;
    cbDesignerID: TcxDBLookupComboBox;
    procedure FormShow(Sender: TObject);
    procedure tvFollowUpsCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvFollowUpsColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvFollowUpsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvFollowUpsEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure btnCloseBidClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tvPLSummaryProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure tvFollowUpsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datFollowUpNewRecord(DataSet: TDataSet);
    procedure datFollowUpBeforePost(DataSet: TDataSet);
    procedure datProductionProcessNewRecord(DataSet: TDataSet);
    procedure acCancelExecute(Sender: TObject);
    procedure tvJobContactsDblClick(Sender: TObject);
    procedure tvJobContactsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure Clear1Click(Sender: TObject);
    procedure btnJobFolderLinkClick(Sender: TObject);
    procedure btnContractorClick(Sender: TObject);
    procedure btnArcitectClick(Sender: TObject);
    procedure btnDesignerClick(Sender: TObject);
    procedure btnCloseOutClick(Sender: TObject);
    procedure datCabinetsAfterOpen(DataSet: TDataSet);
    procedure edtBidSubmittedPropertiesChange(Sender: TObject);
    procedure edtBidAmountPropertiesChange(Sender: TObject);
    procedure btnAdminClick(Sender: TObject);
  private
    FJobID: integer;
    FUserID: String;
    FContractorID : integer;
    IsSales, IsSupervisor: Boolean;
    procedure SetJobID(const Value: integer);
    function JobNumPart(const aJobNum, aPart: String): String;
    procedure SetUserID(const Value: String);
    procedure GetJobInfo(const aJobID: integer);
    procedure GetCabinets(const aJobID: integer);
    procedure GetCustomTeamLog(const aJobID : integer);
    procedure GetProductionProcess(const aJobID: integer);
    procedure GetFollowUps(const aJobID: integer);
    procedure GetProductLineSummary(const aJobID: integer);
    procedure GetLookups;
    procedure GetJobContacts(const aJobID: Integer);
    procedure UpdateJobRole(const aRole: String; const aJobID: Integer);
    procedure GetAllData;
    procedure SetProductLineRole(const aUserID: String);
    function CalcBidPricePerLF(const aPrice, aLF: real): real;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write SetJobID;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmBidLogDEF: TfrmBidLogDEF;

implementation

uses ufrmProdSchedule, udmProdSchedule, ufrmClosePDBid, ufrmJobContactList,
  ufrmLeadsDataEntry, ufrmCloseOut, ugasBinder;

{$R *.dfm}

procedure TfrmBidLogDEF.acCancelExecute(Sender: TObject);
begin
  datFollowUp.Cancel;
  datProductionProcess.Cancel;
  datCustomTeamLog.Cancel;
  datCabinets.Cancel;
  datJobInfo.Cancel;
  GetAllData;
  Toolbar1.SetFocus;
end;

procedure TfrmBidLogDEF.acSaveExecute(Sender: TObject);
begin
  if datJobInfo.State  in [dsEdit, dsInsert] then datJobInfo.Post;
  if datFollowUp.State  in [dsEdit, dsInsert] then datFollowUp.Post;
  if datProductionProcess.State  in [dsEdit, dsInsert] then datProductionProcess.Post;
  if datCustomTeamLog.State  in [dsEdit, dsInsert] then datCustomTeamLog.Post;
  if datCabinets.State  in [dsEdit, dsInsert] then datCabinets.Post;

  spUpdateProductionStages.ExecProc;
  Toolbar1.SetFocus;
end;

procedure TfrmBidLogDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datProductionProcess.Active and (datProductionProcess.State in [dsEdit, dsInsert])) or
     (datFollowup.Active and (datFollowup.State in [dsEdit, dsInsert])) or
      (datCustomTeamLog.Active and (datCustomTeamLog.State in [dsEdit, dsInsert])) or
       (datCabinets.Active and (datCabinets.State in [dsEdit, dsInsert])) or
        (datJobInfo.Active and (datJobInfo.State in [dsEdit, dsInsert]));

  acCancel.Enabled :=  acSave.Enabled;
end;

procedure TfrmBidLogDEF.datCabinetsAfterOpen(DataSet: TDataSet);
begin
  edtProdBidSubmitted.Enabled := DataSet.FieldByName('bidsubmitted').IsNull;
  edtProdBidAmount.Enabled := DataSet.FieldByName('bidamount').IsNull;
end;

procedure TfrmBidLogDEF.datFollowUpBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('why').AsString) = 0 then
  begin
    MessageDlg('Please enter a Comment.', mtError, [mbOK], 0);
    Abort;
  end;

  if DataSet.FieldByName('changeto').IsNull then
  begin
    MessageDlg('Please enter a Follow-Up Date.', mtError, [mbOK], 0);
    Abort;
  end;

  if Length(DataSet.FieldByName('Contact').AsString) = 0 then
  begin
    MessageDlg('Please enter a Contact.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmBidLogDEF.datFollowUpNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('datelogged').AsDateTime := Now;
  DataSet.FieldByName('userlogged').AsString := FUserID;
  DataSet.FieldByName('FollowUpSource').AsString := 'Cab';
  DataSet.FieldByName('JobID_New').AsInteger := FJobID;
  DataSet.FieldByName('JobID').AsString := JobNumPart(edJobNum.Text,edPart.Text);
  DataSet.FieldByName('fielda').Value := 'FollowUp';
end;

procedure TfrmBidLogDEF.datProductionProcessNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmBidLogDEF.edtBidAmountPropertiesChange(Sender: TObject);
begin
  if (datCabinets.State in [dsInsert, dsEdit]) then
  begin
    if (Length(edtProdBidAmount.Text) = 0) then
    begin
      datCabinets.FieldByName('BidBy').Clear;
    end
    else
    begin
      datCabinets.FieldByName('BidBy').AsString := FUserID;
    end;
    edtProdBidPricePerLF.Value := CalcBidPricePerLF(edtProdBidAmount.Value, edtProdBidLFbid.Value);
  end;
end;

procedure TfrmBidLogDEF.edtBidSubmittedPropertiesChange(Sender: TObject);
begin
  if (datCabinets.State in [dsInsert, dsEdit]) then
  begin
    if (Length(edtProdBidSubmitted.Text) = 0) then
    begin
      datCabinets.FieldByName('BidBy').Clear;
    end
    else
    begin
      datCabinets.FieldByName('BidBy').AsString := FUserID;
    end;
  end;
end;

procedure TfrmBidLogDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datFollowUp.State in [dsEdit, dsInsert]) or
      (datProductionProcess.State in [dsEdit, dsInsert]) or
        (datCustomTeamLog.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtInformation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datFollowUp.Post;
      datProductionProcess.Post;
      datCustomTeamLog.Post;
      datJobInfo.Post;
    end
    else
    begin
      datFollowUp.Cancel;
      datProductionProcess.Cancel;
      datCustomTeamLog.Cancel;
      datJobInfo.Cancel;
    end;
  end;
end;

procedure TfrmBidLogDEF.FormShow(Sender: TObject);
begin
  Toolbar1.SetFocus;

  tvFollowUps.DataController.Filter.BeginUpdate;
  try
    tvFollowUps.DataController.Filter.Root.AddItem(tvFollowUpsFollowUpSource, foEqual, 'Cab','Cab');
  finally
    tvFollowUps.DataController.Filter.Active := True;
    tvFollowUps.DataController.Filter.EndUpdate;
  end;
  SetProductLineRole(FUserID);
  GetAllData;
end;

procedure TfrmBidLogDEF.GetAllData;
begin
  GetProductionProcess(FJobID);
  GetJobInfo(FJobID);
  GetCabinets(FJobID);
  GetJobContacts(FJobID);
  GetCustomTeamLog(FJobID);
  GetFollowUps(FJobID);
  GetProductLineSummary(FJobID);
  GetLookups;
  edtProdBidPricePerLF.Value := CalcBidPricePerLF(datCabinets.FieldByName('BidAmount').AsFloat,datCustomTeamLog.FieldByName('LFbid').AsFloat);
end;

procedure TfrmBidLogDEF.GetCabinets(const aJobID: integer);
begin
  datCabinets.Close;
  datCabinets.Parameters.ParamByName('JobID').Value := aJobID;
  datCabinets.Open;
end;

procedure TfrmBidLogDEF.GetCustomTeamLog(const aJobID: integer);
begin
  datCustomTeamLog.Close;
  datCustomTeamLog.Parameters.ParamByName('JobID').Value := aJobID;
  datCustomTeamLog.Open;
end;

procedure TfrmBidLogDEF.GetFollowUps(const aJobID: integer);
begin
  datFollowUp.Close;
  datFollowUp.Parameters.ParamByName('JobID').Value := aJobID;
  datFollowUp.Open;
end;

procedure TfrmBidLogDEF.GetJobContacts(const aJobID: Integer);
begin
  qryJobContacts.Close;
  qryJobContacts.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobContacts.Open;
end;

procedure TfrmBidLogDEF.GetJobInfo(const aJobID: integer);
begin
  datJobInfo.Close;
  datJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
  datJobInfo.Open;
  FContractorID := datJobInfo.FieldByName('ContractorID').AsInteger;
end;

procedure TfrmBidLogDEF.GetLookups;
begin
  qryStages.Close;
  qryStages.Open;

  qryActionTaken.Close;
  qryActionTaken.Open;

  qryArchitects.Close;
  qryArchitects.Open;

  qryDesigners.Close;
  qryDesigners.Open;

  qryProjectList.Close;
  qryProjectList.Parameters.ParamByName('ContractorID').Value := FContractorID;
  qryProjectList.Open;
end;

procedure TfrmBidLogDEF.GetProductionProcess(const aJobID: integer);
begin
  datProductionProcess.Close;
  datProductionProcess.Parameters.ParamByName('JobID').Value := aJobID;
  datProductionProcess.Open;
end;

procedure TfrmBidLogDEF.GetProductLineSummary(const aJobID: integer);
begin
  spViewProductLines.Close;
  spViewProductLines.Parameters.ParamByName('@JobID').Value := aJobID;
  spViewProductLines.Parameters.ParamByName('@HideBlank').Value := 0;
  spViewProductLines.Open;
end;

procedure TfrmBidLogDEF.tvFollowUpsCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
      (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmBidLogDEF.tvFollowUpsColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmBidLogDEF.tvFollowUpsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmBidLogDEF.tvFollowUpsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  tvFollowUps.OptionsView.DataRowHeight := 0;
  if sender.Controller.SelectedRecordCount <> 0 then AAllow:= False;
  if (tvFollowUps.Controller.SelectedRecordCount = 0) and (AItem = tvFollowUpsComments) then
    tvFollowUps.OptionsView.DataRowHeight := 75;
end;

procedure TfrmBidLogDEF.tvFollowUpsEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmBidLogDEF.tvJobContactsDblClick(Sender: TObject);
var
  iRecordID: Integer;
  sRole, sContactID: String;
  frmJobContactList: TfrmJobContactList;
  SelectedContactID: Integer;
begin
  inherited;
  Screen.Cursor := crHourglass;
  iRecordID := tvJobContacts.Controller.SelectedRecords[0].RecordIndex;
  sRole := VarToStr(tvJobContacts.DataController.GetValue(iRecordID,
    tvJobContactsRoleType.Index));
  sContactID := VarToStr(tvJobContacts.DataController.GetValue(iRecordID,
    tvJobContactsID.Index));

  frmJobContactList := TfrmJobContactList.Create(Self);
  try
    frmJobContactList.JobID := FJobID;
    frmJobContactList.Role := sRole;
    frmJobContactList.UserID := UserID;
    frmJobContactList.SelectedContactID := StrToIntDef(sContactID, 0);
    frmJobContactList.ShowModal;
  finally
    frmJobContactList.Release;
    Screen.Cursor := crDefault;
    if SelectedContactID <> -1 then
    begin
      GetJobContacts(FJobID);
    end;
  end;
end;

procedure TfrmBidLogDEF.tvJobContactsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvJobContactsEmail then AAllow := True;
end;

function TfrmBidLogDEF.JobNumPart(const aJobNum, aPart: String): String;
begin
  Result := '';
  if Length(aPart) > 0 then
    Result := aJobNum+'-'+aPart
  else
    Result := aJobNum;
end;

procedure TfrmBidLogDEF.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmBidLogDEF.SetProductLineRole(const aUserID: String);
begin
  IsSales := True;
  IsSupervisor := True;

  IsSales := False;
  IsSupervisor := False;

  qryProductLineRole.Close;
  qryProductLineRole.Parameters.ParamByName('UserID').Value := aUserID;
  qryProductLineRole.Open;
  if qryProductLineRole.RecordCount = 1 then
  begin
    IsSupervisor := qryProductLineRole.FieldByName('ProductLineRole').AsString = 'IsSupervisor';
    IsSales := qryProductLineRole.FieldByName('ProductLineRole').AsString = 'IsSales';
  end;
  qryProductLineRole.Close;
  btnAdmin.Enabled := IsSupervisor;
end;

procedure TfrmBidLogDEF.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmBidLogDEF.btnAdminClick(Sender: TObject);
begin
  cbArchitectID.Enabled := btnAdmin.Down;
  cbDesignerID.Enabled := btnAdmin.Down;
end;

procedure TfrmBidLogDEF.btnArcitectClick(Sender: TObject);
begin
  Screen.Cursor := crHourglass;

  if datJobInfo.FieldByName('ArchitectID').AsInteger = 0 then
  begin
    MessageDlg('No Architect assigned to this Job.', mtInformation, [mbOK], 0);
  end
  else
  begin
    try
      if frmLeadsDataEntry = nil then
        Application.CreateForm(TfrmLeadsDataEntry, frmLeadsDataEntry);

      with frmLeadsDataEntry do
      begin
        frmLeadsDataEntry.sSentContractor := cbArchitectID.Text;
        frmLeadsDataEntry.iContractorID := datJobInfo.FieldByName('ArchitectID').AsInteger;
        frmLeadsDataEntry.sCaller := 'BIDLOG';
        frmLeadsDataEntry.AsBusiness := 'Architect';
        frmLeadsDataEntry.ProductLine := 'Cabinets';
        frmLeadsDataEntry.ShowModal;
      end;
    finally
      FreeAndNil(frmLeadsDataEntry);
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmBidLogDEF.btnCloseBidClick(Sender: TObject);
begin
  Screen.Cursor := crSQLWait;
  try
    if frmClosePDBid = nil then
      Application.CreateForm(TfrmClosePDBid, frmClosePDBid);

    with frmClosePDBid do
    begin
      frmClosePDBid.sJobID   := IntToStr(FJobID);
      frmClosePDBid.ShowModal;
      end;
  finally
    FreeAndNil(frmClosePDBid);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmBidLogDEF.btnCloseOutClick(Sender: TObject);
var
  frmCloseOut: TfrmCloseOut;
begin
  Screen.Cursor := crHourglass;
  btnPost.Click;
  frmCloseOut := TfrmCloseOut.Create(Self);
  try
    frmCloseOut.JobID := FJobID;
    frmCloseOut.ShowCabinets := True;
    frmCloseOut.ShowAppliance := False;
    frmCloseOut.ShowCounterTop := False;
    frmCloseOut.ShowFloor := False;
    frmCloseOut.ShowTile := False;
    frmCloseOut.ShowWood := False;
    frmCloseOut.ShowCarpet := False;
    frmCloseOut.ShowDesign := False;
    frmCloseOut.ShowWindow := False;
    frmCloseOut.AccountManager :=False;
    frmCloseOut.UserID := FUserID;
    frmCloseOut.IsAdmin := IsSupervisor;
    frmCloseOut.ShowModal;
  finally
    frmCloseOut.Release;
    GetAllData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmBidLogDEF.btnContractorClick(Sender: TObject);
var
  sProductLine: String;
begin
  Screen.Cursor := crHourglass;
  if datJobInfo.FieldByName('ContractorID').AsInteger = 0 then
  begin
    MessageDlg('No Contractor assigned to this Job.', mtInformation, [mbOK], 0);
  end
  else
  begin
    try
      if frmLeadsDataEntry = nil then Application.CreateForm(TfrmLeadsDataEntry, frmLeadsDataEntry);

      with frmLeadsDataEntry do
      begin
        frmLeadsDataEntry.SelectedContractor := edtContractor.Text;
        frmLeadsDataEntry.iContractorID := datJobInfo.FieldByName('ContractorID').AsInteger;
        frmLeadsDataEntry.sContractor := edtContractor.Text;
        frmLeadsDataEntry.ProductLine := 'Cabinets';
        frmLeadsDataEntry.AsBusiness := 'Contractor';
        frmLeadsDataEntry.ShowModal;
      end;
    finally
      FreeAndNil(frmLeadsDataEntry);
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmBidLogDEF.btnDesignerClick(Sender: TObject);
var
  sProductLine: String;
begin
  Screen.Cursor := crHourglass;

  if datJobInfo.FieldByName('DesignerID').AsInteger = 0 then
  begin
    MessageDlg('No Designer assigned to this Job.', mtInformation, [mbOK], 0);
  end
  else
  begin
    try
      if frmLeadsDataEntry = nil then
        Application.CreateForm(TfrmLeadsDataEntry, frmLeadsDataEntry);

      with frmLeadsDataEntry do
      begin
        frmLeadsDataEntry.sSentContractor := cbDesignerID.Text;
        frmLeadsDataEntry.iContractorID := datJobInfo.FieldByName('DesignerID').AsInteger;
        frmLeadsDataEntry.sCaller := 'BIDLOG';
        frmLeadsDataEntry.AsBusiness := 'Designer';
        frmLeadsDataEntry.ProductLine := 'Cabinets';
        frmLeadsDataEntry.ShowModal;
      end;
    finally
      FreeAndNil(frmLeadsDataEntry);
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmBidLogDEF.btnJobFolderLinkClick(Sender: TObject);
begin
  ShellExecute(Handle, 'open', PChar(datJobInfo.FieldByName('JobFolderLink').AsString), nil, nil, SW_SHOWNORMAL);
end;

function TfrmBidLogDEF.CalcBidPricePerLF(const aPrice, aLF: real): real;
begin
  Result := 0;
  if (aLF = 0) or (aPrice = 0) then
  else
    Result := aPrice / aLF;
end;

procedure TfrmBidLogDEF.Clear1Click(Sender: TObject);
var
  iRecordID: Integer;
  sRole: String;
begin
  iRecordID := tvJobContacts.Controller.SelectedRecords[0].RecordIndex;
  sRole := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsRoleType.Index));
  UpdateJobRole(sRole, FJobID);
  GetJobContacts(FJobID);
end;

procedure TfrmBidLogDEF.tvPLSummaryProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  ProductLine := VarToStr(ARecord.Values[AItem.Index]);
  if (ContainsText(ProductLine, 'Manager')) then aStyle := gasBinder.styAccountManager;
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := gasBinder.styDesign;
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := gasBinder.styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := gasBinder.stySolidSurface;
  if (ContainsText(ProductLine, 'Floor')) then AStyle := gasBinder.styFlooring;
  if (ContainsText(ProductLine, 'Tile')) then AStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := gasBinder.styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := gasBinder.styAppliance;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := gasBinder.styWindow;
end;

procedure TfrmBidLogDEF.UpdateJobRole(const aRole: String;
  const aJobID: Integer);
var
  SQL: String;
begin
  SQL := 'UPDATE PCJobData SET Role_' + StringReplace(aRole, ' ', '_',
    [rfReplaceAll]) + ' = NULL WHERE ID = ' + IntToStr(aJobID);

  updJobRole.CommandText := SQL;
  updJobRole.Execute;
end;

end.
