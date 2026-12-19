unit ufrmMissingGFCComments;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, dxSkinsCore, cxControls, cxContainer, cxEdit, cxTextEdit, cxMemo,
  cxDBEdit, ExtCtrls, ToolWin, ComCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, JvExControls, JvGradient, DB, ADODB, cxMaskEdit,
  cxDropDownEdit, cxCalendar, StdCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  cxCheckBox, cxHyperLinkEdit, cxCurrencyEdit, cxLabel, cxDBLabel,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, cxDBLookupComboBox,
  dxScrollbarAnnotations;

type
  TfrmMissingGFCComments = class(TPCTSecureForm)
    qryMissingGFC: TADOQuery;
    dsMissingGFC: TDataSource;
    Label25: TLabel;
    dsJobInfo: TDataSource;
    qryJobInfo: TADOQuery;
    pnlContactFollowUp: TPanel;
    pnlFollowUp: TJvCaptionPanel;
    pnlStages: TPanel;
    pnlPrelimDesign: TJvCaptionPanel;
    Label7: TLabel;
    Label6: TLabel;
    dbPrelimAppliances: TcxDBDateEdit;
    dbPrelimDrawings: TcxDBDateEdit;
    pnlFinalDesign: TJvCaptionPanel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    dbBlackBook: TcxDBDateEdit;
    dbAppSpecs: TcxDBDateEdit;
    dbCounters: TcxDBDateEdit;
    dbSinkSpecs: TcxDBDateEdit;
    dbCustMatPrice: TcxDBDateEdit;
    dbCustomApps: TcxDBDateEdit;
    dbCustFinishPrice: TcxDBDateEdit;
    dbCabSelect: TcxDBDateEdit;
    pnlFinalApproved: TJvCaptionPanel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    dbFinalMeasure: TcxDBDateEdit;
    dbSiteConcerns: TcxDBDateEdit;
    dbFinalDraw: TcxDBDateEdit;
    dbDeposits: TcxDBDateEdit;
    dbFinalContract: TcxDBDateEdit;
    dbCustSuppliedMat: TcxDBDateEdit;
    dbCustFinishApprove: TcxDBDateEdit;
    cxGrid2: TcxGrid;
    gvFollowupForecast: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    qryContacts: TADOQuery;
    dsContacts: TDataSource;
    qryfollowup: TADOQuery;
    dsFollowup: TDataSource;
    gvFollowupForecastJobNum: TcxGridDBColumn;
    gvFollowupForecastPart: TcxGridDBColumn;
    gvFollowupForecastdatelogged: TcxGridDBColumn;
    gvFollowupForecastuserlogged: TcxGridDBColumn;
    gvFollowupForecastcontact: TcxGridDBColumn;
    gvFollowupForecastwhy: TcxGridDBColumn;
    gvFollowupForecastchangeto: TcxGridDBColumn;
    cbCustFinishPrice: TcxDBCheckBox;
    cbCustMatPrice: TcxDBCheckBox;
    cbCustomApps: TcxDBCheckBox;
    cbSiteConcerns: TcxDBCheckBox;
    cbCustFinishApprove: TcxDBCheckBox;
    cbCustSuppliedMat: TcxDBCheckBox;
    qryCustomteamlog: TADOQuery;
    dsCustomTeamlog: TDataSource;
    pnlContacts: TJvCaptionPanel;
    cbCounters: TcxDBCheckBox;
    cbSinkSpecs: TcxDBCheckBox;
    cbAppSpecs: TcxDBCheckBox;
    Label24: TLabel;
    dbSubmitFinal: TcxDBDateEdit;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cbPrelimAppliances: TcxDBCheckBox;
    dbDesignDeposit: TcxDBDateEdit;
    Label27: TLabel;
    cbDesignDeposit: TcxDBCheckBox;
    dbDepositInvoiced: TcxDBDateEdit;
    Label28: TLabel;
    gvFollowupForecastactiontaken: TcxGridDBColumn;
    qryActionTaken: TADOQuery;
    dsActionTaken: TDataSource;
    gvFollowupForecastFollowUpSource: TcxGridDBColumn;
    qryJobContacts: TADODataSet;
    dsJobContacts: TDataSource;
    pmClearContacts: TPopupMenu;
    Clear1: TMenuItem;
    updJobRole: TADOCommand;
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
    gvFollowupForecastProductType: TcxGridDBColumn;
    pnlJobInfo: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    lblTargetFinalizedAmount: TLabel;
    lblTargetGreenFolderComplete: TLabel;
    Label26: TLabel;
    lblTargetFinalizedLF: TLabel;
    edJobNum: TcxDBTextEdit;
    edContractor: TcxDBTextEdit;
    edJobName: TcxDBTextEdit;
    edJobLocation: TcxDBTextEdit;
    edPart: TcxDBTextEdit;
    edTargetFinalizedAmount: TcxDBCurrencyEdit;
    edTargetGreenFolderComplete: TcxDBDateEdit;
    dbCustomerExpected: TcxDBDateEdit;
    edTargetFinalizedLF: TcxDBTextEdit;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    btnContractor: TToolButton;
    ToolButton3: TToolButton;
    procedure FormShow(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure DisableNAs;
    procedure cbCustFinishPricePropertiesEditValueChanged(Sender: TObject);
    procedure gvFollowupForecastCanFocusRecord(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      var AAllow: Boolean);
    procedure gvFollowupForecastColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvFollowupForecastEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvFollowupForecastEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure qryfollowupAfterInsert(DataSet: TDataSet);
    procedure btnContractorClick(Sender: TObject);
    procedure edTargetGreenFolderCompletePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tvJobContactsDblClick(Sender: TObject);
    procedure tvJobContactsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure Clear1Click(Sender: TObject);
  private
    FCallingApp: String;
    { Private declarations }
    procedure GetJobContacts(const aJobID: integer);
    procedure UpdateJobRole(const aRole: String; const aJobID: integer);
    procedure SetCallingApp(const Value: String);
  public
    { Public declarations }
    sJobID : string;
    property CallingApp: String read FCallingApp write SetCallingApp;
  end;

var
  frmMissingGFCComments: TfrmMissingGFCComments;

implementation

uses
  udmLeads, ugasbinder, ufrmJobContactDEF, ufrmJobContactsForm, udmContacts,
  ufrmLeadsDataEntry, ufrmAvailableContacts, udmJobContacts, ufrmJobContactList;

{$R *.dfm}

procedure TfrmMissingGFCComments.btnPostClick(Sender: TObject);
begin
  inherited;
  if qryMissingGFC.state in [dsedit,dsinsert] then qryMissingGFC.Post;
  if qryJobInfo.state in [dsedit] then qryJobInfo.Post;
  if qryfollowup.state in [dsinsert] then
  begin
  with gvFollowupForecast.DataController do
  begin
      if VarToStr(GetValue(-1, gvFollowupForecastcontact.Index)) = '' then
      begin
        MessageDlg('Please fill in the ''Contact'' field before posting a new '
          +
          'follow-up record.', mtError, [mbOK], 0);
        exit;
      end
      else if VarToStr(GetValue(-1, gvFollowupForecastwhy.Index)) = '' then
      begin
        MessageDlg('Please fill in the ''Comments'' field before posting a new '
          +
          'follow-up record.', mtError, [mbOK], 0);
        exit;
      end
      else if VarToStr(GetValue(-1, gvFollowupForecastchangeto.Index)) = '' then
      begin
        MessageDlg('Please fill in the ''Follow-up Date'' field before posting a new '
          +
          'follow-up record.', mtError, [mbOK], 0);
        exit;
      end
      else if VarToStr(GetValue(-1, gvFollowupForecastactiontaken.Index)) = '' then
      begin
        MessageDlg('Please fill in the ''Action Taken'' field before posting a new '
          +
          'follow-up record.', mtError, [mbOK], 0);
        exit;
      end;
  end;

  qryCustomTeamlog.Edit;
  qryCustomTeamlog.FieldByName('NextFollowupDate').Value := gvFollowupForecast.DataController.GetValue(-1, gvFollowupForecastchangeto.Index); //post new last followup to customteamlog
  qryCustomTeamlog.Post;
  qryfollowup.Post;

  end;
  self.Close;
end;

procedure TfrmMissingGFCComments.cbCustFinishPricePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  DisableNAs;
end;

procedure TfrmMissingGFCComments.Clear1Click(Sender: TObject);
var
  iRecordID, FJobID : integer;
  sContactID, sRole: String;
begin
  inherited;
  iRecordID := tvJobContacts.Controller.SelectedRecords[0].RecordIndex;
  FJobID := StrToIntDef(VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsJobID.Index)),0);
  sRole := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsRoleType.Index));
  UpdateJobRole(sRole, FJobID);
  GetJobContacts(FJobID);
