unit ufrmBidDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, ToolWin, dxSkinsCore,
  cxGraphics, cxDBEdit, cxMaskEdit, cxDropDownEdit, cxTextEdit, cxMemo, cxControls,
  cxContainer, cxEdit, StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxLabel, cxCalendar, cxCurrencyEdit, cxStyles, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, DB, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, cxLookAndFeelPainters, cxButtons, cxHyperLinkEdit,
  JvExForms, JvScrollBox, cxCheckBox, ADODB, cxLookAndFeels, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, System.Actions, Vcl.ActnList,
  dxScrollbarAnnotations, cxImageComboBox, System.UITypes, Vcl.AppEvnts;

type
  TfrmBidDEF = class(TPCTSecureForm)
    pblJobInfo: TJvCaptionPanel;
    pnlBidFollowUp: TJvCaptionPanel;
    grdFollowUp: TcxGrid;
    gvFollowup: TcxGridDBTableView;
    gvFollowupLogin_Date: TcxGridDBColumn;
    gvFollowupUser_Name: TcxGridDBColumn;
    gvFollowupContact: TcxGridDBColumn;
    gvFollowupComments: TcxGridDBColumn;
    gvFollowupFollowUp_Date: TcxGridDBColumn;
    grdFollowUpLevel1: TcxGridLevel;
    gbJobInfo: TGroupBox;
    lbljobnum: TLabel;
    lblpart: TLabel;
    lblJobOwner: TLabel;
    lblBuyer: TLabel;
    lblSalesRep: TLabel;
    edOwner: TcxDBTextEdit;
    edBuyer: TcxDBTextEdit;
    edSalesRep: TcxDBTextEdit;
    gbjobsiteinfo: TGroupBox;
    lblcity: TLabel;
    lblstate: TLabel;
    lblzip: TLabel;
    lblsuitepobox: TLabel;
    lblstreetname: TLabel;
    lblstreetnum: TLabel;
    edStreetNum: TcxDBTextEdit;
    edCity: TcxDBTextEdit;
    edState: TcxDBTextEdit;
    edZip: TcxDBTextEdit;
    edSuitePOBox: TcxDBTextEdit;
    edStreetName: TcxDBTextEdit;
    edJobNum: TcxDBTextEdit;
    cbPart: TcxDBTextEdit;
    lbljobname: TLabel;
    edjobname: TcxDBTextEdit;
    pnlContacts: TJvCaptionPanel;
    JvScrollBox1: TJvScrollBox;
    spProductionDaysBetween: TADOStoredProc;
    spSendSQLEmail: TADOStoredProc;
    pnlProposal: TJvCaptionPanel;
    Label5: TLabel;
    Label6: TLabel;
    Label8: TLabel;
    lblBidType: TLabel;
    lblClosetAmt: TLabel;
    lblClosetYN: TLabel;
    edBidAmount: TcxDBCurrencyEdit;
    cbBidDate: TcxDBDateEdit;
    edBidLF: TcxDBTextEdit;
    cbbidlogtype: TcxDBComboBox;
    edCBAmount: TcxDBCurrencyEdit;
    cbClosetBid: TcxDBComboBox;
    GroupBox1: TGroupBox;
    cbMarkets: TcxDBComboBox;
    cbJobStatus: TcxDBComboBox;
    cbContJobStatus: TcxDBComboBox;
    Label12: TLabel;
    Label11: TLabel;
    Label7: TLabel;
    lblMarket: TLabel;
    Label20: TLabel;
    Label4: TLabel;
    Label3: TLabel;
    lblcontractor: TLabel;
    lblBidComments: TLabel;
    memoComments: TcxDBMemo;
    lcArchitect: TcxDBLookupComboBox;
    lcDesigner: TcxDBLookupComboBox;
    dbShowroomLastVisit: TcxDBDateEdit;
    edContractor: TcxDBTextEdit;
    dbCustomerExpected: TcxDBDateEdit;
    Label9: TLabel;
    qryArchitect: TADOQuery;
    dsArchitect: TDataSource;
    qryDesigner: TADOQuery;
    dsDesigner: TDataSource;
    edCabinetBudget: TcxDBCurrencyEdit;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    gvFollowupActionTaken: TcxGridDBColumn;
    qryActionTaken: TADOQuery;
    dsActionTaken: TDataSource;
    gvFollowupFollowUpSource: TcxGridDBColumn;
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
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    btnContractor: TToolButton;
    ToolButton5: TToolButton;
    btnReassignSalesRep: TToolButton;
    splAppliance: TToolButton;
    btnAppliance: TToolButton;
    btnCloseBid: TcxButton;
    cbApplianceRequestBid: TcxDBImageComboBox;
    Label1: TLabel;
    mReasonApplianceNotRequested: TcxDBMemo;
    Label2: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure btnCloseQualifyingClick(Sender: TObject);
    procedure btnCloseBidClick(Sender: TObject);
    procedure btnContractorClick(Sender: TObject);
    procedure gvFollowupColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvFollowupEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvFollowupEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvFollowupCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    function NullDate(varValue: Variant): string;
    procedure btnReassignSalesRepClick(Sender: TObject);
    function VarNullToString(varValue: Variant): string;
    procedure UpdateContacts;
    procedure dbCustomerExpectedPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure gvFollowupFollowUp_DatePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure SendEmail;
    procedure FindCurrentDates;
    procedure SendSQLEmail(sRecipients: String; slBody, slAttachments: TStringList;
      sSubject: String);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure tvJobContactsDblClick(Sender: TObject);
    procedure tvJobContactsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure Clear1Click(Sender: TObject);
