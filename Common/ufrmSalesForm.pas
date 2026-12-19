unit ufrmSalesForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,            
  cxEdit, DB, cxDBData, StdCtrls, cxContainer, cxTextEdit, cxDBEdit,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, ToolWin, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, PCTPrint, cxMaskEdit, cxDropDownEdit, JvLinkLabel,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, DateUtils,
  dxPSContainerLnk, cxHyperLinkEdit, cxMemo, cxCalendar, cxCurrencyEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxLabel, ADODB,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, System.UITypes,
  dxScrollbarAnnotations, dxPScxExtDBEditorLnks, dxPSPrVwAdv, dxPSPrVwRibbon,
  Vcl.AppEvnts;

type
  TfrmSalesForm = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    pnljobinfo: TJvCaptionPanel;
    PCTPrint1: TPCTPrint;
    pnlContacts: TJvCaptionPanel;
    lblRoleBuyer: TLabel;
    lblRoleContractor: TLabel;
    lblRoleDesigner: TLabel;
    lblRoleOwner: TLabel;
    lblRoleJobSuper: TLabel;
    lblRoleOther: TLabel;
    lblName: TLabel;
    lblTitle: TLabel;
    lblOffice: TLabel;
    lblEmail: TLabel;
    lblCell: TLabel;
    cxGrid1: TcxGrid;
    gvBuyer: TcxGridDBTableView;
    gvBuyerTitle: TcxGridDBColumn;
    gvBuyerPhone: TcxGridDBColumn;
    gvBuyerCell: TcxGridDBColumn;
    gvBuyerEmail: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    cxGrid2: TcxGrid;
    gvOwner: TcxGridDBTableView;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    gvOwnerEmail: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    cxGrid3: TcxGrid;
    gvJobSuper: TcxGridDBTableView;
    cxGridDBColumn9: TcxGridDBColumn;
    cxGridDBColumn10: TcxGridDBColumn;
    cxGridDBColumn11: TcxGridDBColumn;
    gvJobSuperEmail: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    cxGrid4: TcxGrid;
    gvDesigner: TcxGridDBTableView;
    cxGridDBColumn16: TcxGridDBColumn;
    cxGridDBColumn17: TcxGridDBColumn;
    cxGridDBColumn18: TcxGridDBColumn;
    gvDesignerEmail: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    cxGrid5: TcxGrid;
    gvContractor: TcxGridDBTableView;
    cxGridDBColumn23: TcxGridDBColumn;
    cxGridDBColumn24: TcxGridDBColumn;
    cxGridDBColumn25: TcxGridDBColumn;
    gvContractorEmail: TcxGridDBColumn;
    cxGridLevel4: TcxGridLevel;
    cxGrid6: TcxGrid;
    gvOther: TcxGridDBTableView;
    cxGridDBColumn30: TcxGridDBColumn;
    cxGridDBColumn31: TcxGridDBColumn;
    cxGridDBColumn32: TcxGridDBColumn;
    gvOtherEmail: TcxGridDBColumn;
    cxGridLevel5: TcxGridLevel;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    gbjobsiteinfo: TGroupBox;
    edjsstreetnum: TcxDBTextEdit;
    edjscity: TcxDBTextEdit;
    lblcity: TLabel;
    edjsstate: TcxDBTextEdit;
    lblstate: TLabel;
    edjszip: TcxDBTextEdit;
    lblzip: TLabel;
    edjssuitepobox: TcxDBTextEdit;
    lblsuitepobox: TLabel;
    edjsstreetname: TcxDBTextEdit;
    lblstreetname: TLabel;
    lblstreetnum: TLabel;
    edjobname: TcxDBTextEdit;
    lbljobname: TLabel;
    lblSiteComments: TLabel;
    memSiteComments: TcxDBMemo;
    gbJobInfo: TGroupBox;
    lbljobnum: TLabel;
    edJobNum: TcxTextEdit;
    lblpart: TLabel;
    cbPart: TcxComboBox;
    lblTeam: TLabel;
    edTeam: TcxDBTextEdit;
    lblJobOwner: TLabel;
    edJobOwner: TcxDBTextEdit;
    lblBuyer: TLabel;
    edBuyer: TcxDBTextEdit;
    edSiteReady: TcxDBDateEdit;
    edCommittedDel: TcxDBDateEdit;
    lblSiteReady: TLabel;
    lblCommittedDel: TLabel;
    lblSalesRep: TLabel;
    edSalesRep: TcxDBTextEdit;
    pnlBidInfo: TJvCaptionPanel;
    gbBid: TGroupBox;
    lblBidDate: TLabel;
    lblBidAmount: TLabel;
    lblBidLF: TLabel;
    lblBidType: TLabel;
    gbCloseBid: TGroupBox;
    cbBidResult: TcxDBComboBox;
    edResultDate: TcxDBDateEdit;
    cbAwardedTo: TcxDBComboBox;
    memoAwardReason: TcxDBMemo;
    lblBidResult: TLabel;
    lblResultDate: TLabel;
    lblAwardReason: TLabel;
    lblAwardedTo: TLabel;
    lblCloseDetail: TcxLabel;
    cbBidCloseDetail: TcxDBLookupComboBox;
    pnlBidFollowUp: TJvCaptionPanel;
    grdFollowUp: TcxGrid;
    grdFollowUpDBTableView1: TcxGridDBTableView;
    grdFollowUpDBTableView1Login_Date: TcxGridDBColumn;
    grdFollowUpDBTableView1User_Name: TcxGridDBColumn;
    grdFollowUpDBTableView1Contact: TcxGridDBColumn;
    grdFollowUpDBTableView1Comments: TcxGridDBColumn;
    grdFollowUpDBTableView1FollowUp_Date: TcxGridDBColumn;
    grdFollowUpLevel1: TcxGridLevel;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    ToolButton2: TToolButton;
    cxEditStyleControllerRequired: TcxEditStyleController;
    cxEditStyleControllerNormal: TcxEditStyleController;
    btnReopenBid: TToolButton;
    lblBidComments: TLabel;
    btnReassignSalesRep: TToolButton;
    ToolButton3: TToolButton;
    lblUnits: TLabel;
    edUnits: TcxDBTextEdit;
    lblMarket: TLabel;
    cbMarkets: TcxDBComboBox;
    Label7: TLabel;
    Label8: TLabel;
    gvBuyerFirst_Name: TcxGridDBColumn;
    gvBuyerLast_Name: TcxGridDBColumn;
    gvOwnerFirst_Name: TcxGridDBColumn;
    gvOwnerLast_Name: TcxGridDBColumn;
    gvJobSuperFirst_Name: TcxGridDBColumn;
    gvJobSuperLast_Name: TcxGridDBColumn;
    gvDesignerFirst_Name: TcxGridDBColumn;
    gvDesignerLast_Name: TcxGridDBColumn;
    gvContractorFirst_Name: TcxGridDBColumn;
    gvContractorLast_Name: TcxGridDBColumn;
    gvOtherFirst_Name: TcxGridDBColumn;
    gvOtherLast_Name: TcxGridDBColumn;
    edBidDate: TcxDBDateEdit;
    edBidLF: TcxDBTextEdit;
    edBidAmount: TcxDBCurrencyEdit;
    memoComments: TcxDBMemo;
    cbJobStatus: TcxDBComboBox;
    cbbidlogtype: TcxDBComboBox;
    lblcontractor: TLabel;
    edcontractor: TcxDBTextEdit;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    edSalesDate: TcxDBDateEdit;
    edSalesLF: TcxDBTextEdit;
    edSalesAmount: TcxDBCurrencyEdit;
    Label4: TLabel;
    edGreenFolderComplete: TcxDBDateEdit;
    edCustomerExpected: TcxDBDateEdit;
    Label5: TLabel;
    procedure FormShow(Sender: TObject);
    procedure edJobNumExit(Sender: TObject);
    procedure LoadJobInfo;
    function VarNullToString(varValue: Variant):String;
    procedure cbPartEnter(Sender: TObject);
    procedure cbPartExit(Sender: TObject);
    procedure edJobNumEnter(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FindContacts;
    procedure lblRoleBuyerMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure lblRoleBuyerMouseLeave(Sender: TObject);
    procedure lblRoleBuyerClick(Sender: TObject);
    procedure lblRoleOwnerClick(Sender: TObject);
    procedure lblRoleJobSuperClick(Sender: TObject);
    procedure lblRoleDesignerClick(Sender: TObject);
    procedure lblRoleContractorClick(Sender: TObject);
    procedure lblRoleOtherClick(Sender: TObject);
    procedure mitmAboutClick(Sender: TObject);
    procedure gvBuyerEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvContractorEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvDesignerEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvJobSuperEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvOtherEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvOwnerEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure edJobNumKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbPartKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure pnljobinfoResize(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure gvOtherDblClick(Sender: TObject);
    procedure gvBuyerDblClick(Sender: TObject);
    procedure gvOwnerDblClick(Sender: TObject);
    procedure gvJobSuperDblClick(Sender: TObject);
    procedure gvDesignerDblClick(Sender: TObject);
    procedure gvContractorDblClick(Sender: TObject);
    procedure LockDownLostBidBoxes;
    procedure cbBidResultExit(Sender: TObject);
    procedure LostBidsExit(Sender: TObject);
    procedure cbBidResultPropertiesChange(Sender: TObject);
    procedure cbBidCloseDetailExit(Sender: TObject);
    procedure edResultDatePropertiesChange(Sender: TObject);
    procedure cbAwardedToEditing(Sender: TObject; var CanEdit: Boolean);
    procedure cbAwardedToPropertiesPopup(Sender: TObject);
    procedure memoCommentsPropertiesEditValueChanged(Sender: TObject);
    procedure grdFollowUpDBTableView1Editing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnCancelClick(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure btnReopenBidClick(Sender: TObject);
    procedure btnReassignSalesRepClick(Sender: TObject);
    procedure edBidDatePropertiesEditValueChanged(Sender: TObject);
    procedure btnViewContractorClick(Sender: TObject);
    procedure edBidDateExit(Sender: TObject);
    procedure grdFollowUpDBTableView1ColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure grdFollowUpDBTableView1EditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure edSiteReadyPropertiesInitPopup(Sender: TObject);
    procedure edSiteReadyPropertiesEditValueChanged(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edCustomerExpectedPropertiesChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sAction, sJobID, sContractor, sJobNum, sPart, sJobNumFull, sJobName, sStreetNum, sStreetAddress, sSuitePOBox, sJobLocation, sState, sZip  : String;
    sSalesRep, sRoleBuyer, sRoleOwner, sRoleJobSuper, sRoleDesigner, sRoleContractor, sRoleOther, sContactID, sCaller : String;
    scStreetNum, scStreetName, scSuitePOBox, scCity, scState, scZip, sContactType, sGrid : String;
    bDatabaseHasBeenUpdated, bPostSuccessful, bPostBtnClicked, bFollowupDateChanged, bOldLostJob : Boolean;
    dtLastChangeDate, dtNewDateOut: TDateTime;
  end;

var
  frmSalesForm: TfrmSalesForm;

implementation
uses ufrmSalesAvailableContacts, ufrmAbout, ufrmContactDEF, udmContacts, udmLeads, ufrmBidChangeLog,
pctuserclass, uGasBinder, ufrmJobContactDEF, ufrmLeadsDataEntry, ufrmSiteReadyChangeLog;

{$R *.dfm}

procedure TfrmSalesForm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if btnPost.Enabled = True then begin
    if messagedlg('You have new data that has not been posted to the database.' +
                  #10 + #13 + 'Do you want to post this data now?',
                  mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      btnPostClick(self);
  end;
end;

procedure TfrmSalesForm.FormCreate(Sender: TObject);
begin
  FormRev := '1.0f';
  inherited;
  btnPost.Enabled := False;
  btnCancel.Enabled := False;
end;

procedure TfrmSalesForm.FormResize(Sender: TObject);
begin
  inherited;
  exit;
end;

procedure TfrmSalesForm.FormShow(Sender: TObject);
var sSQLString: String;
begin
  inherited;

  sAction := 'SEARCH';
//  edJobNum.SetFocus;

  if (pctuser.SecLvl = 111) then btnReassignSalesRep.Enabled := True;

  if self.sAction = 'SEARCH' then begin
//    sJobID := '0';
    with dmcontacts.qryGrid do begin
      Close;
      sql.Clear;
      sql.add('SELECT ctJobID, JobNum, Part, Contractor, Job_Name, suitepobox, street_num, street_name, sales_initial, ');
      sql.add('streetnum, job_location, suitepobox, state, zip, jobsitecomments,  ');
      sql.add('team, bidtype, buyer, owner, site_ready_date, committed_delivery_Date, ');
      sql.add('Role_Buyer, Role_Owner, Role_JobSuper, Role_Designer, Role_Contractor, Role_Other ');
      sql.add('FROM DataEntryView WHERE ctJobID = ''' + sJobID + '''' );
      Open;
    sContractor := VarNullToString(FieldValues['Contractor']);
    sJobID      := FieldValues['ctJobID'];
    end;

    with dmcontacts.qrycon do begin
      sql.clear;
      sql.add('select * ');
      sql.add('from ContractorView where name =''' + sContractor + '''' );
      Open;
    end;

    sRoleBuyer      := VarNullToString(dmcontacts.qryGrid.FieldValues['Role_Buyer']);
    sRoleOwner      := VarNullToString(dmcontacts.qryGrid.FieldValues['Role_Owner']);
    sRoleJobSuper   := VarNullToString(dmcontacts.qryGrid.FieldValues['Role_JobSuper']);
    sRoleDesigner   := VarNullToString(dmcontacts.qryGrid.FieldValues['Role_Designer']);
    sRoleContractor := VarNullToString(dmcontacts.qryGrid.FieldValues['Role_Contractor']);
    sRoleOther      := VarNullToString(dmcontacts.qryGrid.FieldValues['Role_Other']);
  end;

  FindContacts;

  //Launched from Bid Log
  if ((sGRID = 'BIDLOG') or (sGrid = 'HISTORY')) then begin
    bDatabaseHasBeenUpdated := False;
    bPostBtnClicked         := False;
    btnPost.Enabled         := False;
    bFollowupDateChanged    := False;

    edJobNum.Enabled  := False;
    cbPart.Enabled    := False;
    edJobNum.Text := sJobNum;
    cbPart.Text   := sPart;

    if sPart <> '' then
      sJobNumFull := sJobNum + '-' + sPart
    else
      sJobNumFull:= sJobNum;

    Caption := 'Bid Information Form for Job #' + sJobNumFull + '';

    with dmLeads.qryJobInfo do begin
      Close;
      SQL.Clear;
      sql.Add('SELECT * FROM BidLog WHERE id = ''' + sJobID + '''');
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

//    with dmLeads.qryExtraQry3 do begin
//      Close;
//      SQL.Clear;
//      SQL.Add('SELECT Type FROM BidTypes');
//      Open;
//      cbbidlogtype.Properties.Items.Clear;
//      while not Eof do begin
//        cbbidlogtype.Properties.Items.Add(FieldByName('Type').AsString);
//        Next;
//      end;
//    end;

//    cbProjectType.Properties.Items.Clear;
//    cbMarkets.Properties.Items.Clear;
//
//    with dmLeads.tblMarkets do begin
//      if not Active then
//        Open;
//        First;
//        while not Eof do begin
////        cbProjectType.Properties.Items.Add(FieldByName('Market').AsString);
//        cbMarkets.Properties.Items.Add(FieldByName('Market').AsString);
//        Next;
//        end;    // while
//      end;    // with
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

  // if we have a close reason, then enable the reopen button.
  if cbBidResult.Text <> '' then
    btnReopenBid.Enabled := True;
  end;

  //allow data entry into Bid Information fields IF null
  if edBidDate.Text = '' then edBidDate.Enabled := True else edBidDate.Enabled := False;
  if edBidAmount.Text = '' then edBidAmount.Enabled := True else edBidAmount.Enabled := False;
  if edBidLF.Text = '' then edBidLF.Enabled := True else edBidLF.Enabled := False;
  if cbBidLogType.Text = '' then cbBidLogType.Enabled := True else cbBidLogType.Enabled := False;
  if cbJobStatus.Text = '' then cbJobStatus.Enabled := True else cbJobStatus.Enabled := False;

//  //disable Contractor Icon if coming from Contractor Data Entry Form
//  if sGrid = 'CONTRACTOR' then btnViewContractor.Enabled := False;

  btnPost.Enabled := False;
  btnCancel.Enabled := False;
end;

procedure TfrmSalesForm.LockDownLostBidBoxes;
begin
  inherited;
  if (cbBidResult.Text <> '') //and (edResultDate.Text <> '')
  then begin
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

procedure TfrmSalesForm.grdFollowUpDBTableView1ColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmSalesForm.grdFollowUpDBTableView1Editing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if sender.Controller.SelectedRecordCount <> 0 then
    AAllow:= False;
end;

procedure TfrmSalesForm.grdFollowUpDBTableView1EditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
    Abort;
end;

procedure TfrmSalesForm.gvBuyerDblClick(Sender: TObject);
var
  frmJobContactDEF : TfrmJobContactDEF;
begin
  inherited;
  sContactType := gvBuyer.DataController.DataSet.FieldValues['Contact_Type'];

  if sContactType = 'Job' then

  if gvBuyer.DataController.DataSource.DataSet.FieldValues['ID'] = '6250' then begin
    MessageDlg('You cannot edit the ''NA'' filler contact record.', mtError, [mbOK], 0);
    exit;
  end
  else

  try
    frmJobContactDEF := TfrmJobContactDEF.Create(Self);

      frmJobContactDEF.ContactID   := gvBuyer.DataController.DataSet.FieldbyName('ID').AsInteger;
      frmJobContactDEF.ContractorName  := frmSalesForm.sContractor;
      frmJobContactDEF.JobID := StrToInt(sJobID);
      frmJobContactDEF.ShowModal;
  finally
    frmJobContactDEF.Release;
    dmcontacts.qryBuyer.refresh;
  end
  else
  try
  if frmContactDEF = nil then
      frmContactDEF := TfrmContactDEF.Create(Self);

    with frmContactDEF do begin
      frmContactDEF.sContactID  := gvBuyer.DataController.DataSet.FieldValues['ID'];
      frmContactDEF.sJobID      := frmSalesForm.sJobID;
      frmContactDEF.sContractor := frmSalesForm.sContractor;
      frmContactDEF.sContactType:= frmSalesForm.sContactType;
      frmContactDEF.ShowModal;
    end;
  finally
    FreeAndNil(frmContactDEF);
  end;  // try/finally
  dmcontacts.qryBuyer.Refresh;
end;

procedure TfrmSalesForm.gvBuyerEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = gvBuyerEmail then
    AAllow := True;
end;

procedure TfrmSalesForm.gvContractorDblClick(Sender: TObject);
var
  frmJobContactDEF : TfrmJobContactDEF;
  frmContactDEF : TfrmContactDEF;
begin
  inherited;

  sContactType := gvContractor.DataController.DataSet.FieldValues['Contact_Type'];

  if sContactType = 'Job' then
  begin
    if gvContractor.DataController.DataSource.DataSet.FieldValues['ID'] = '6250' then
    begin
      MessageDlg('You cannot edit the ''NA'' filler contact record.', mtError, [mbOK], 0);
      exit;
    end
    else
    begin
      try
        frmJobContactDEF := TfrmJobContactDEF.Create(Self);
        frmJobContactDEF.ContactID := gvContractor.DataController.DataSet.FieldByName('ID').AsInteger;
        frmJobContactDEF.ContractorName := frmSalesForm.sContractor;
        frmJobContactDEF.JobID := StrToInt(sJobID);
        frmJobContactDEF.ShowModal;
      finally
        frmJobContactDEF.Release;
        dmcontacts.qryContractor.refresh;
      end;
    end;
  end
  else
  try
    frmContactDEF := TfrmContactDEF.Create(Self);
    frmContactDEF.sContactID := gvContractor.DataController.DataSet.FieldByName('ID').AsString;
    frmContactDEF.sJobID := frmSalesForm.sJobID;
    frmContactDEF.sContractor := frmSalesForm.sContractor;
    frmContactDEF.sContactType:= frmSalesForm.sContactType;
    frmContactDEF.ShowModal;
  finally
    frmContactDEF.Release;
  end;  // try/finally
  dmcontacts.qryContractor.Refresh;
end;


procedure TfrmSalesForm.gvContractorEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = gvContractorEmail then
    AAllow := True;
end;

procedure TfrmSalesForm.gvDesignerDblClick(Sender: TObject);
var
  frmJobContactDEF : TfrmJobContactDEF;
begin
  inherited;
  sContactType := gvDesigner.DataController.DataSet.FieldValues['Contact_Type'];

  if sContactType = 'Job' then

  if gvDesigner.DataController.DataSource.DataSet.FieldValues['ID'] = '6250' then begin
    MessageDlg('You cannot edit the ''NA'' filler contact record.', mtError, [mbOK], 0);
    exit;
  end
  else

  try
    frmJobContactDEF := TfrmJobContactDEF.Create(Self);
    frmJobContactDEF.ContactID := gvDesigner.DataController.DataSet.FieldByName('ID').AsInteger;
    frmJobContactDEF.ContractorName := frmSalesForm.sContractor;
    frmJobContactDEF.JobID := StrToInt(sJobID);
    frmJobContactDEF.ShowModal;
  finally
    frmJobContactDEF.Release;
    dmcontacts.qryDesigner.refresh;
  end
  else
  try
  if frmContactDEF = nil then
      frmContactDEF := TfrmContactDEF.Create(Self);

    with frmContactDEF do begin
      frmContactDEF.sContactID  := gvDesigner.DataController.DataSet.FieldValues['ID'];
      frmContactDEF.sJobID      := frmSalesForm.sJobID;
      frmContactDEF.sContractor := frmSalesForm.sContractor;
      frmContactDEF.sContactType:= frmSalesForm.sContactType;
      frmContactDEF.ShowModal;
    end;
  finally
    FreeAndNil(frmContactDEF);
  end;  // try/finally
  dmcontacts.qryDesigner.Refresh;
end;

procedure TfrmSalesForm.gvDesignerEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = gvDesignerEmail then
    AAllow := True;
end;

procedure TfrmSalesForm.gvJobSuperDblClick(Sender: TObject);
var
  frmJobContactDEF : TfrmJobContactDEF;
begin
  inherited;
  sContactType := gvJobSuper.DataController.DataSet.FieldValues['Contact_Type'];

  if sContactType = 'Job' then

  if gvJobSuper.DataController.DataSource.DataSet.FieldValues['ID'] = '6250' then begin
    MessageDlg('You cannot edit the ''NA'' filler contact record.', mtError, [mbOK], 0);
    exit;
  end
  else
  try
    frmJobContactDEF := TfrmJobContactDEF.Create(Self);
    frmJobContactDEF.ContactID := gvJobSuper.DataController.DataSet.FieldByName('ID').AsInteger;
    frmJobContactDEF.ContractorName := frmSalesForm.sContractor;
    frmJobContactDEF.JobID := StrToInt(sJobID);
    frmJobContactDEF.ShowModal;
  finally
    frmJobContactDEF.Release;
    dmcontacts.qryJobSuper.refresh;
  end
  else
  try
  if frmContactDEF = nil then
      frmContactDEF := TfrmContactDEF.Create(Self);

    with frmContactDEF do begin
      frmContactDEF.sContactID  := gvJobSuper.DataController.DataSet.FieldValues['ID'];
      frmContactDEF.sJobID      := frmSalesForm.sJobID;
      frmContactDEF.sContractor := frmSalesForm.sContractor;
      frmContactDEF.sContactType:= frmSalesForm.sContactType;
      frmContactDEF.ShowModal;
    end;
  finally
    FreeAndNil(frmContactDEF);
  end;  // try/finally
  dmcontacts.qryJobSuper.Refresh;
end;

procedure TfrmSalesForm.gvJobSuperEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = gvJobSuperEmail then
    AAllow := True;
end;

procedure TfrmSalesForm.gvOtherDblClick(Sender: TObject);
var
  frmJobContactDEF : TfrmJobContactDEF;
begin
  inherited;
  sContactType := gvOther.DataController.DataSet.FieldValues['Contact_Type'];

  if sContactType = 'Job' then

  if gvOther.DataController.DataSource.DataSet.FieldValues['ID'] = '6250' then
  begin
    MessageDlg('You cannot edit the ''NA'' filler contact record.', mtError, [mbOK], 0);
    exit;
  end
  else

  try
    frmJobContactDEF := TfrmJobContactDEF.Create(Self);
    frmJobContactDEF.ContactID := gvOther.DataController.DataSet.FieldByName('ID').AsInteger;
    frmJobContactDEF.ContractorName := frmSalesForm.sContractor;
    frmJobContactDEF.JobID  := StrToInt(sJobID);
    frmJobContactDEF.ShowModal;
  finally
    FreeAndNil(frmJobContactDEF);
    dmcontacts.qryOther.refresh;
  end
  else
  try
  if frmContactDEF = nil then
      frmContactDEF := TfrmContactDEF.Create(Self);

    with frmContactDEF do begin
      frmContactDEF.sContactID  := gvOther.DataController.DataSet.FieldValues['ID'];
      frmContactDEF.sJobID      := frmSalesForm.sJobID;
      frmContactDEF.sContractor := frmSalesForm.sContractor;
      frmContactDEF.sContactType:= frmSalesForm.sContactType;
      frmContactDEF.ShowModal;
    end;
  finally
    FreeAndNil(frmContactDEF);
  end;  // try/finally
  dmcontacts.qryOther.Refresh;
end;

procedure TfrmSalesForm.gvOtherEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = gvOtherEmail then
    AAllow := True;
end;

procedure TfrmSalesForm.gvOwnerDblClick(Sender: TObject);
var
  frmJobContactDEF : TfrmJobContactDEF;
begin
  inherited;
  sContactType := gvOwner.DataController.DataSet.FieldValues['Contact_Type'];

  if sContactType = 'Job' then

 if gvOwner.DataController.DataSource.DataSet.FieldValues['ID'] = '6250' then begin
    MessageDlg('You cannot edit the ''NA'' filler contact record.', mtError, [mbOK], 0);
    exit;
  end
  else

  try
    frmJobContactDEF := TfrmJobContactDEF.Create(Self);
    frmJobContactDEF.ContactID := gvOwner.DataController.DataSet.FieldByName('ID').AsInteger;
    frmJobContactDEF.ContractorName := frmSalesForm.sContractor;
    frmJobContactDEF.JobID := StrToInt(sJobID);
    frmJobContactDEF.ShowModal;
  finally
    FreeAndNil(frmJobContactDEF);
    dmcontacts.qryOwner.refresh;
  end
  else
  try
  if frmContactDEF = nil then
      frmContactDEF := TfrmContactDEF.Create(Self);

    with frmContactDEF do begin
      frmContactDEF.sContactID  := gvOwner.DataController.DataSet.FieldValues['ID'];
      frmContactDEF.sJobID      := frmSalesForm.sJobID;
      frmContactDEF.sContractor := frmSalesForm.sContractor;
      frmContactDEF.sContactType:= frmSalesForm.sContactType;
      frmContactDEF.ShowModal;
    end;
  finally
    FreeAndNil(frmContactDEF);
  end;  // try/finally
  dmcontacts.qryOwner.Refresh;
end;

procedure TfrmSalesForm.gvOwnerEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = gvOwnerEmail then
    AAllow := True;
end;

procedure TfrmSalesForm.lblRoleBuyerClick(Sender: TObject);
begin
  inherited;

    if frmSalesAvailableContacts = nil then
      Application.CreateForm(TfrmSalesAvailableContacts, frmSalesAvailableContacts);

    sContactType := 'Job';
    with frmSalesAvailableContacts do begin
      frmSalesAvailableContacts.sJobID      := frmSalesForm.sJobID;
      frmSalesAvailableContacts.sContractor := frmSalesForm.sContractor;
      frmSalesAvailableContacts.sAction     := 'CHANGE';
      frmSalesAvailableContacts.sCaller     := 'BUYER';
      frmSalesAvailableContacts.sContactType:= 'Job';
      frmSalesAvailableContacts.Caption     := 'Choose Buyer Contact...';
      frmSalesAvailableContacts.ShowModal;
    end;
    FreeAndNil(frmSalesAvailableContacts);
//    LoadJobInfo;
    FindContacts;
end;

procedure TfrmSalesForm.lblRoleBuyerMouseLeave(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crDefault;
end;

procedure TfrmSalesForm.lblRoleBuyerMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  Screen.Cursor := crHandPoint;
end;

procedure TfrmSalesForm.lblRoleContractorClick(Sender: TObject);
begin
  inherited;

    if frmSalesAvailableContacts = nil then
      Application.CreateForm(TfrmSalesAvailableContacts, frmSalesAvailableContacts);

    sContactType:= 'Contractor';
    with frmSalesAvailableContacts do begin
      frmSalesAvailableContacts.sJobID      := frmSalesForm.sJobID;
      frmSalesAvailableContacts.sContractor := frmSalesForm.sContractor;
      frmSalesAvailableContacts.sAction     := 'CHANGE';
      frmSalesAvailableContacts.sCaller     := 'CONTRACTOR';
      frmSalesAvailableContacts.sContactType:= 'Contractor';
      frmSalesAvailableContacts.Caption     := 'Choose Contractor Contact...';
      frmSalesAvailableContacts.ShowModal;
    end;
    FreeAndNil(frmSalesAvailableContacts);
//    LoadJobInfo;
    FindContacts;
end;

procedure TfrmSalesForm.lblRoleDesignerClick(Sender: TObject);
begin
  inherited;

    if frmSalesAvailableContacts = nil then
      Application.CreateForm(TfrmSalesAvailableContacts, frmSalesAvailableContacts);

    sContactType:= 'Job';
    with frmSalesAvailableContacts do begin
      frmSalesAvailableContacts.sJobID      := frmSalesForm.sJobID;
      frmSalesAvailableContacts.sContractor := frmSalesForm.sContractor;
      frmSalesAvailableContacts.sAction     := 'CHANGE';
      frmSalesAvailableContacts.sCaller     := 'DESIGNER';
      frmSalesAvailableContacts.sContactType:= 'Job';
      frmSalesAvailableContacts.Caption     := 'Choose Designer Contact...';
      frmSalesAvailableContacts.ShowModal;
    end;
    FreeAndNil(frmSalesAvailableContacts);
//    LoadJobInfo;
    FindContacts;
end;

procedure TfrmSalesForm.lblRoleJobSuperClick(Sender: TObject);
begin
  inherited;

    if frmSalesAvailableContacts = nil then
      Application.CreateForm(TfrmSalesAvailableContacts, frmSalesAvailableContacts);

    sContactType:= 'Job';
    with frmSalesAvailableContacts do begin
      frmSalesAvailableContacts.sJobID      := frmSalesForm.sJobID;
      frmSalesAvailableContacts.sContractor := frmSalesForm.sContractor;
      frmSalesAvailableContacts.sAction     := 'CHANGE';
      frmSalesAvailableContacts.sCaller     := 'JOBSUPER';
      frmSalesAvailableContacts.sContactType:= 'Job';
      frmSalesAvailableContacts.Caption     := 'Choose Job Supervisor Contact...';
      frmSalesAvailableContacts.ShowModal;
    end;
    FreeAndNil(frmSalesAvailableContacts);
//    LoadJobInfo;
    FindContacts;
end;

procedure TfrmSalesForm.lblRoleOtherClick(Sender: TObject);
begin
  inherited;

    if frmSalesAvailableContacts = nil then
      Application.CreateForm(TfrmSalesAvailableContacts, frmSalesAvailableContacts);

    sContactType:= 'Job';
    with frmSalesAvailableContacts do begin
      frmSalesAvailableContacts.sJobID      := frmSalesForm.sJobID;
      frmSalesAvailableContacts.sContractor := frmSalesForm.sContractor;
      frmSalesAvailableContacts.sAction     := 'CHANGE';
      frmSalesAvailableContacts.sCaller     := 'OTHER';
      frmSalesAvailableContacts.sContactType:= 'Job';
      frmSalesAvailableContacts.Caption     := 'Choose Other Contact...';
      frmSalesAvailableContacts.ShowModal;
    end;
    FreeAndNil(frmSalesAvailableContacts);
//    LoadJobInfo;
    FindContacts;
end;

procedure TfrmSalesForm.lblRoleOwnerClick(Sender: TObject);
begin
  inherited;

    if frmSalesAvailableContacts = nil then
      Application.CreateForm(TfrmSalesAvailableContacts, frmSalesAvailableContacts);

    sContactType:= 'Job';
    with frmSalesAvailableContacts do begin
      frmSalesAvailableContacts.sJobID      := frmSalesForm.sJobID;
      frmSalesAvailableContacts.sContractor := frmSalesForm.sContractor;
      frmSalesAvailableContacts.sAction     := 'CHANGE';
      frmSalesAvailableContacts.sCaller     := 'OWNER';
      frmSalesAvailableContacts.sContactType:= 'Job';
      frmSalesAvailableContacts.Caption     := 'Choose Owner Contact...';
      frmSalesAvailableContacts.ShowModal;
    end;
    FreeAndNil(frmSalesAvailableContacts);
//    LoadJobInfo;
    FindContacts;
end;

procedure TfrmSalesForm.FindContacts;
begin
    with dmcontacts.qryGrid do begin
      Close;
      sql.Clear;
      sql.add('SELECT *');
      sql.add('FROM DataEntryView WHERE ctJobID = ''' + sJobID + '''' );
       Open;
    end;
    sRoleBuyer      := VarNullToString(dmcontacts.qryGrid.FieldValues['Role_Buyer']);
    sRoleOwner      := VarNullToString(dmcontacts.qryGrid.FieldValues['Role_Owner']);
    sRoleJobSuper   := VarNullToString(dmcontacts.qryGrid.FieldValues['Role_JobSuper']);
    sRoleDesigner   := VarNullToString(dmcontacts.qryGrid.FieldValues['Role_Designer']);
    sRoleContractor := VarNullToString(dmcontacts.qryGrid.FieldValues['Role_Contractor']);
    sRoleOther      := VarNullToString(dmcontacts.qryGrid.FieldValues['Role_Other']);

    with dmcontacts.qryBuyer do begin
      Close;
      sql.Clear;
      sql.add('SELECT * ');
      sql.add('FROM Leads_Contacts WHERE ID = ''' + sRoleBuyer + '''' );
      Open;
    end;

    with dmcontacts.qryOwner do begin
      Close;
      sql.Clear;
      sql.add('SELECT * ');
      sql.add('FROM Leads_Contacts WHERE ID = ''' + sRoleOwner + '''' );
      Open;
    end;

     with dmcontacts.qryJobSuper do begin
      Close;
      sql.Clear;
      sql.add('SELECT * ');
      sql.add('FROM Leads_Contacts WHERE ID = ''' + sRoleJobSuper + '''' );
      Open;
    end;

    with dmcontacts.qryDesigner do begin
      Close;
      sql.Clear;
      sql.add('SELECT * ');
      sql.add('FROM Leads_Contacts WHERE ID = ''' + sRoleDesigner + '''' );
      Open;
    end;

    with dmcontacts.qryContractor do begin
      Close;
      sql.Clear;
      sql.add('SELECT * ');
      sql.add('FROM Leads_Contacts WHERE ID = ''' + sRoleContractor + '''' );
      Open;
    end;

    with dmcontacts.qryOther do begin
      Close;
      sql.Clear;
      sql.add('SELECT * ');
      sql.add('FROM Leads_Contacts WHERE ID = ''' + sRoleOther + '''' );
      Open;
    end;
end;


procedure TfrmSalesForm.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmLeads.qryJobInfo.Close;
  dmLeads.qryJobInfo.Open;
  dmLeads.qryFollowUP.Close;
  dmLeads.qryFollowUP.Open;
  with dmContacts do begin
    qryGrid.Close;
    qryGrid.Open;
    qryCon.Close;
    qryCon.Open;
    qryBuyer.Close;
    qryBuyer.Open;
    qryOwner.Close;
    qryOwner.Open;
    qryJobSuper.Close;
    qryJobSuper.Open;
    qryDesigner.Close;
    qryDesigner.Open;
    qryContractor.Close;
    qryContractor.Open;
    qryOther.Close;
    qryOther.Open;
  end;
  btnPost.Enabled := False;
  btnCancel.Enabled := False;
  bFollowupDateChanged    := False;
  cbBidResultExit(cbBidResult);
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

  if (cbBidResult.Text <> '') and (edResultDate.Text <> '') and not bOldLostJob then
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
  btnCancel.Enabled       := False;
  bPostBtnClicked         := False;
  bDatabaseHasBeenUpdated := True;
  bPostSuccessful         := True;
  bFollowupDateChanged    := False;
  LockDownLostBidBoxes;
end;

procedure TfrmSalesForm.btnReassignSalesRepClick(Sender: TObject);
begin
  inherited;
  if not Assigned(frmBidChangelog) then
    frmBidChangelog := TfrmBidChangelog.Create(Self);
  with frmBidChangelog do begin
    sJobID := Self.sJobID;
    sOldRep := edSalesRep.Text;
    ShowModal;
  end;
  edSalesRep.DataBinding.DataSource.DataSet.Refresh;
  btnPost.Enabled   := False;
  btnCancel.Enabled := False;
  FreeAndNil(frmBidChangeLog);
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
  memoAwardReason.DataBinding.Field.Value  := NULL;

  cbBidResult.Enabled       := True;
  cbBidCloseDetail.Enabled  := True;
  edResultDate.enabled      := True;
  cbAwardedTo.Enabled       := True;
  memoAwardReason.Enabled   := True;

  // dataset was not ready... so post
  if bNeedsPosting then
    dmLeads.qryJobInfo.Post;
end;

procedure TfrmSalesForm.btnViewContractorClick(Sender: TObject);
begin
  inherited;
  // show contractor data entr form
  if edContractor.Text = '' then
    exit;

  try
//        if frmDataEntry <> nil then FreeAndNil(frmDataEntry);

        if frmLeadsDataEntry = nil then
          Application.CreateForm(TfrmLeadsDataEntry, frmLeadsDataEntry);

        with frmLeadsDataEntry do begin
          if WindowState = wsMinimized then
            WindowState:= wsMaximized;
          ShowForm(edContractor.Text);
        end;    // with
  finally
      	// free resources
        FreeAndNil(frmLeadsDataEntry);
  end;  // try/finally
end;

procedure TfrmSalesForm.cbAwardedToEditing(Sender: TObject;
  var CanEdit: Boolean);
begin
  inherited;
  if (cbBidResult.Text = '') then
    CanEdit:= False;
end;

procedure TfrmSalesForm.cbAwardedToPropertiesPopup(Sender: TObject);
begin
  inherited;
  if (cbBidResult.Text = '') then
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
  LostBidsExit(Sender);
end;


procedure TfrmSalesForm.cbBidResultExit(Sender: TObject);
var
  bLockDown: Boolean;
  iIndex: Integer;
begin
  inherited;

  if edSalesDate.Text <> '' then begin
          dmLeads.qryJobInfo.Edit;
          dmLeads.qryJobInfo.FieldByName('bidresult').Clear;
          messagedlg('This job has been sold and cannot be a lost bid. Please see Admin.', mtError, [mbOK], 0);
          exit;
  end
  else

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
        cbBidCloseDetail.Style.StyleController:= cxEditStyleControllerNormal;
        cbAwardedTo.Style.StyleController:= cxEditStyleControllerNormal;
        memoAwardReason.Style.StyleController:= cxEditStyleControllerNormal;
        exit;
      end;
      //one of the user editable fields has been populated...  set the date to now for result date and set appropriate style controllers.
      //if not bSuperUser then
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

  else if (cbBidResult.Text = '') then begin
    cbBidCloseDetail.Properties.Items.Clear;
//    cbBidCloseDetail.Text := '';
    edResultDate.Clear;
    cbAwardedTo.Text := '';
    cbAwardedTo.Properties.Items.Clear;
    memoAwardReason.Lines.Clear;
    memoAwardReason.Text := '';
  end;
end;


procedure TfrmSalesForm.cbPartEnter(Sender: TObject);
begin
  inherited;
  if edJobNum.Text = '' then
    exit;

  //Lookup and populate Part drop down.
  with cbPart do begin
    Properties.Items.Clear;
    Clear;
  end;    // with

  // get all jobs w/this part.
  with dmcontacts.qrySearch do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT Part FROM PCJobData WHERE JobNum = ''' + edJobNum.Text +
            ''' AND Part <> '''' AND Part IS NOT NULL ORDER BY Part');
    Open;
    First;
    while not Eof do begin
      cbPart.Properties.Items.Add(Fields[0].AsString);
      Next;
    end;    // while
  end;
end;

procedure TfrmSalesForm.cbPartExit(Sender: TObject);
begin
  inherited;
  LoadJobInfo;
end;

procedure TfrmSalesForm.cbPartKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then
    SendMessage(Self.Handle,WM_NEXTDLGCTL,0,0);
end;

procedure TfrmSalesForm.edBidDateExit(Sender: TObject);
begin
  inherited;
//  if pctUser.SecLvl <> 111 then begin
    if edBidDate.Text <> '' then begin
      if  dmLeads.qryJobInfo['bidsubmitted'] <> (Today) then begin
          dmLeads.qryJobInfo.Edit;
          dmLeads.qryJobInfo.FieldByName('bidsubmitted').Clear;
          messagedlg('Please enter todays date.', mtError, [mbOK], 0);
      edBidDate.SetFocus
      end;
    end;
//  end;
end;

procedure TfrmSalesForm.edBidDatePropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  btnPost.Enabled    := True;
  btnCancel.Enabled  := True;
end;

procedure TfrmSalesForm.edCustomerExpectedPropertiesChange(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled;
  btnCancel.Enabled; 
end;

procedure TfrmSalesForm.edJobNumEnter(Sender: TObject);
begin
  inherited;
  edJobNum.Clear;
  cbPart.Clear;
  with dmContacts do begin
    qryGrid.Close;
    qryCon.Close;
    qryBuyer.Close;
    qryOwner.Close;
    qryJobSuper.Close;
    qryDesigner.Close;
    qryContractor.Close;
    qryOther.Close;
  end;
end;

procedure TfrmSalesForm.edJobNumExit(Sender: TObject);
begin
  inherited;
  LoadJobInfo;
//  edJobnum.Enabled  := False;
  cbPart.Clear;
  cbPart.SetFocus
end;

procedure TfrmSalesForm.edJobNumKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then
    SendMessage(Self.Handle,WM_NEXTDLGCTL,0,0);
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

procedure TfrmSalesForm.edSiteReadyPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmSalesForm.edSiteReadyPropertiesInitPopup(Sender: TObject);
begin
  inherited;

  if frmSiteReadyChangeLog = nil then
    frmSiteReadyChangeLog := TfrmSiteReadyChangeLog.Create(Self);

  with frmSiteReadyChangeLog do begin
    frmSiteReadyChangeLog.sPart   := cbPart.Text;
    frmSiteReadyChangeLog.sJobNum := edJobNum.Text;
    frmSiteReadyChangeLog.dtOldSiteReady := StrToDate(edSiteReady.Text);
    ShowModal;

//    if qryEditData.FieldValues['Site_Ready_Date'] <> NULL then
//      dtLastChangeDate := qryEditData.FieldValues['Site_Ready_Date'];
//    ShowModal;

//     if we have a new date...
    if frmSiteReadyChangeLog.dtNewSiteReady <> 0 then begin
     edSiteReady.DataBinding.DataSource.DataSet.Edit;
     edSiteReady.DataBinding.DataSource.DataSet.FieldValues['Site_Ready_Date'] := frmSiteReadyChangeLog.dtNewSiteReady;
    end;
  end;
  
  edSiteReady.Invalidate;
  Self.Refresh;
  FreeAndNil(frmSiteReadyChangeLog);
  Abort;
end;

// load Job info
procedure TfrmSalesForm.LoadJobInfo;
var sSQL, sSQL2 : string;
begin

  //validate jobnumber
  if edJobNum.Text = '' then exit;

  with dmcontacts.qrygrid do begin
    sql.clear;
    sSQL := 'select * ';
    sSQL := sSQL +  'from DataEntryView where jobnum =''' + edJobNum.Text + '''' ;
    if cbPart.Text <> '' then
      sSQL := sSQL +  ' AND part = ''' + cbPart.Text +'''';
    sql.Add(sSQL);
    Open;

    sContractor := VarNullToString(FieldValues['Contractor']);

    if RecordCount > 0 then begin
      sJobID            := FieldValues['ctjobid'];
      sJobnum           := edJobNum.Text;
      sPart             := cbPart.Text;
      sContractor       := VarNullToString(FieldValues['Contractor']);
      sJobName          := VarNullToString(FieldValues['job_name']);
      sJobLocation      := VarNullToString(FieldValues['job_location']);
      sStreetNum        := VarNullToString(FieldValues['streetnum']);
      sStreetAddress    := VarNullToString(FieldValues['streetadress']);
      sSuitePOBox       := VarNullToString(FieldValues['suitepobox']);
      sState            := VarNullToString(FieldValues['state']);
      sZip              := VarNullToString(FieldValues['zip']);
      sSalesRep         := VarNullToString(FieldValues['sales_initial']);
      Close;

      edJobnum.Text       := sJobnum;
      cbPart.Text         := sPart;
      edContractor.Text   := sContractor;
      edJobName.Text      := sJobName;
      edjsCity.Text         := sJobLocation;
      edjsStreetNum.Text    := sStreetNum;
      edjsStreetName.text   := sStreetAddress;
      edjsSuitePOBox.Text   := sSuitePOBox;
      edjsState.Text        := sState;
      edjsZip.Text          := sZip;
      edSalesRep.Text       := sSalesRep;

      with dmcontacts.qrycon do begin
        sql.clear;
        sSQL2 := 'select * ';
        sSQL2 := sSQL2 +  'from Contractor where name =''' + sContractor + '''' ;
        sql.Add(sSQL2);
        Open;
      end;
    FindContacts;
    end
    else begin
    MessageDlg('Job number not found.'+#13+#10+'    Please try again.', mtError, [mbOK], 0);
    edJobNum.Clear;
    dmcontacts.qrycon.Close;
    dmcontacts.qryGrid.Close;
    end;
end;
end;

function TfrmSalesForm.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmSalesForm.memoCommentsPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
end;

procedure TfrmSalesForm.mitmAboutClick(Sender: TObject);
begin
  inherited;
  with frmAbout do begin
    //set description & pic.
    memAppDescription.Lines.Clear;
    memAppDescription.Lines.Add('A form to view complete information for a particular job.');
    try
      ShowModal;
    finally
      FreeAndNil(frmAbout);
    end;
  end;
end;

procedure TfrmSalesForm.pnljobinfoResize(Sender: TObject);
begin
  inherited;
  exit;
end;

end.