end;

procedure TfrmMissingGFCComments.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if btnPost.Enabled then
  begin
    if MessageDlg('You have new data that has not been posted to the database.'
      + #10 + #13 + 'Do you want to post this data now?',
      mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      btnPost.Click
    else
      btnCancel.Click;
  end;
end;

procedure TfrmMissingGFCComments.FormCreate(Sender: TObject);
begin
  FormRev := '1.0b';
  inherited;

end;

procedure TfrmMissingGFCComments.FormShow(Sender: TObject);
var
  iJobNum, iContractor, iBuyer, iOwner, iDesigner, iSuper : integer;
  sPart : string;
begin
  inherited;

  with qryJobInfo do
  begin
    Close;
    Parameters.ParamByName('JobID').Value := StrToInt(sJobID);
    Open;
    iJobNum := FieldByName('Jobnum').AsInteger;
    sPart := FieldByName('Part').AsString;
  end;

  with qrycustomteamlog do
  begin
    Close;
    Parameters.ParamByName('JobID').Value := StrToInt(sJobID);
    Open;
  end;

  with qryContacts do
  begin
    Close;
    Parameters.ParamByName('JobID').Value := sJobID;
    Open;
  end;

  with qryFollowUp do
  begin
    Close;
    Parameters.ParamByName('JobID').Value := sJobID;
    Open;
  end;

  with qryMissingGFC do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * FROM pcjobdata_Custom_Process WHERE JobID = '''+sJobID+''' ');
    Open;
    if recordcount < 1 then begin
    insert;
    FieldByName('JobID').Value := sJobID;
    end
    else edit;
  end;

  DisableNAs;
  with qryActionTaken do
  begin
    Close;
    Open;
  end;

  gvFollowupForecast.DataController.Filter.BeginUpdate;
  try
    gvFollowupForecast.DataController.Filter.Root.Clear;
    gvFollowupForecast.DataController.Filter.Root.AddItem
          (gvFollowupForecastFollowUpSource, foEqual, 'Cab','Cab');
  finally
    gvFollowupForecast.DataController.Filter.Active := True;
    gvFollowupForecast.DataController.Filter.EndUpdate;
  end;

  GetJobContacts(StrToIntDef(sJobID,0));
end;

procedure TfrmMissingGFCComments.GetJobContacts(const aJobID: integer);
begin
  qryJobContacts.Close;
  qryJobContacts.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobContacts.Open;
end;

procedure TfrmMissingGFCComments.gvFollowupForecastCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
   if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
    (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmMissingGFCComments.gvFollowupForecastColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmMissingGFCComments.gvFollowupForecastEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if ((gvFollowupForecast.Controller.FocusedRowIndex = -1) and (AItem <>
    gvFollowupForecastdatelogged) and (AItem <> gvFollowupForecastuserlogged)) then
    AAllow := True
  else
    AAllow := False;
end;

procedure TfrmMissingGFCComments.gvFollowupForecastEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
    Abort;
end;

procedure TfrmMissingGFCComments.qryfollowupAfterInsert(DataSet: TDataSet);
var sJobNumFull : string;
begin
  inherited;
  sJobNumFull := edJobNum.Text;
  if edPart.Text <> '' then sJobNumFull := sJobNumFull+'-'+edPart.Text;

  with DataSet do
  begin
    FieldByName('Datelogged').Value := Now;
    FieldByName('userlogged').Value := gasBinder.UserID;
    FieldByName('Fielda').Value := 'FollowUp';
    FieldByName('JobID_New').Value := sJobID;
    FieldByName('JobID').Value := sJobNumFull;
    FieldByName('FollowUpSource').Value := 'PCT';
    if FCallingApp = 'New Bid Log' then
      FieldByName('ProductType').Value := 'General Bid';
    if (FCallingApp = 'Weekly Sales Forecast') or (FCallingApp = 'Delivery') then
      FieldByName('ProductType').Value := 'Cabinets';
  end;
end;

procedure TfrmMissingGFCComments.SetCallingApp(const Value: String);
begin
  FCallingApp := Value;
end;

procedure TfrmMissingGFCComments.tvJobContactsDblClick(Sender: TObject);
var
  iRecordID, FJobID : integer;
  sRole, sContactID: String;
  frmJobContactList : TfrmJobContactList;
  SelectedContactID: integer;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  iRecordID := tvJobContacts.Controller.SelectedRecords[0].RecordIndex;
  sRole := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsRoleType.Index));
  sContactID := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsID.Index));

  FJobID := StrToIntDef(sJobID,0);
  frmJobContactList := TfrmJobContactList.Create(self);
  try
    frmJobContactList.JobID := FJobID;
    frmJobContactList.Role := sRole;
    frmJobContactList.UserID := gasBinder.UserID;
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