//    procedure PostMasterChangelog;
  private
    FCallingApp: String;
    { Private declarations }
    procedure GetJobContacts(const aJobID: integer);
    procedure UpdateJobRole(const aRole: String; const aJobID: integer); overload;
    procedure SetCallingApp(const Value: String);
  public
    { Public declarations }
    bLoadingData: Boolean;
    sAction, sJobID, sJobNum, sPart, sJobNumFull, sJobStage, sCaller, sNewReady,
    sReady, sNewStart, sStart, sNewDelivery, sDelivery, sNewInstall, sInstall,
    sCalcMfg,  sCalcSite, sToday, sSRDisplay, sCDDisplay, sPLDisplay,
    sContractor, sBuyer, sOwner, sDesigner, sJobSuper, sGrid, sContactID,
    sSentContractor, sSiteReady, sFollowUp, sClass, sCustomerDate, sFinalized,
    sNewMfg, sOldMfgStart, sOldReady, sOldDelivery, sOldInstall, sContractorID,
    sServices : string;
    dCDDisplay, dPLDisplay, dAutoDelivery, dAutoInstall : TDateTime;
    dtLastChangeDate, dtNewDateOut, dtOldSiteReady, dtCustomer: TDateTime;
    bChanged, bEmail: Boolean;
    sCount, sCount2: string;
    procedure LoadDates;
    property CallingApp: String read FCallingApp write SetCallingApp;
  end;

var
  frmBidDEF: TfrmBidDEF;

implementation

uses
  udmSalesDEF, ufrmSiteReady, ufrmJobContactsForm, ufrmCloseQualifying,
  ufrmCloseBid, ufrmLeadsDataEntry, ufrmBidChangelog, pctUserClass,
  ufrmJobContactDEF, udmContacts, uGasBinder, udmGasBinder,
  ufrmAvailableContacts, udmJobContacts, ufrmJobContactList;

{$R *.dfm}

procedure TfrmBidDEF.acCancelExecute(Sender: TObject);
begin
  inherited;
  dmSalesDEF.qryGrid.Cancel;
  dmSalesDEF.qryFollowup.Cancel;
end;

