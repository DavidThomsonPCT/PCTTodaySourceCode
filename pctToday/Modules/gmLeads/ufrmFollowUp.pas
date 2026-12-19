unit ufrmFollowup;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, cxContainer, cxEdit, JvComponent, JvComputerInfoEx,
  DB, ADODB, ImgList, ExtCtrls, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls,
  cxGridCustomView, cxGrid, cxMemo, cxDBEdit, cxDropDownEdit, cxTextEdit,
  cxMaskEdit, cxCalendar, StdCtrls, ComCtrls, ToolWin, JvComponentBase,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxCurrencyEdit,
  JvExExtCtrls, JvExtComponent, JvSplit, cxGraphics, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxDBData, cxCheckBox, cxShellComboBox, cxLabel,
  dxSkinsCore, dxSkinscxPCPainter, ugasBinder,
  udmgasBinder, upctsecureform, System.UITypes;

type
  TfrmSalesForm = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnPost: TToolButton;
    Separator2: TToolButton;
    btnCancel: TToolButton;
    gbJobData: TGroupBox;
    lblJobNum: TLabel;
    lblBuyer: TLabel;
    lblContractor: TLabel;
    lblCity: TLabel;
    lblAssigned_Sales_Person: TLabel;
    lblProject_Type: TLabel;
    cbContractor: TcxDBComboBox;
    cbJob_Location: TcxDBComboBox;
    cbSales_Initial: TcxDBComboBox;
    edJobNum: TcxDBMaskEdit;
    edBuyer: TcxDBTextEdit;
    gbBidInfo: TGroupBox;
    gbFollowup: TGroupBox;
    grdFollowUp: TcxGrid;
    grdFollowUpDBTableView1: TcxGridDBTableView;
    grdFollowUpDBTableView1Login_Date: TcxGridDBColumn;
    grdFollowUpDBTableView1User_Name: TcxGridDBColumn;
    grdFollowUpDBTableView1Contact: TcxGridDBColumn;
    grdFollowUpDBTableView1Comments: TcxGridDBColumn;
    grdFollowUpDBTableView1FollowUp_Date: TcxGridDBColumn;
    grdFollowUpLevel1: TcxGridLevel;
    JvComputerInfoEx1: TJvComputerInfoEx;
    cxEditStyleControllerNormal: TcxEditStyleController;
    cxStyleRepository1: TcxStyleRepository;
    styContractor: TcxStyle;
    styJob: TcxStyle;
    cxEditStyleControllerRequired: TcxEditStyleController;
    edPart: TcxDBMaskEdit;
    lblPart: TLabel;
    edOwner: TcxDBTextEdit;
    lblOwner: TLabel;
    edJob_Name: TcxDBTextEdit;
    lblJob_Name: TLabel;
    lblteam: TLabel;
    edteam: TcxDBTextEdit;
    edSite_Ready_Date: TcxDBDateEdit;
    lblSite_Ready_Date: TLabel;
    lblMarket: TLabel;
    lblNumberOfUnits: TLabel;
    edNumberOfUnits: TcxDBMaskEdit;
    edLFbid: TcxDBMaskEdit;
    lblLFBid: TLabel;
    lblBidDate: TLabel;
    edBidDate: TcxDBDateEdit;
    edBidAmount: TcxDBCurrencyEdit;
    lblBidAmount: TLabel;
    cbMarkets: TcxDBComboBox;
    cbProjectType: TcxDBComboBox;
    pnlBidInfo: TPanel;
    gbAwardedInformation: TGroupBox;
    lblBidResult: TLabel;
    cbBidResult: TcxDBComboBox;
    edResultDate: TcxDBDateEdit;
    lblResultDate: TLabel;
    lblAwardedTo: TLabel;
    lblAwardReason: TLabel;
    memoAwardReason: TcxDBMemo;
    JvxSplitter1: TJvxSplitter;
    cbAwardedTo: TcxDBComboBox;
    gbComments: TGroupBox;
    memoComments: TcxDBMemo;
    lblBidType: TLabel;
    cbbidlogtype: TcxDBComboBox;
    cbBidCloseDetail: TcxDBLookupComboBox;
    lblCloseDetail: TcxLabel;
    styOddRow: TcxStyle;
    gbContacts: TGroupBox;
    pnlColorDescriptions: TPanel;
    Shape1: TShape;
    Shape2: TShape;
    lblContractorColor: TLabel;
    lblNewLeadColor: TLabel;
    btnReopenBid: TToolButton;
    btnReassignSalesRep: TToolButton;
    btnContractorFollowUp: TToolButton;
    ToolButton1: TToolButton;
    grdContacts: TcxGrid;
    grdContactsDBTableView1: TcxGridDBTableView;
    grdContactsDBTableView1ID: TcxGridDBColumn;
    grdContactsDBTableView1First_Name: TcxGridDBColumn;
    grdContactsDBTableView1Last_Name: TcxGridDBColumn;
    grdContactsDBTableView1Title: TcxGridDBColumn;
    grdContactsDBTableView1Phone: TcxGridDBColumn;
    grdContactsDBTableView1Cell: TcxGridDBColumn;
    grdContactsDBTableView1Fax: TcxGridDBColumn;
    grdContactsDBTableView1Email: TcxGridDBColumn;
    grdContactsDBTableView1LinkID: TcxGridDBColumn;
    grdContactsDBTableView1CloseDate: TcxGridDBColumn;
    grdContactsDBTableView1Contact_Type: TcxGridDBColumn;
    grdContactsDBTableView2: TcxGridDBTableView;
    grdContactsLevel1: TcxGridLevel;
    edStreet_Num: TcxDBTextEdit;
    edStreet_Name: TcxDBTextEdit;
    lblStreet_Num: TLabel;
    lblStreet_Name: TLabel;
    procedure FormShow(Sender: TObject);
    procedure grdContactsDBTableView1DblClick(Sender: TObject);
    procedure grdContactsDBTableView1NameStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure qryFollowUPAfterEdit(DataSet: TDataSet);
    procedure qryFollowUPAfterInsert(DataSet: TDataSet);
    procedure btnCancelClick(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure qryFollowUPBeforePost(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure grdPMFollowUpDBTableView1Editing(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
      var AAllow: Boolean);
    procedure edSite_Ready_DateEnter(Sender: TObject);
    procedure LostBidsExit(Sender: TObject);
//    procedure qryJobInfoAfterEdit(DataSet: TDataSet);
    procedure FormCreate(Sender: TObject);
    procedure btnSuperUserClick(Sender: TObject);
    procedure edResultDatePropertiesPopup(Sender: TObject);
    procedure cbAwardedToEditing(Sender: TObject; var CanEdit: Boolean);
    procedure cbAwardedToPropertiesPopup(Sender: TObject);
    procedure cbBidResultExit(Sender: TObject);
    procedure cbBidResultPropertiesChange(Sender: TObject);
    procedure cbBidCloseDetailExit(Sender: TObject);
    procedure cbBidCloseDetailPropertiesChange(Sender: TObject);
    procedure CannotEdit(Sender: TObject; var CanEdit: Boolean);
    procedure qryFollowUPAfterPost(DataSet: TDataSet);
    procedure edResultDatePropertiesChange(Sender: TObject);
    procedure grdFollowUpDBTableView1FollowUp_DatePropertiesEditValueChanged(
      Sender: TObject);
    procedure grdContactsDBTableView1CellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure btnReopenBidClick(Sender: TObject);
    procedure btnReassignSalesRepClick(Sender: TObject);
    procedure memoCommentsPropertiesEditValueChanged(Sender: TObject);
    procedure btnContractorFollowUpClick(Sender: TObject);
    function VarNullToString(varValue: Variant):String;
    procedure grdContactsDBTableView1Editing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    { Private declarations }

    bDatabaseHasBeenUpdated: Boolean;
    bPostSuccessful: Boolean;
    bOldLostJob: Boolean;
    bSuperUser: Boolean;
    procedure LockDownLostBidBoxes;
    procedure EnableSuperUserButton;
  public
    { Public declarations }
    sJobNum, sPart, sJobID, sCaller, sCompanyName, sLinkID : String;
    bPostBtnClicked: Boolean;
    sJobNumFull: String;
    dtNewDateOut: TDateTime;
    bFollowupDateChanged: Boolean;
    dtLastChangeDate: TDateTime;
  end;

var
  frmSalesForm: TfrmSalesForm;

implementation

uses
  udmLeads, uHandleQuotes, ufrmTPDataEntry, ufrmContractorHistory,
  uGridOperations, ufrmSiteReadyHistory, ufrmLeads, ufrmLeadsDataEntry, ufrmBidChangelog, ufrmContactDEF, udmContacts;

//{$R *.dfm}


procedure TfrmSalesForm.FormCreate(Sender: TObject);
begin
  FormRev := '1.1g';
  inherited;
  EnableSuperUserButton;
end;

procedure TfrmSalesForm.FormShow(Sender: TObject);
var
  sSQLString: String;
begin
  inherited;

  //ToolBar1.SetFocus;
  bDatabaseHasBeenUpdated:= False;
  bPostBtnClicked := False;
  btnPost.Enabled := False;
  bSuperUser      := False;
  bFollowupDateChanged    := False;

  if sPart <> '' then
    sJobNumFull := sJobNum + '-' + sPart
  else
    sJobNumFull:= sJobNum;

  with dmLeads.qryJobInfo do begin
    Close;
    SQL.Clear;
//    if sPart = '' then
      sSQLString:= ('SELECT ID, JobNum, Part, Buyer, Owner, Contractor, Job_Location, ' +
            'Job_Name, Sales_Initial, bidtype, team, street_num, street_name, Comments, nextfollowupdate, ' +
            'Site_Ready_Date, Number_Of_Units, LFbid, BidSubmitted, ' +
            'BidAmount, BidResult, BidResultDate, AwardedTo, AwardReason, bidlogtype, Close_Detail_ID, AcctStatus,StatusDetail,StaticStatus,StaticStatusDetail FROM ' +
            'BidLog WHERE id = ''' + sJobID + '''');
//            'BidLog WHERE Jobnum = ''' + sJobNum + '''')
    //else
//      sSQLString:= ('SELECT ID, JobNum, Part, Buyer, Owner, Contractor, Job_Location, ' +
//            'Job_Name, Sales_Initial, bidtype, team, Comments, nextfollowupdate, ' +
//            'Site_Ready_Date, Number_Of_Units, LFbid, BidSubmitted, ' +
//            'BidAmount, BidResult, BidResultDate, AwardedTo, AwardReason, bidlogtype, Close_Detail_ID, AcctStatus,StatusDetail,StaticStatus,StaticStatusDetail FROM ' +
//            'BidLog WHERE Jobnum = ''' + sJobNum + ''' AND Part = ''' + sPart + '''');
    sql.Add(sSQLString);
    Open;
  end;    // with
  bOldLostJob:= False;
  if cbBidResult.Text = 'Lost' then
    bOldLostJob:= True;

  LockDownLostBidBoxes;

  with dmLeads.qryFollowUP do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM ChangeLog WHERE (Fielda = ''FollowUp'' OR FieldA =' +
            '''PMFollowUp'') AND JobID = ''' + sJobNumFull + '''');
    Open;
  end;    // with
  {with qryPMFollowUP do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM ChangeLog WHERE Fielda = ''PMFollowUp'' AND JobID ' +
            '= ''' + sJobNumFull + '''');
    Open;
  end;    // with }
  with dmLeads.qryContacts do begin
    Close;
    SQL.Clear;

    sSQLString:= 'SELECT * FROM Leads_Contacts WHERE (Company_Name = ''' +
                  HandleQuotes(cbContractor.Text) + ''' AND Contact_Type = ''' +
                  'Contractor'') OR (Job_Number = ' +  sJobID + ' AND ' +
                  'Contact_Type = ''Job'')';
    SQL.Add(sSQLString);
    Open;
  end;    // with
  with cbAwardedTo.Properties.Items do begin
    //Add('NA');
    //Add('See Comments');
    //Add('Unknown');
    //Add('Add to Competitors List');
  end;


   with dmLeads.qryExtraQry3 do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT Type FROM BidTypes');
    Open;
    cbbidlogtype.Properties.Items.Clear;
    while not Eof do begin
      cbbidlogtype.Properties.Items.Add(FieldByName('Type').AsString);
      Next;
    end;
  end;

  cbProjectType.Properties.Items.Clear;
  cbMarkets.Properties.Items.Clear;
  with dmLeads.tblMarkets do begin
    if not Active then
      Open;
    First;
    while not Eof do begin
      cbProjectType.Properties.Items.Add(FieldByName('Market').AsString);
      cbMarkets.Properties.Items.Add(FieldByName('Market').AsString);
      Next;
    end;    // while
  end;    // with
  grdFollowUpDBTableView1.Controller.TopRowIndex:= 0;
  ToolBar1.SetFocus;

//  When the window is initialized don't show a list of BidCloseDetail if BidReason empty.
  if cbBidResult.Text = '' then
    cbBidCloseDetail.Properties.ListSource := nil
  else begin  // bid result not empty.
    dmleads.qryJobInfo.Open;
    if cbBidCloseDetail.Text = '' then
      cbBidCloseDetail.Style.StyleController := cxEditStyleControllerRequired;
  end;

  // if we have a close date, then enable the reopen button.
  if edResultDate.Text <> '' then
    btnReopenBid.Enabled := True;
end;



// insert a new record
procedure TfrmSalesForm.grdContactsDBTableView1CellClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  inherited;
//  if grdContactsDBTableView1.Controller.SelectedRecordCount = 0 then begin
//    frmTPDataEntry := TfrmTPDataEntry.Create(Self);
//    frmTPDataEntry.sCompanyName := Self.cbContractor.Text;
//    frmTPDataEntry.fJobID := dmLeads.qryJobInfo.FieldValues['ID'];
//    frmTPDataEntry.ShowForm('0'{NULL},'Job');
//    FreeAndNil(frmTPDataEntry);
//    grdContactsDBTableView1.DataController.Dataset.Close;
//    grdContactsDBTableView1.DataController.Dataset.Open;
//  end;

   if Sender.Controller.SelectedRecordCount = 0 then begin

   try
    if frmContactDEF = nil then
      Application.CreateForm(TfrmContactDEF, frmContactDEF);

    with frmContactDEF do begin
    sContactID      := '0';
    sCaller         := 'LEADS';
    sAction         := 'INSERT';
    sContactType    := 'Job';
    sJobID          := self.sJobID;
    sCompanyName    := cbContractor.Text;
    frmContactDEF.ShowModal;
    end;
   finally
    FreeAndNil(frmContactDEF);
    dmLeads.qryContacts.Close;
    dmLeads.qryContacts.Open;
    end;
  end;
end;

// edit record
procedure TfrmSalesForm.grdContactsDBTableView1DblClick(Sender: TObject);
var
  iRecordID: Integer;
  sContactID, sCaller, sLinkID, sJobD: String;
begin
  inherited;
  if grdContactsDBTableView1.Controller.SelectedRecordCount < 1 then exit;

  try
    if frmContactDEF = nil then
      Application.CreateForm(TfrmContactDEF, frmContactDEF);

    with frmContactDEF do begin
    iRecordID       := grdContactsDBTableView1.Controller.SelectedRecords[0].RecordIndex;
    sContactID      := grdContactsDBTableView1.DataController.GetValue(iRecordID, grdContactsDBTableView1ID.Index);
    sLinkID         := VarNullToString(grdContactsDBTableView1.DataController.GetValue(iRecordID, grdContactsDBTableView1LinkID.Index));
    sCaller         := 'LEADS';
    sJobID          := self.sJobID;
    sCompanyName    := VarNullToString(cbContractor.Text);
    frmContactDEF.ShowModal;
  end;
  finally
    FreeAndNil(frmContactDEF);
    dmLeads.qryContacts.Close;
    dmLeads.qryContacts.Open;
end;
end;

procedure TfrmSalesForm.grdContactsDBTableView1Editing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = grdContactsDBTableView1Email then
    AAllow := True;
end;

function TfrmSalesForm.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;


procedure TfrmSalesForm.grdContactsDBTableView1NameStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  if Sender.DataController.GetValue(ARecord.RecordIndex, grdContactsDBTableView1Contact_Type.Index) = 'Contractor' then
    AStyle:= styContractor
  else
    AStyle:= styJob;
end;


procedure TfrmSalesForm.grdFollowUpDBTableView1FollowUp_DatePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  bFollowupDateChanged := True;
end;

procedure TfrmSalesForm.qryFollowUPAfterEdit(DataSet: TDataSet);
begin
  inherited;
  btnPost.Enabled:= True;
end;



procedure TfrmSalesForm.qryFollowUPAfterInsert(DataSet: TDataSet);
begin
  inherited;
  with DataSet do begin
    FieldValues['Datelogged']:= Now;
    FieldValues['userlogged']:= gasBinder.UserID; //.Identification.LocalUserName;
    FieldValues['Fielda']:= 'FollowUp';
    FieldValues['JobID']:= sJobNumFull;
    FieldValues['ChageFrom']  := dtLastChangeDate;
  end;    // with
  qryFollowUPAfterEdit(DataSet);
end;




procedure TfrmSalesForm.qryFollowUPAfterPost(DataSet: TDataSet);
begin
  inherited;
  dtNewDateOut := Dataset.FieldValues['ChangeTo'];
end;

procedure TfrmSalesForm.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmLeads.qryJobInfo.Close;
  dmLeads.qryJobInfo.Open;
  dmLeads.qryFollowUP.Close;
  dmLeads.qryFollowUP.Open;
  btnPost.Enabled := False;
  bFollowupDateChanged    := False;
  cbBidResultExit(cbBidResult);
end;




procedure TfrmSalesForm.btnContractorFollowUpClick(Sender: TObject);
begin
  inherited;
  // show contractor data entr form
  if cbContractor.Text = '' then
    exit;
  try
        if frmLeadsDataEntry = nil then
          Application.CreateForm(TfrmLeadsDataEntry, frmLeadsDataEntry);

        with frmLeadsDataEntry do begin
          if WindowState = wsMinimized then
            WindowState:= wsMaximized;
          ShowForm(cbContractor.Text);
        end;    // with
  finally
      	// free resources
        FreeAndNil(frmLeadsDataEntry);
  end;  // try/finally
end;

procedure TfrmSalesForm.btnPostClick(Sender: TObject);
var
  I: Integer;
begin
  inherited;
  ToolBar1.SetFocus;
  bPostSuccessful:= False;
  grdFollowUpDBTableView1.Controller.SelectCells(grdFollowUpDBTableView1Login_Date, grdFollowUpDBTableView1Login_Date, -1 , -1);
  if (dmLeads.qryFollowUP.State = dsInsert) or (dmLeads.qryFollowUP.State = dsEdit) then begin
    with grdFollowUpDBTableView1.DataController do begin
      if VarToStr(GetValue(-1, grdFollowUpDBTableView1Comments.Index)) = '' then begin
        MessageDlg('Please fill in the ''Comments'' field before posting a new ' +
                   'follow-up record.', mtError, [mbOK],0);
        exit;
      end else if VarToStr(GetValue(-1, grdFollowUpDBTableView1FollowUp_Date.Index)) = '' then begin
        MessageDlg('Please fill in the ''Follow-up Date'' field before posting a new ' +
                   'follow-up record.', mtError, [mbOK],0);
        exit;
      end;
    end;    // with
  end;

  for I := 0 to ComponentCount - 1 do begin    // Iterate
    if Components[I] is TcxCustomTextEdit then begin
      with TcxCustomTextEdit(Components[I]) do begin
        if (Style.StyleController = cxEditStyleControllerRequired) and (Text = '') then begin
          MessageDlg('Please complete all required fields before posting', mtError, [mbOK],0);
          exit;
        end;
      end;    // with
    end;
  end;    // for

  if (cbBidResult.Text <> '') and (edResultDate.Text <> '') and not bOldLostJob and not bSuperUser then
    if MessageDlg(('Once a bid is closed out, the infomation cannot be changed.  ' +
                   'Please confirm the data is correct.' + #10#13 + 'Press ''OK'' ' +
                   'to continue or ''Cancel'' to make changes.'), mtConfirmation,
                   [mbOK,mbCancel], 0) = mrCancel then
      exit;

  bPostBtnClicked:= True;
  // update the static status and stage if bidresult date is null or empty
  if (VarIsNull(dmLeads.qryJobInfo.FieldValues['BidResultDate'])) OR (DatetimeToStr(dmLeads.qryJobInfo.FieldValues['BidResultDate']) = '') then
    with dmLeads.qryJobInfo do begin
      if (dmLeads.qryJobInfo.State <> dsEdit) and (State <> dsInsert) then
        Edit;
      FieldValues['StaticStatus']       := FieldValues['AcctStatus'];
      FieldValues['StaticStatusDetail'] := FieldValues['StatusDetail'];
      Post;
    end;

  with dmLeads.qryJobInfo do begin
    if (dmLeads.qryFollowUP.State = dsInsert)then begin
      if (State <> dsEdit) and (State <> dsInsert) then
        Edit;
      FieldValues['nextfollowupdate']:= dmLeads.qryFollowup.FieldByName('ChangeTo').AsDateTime;
    end;
    if (State = dsEdit) or (State = dsInsert) then
      Post;
  end;    // with
  with dmLeads.qryFollowUP do begin
    if (State = dsEdit) or (State = dsInsert) then
      Post;
  end;    // with


  btnPost.Enabled         := False;
  bPostBtnClicked         := False;
  bDatabaseHasBeenUpdated := True;
  bPostSuccessful         := True;
  bFollowupDateChanged    := False;
  LockDownLostBidBoxes;
end;

procedure TfrmSalesForm.btnReopenBidClick(Sender: TObject);
var bNeedsPosting: Boolean;
begin
  inherited;
  // make sure the dataset is ready
  bNeedsPosting := False;
  if dmLeads.qryJobInfo.State <> dsEdit then begin
    bNeedsPosting := True;
    dmLeads.qryJobInfo.Edit;
  end;

  // clear out all the closed fields
  cbBidResult.DataBinding.Field.Value      := NULL;
  cbBidCloseDetail.DataBinding.Field.Value := NULL;
  cbBidCloseDetail.Style.StyleController   := cxEditStyleControllerNormal;
  edResultDate.DataBinding.Field.Value     := NULL;
  cbAwardedTo.Databinding.field.value      := NULL;
  memoAwardReason.Clear;

  // dataset was not ready... so post
  if bNeedsPosting then
    dmLeads.qryJobInfo.Post;
end;

// reopen a closed bid
procedure TfrmSalesForm.btnSuperUserClick(Sender: TObject);
begin
  inherited;
  bSuperUser := not bSuperUser;
  with TToolButton(Sender) do begin
    if bSuperUser then begin
      Hint:= 'Disable Super User Mode.';
      Down:= True;
      edResultDate.Properties.ReadOnly := False;
    end
    else begin
      Hint:= 'Enable Super User Mode';
      Down:= False;
      edResultDate.Properties.ReadOnly := True;
    end;
  end;
  LockDownLostBidBoxes;
end;


procedure TfrmSalesForm.CannotEdit(Sender: TObject; var CanEdit: Boolean);
begin
  inherited;
  CanEdit := False;
end;

           
procedure TfrmSalesForm.qryFollowUPBeforePost(DataSet: TDataSet);
begin
  inherited;
  if not bPostBtnClicked then
    Abort;
end;


procedure TfrmSalesForm.btnReassignSalesRepClick(Sender: TObject);
begin
  inherited;
  if not Assigned(frmBidChangelog) then
    frmBidChangelog := TfrmBidChangelog.Create(Self);
  with frmBidChangelog do begin
    sJobID := Self.sJobID;
    sOldRep := cbSales_Initial.Text;
    ShowModal;
  end;
  cbSales_Initial.Refresh;
  btnPost.Enabled   := False;
  btnCancel.Enabled := False;
  FreeAndNil(frmBidChangeLog);
end;

procedure TfrmSalesForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if (btnPost.Enabled) or (bFollowupDateChanged) then begin
    if MessageDlg('You have data that has not yet been written to the server, '
                  + 'do you want to save this data now?', mtConfirmation, [mbYES,mbNO], 0) = mrYes then begin
      btnPost.Click;
      if not bPostSuccessful then begin
        Action := caNone;
        exit;
      end;
    end
    else
      btnCancel.Click;
  end
  else
    Action := caHide;
  if bDatabaseHasBeenUpdated then
   if frmContractorHistory <> nil then
      frmContractorHistory.btnRefreshGrid.Click;
//  frmLeads.btnRefreshGrid.Click;

  if bFollowupDateChanged then frmLeads.btnRefreshGrid.Click;
  
  Applog.Msg := 'TfrmSalesForm.FormClose - Leaving form close';
end;


procedure TfrmSalesForm.grdPMFollowUpDBTableView1Editing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if sender.Controller.SelectedRecordCount <> 0 then
    AAllow:= False;
end;



procedure TfrmSalesForm.LockDownLostBidBoxes;
begin
  inherited;
  if (cbBidResult.Text <> '') and (edResultDate.Text <> '') and not bSuperUser then begin
    cbBidResult.Enabled       := False;
    edResultDate.Enabled      := False;
    cbAwardedTo.Enabled       := False;
    memoAwardReason.Enabled   := False;
    cbBidCloseDetail.Enabled  := False;
  end
  else begin
    cbBidResult.Enabled       := True;
    edResultDate.Enabled      := True;
    cbAwardedTo.Enabled       := True;
    memoAwardReason.Enabled   := True;
    cbBidCloseDetail.Enabled  := True;
  end;
end;


procedure TfrmSalesForm.edResultDatePropertiesChange(Sender: TObject);
begin
  inherited;
  // when result date changes, freeze the status and status detail for reporting.
  with dmLeads.qryJobInfo do
    if (State = dsEdit) or (State = dsInsert) then begin
      FieldValues['StaticStatus']       := FieldValues['AcctStatus'];
      FieldValues['StaticStatusDetail'] := FieldValues['StatusDetail'];
    end;
end;

procedure TfrmSalesForm.edResultDatePropertiesPopup(Sender: TObject);
begin
  inherited;
  if not bSuperUser then
    TcxDateEdit(Sender).DroppedDown:= False;
end;


procedure TfrmSalesForm.edSite_Ready_DateEnter(Sender: TObject);
begin
  inherited;

  if frmSiteReadyHistory = nil then
    frmSiteReadyHistory := TfrmSiteReadyHistory.Create(Self);

  with frmSiteReadyHistory do begin
    frmSiteReadyHistory.Flag   := 'Follow-Up';
    frmSiteReadyHistory.Part   := sPart;
    frmSiteReadyHistory.JobNum := sJobNum;

    gbSiteReady.Caption := 'Site Ready Date';
    gbCommittedDelivery.Caption := 'Committed Delivery Date';
    Fielda := 'Ready';
    MainField := 'sitereadydate';
    Caption := 'Change Log:  Contractor: ' + cbContractor.Text + ' -- Job Name: ' + edJob_Name.Text;
    ShowModal;
    Flag := '';

    if frmSiteReadyHistory.dtNewDateOut <> 0 then begin
      edSite_Ready_Date.DataBinding.DataSource.DataSet.Edit;
      edSite_Ready_Date.DataBinding.Field.Value := frmSiteReadyHistory.dtNewDateOut;
      edSite_Ready_Date.DataBinding.DataSource.DataSet.Post;
    end;
  end;

  FreeAndNil(frmSiteReadyHistory);
  gbBidInfo.SetFocus;
end;



procedure TfrmSalesForm.EnableSuperUserButton;
begin
  inherited;
// NOT USED ANYMORE
//  if (UpperCase(gasBinder.UserID) = 'PAUL') or
//     (UpperCase(gasBinder.UserID) = 'BIANCA') or
//     (UpperCase(gasBinder.UserID) = 'HEENA') or
//     (UpperCase(gasBinder.UserID) = 'DENNIS') or
//     (UpperCase(gasBinder.UserID) = 'EVA') then begin
//    with btnSuperUser do begin
//      Enabled:= True;
//      Visible:= True;
//    end;
//    Separator2.Visible:= True;
//  end;
end;



procedure TfrmSalesForm.cbAwardedToEditing(Sender: TObject;
  var CanEdit: Boolean);
begin
  inherited;
  if (cbBidResult.Text = '') and not bSuperUser then
    CanEdit:= False;
end;



procedure TfrmSalesForm.cbAwardedToPropertiesPopup(Sender: TObject);
begin
  inherited;
  if (cbBidResult.Text = '') and not bSuperUser then
    TcxComboBox(Sender).DroppedDown:= False
  else if TcxComboBox(Sender).Properties.ReadOnly then
    TcxComboBox(Sender).DroppedDown:= False;
end;



procedure TfrmSalesForm.cbBidCloseDetailExit(Sender: TObject);
var
  bLockDown: Boolean;
  iIndex: Integer;
begin
  inherited;
  bLockDown := False;
  // dont do anything if no close reason
  if cbBidResult.Text = '' then
    exit;
  //Make sure the 'Awarded to' list comes from Contractors.
  if cbBidCloseDetail.Text = 'Lost to another contractor' then begin
    with cbAwardedTo.Properties do begin
      iIndex:= Items.IndexOf('NA');
      if iIndex <> -1 then
        Items.Delete(iIndex);
      ReadOnly:= False;
    end;
    if cbAwardedTo.DataBinding.DataSource.DataSet.State in [dsEdit, dsInsert] then
      cbAwardedTo.DataBinding.Field.Value:= NULL;
    cbAwardedTo.Properties.Items.Clear();
    cbAwardedTo.Properties.Items.Add('Unknown');
    cbAwardedTo.Properties.Items.Add('Add to Contractors List');
    with dmLeads.qryContractors do begin
        Close;
        SQL.Clear;
        SQL.Add('SELECT Name FROM Contractor ORDER BY Name');
        Open;
        while not Eof do begin
          cbAwardedTo.Properties.Items.Add(Trim(FieldByName('Name').AsString));
          Next;
        end;
    end; //With
  end
  else if (cbBidCloseDetail.Text <> 'Lost to another contractor') and (cbBidResult.Text <> 'Lost') then begin
    //cbAwardedTo.Properties.Items.Clear();
  end;

  with cbBidResult do begin
    if (cbBidCloseDetail.Text <> 'Lost to another contractor') and (cbBidResult.Text <> 'Lost') and (cbBidCloseDetail.Text <> 'Transferred to another salesrep') then
      bLockDown:= True;
  end;
  if bLockDown then begin
    with cbAwardedTo.Properties do begin
      Items.Add('NA');
      ReadOnly:= True;
    end;
    if cbAwardedTo.DataBinding.DataSource.DataSet.State in [dsEdit, dsInsert] then
      cbAwardedTo.DataBinding.Field.AsString:= 'NA';
  end;
end;



procedure TfrmSalesForm.cbBidCloseDetailPropertiesChange(Sender: TObject);
begin
  inherited;
  cbBidCloseDetailExit(Sender);
end;



procedure TfrmSalesForm.cbBidResultExit(Sender: TObject);
var
  bLockDown: Boolean;
  iIndex: Integer;
begin
  inherited;
  bLockDown:= False;
  with cbBidResult do begin
    if (Text = 'Never Built') or (Text = 'Never Bid') or (Text = 'Infill Sales') or (Text = 'Cont. Not Awarded') or (Text = 'Production Sales')then
      bLockDown:= True;
  end;
  if bLockDown then begin
    with cbAwardedTo.Properties do begin
      Items.Add('NA');
      ReadOnly:= True;
    end;
    if cbAwardedTo.DataBinding.DataSource.DataSet.State in [dsEdit, dsInsert] then
      cbAwardedTo.DataBinding.Field.AsString:= 'NA';
  end
  else if (cbBidResult.Text = 'Transferred') then begin
    cbAwardedTo.Properties.Items.Clear();
    //with cbBidCloseDetail.Properties do begin
//      Items.Clear;
//      Items.Add('Reassigned SalesRep');
//      ReadOnly:= True;
//    end;
    with dmLeads.qrySearch do begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT SalesRep, Name FROM SalesReps WHERE Active=1 ORDER BY Name');
      Open;
      while not Eof do begin
        cbAwardedTo.Properties.Items.Add(Trim(FieldByName('SalesRep').AsString));
        Next;
      end;
      Close;
    end; //With
  end
  
  else begin
    with cbAwardedTo.Properties do begin
      iIndex:= Items.IndexOf('NA');
      if iIndex <> -1 then
        Items.Delete(iIndex);
      ReadOnly:= False;
    end;
    if cbAwardedTo.DataBinding.DataSource.DataSet.State in [dsEdit, dsInsert] then
      cbAwardedTo.DataBinding.Field.Value:= NULL;
  end;

  //If we have something in the BidResult, make sure that we 
  //tie the Detail combo to the DataSource - CloseDetail list.
  if cbBidresult.Text <> '' then begin
    cbBidCloseDetail.Properties.ListSource := dmLeads.dsCloseDetail;
    if cbBidCloseDetail.Text = '' then
      cbBidCloseDetail.Style.StyleController := cxEditStyleControllerRequired
    else
      cbBidCloseDetail.Style.StyleController := cxEditStyleControllerNormal;
  end
  else begin
    cbBidCloseDetail.Text := '';
    cbBidCloseDetail.Style.StyleController := cxEditStyleControllerNormal;
  end;


  with dmLeads.qryCloseDetail do begin
    close;
    sql.Clear;

    //Populate the BidCloseDetail based upon the BidResult.
    if cbBidResult.Text = 'Lost' then
      sql.Add('SELECT * FROM BidCloseDetail WHERE ReasonID =' + '''LOST''')
    else if cbBidResult.Text = 'Cont. Not Awarded' then
      sql.Add('SELECT * FROM BidCloseDetail WHERE ReasonID =' + '''CNA''')
    else if cbBidResult.Text = 'Never Built' then
      sql.Add('SELECT * FROM BidCloseDetail WHERE ReasonID =' + '''NBUILT''')
    else if cbBidResult.Text = 'Never Bid' then
      sql.Add('SELECT * FROM BidCloseDetail WHERE ReasonID =' + '''NBID''')
    else if cbBidResult.Text = 'Production Sales' then
      sql.Add('SELECT * FROM BidCloseDetail WHERE ReasonID =' + '''SPROD''')
    else if cbBidResult.Text = 'Transferred' then
      sql.Add('SELECT * FROM BidCloseDetail WHERE ReasonID =' + '''TRANS''')
    else if cbBidResult.Text = 'Infill Sales' then
      sql.Add('SELECT * FROM BidCloseDetail WHERE ReasonID =' + '''SINFILL''');

    if sql.Text <> '' then
      open;
  end;  //With

  //Make sure the 'Awarded to' list comes from Contractors.
  if cbBidCloseDetail.Text = 'Lost to another contractor' then begin
    cbAwardedTo.Properties.Items.Clear();
    cbAwardedTo.Properties.Items.Add('Unknown');
    cbAwardedTo.Properties.Items.Add('Add to Contractors List');
    with dmLeads.qryContractors do begin
        Close;
        SQL.Clear;
        SQL.Add('SELECT Name FROM Contractor ORDER BY Name');
        Open;
        while not Eof do begin
          cbAwardedTo.Properties.Items.Add(Trim(FieldByName('Name').AsString));
          Next;
        end;
    end; //With
  end 
  else if (cbBidCloseDetail.Text <> 'Lost to another contractor') and 
          (cbBidResult.Text <> 'Lost')  and 
          (cbBidResult.Text <> 'Transferred') then begin
    cbAwardedTo.Properties.Items.Clear();
  end;
  LostBidsExit(Sender);
end;



procedure TfrmSalesForm.cbBidResultPropertiesChange(Sender: TObject);
begin
  inherited;
  //Make sure the 'Awarded to' list comes from Competitors.
  if cbBidResult.Text = 'Lost' then begin
   cbAwardedTo.Properties.Items.Clear();
   cbAwardedTo.Properties.Items.Add('Unknown');
   cbAwardedTo.Properties.Items.Add('Add to Competitors List');
   with dmLeads.qryCompetitors do begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT CompanyName FROM Competitors ORDER BY CompanyName');
      Open;
      while not Eof do begin
        cbAwardedTo.Properties.Items.Add(Trim(FieldByName('CompanyName').AsString));
        Next;
      end;
      Close;
    end;   //With
  //Or the 'Awarded to' list comes from Contractors.
  end 
  else if (cbBidResult.Text = 'Cont. Not Awarded') and (cbBidCloseDetail.Text = 'Lost to another contractor') then begin
    cbAwardedTo.Properties.Items.Clear();
    cbAwardedTo.Properties.Items.Add('Unknown');
    cbAwardedTo.Properties.Items.Add('Add to Contractors List');
    with dmLeads.qryContractors do begin
        Close;
        SQL.Clear;
        SQL.Add('SELECT Name FROM Contractor ORDER BY Name');
        Open;
        while not Eof do begin
          cbAwardedTo.Properties.Items.Add(Trim(FieldByName('Name').AsString));
          Next;
        end;
        Close;
    end; //With
  end 
  else if (cbBidResult.Text = 'Cont. Not Awarded') and (cbBidCloseDetail.Text <> 'Lost to another contractor') then begin
    cbAwardedTo.Properties.Items.Clear();
  end
  //else if (cbBidResult.Text = 'Transferred') then begin
//    cbAwardedTo.Properties.Items.Clear();
//    with dmLeads.qrySearch do begin
//      Close;
//      SQL.Clear;
//      SQL.Add('SELECT SalesRep FROM SalesReps WHERE Active=1 ORDER BY SalesRep');
//      Open;
//      while not Eof do begin
//        cbAwardedTo.Properties.Items.Add(Trim(FieldByName('SalesRep').AsString));
//        Next;
//      end;
//      Close;
//    end; //With
//  end
  else if (cbBidResult.Text = '') then begin
    cbBidCloseDetail.Properties.Items.Clear;
    cbBidCloseDetail.Text := '';
    edResultDate.Clear;
    cbAwardedTo.Text := '';
    cbAwardedTo.Properties.Items.Clear;
    memoAwardReason.Lines.Clear;
    memoAwardReason.Text := '';
  end;
end;



procedure TfrmSalesForm.LostBidsExit(Sender: TObject);
begin
  inherited;
  if not bOldLostJob then begin
    if (cbBidResult.Text <> '') or (cbBidCloseDetail.Text <> '') or (edResultDate.Text <> '') or (cbAwardedTo.Text <> '') or (memoAwardReason.Text <> '') then begin
      // someone has text, so all must be filled out.  edResult date is autopopulated, so if it is the only one w/ text, clear it.
      if (cbBidResult.Text = '') and (cbBidCloseDetail.Text <> '') and (cbAwardedTo.Text = '') and (memoAwardReason.Text = '') then begin  //only result date has text...
        if edResultDate.DataBinding.DataSource.DataSet.State in [dsEdit, dsInsert] then
          edResultDate.DataBinding.Field.Value:= NULL;
        cbBidResult.Style.StyleController:= cxEditStyleControllerNormal;
        edResultDate.Style.StyleController:= cxEditStyleControllerNormal;
        cbAwardedTo.Style.StyleController:= cxEditStyleControllerNormal;
        memoAwardReason.Style.StyleController:= cxEditStyleControllerNormal;
        exit;
      end;
      //one of the user editable fields has been populated...  set the date to now for result date and set appropriate style controllers.
      if not bSuperUser then
        if edResultDate.DataBinding.DataSource.DataSet.State in [dsEdit, dsInsert] then
          edResultDate.DataBinding.Field.AsDateTime:= Now;
      with cbBidResult do begin
        if Text = '' then
          Style.StyleController:= cxEditStyleControllerRequired
        else
          Style.StyleController:= cxEditStyleControllerNormal;
      end;
      with cbBidCloseDetail do begin
        if Text = '' then
          Style.StyleController:= cxEditStyleControllerRequired
        else
          Style.StyleController:= cxEditStyleControllerNormal;
      end;
      with cbAwardedTo do begin
        if Text = '' then
          Style.StyleController:= cxEditStyleControllerRequired
        else
          Style.StyleController:= cxEditStyleControllerNormal;
      end;
      with memoAwardReason do begin
        if Text = '' then
          Style.StyleController:= cxEditStyleControllerRequired
        else
          Style.StyleController:= cxEditStyleControllerNormal;
      end;
    end else begin  // all boxes are blank.
      cbBidResult.Style.StyleController:= cxEditStyleControllerNormal;
      edResultDate.Style.StyleController:= cxEditStyleControllerNormal;
      cbAwardedTo.Style.StyleController:= cxEditStyleControllerNormal;
      memoAwardReason.Style.StyleController:= cxEditStyleControllerNormal;
    end;
  end; 
end;



procedure TfrmSalesForm.memoCommentsPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
end;

//procedure TfrmSalesForm.qryJobInfoAfterEdit(DataSet: TDataSet);
//begin
//  inherited;
//  btnPost.Enabled:= True;
//end;

end.