procedure TfrmMissingGFCComments.tvJobContactsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvJobContactsEmail then  AAllow := True;
end;

procedure TfrmMissingGFCComments.UpdateJobRole(const aRole: String;
  const aJobID: integer);
var
  SQL : String;
begin
  SQL :=
    'UPDATE PCJobData SET Role_'+StringReplace(aRole,' ','_',[rfReplaceAll])+' = NULL WHERE ID = '+IntToStr(aJobID);

  updJobRole.CommandText := SQL;
  updJobRole.Execute;
end;

procedure TfrmMissingGFCComments.btnContractorClick(Sender: TObject);
var
  sTempJobID : string;
begin
  inherited;
  Screen.Cursor := crHourglass;
  try
    if frmLeadsDataEntry = nil then
      Application.CreateForm(TfrmLeadsDataEntry, frmLeadsDataEntry);

    with frmLeadsDataEntry do
    begin
      frmLeadsDataEntry.sSentContractor := edContractor.Text;
      frmLeadsDataEntry.iContractorID := qryJobInfo.FieldByName('ContractorID').AsInteger;
      frmLeadsDataEntry.sCaller := 'BIDLOG';
      frmLeadsDataEntry.ShowModal;
    end; // withlesForm.ShowModal;
  finally
    FreeAndNil(frmLeadsDataEntry);
  end;
  Screen.Cursor := crArrow;