procedure TfrmBidDEF.acSaveExecute(Sender: TObject);
begin
  inherited;
  ToolBar1.SetFocus;
  if dmSalesDEF.qryFollowup.State in [dsEdit,dsInsert] then
  begin

  with gvFollowup.DataController do
      begin
        if VarToStr(GetValue(-1, gvFollowupContact.Index)) = '' then
        begin
          MessageDlg('Please fill in the ''Contact'' field before posting a date change record.', mtError, [mbOK], 0);
          exit;
        end
        else if VarToStr(GetValue(-1, gvFollowupComments.Index)) = ''
          then
        begin
          MessageDlg('Please fill in the ''Comments'' field before posting a date change record.', mtError, [mbOK], 0);
          exit;
        end
        else if (VarToStr(GetValue(-1, gvFollowupActionTaken.Index)) = '') then
        begin
          MessageDlg('Please fill in the ''Action Taken'' field before posting a date change record.', mtError, [mbOK], 0);
          exit;
        end
        else if (VarToStr(GetValue(-1, gvFollowupFollowUp_Date.Index)) = '') then
        begin
          MessageDlg('Please fill in the ''Follow-Up Date'' field before posting a date change record.', mtError, [mbOK], 0);
          exit;
        end
      end;

  end;

  if dmSalesDEF.qryGrid.State in [dsEdit] then dmSalesDEF.qryGrid.Post;

  if dmSalesDEF.qryFollowup.State in [dsEdit,dsInsert] then
  begin
    with dmSalesDEF.qryFollowup do
    begin
     CallingApp := 'New Bid Log';
     FieldValues['JobID']:= sJobNumFull;
     FieldValues['ChageFrom']  := dtLastChangeDate;
     Post;
    end;
  end;
end;

procedure TfrmBidDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  inherited;
  if (dmSalesDEF.qryGrid.Active) then
    begin
      acSave.Enabled := (dmSalesDEF.qryGrid.State in [dsEdit, dsInsert]) or (dmSalesDEF.qryFollowup.State in [dsEdit, dsInsert]);
      acCancel.Enabled := (dmSalesDEF.qryGrid.State in [dsEdit, dsInsert]) or (dmSalesDEF.qryFollowup.State in [dsEdit, dsInsert]);
    end;
end;

procedure TfrmBidDEF.btnCloseBidClick(Sender: TObject);
begin
  inherited;

  try
    if frmCloseBid = nil then
      Application.CreateForm(TfrmCloseBid, frmCloseBid);
    frmCloseBid.JobID := StrToIntDef(sJobID,0);
    frmCloseBid.ShowModal
  finally
    FreeAndNil(frmCloseBid);
  end // try/finally
end;

procedure TfrmBidDEF.btnCloseQualifyingClick(Sender: TObject);
begin
  inherited;

  try
    if frmCloseQualifying = nil then
      Application.CreateForm(TfrmCloseQualifying, frmCloseQualifying);
    frmCloseQualifying.ShowModal
  finally
    FreeAndNil(frmCloseQualifying);
  end // try/finally
end;

procedure TfrmBidDEF.btnContractorClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourglass;
  if Length(self.sContractorID) = 0 then
  begin
    MessageDlg('No Contractor assigned to this Job.', mtInformation, [mbOK], 0);
  end
  else
  begin
    try
        if frmLeadsDataEntry = nil then
          Application.CreateForm(TfrmLeadsDataEntry, frmLeadsDataEntry);

        with frmLeadsDataEntry do
        begin
          frmLeadsDataEntry.sSentContractor := edContractor.Text;
          frmLeadsDataEntry.iContractorID := StrToInt(self.sContractorID);
          frmLeadsDataEntry.sCaller := 'BIDLOG';
          frmLeadsDataEntry.AsBusiness := 'Contractor';
          frmLeadsDataEntry.ShowModal;
        end;
      finally
        FreeAndNil(frmLeadsDataEntry);
      end;
    end;

  Screen.Cursor := crArrow;