end;

procedure TfrmMissingGFCComments.btnCancelClick(Sender: TObject);
begin
  inherited;
  if qryMissingGFC.state in [dsedit,dsinsert] then qryMissingGFC.Cancel;
  self.Close;
end;

procedure TfrmMissingGFCComments.DisableNAs;
begin
  inherited;

  if cbPrelimAppliances.Checked then dbPrelimAppliances.Enabled := False else dbPrelimAppliances.Enabled := True;

  if cbAppSpecs.Checked then dbAppSpecs.Enabled := False else dbAppSpecs.Enabled := True;
  if cbSinkSpecs.Checked then dbSinkSpecs.Enabled := False else dbSinkSpecs.Enabled := True;
  if cbCounters.Checked then dbCounters.Enabled := False else dbCounters.Enabled := True;

  if cbCustFinishPrice.Checked then dbCustFinishPrice.Enabled := False else dbCustFinishPrice.Enabled := True;
  if cbCustMatPrice.Checked then dbCustMatPrice.Enabled := False else dbCustMatPrice.Enabled := True;
  if cbCustomApps.Checked then dbCustomApps.Enabled := False else dbCustomApps.Enabled := True;
  if cbSiteConcerns.Checked then dbSiteConcerns.Enabled := False else dbSiteConcerns.Enabled := True;
  if cbCustFinishApprove.Checked then dbCustFinishApprove.Enabled := False else dbCustFinishApprove.Enabled := True;
  if cbCustSuppliedMat.Checked then dbCustSuppliedMat.Enabled := False else dbCustSuppliedMat.Enabled := True;
end;

procedure TfrmMissingGFCComments.edTargetGreenFolderCompletePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  dbCustomerExpected.Date := edTargetGreenFolderComplete.Date+56;
end;

end.