end;

procedure TfrmBidDEF.btnPostClick(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;
  //require comments and followup date to have entries prior to post
  gvFollowup.Controller.SelectCells(gvFollowupLogin_Date, gvFollowupLogin_Date,
    -1, -1);
  if (dmSalesDEF.qryFollowUP.State = dsInsert) or (dmSalesDEF.qryFollowUP.State
    = dsEdit) then
  begin
    with gvFollowup.DataController do
    begin
      if VarToStr(GetValue(-1, gvFollowupComments.Index)) = '' then
      begin
        MessageDlg('Please fill in the ''Comments'' field before posting a new '
          +
          'follow-up record.', mtError, [mbOK], 0);
        exit;
      end
      else if VarToStr(GetValue(-1, gvFollowupFollowUp_Date.Index)) = '' then
      begin
        MessageDlg('Please fill in the ''Follow-up Date'' field before posting a new '
          +
          'follow-up record.', mtError, [mbOK], 0);
        exit;
      end;
    end;
  end;


  with dmSalesDEF.qryGrid do
  begin
    if (dmSalesDEF.qryFollowUP.State = dsInsert) then
    begin
      if (State <> dsEdit) and (State <> dsInsert) then Edit;
      FieldValues['nextfollowupdate'] :=
        dmSalesDEF.qryFollowup.FieldByName('ChangeTo').AsDateTime;
    end;
    if (State = dsEdit) or (State = dsInsert) then
    begin
      if bChanged then
      begin
        edit;
      end;
      Post;
    end;
  end; // with

  with dmSalesDEF.qryFollowUP do
  begin
    if (State = dsEdit) or (State = dsInsert) then Post;
  end;

  LoadDates;

  with dmContacts.qryContractor do
  begin
    if (State = dsInsert) or (State = dsEdit) then Post;
  end;
  with dmContacts.qryOwner do
  begin
    if (State = dsInsert) or (State = dsEdit) then Post;
  end;
  with dmContacts.qryBuyer do
  begin
    if (State = dsInsert) or (State = dsEdit) then Post;
  end;
  with dmContacts.qryDesigner do
  begin
    if (State = dsInsert) or (State = dsEdit) then Post;
  end;
  Toolbar1.SetFocus;
end;

procedure TfrmBidDEF.dbCustomerExpectedPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  sCustomerDate := DisplayValue;
  bChanged := True;
end;

procedure TfrmBidDEF.LoadDates;
begin
  inherited;
  with dmSalesDEF.qryDates do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM BidLog WHERE ID = ''' + self.sJobID + ''' ');
    Open;
  end;
end;

procedure TfrmBidDEF.FormClose(Sender: TObject; var Action: TCloseAction);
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

procedure TfrmBidDEF.FormCreate(Sender: TObject);
begin
  FormRev := '1.2w';
  inherited;
  bLoadingData := True;
end;

procedure TfrmBidDEF.FormShow(Sender: TObject);
begin
  inherited;
  ToolBar1.SetFocus;

  btnAppliance.Visible := False;
  splAppliance.Visible := False;

//  btnAppliance.Enabled := FApplianceID <> 0;
//  splAppliance.Visible := FApplianceID <> 0;

  pnlBidFollowUp.Visible := True;

  if sCaller = 'Contractor' then btnContractor.Enabled := False;

  FindCurrentDates;

//  UpdateDates;

  with dmSalesDEF.qryGrid do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM BidLog WHERE ID = ''' + self.sJobID + ''' ');
    Open;
    dtLastChangeDate := StrToDate(NullDate(FieldValues['nextfollowupdate']));        // and (fieldvalues['Nextfollowupdate'] <> '')
    sJobStage := VarNullToString(FieldValues['JobStage']);
    sFinalized := VarNullToString(FieldValues['Finalized_Sales']);
    sContractorID := VarNullToString(FieldValues['ContractorID']);
    GetJobContacts(FieldByName('ID').AsInteger);
  end;

  with dmSalesDEF.qryDates do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM BidLog WHERE ID = ''' + self.sJobID + ''' ');
    Open;
  end;

  sJobNum := edJobNum.Text;
  sPart := cbPart.Text;

  if sPart <> '' then
    sJobNumFull := sJobNum + '-' + sPart
  else
    sJobNumFull := sJobNum;

  with dmSalesDEF.qryFollowUP do
  begin
    Close;
    SQL.Clear;
    SQL.Add(
        'SELECT ChangeLog.* '+
        'FROM PCJobData '+
        'RIGHT OUTER JOIN ChangeLog ON PCJobData.ID = ChangeLog.JobID_New '+
        'WHERE (ChangeLog.JobID_New = '+self.sJobID+') '+
        '  AND (COALESCE(ChangeLog.ProductType, '''') IN ('''',''Cabinets'')) '+
        '  OR (ChangeLog.JobID_New = '+self.sJobID+') '+
        '  AND (ChangeLog.ProductType LIKE ''General Bid'') '+
        '  AND (ChangeLog.datelogged < COALESCE(PCJobData.Approved_Sales, ''1/1/1900'')) ');
    Open;
  end;

  //allow data entry into Bid Information fields IF null
  if cbBidDate.Text = '' then
    cbBidDate.Enabled := True
  else
    cbBidDate.Enabled := False;
  if edBidAmount.Text = '' then
    edBidAmount.Enabled := True
  else
    edBidAmount.Enabled := False;
  if edBidLF.Text = '' then
    edBidLF.Enabled := True
  else
    edBidLF.Enabled := False;

  Caption := 'Bid Follow-Up Form for Job# ' + sJobNumFull;
  if (pctuser.SecLvl = 111) then
    btnReassignSalesRep.Enabled := True
  else
    btnReassignSalesRep.Enabled := False;
  bLoadingData := False;

  with qryArchitect do
  begin
    Close;
    Open;
  end;
  with qryDesigner do
  begin
    Close;
    Open;
  end;

  with qryActionTaken do
  begin
    Close;
    Open;
  end;

  UpdateContacts;
  sCustomerDate := dbCustomerExpected.Text;

  gvFollowup.DataController.Filter.BeginUpdate;
  try
    gvFollowup.DataController.Filter.Root.Clear;
    gvFollowup.DataController.Filter.Root.AddItem
          (gvFollowupFollowUpSource, foEqual, 'PCT','PCT');
  finally
    gvFollowup.DataController.Filter.Active := True;
    gvFollowup.DataController.Filter.EndUpdate;
  end;
end;

procedure TfrmBidDEF.GetJobContacts(const aJobID: integer);
begin
  qryJobContacts.Close;
  qryJobContacts.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobContacts.Open;
end;

procedure TfrmBidDEF.UpdateContacts;
begin
  //find Role ID for Contractor Contact
  with dmContacts.qrySearch do
  begin
    Close;
    sql.Clear;
    sql.add('SELECT Role_Contractor, Role_Buyer, Role_Owner, Role_Designer, Role_JobSuper ');
    sql.add('FROM DataEntryView WHERE ctJobID = ''' + self.sJobID + '''');
    Open;
    sContractor := VarNullToString(FieldValues['Role_Contractor']);
    sBuyer := VarNullToString(FieldValues['Role_Buyer']);
    sOwner := VarNullToString(FieldValues['Role_Owner']);
    sDesigner := VarNullToString(FieldValues['Role_Designer']);
    sJobSuper := VarNullToString(FieldValues['Role_JobSuper']);
  end;
  with dmContacts.qryContractor do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Leads_Contacts where ID = '''+sContractor+''' ');
    Open;
  end;

  with dmContacts.qryBuyer do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Leads_Contacts where ID = '''+sBuyer+''' ');
    Open;
  end;

  with dmContacts.qryOwner do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Leads_Contacts where ID = '''+sOwner+''' ');
    Open;
  end;

  with dmContacts.qryDesigner do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Leads_Contacts where ID = '''+sDesigner+''' ');
    Open;
  end;

  with dmContacts.qryJobSuper do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Leads_Contacts where ID = '''+sJobSuper+''' ');
    Open;
  end;
//  if gasbinder.userid = 'Mitchell' then btnSendEmail.Visible := True else btnSendEmail.Visible := False;
  
end;

procedure TfrmBidDEF.UpdateJobRole(const aRole: String; const aJobID: integer);
var
  SQL : String;
begin
  SQL :=
    'UPDATE PCJobData SET Role_'+StringReplace(aRole,' ','_',[rfReplaceAll])+' = NULL WHERE ID = '+IntToStr(aJobID);

  updJobRole.CommandText := SQL;
  updJobRole.Execute;
end;

procedure TfrmBidDEF.gvFollowupCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
    (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmBidDEF.gvFollowupColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmBidDEF.gvFollowupEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if sender.Controller.SelectedRecordCount <> 0 then
    AAllow := False;
end;

procedure TfrmBidDEF.gvFollowupEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
    Abort;
end;

procedure TfrmBidDEF.gvFollowupFollowUp_DatePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sFollowup := DisplayValue;
end;

procedure TfrmBidDEF.FindCurrentDates;
var sTempDate : string;
begin
  with dmgasbinder.qrySearch do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT CurrentDeliveryDate, CurrentDeliveryDate + 1 AS NextDay FROM UserDepts WHERE DeptID = ''1'' ');
      Open;
      dAutoDelivery := FieldValues['CurrentDeliveryDate'];
      sTempDate := FieldValues['NextDay'];
    end;
   //use current next delivery date to find next install date
   with dmSalesDEF.qrySearch2 do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT Min(CalendarDays) as CalcInstall FROM Calendar WHERE ((OfficeWorkDays like ''Workday'') ');
      sql.Add('AND CalendarDays >= '''+sTempDate+''') ');
      Open;
      dAutoInstall := FieldValues['CalcInstall'];
    end;
end;


function TfrmBidDEF.NullDate(varValue: Variant): string;
begin
  if VarIsNull(varValue) then
    Result := '1/1/1900'
  else
    Result := varValue;
end;

procedure TfrmBidDEF.btnReassignSalesRepClick(Sender: TObject);
begin
  inherited;
  if not Assigned(frmBidChangelog) then
    frmBidChangelog := TfrmBidChangelog.Create(Self);
  with frmBidChangelog do
  begin
    sJobID := Self.sJobID;
    sOldRep := edSalesRep.Text;
    ShowModal;
  end;
  edSalesRep.DataBinding.DataSource.DataSet.Refresh;
//  btnPost.Enabled := False;
  btnCancel.Enabled := False;
  FreeAndNil(frmBidChangeLog);
end;

procedure TfrmBidDEF.Clear1Click(Sender: TObject);
var
  iRecordID, FJobID : integer;
  sJobID, sRole: String;
begin
  inherited;
  iRecordID := tvJobContacts.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsJobID.Index));
  sRole := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsRoleType.Index));
  FJobID := StrToIntDef(sJobID, 0);

  UpdateJobRole(sRole, FJobID);
  GetJobContacts(FJobID);
end;

function TfrmBidDEF.VarNullToString(varValue: Variant): string;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmBidDEF.SendEmail;
var
  sRecipients: String;
  slBody, slAttachments: TStringList;
  sSubject: string;
begin

  sRecipients := '';
  slBody := TStringList.Create;
  slAttachments := TStringList.Create;
  sSubject := 'Committed Delivery Date Change Notification for Job # ' +
    sJobNumFull;

  // Find email address of Sales Rep
  if edSalesRep.Text = 'PD' then
  begin
    with dmgasBinder.qrySearch do
    begin
      Sql.Clear;
      Sql.Add('SELECT * ');
      Sql.Add('FROM Users ');
      Sql.Add('WHERE NotifyCommittedChange = 1 ');
      Open;
      while not EOF do
      begin
        sRecipients := sRecipients + dmgasBinder.qrySearch.FieldByName('email').AsString+';';
        Next;
      end;
    end;
  end
  else
  begin
    with dmgasBinder.qrySearch do
    begin
      Sql.Clear;
      Sql.Add('SELECT * ');
      Sql.Add('FROM Users ');
      Sql.Add('WHERE NotifyCommittedChange = 1 ');
      Open;
      while not EOF do
      begin
        sRecipients := sRecipients + dmgasBinder.qrySearch.FieldByName('email').AsString+';';
        Next;
      end;
    end;
  end;

  // BODY
  with slBody do
  begin
    Add('<br>');
    Add('Job Information:');
    Add('<br>');
    Add('         Job # ' + sJobNumFull+'<br>');
    Add('     Job Name: ' + edJobName.Text+'<br>');
    Add('<br>');
    Add('=============================================================================<br>');
    Add('<br>');
    Add(' Old Site Ready Date was: ' + sSiteReady);
    Add('<br>');
    Add(' New Site Ready Date is: ' + sNewReady);
    Add('<br>');
    Add('<br>');
    Add(' Old Committed Delivery Date was: ' + DateToStr(dCDDisplay));
    Add('<br>');
    Add(' New Committed Delivery Date is: ' + sNewDelivery);
    Add('<br>');
    Add('<br>');
    if dPLDisplay <> 0 then
    Add(' Old Planned Install Date was: ' + DateToStr(dPLDisplay));
    Add('<br>');
    Add(' New Planned Install Date is: ' + sNewInstall);
    Add('<br>');
    Add('=============================================================================<br>');
  end; //with body

  //attachments  NONE

//  SendgbEmail(slRecipients, slBody, slAttachments, sSubject); // send email
  SendSQLEmail(sRecipients, slBody, slAttachments, sSubject); // send email

  screen.cursor := crArrow;

  FreeAndNil(slBody);
  FreeAndNil(slAttachments);
end;

procedure TfrmBidDEF.SendSQLEmail(sRecipients: String; slBody,
  slAttachments: TStringList; sSubject: String);
begin
  spSendSQLEmail.Parameters.ParamByName('@USER').Value := gasBinder.UserID;
  spSendSQLEmail.Parameters.ParamByName('@SUBJECT').Value := sSubject;
  spSendSQLEmail.Parameters.ParamByName('@RECIPIENTS').Value := sRecipients;
  spSendSQLEmail.Parameters.ParamByName('@HTMLBODY').Value := slBody.Text;
  spSendSQLEmail.Parameters.ParamByName('@ATTACHMENT').Value := slAttachments.Text;
  spSendSQLEmail.ExecProc;
end;

procedure TfrmBidDEF.SetCallingApp(const Value: String);
begin
  FCallingApp := Value;
end;

procedure TfrmBidDEF.tvJobContactsDblClick(Sender: TObject);
var
  iRecordID, FJobID : integer;
  sRole, sJobID, sContactID: String;
  frmJobContactList : TfrmJobContactList;
  SelectedContactID: integer;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  iRecordID := tvJobContacts.Controller.SelectedRecords[0].RecordIndex;
  sRole := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsRoleType.Index));
  sJobID := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsJobID.Index));
  sContactID := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsID.Index));

  FJobID := StrToIntDef(sJobID,0);

  frmJobContactList := TfrmJobContactList.Create(self);
  try
    frmJobContactList.JobID := FJobID;
    frmJobContactList.Role := sRole;
    frmJobContactList.UserID := gasBinder.UserID;
    frmJobContactList.SelectedContactID := StrToIntDef(sContactID,0);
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

procedure TfrmBidDEF.tvJobContactsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.
