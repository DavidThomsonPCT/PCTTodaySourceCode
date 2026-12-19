unit ufrmSalesDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, ToolWin, dxSkinsCore,
  cxGraphics, System.UITypes, ComObj, ActiveX,
  cxDBEdit, cxMaskEdit, cxDropDownEdit, cxTextEdit, cxMemo, cxControls,
  cxContainer, cxEdit, StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxLabel, cxCalendar, cxCurrencyEdit, cxStyles, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, DB, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, cxLookAndFeelPainters, cxButtons, cxHyperLinkEdit,
  JvExForms, JvScrollBox, cxCheckBox, ADODB, cxLookAndFeels, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, System.StrUtils, Vcl.AppEvnts, Datasnap.Provider,
  Datasnap.DBClient, Winapi.ShellAPI;

type
  TfrmSalesDEF = class(TPCTSecureForm)
    pblJobInfo: TJvCaptionPanel;
    gbJobInfo: TGroupBox;
    lbljobnum: TLabel;
    lblpart: TLabel;
    lblJobOwner: TLabel;
    lblBuyer: TLabel;
    lblSalesRep: TLabel;
    lblUnits: TLabel;
    lblMarket: TLabel;
    lblcontractor: TLabel;
    edOwner: TcxDBTextEdit;
    edBuyer: TcxDBTextEdit;
    edSalesRep: TcxDBTextEdit;
    edUnits: TcxDBTextEdit;
    cbMarkets: TcxDBComboBox;
    edcontractor: TcxDBTextEdit;
    gbjobsiteinfo: TGroupBox;
    lblcity: TLabel;
    lblstate: TLabel;
    lblzip: TLabel;
    lblsuitepobox: TLabel;
    lblstreetname: TLabel;
    lblstreetnum: TLabel;
    lblSiteComments: TLabel;
    edStreetNum: TcxDBTextEdit;
    edCity: TcxDBTextEdit;
    edState: TcxDBTextEdit;
    edZip: TcxDBTextEdit;
    edSuitePOBox: TcxDBTextEdit;
    edStreetName: TcxDBTextEdit;
    memSiteComments: TcxDBMemo;
    edJobNum: TcxDBTextEdit;
    cbPart: TcxDBTextEdit;
    lbljobname: TLabel;
    edjobname: TcxDBTextEdit;
    pnlContacts: TJvCaptionPanel;
    JvScrollBox1: TJvScrollBox;
    pnlMain: TPanel;
    pnlMasterChangelog: TJvCaptionPanel;
    grdChangelog: TcxGrid;
    tvChangelog: TcxGridDBTableView;
    tvChangelogID: TcxGridDBColumn;
    tvChangelogJobID: TcxGridDBColumn;
    tvChangelogLogInDate: TcxGridDBColumn;
    tvChangelogLoggedInBy: TcxGridDBColumn;
    tvChangelogContact: TcxGridDBColumn;
    tvChangelogSiteReady: TcxGridDBColumn;
    tvChangelogMfgStart: TcxGridDBColumn;
    tvChangelogCommittedDelivery: TcxGridDBColumn;
    tvChangelogPlannedInstall: TcxGridDBColumn;
    tvChangelogComment: TcxGridDBColumn;
    tvChangelogNextFollowUp: TcxGridDBColumn;
    tvChangelogCommit7: TcxGridDBColumn;
    tvChangelogSite7: TcxGridDBColumn;
    lvChangelog: TcxGridLevel;
    tvChangelogServices: TcxGridDBColumn;
    spProductionDaysBetween: TADOStoredProc;
    spSendSQLEmail: TADOStoredProc;
    tvChangelogDeliveryStatus: TcxGridDBColumn;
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
    JvCaptionPanel1: TJvCaptionPanel;
    edtDeliveryComments: TcxDBMemo;
    datPCJobData: TADODataSet;
    dsPCJobData: TDataSource;
    pnlSoldandCabinet: TPanel;
    pnlSales: TJvCaptionPanel;
    cbSalesMeasure: TcxDBDateEdit;
    cbDepositReceived: TcxDBDateEdit;
    cbFinalMeasure: TcxDBDateEdit;
    cxLabel15: TcxLabel;
    cxLabel16: TcxLabel;
    cxLabel19: TcxLabel;
    cbGreenFolderComplete: TcxDBDateEdit;
    cxLabel22: TcxLabel;
    cxLabel1: TcxLabel;
    cxDBDateEdit9: TcxDBDateEdit;
    pnlSalesEng: TJvCaptionPanel;
    Label11: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    edFinalizedAmount: TcxDBCurrencyEdit;
    cbFinalizedDate: TcxDBDateEdit;
    edFinalizedLF: TcxDBTextEdit;
    cbFinalTouchUp: TcxDBCheckBox;
    cbKnobsPulls: TcxDBCheckBox;
    cbReturnTrip: TcxDBCheckBox;
    cbAppliancePanelMeasure: TcxDBCheckBox;
    cbAppliancePanelInstall: TcxDBCheckBox;
    cbInstallFinishedFloor: TcxDBCheckBox;
    cbTrashPickUp: TcxDBCheckBox;
    cxDBCheckBox1: TcxDBCheckBox;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    btnContractor: TToolButton;
    ToolButton5: TToolButton;
    dsProductLineSummary: TDataSource;
    gbProductLines: TGroupBox;
    grdPLSummary: TcxGrid;
    tvPLSummary: TcxGridDBTableView;
    tvPLSummaryJobID: TcxGridDBColumn;
    tvPLSummaryProductLine: TcxGridDBColumn;
    tvPLSummarySortOrder: TcxGridDBColumn;
    tvPLSummaryStageDate: TcxGridDBColumn;
    tvPLSummaryStage: TcxGridDBColumn;
    tvPLSummaryScheduledDeliveryDate: TcxGridDBColumn;
    lvPLSummary: TcxGridLevel;
    srProductLines: TcxStyleRepository;
    styDesignService: TcxStyle;
    styCabinets: TcxStyle;
    stySolidSurface: TcxStyle;
    styFloor: TcxStyle;
    styWood: TcxStyle;
    styCarpet: TcxStyle;
    styAppliances: TcxStyle;
    styWindow: TcxStyle;
    spViewProductLines: TADOStoredProc;
    qryOldNewSendMail: TADODataSet;
    qryGFCSendMail: TADODataSet;
    JvCaptionPanel2: TJvCaptionPanel;
    mComments: TcxDBMemo;
    btnDelEmail: TcxButton;
    tvJobContactsDelEmail: TcxGridDBColumn;
    cdsJobContacts: TClientDataSet;
    dspJobContacts: TDataSetProvider;
    cdsJobContactsJobID: TBCDField;
    cdsJobContactsID: TIntegerField;
    cdsJobContactsFirst_Name: TWideStringField;
    cdsJobContactsLast_Name: TWideStringField;
    cdsJobContactsPhone: TWideStringField;
    cdsJobContactsCell: TWideStringField;
    cdsJobContactsEmail: TWideStringField;
    cdsJobContactsName: TWideStringField;
    cdsJobContactsTitle: TWideStringField;
    cdsJobContactsRoleType: TStringField;
    cdsJobContactsSort: TIntegerField;
    cdsJobContactsDelEmail: TBooleanField;
    spEmailDeliveryNotification: TADOStoredProc;
    insChangelog: TADOCommand;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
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
    function VarNullToString(varValue: Variant): string;
    procedure gvContractorEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvChangelogKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvChangelogMouseDown(Sender: TObject;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure tvChangelogCanFocusRecord(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      var AAllow: Boolean);
    procedure tvChangelogColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvChangelogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvChangelogEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvChangelogNextFollowUpPropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure tvChangelogPlannedInstallGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer;
      var AText: string);
    procedure gvFollowupFollowUp_DatePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure SendEmail;
    procedure FindCurrentDates;
    procedure SendSQLEmail(sRecipients: String; slBody, slAttachments: TStringList;
      sSubject: String);
    procedure tvJobContactsDblClick(Sender: TObject);
    procedure tvJobContactsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure Clear1Click(Sender: TObject);
    procedure edtDeliveryCommentsEditing(Sender: TObject; var CanEdit: Boolean);
    procedure tvPLSummaryProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure btnDelEmailClick(Sender: TObject);
//    procedure PostMasterChangelog;
  private
    { Private declarations }
    procedure GetProductLineSummary(const aJobID: integer);
    procedure GetJobContacts(const aJobID: integer);
    procedure UpdateJobRole(const aRole: String; const aJobID: integer);
    procedure SendHTMLEmail_Outlook;
  public
    { Public declarations }
    bLoadingData: Boolean;
    sAction, sJobID, sJobNum, sPart, sJobNumFull, sJobStage, sCaller, sNewReady,
    sReady, sNewStart, sStart, sNewDelivery, sDelivery, sNewInstall, sInstall,
    sCalcMfg,  sCalcSite, sToday, sSRDisplay, sCDDisplay, sPLDisplay,
    sContractor, sBuyer, sOwner, sDesigner, sJobSuper, sGrid, sContactID,
    sSentContractor, sSiteReady, sFollowUp, sClass, sCustomerDate, sFinalized,
    sNewMfg, sOldMfgStart, sOldReady, sOldDelivery, sOldInstall, sContractorID, sOldStatus,
    sServices, sContractorName : string;
    dCDDisplay, dPLDisplay, dAutoDelivery, dAutoInstall : TDateTime;
    dtLastChangeDate, dtNewDateOut, dtOldSiteReady, dtCustomer: TDateTime;
    bChanged, bEmail: Boolean;
    sCount, sCount2: string;
    procedure LoadDates;
    function DateBackDated(const aDate: TDateTime) : boolean;
  end;

var
  frmSalesDEF: TfrmSalesDEF;

implementation

uses
  udmSalesDEF, ufrmSiteReady, ufrmJobContactsForm, ufrmCloseQualifying,
  ufrmCloseBid, ufrmLeadsDataEntry, ufrmBidChangelog, pctUserClass,
  ufrmJobContactDEF, udmContacts, uGasBinder, udmGasBinder, ufrmAvailableContacts,
  udmJobContacts, ufrmJobContactList, ufrmShowEmailInfo, ufrmEmailDeliveryNotification; //, ugbSendEmail;

{$R *.dfm}

procedure TfrmSalesDEF.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmSalesDEF.qryGrid.Cancel;
  dmSalesDEF.qryMasterHistory.Cancel;
  datPCJobData.Cancel;

  sNewReady := '';
  sNewStart := '';
  sNewDelivery := '';
  sNewInstall := '';
  bEmail := False;

  btnPost.Enabled := False;
  btnCancel.Enabled := False;
end;

procedure TfrmSalesDEF.btnCloseBidClick(Sender: TObject);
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

procedure TfrmSalesDEF.btnContractorClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourglass;
  try
    if frmLeadsDataEntry = nil then
      Application.CreateForm(TfrmLeadsDataEntry, frmLeadsDataEntry);

    with frmLeadsDataEntry do
    begin
      frmLeadsDataEntry.sSentContractor := edContractor.Text;
      frmLeadsDataEntry.iContractorID := StrToInt(frmSalesDEF.sContractorID);
      frmLeadsDataEntry.sCaller := 'BIDLOG';
      frmLeadsDataEntry.ShowModal;
    end; // withlesForm.ShowModal;
  finally
    FreeAndNil(frmLeadsDataEntry);
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmSalesDEF.btnPostClick(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  //CHECK REQUIRED FIELDS
  with dmSalesDEF.qryMasterHistory do
  begin
    if (State IN [dsInsert, dsEdit]) then
    begin
      with tvChangelog.DataController do
      begin
        if VarToStr(GetValue(-1, tvChangelogComment.Index)) = '' then
        begin
          MessageDlg('Please fill in the ''Comments'' field before posting a date change record.', mtError, [mbOK], 0);
          exit;
        end
        else
        if VarToStr(GetValue(-1, tvChangelogNextFollowUp.Index)) = '' then
        begin
          MessageDlg('Please fill in the ''Follow-up Date'' field before posting a date change record.', mtError, [mbOK], 0);
          exit;
        end
        else
        if ((VarToStr(GetValue(-1, tvChangelogDeliveryStatus.Index)) = '')) then
        begin
          MessageDlg('Please fill in the ''Delivery Status'' field before posting a date change record.', mtError, [mbOK], 0);
          exit;
        end
        else
        if VarToStr(GetValue(-1, tvChangelogContact.Index)) = '' then
        begin
          MessageDlg('Please fill in the ''Contact'' field before posting a date change record.', mtError, [mbOK], 0);
          exit;
        end;
      end;
    end;
  end;

  LoadDates;

  with dmContacts.qryContractor do
  begin
    if (State IN [dsInsert, dsEdit]) then Post;
  end;
  with dmContacts.qryOwner do
  begin
    if (State IN [dsInsert, dsEdit]) then Post;
  end;
  with dmContacts.qryBuyer do
  begin
    if (State IN [dsInsert, dsEdit]) then Post;
  end;
  with dmContacts.qryDesigner do
  begin
    if (State IN [dsInsert, dsEdit]) then Post;
  end;

  //POST TO GRID FROM MASTER
  with dmSalesDEF.qryGrid do
  begin
    if (dmSalesDEF.qryMasterHistory.State IN [dsInsert, dsEdit]) then
    begin
      Edit;
      if sServices <> '' then FieldValues['Services'] := sServices;

      FieldValues['nextfollowupdate'] := dmSalesDEF.qryMasterHistory.FieldValues['NextFollowUp'];
//      FieldValues['Site_Ready_Date']  := dmSalesDEF.qryMasterHistory.FieldValues['SiteReady'];
//      FieldValues['Committed_Delivery_Date'] := dmSalesDEF.qryMasterHistory.FieldValues['CommittedDelivery'];

//      if (sServices <> 'Delivery Only') AND (sServices <> 'Will Call') then
//        FieldValues['Planned_Install_Date'] := dmSalesDEF.qryMasterHistory.FieldValues['PlannedInstall']
//      else
//        FieldValues['Planned_Install_Date'] := NULL;

//      FieldValues['Mfg_Start'] := dmSalesDEF.qryMasterHistory.FieldValues['MfgStart'];
      FieldValues['Last_FollowedUp_On'] := dmSalesDEF.qryMasterHistory.FieldValues['LogInDate'];
      FieldValues['Committed_Delivery_Qualifier'] := dmSalesDEF.qryMasterHistory.FieldByName('DeliveryStatus').AsString;
    end;
    if (State IN [dsInsert, dsEdit]) then
    begin
      Post;
    end;
  end;

  if (datPCJobData.State IN [dsInsert, dsEdit]) then datPCJobData.Post;

  //POST TO MASTER
  with dmSalesDEF.qryMasterHistory do
  begin
    if (State IN [dsInsert, dsEdit]) then
    begin
      with dmSalesDEF.qryMasterHistory do
      begin
        Edit;
        FieldValues['LogInDate'] := Now;
        FieldValues['LoggedInBy'] := gasBinder.UserID;
        FieldValues['JobID'] := self.sJobID;
        FieldValues['Contact'] := tvChangelogContact.DataBinding.Field.Value;
        FieldValues['Comment'] := tvChangelogComment.DataBinding.Field.Value;
        FieldValues['NextFollowup'] := tvChangelogNextFollowUp.DataBinding.Field.Value;

//        if ((sNewDelivery = '') and (sDelivery <> '')) then
//        begin
//          FieldValues['CommittedDelivery'] := sDelivery;
//          sNewDelivery := sDelivery;
//        end
//        else
//        if (sNewDelivery <> '') then
//        begin
//          FieldValues['CommittedDelivery'] := sNewDelivery;
//          sDelivery := sNewDelivery;
//        end;
//
//        if ((sNewReady = '') and (sReady <> '')) then
//        begin
//          FieldValues['SiteReady'] := sReady;
//          sNewReady := sReady;
//        end
//        else
//        if (sNewReady <> '') then
//        begin
//          FieldValues['SiteReady'] := sNewReady;
//          sReady := sNewReady;
//        end;
//        if ((sNewStart = '') and (sStart <> '')) then
//        begin
//          FieldValues['MfgStart'] := sStart;
//          sNewStart := sStart;
//        end
//        else
//        if (sNewStart <> '') then
//        begin
//          FieldValues['MfgStart'] := sNewStart;
//          sStart := sNewStart;
//        end;
//
//       if sServices <> '' then FieldValues['Services'] := sServices;
//
//        if (sServices <> 'Delivery Only') AND (sServices <> 'Will Call') then
//        begin
//          if ((sNewInstall = '') and (sInstall <> '')) then
//          begin
//            FieldValues['PlannedInstall'] := sInstall;
//            sNewInstall := sInstall;
//          end
//          else if (sNewInstall <> '') then
//          begin
//            FieldValues['PlannedInstall'] := sNewInstall;
//            sInstall := sNewInstall;
//          end;
//        end
//        else FieldValues['PlannedInstall'] := NULL;
        Post;
      end;
    end;

    with dmSalesDEF.qrySearch do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM PCJobData WHERE ID = ''' + self.sJobID +
        ''' AND Committed_Delivery_Date > Mfg_Start ORDER BY Mfg_Start, Orders ');
      Open;
      sStart := VarNullToString(FieldValues['Mfg_Start']);
      sDelivery := VarNullToString(FieldValues['Committed_Delivery_Date']);
      if sStart <> '' then spProductionDaysBetween.ExecProc;
    end;

    {If Committed Delivery date has moved up 6 weeks}
    if bEmail then
    begin
      SendEmail;

      MessageBox(0, 'A notification email has been sent!', 'Success!',MB_ICONWARNING or MB_OK);
    end;

    with dmSalesDEF.qryMasterHistory do
    begin
      Close;
      Open;
    end;

//    PostMasterChangelog;

    btnPost.Enabled := False;
    btnCancel.Enabled := False;

    sReady := '';
    sNewReady := '';
    sSRDisplay := '';

    sStart := '';
    sNewStart := '';

    sDelivery := '';
    sNewDelivery := '';
    dCDDisplay := 0;   //MT

    sInstall := '';
    sNewInstall := '';
    sPLDisplay := '';

    bEmail := False;

    Toolbar1.SetFocus;
  end;
end;

procedure TfrmSalesDEF.Clear1Click(Sender: TObject);
var
  iRecordID : integer;
  sJobID, sRole: String;
begin
  inherited;
  iRecordID := tvJobContacts.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsJobID.Index));
  sRole := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsRoleType.Index));
  UpdateJobRole(sRole, StrToIntDef(sJobID,0));
  GetJobContacts(StrToIntDef(sJobID,0));
end;

procedure TfrmSalesDEF.btnDelEmailClick(Sender: TObject);
var
  sRecipients: String;
  frmEmailDeliveryNotification: TfrmEmailDeliveryNotification;
begin
  inherited;
  if cdsJobContacts.State in dsEditModes then cdsJobContacts.Post;
  cdsJobContacts.DisableControls;
  cdsJobContacts.First;
  while not cdsJobContacts.eof do
  begin
    if cdsJobContacts.FieldByName('DelEmail').AsBoolean then
    begin
      if Length(cdsJobContacts.FieldByName('Email').AsString) > 0 then
        sRecipients := sRecipients + cdsJobContacts.FieldByName('Email').AsString+';';
    end;
    cdsJobContacts.Next;
  end;
  cdsJobContacts.First;
  cdsJobContacts.EnableControls;

  frmEmailDeliveryNotification := TfrmEmailDeliveryNotification.Create(self);
  try
    frmEmailDeliveryNotification.JobID := StrToIntDef(sJobID,0);
    frmEmailDeliveryNotification.Recipients := sRecipients;
    frmEmailDeliveryNotification.UserID := gasBinder.UserID;
    frmEmailDeliveryNotification.ShowModal;
  finally
    frmEmailDeliveryNotification.Release;
  end;

  insChangelog.Parameters.ParamByName('JobID').Value := sJobID;
  insChangelog.Execute;
end;

function TfrmSalesDEF.DateBackDated(const aDate: TDateTime): boolean;
begin
  Result := aDate < Date;
end;

procedure TfrmSalesDEF.edtDeliveryCommentsEditing(Sender: TObject;
  var CanEdit: Boolean);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmSalesDEF.LoadDates;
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

procedure TfrmSalesDEF.FormClose(Sender: TObject; var Action: TCloseAction);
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

procedure TfrmSalesDEF.FormCreate(Sender: TObject);
begin
  FormRev := '1.3b';
  inherited;
  bLoadingData := True;
end;

procedure TfrmSalesDEF.FormShow(Sender: TObject);
begin
  inherited;
  ToolBar1.SetFocus;
  btnPost.Enabled := False;
  btnCancel.Enabled := False;
  pnlMasterChangeLog.Visible := True;
  grdChangelog.Visible := True;
  bEmail := False;

//  btnByPass.Visible :=
//    (gasBinder.UserID = 'MichellG') or (gasBinder.UserID = 'DavidT') or (gasBinder.UserID = 'Mitchell');

  if sCaller = 'Contractor' then btnContractor.Enabled := False;

  if sCaller = 'DELLOG' then pnlMain.Visible := True;

  FindCurrentDates;

  with dmSalesDEF.qryMasterHistory do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM ChangeLog_Master ');
    Sql.Add('WHERE JobID = ''' + self.sJobID + ''' ');
    Sql.Add('ORDER By ID DESC ');
    Open;
  end;

//  UpdateDates;

  with dmSalesDEF.qryGrid do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM BidLog WHERE ID = ''' + self.sJobID + ''' ');
    Open;
    dtLastChangeDate := StrToDate(NullDate(FieldValues['nextfollowupdate']));        // and (fieldvalues['Nextfollowupdate'] <> '')
    sJobStage := VarNullToString(FieldValues['JobStage']);
    dtOldSiteReady := StrToDate(NullDate(FieldValues['Site_Ready_Date']));
    sSiteReady := VarNullToString(FieldValues['Site_Ready_Date']);
    sOldMfgStart := VarNullToString(FieldValues['Mfg_Start']);
    sOldDelivery := VarNullToString(FieldValues['Committed_Delivery_Date']);
    sOldInstall := VarNullToString(FieldValues['Planned_Install_Date']);
    sFinalized := VarNullToString(FieldValues['Finalized_Sales']);
    sContractorID := FieldValues['ContractorID'];
    sContractorName := FieldByName('Contractor').AsString;
    sOldStatus := FieldByName('Committed_Delivery_Qualifier').AsString;

    sReady := Fieldbyname('Site_Ready_Date').AsString;
    sStart := Fieldbyname('Mfg_Start').AsString;
    sDelivery := Fieldbyname('Committed_Delivery_Date').AsString;
    sInstall := Fieldbyname('Planned_Install_Date').AsString;
    sServices := Fieldbyname('Services').AsString;
  end;

  datPCJobData.Close;
  datPCJObData.Parameters.ParamByName('JobID').Value := self.sJobID;
  datPCJobData.Open;

  with dmSalesDEF.qryServices do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * FROM JobServices WHERE JobID LIKE '''+self.sJobID+''' ');
    Open;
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

  //allow data entry into Bid Information fields IF null

  if sJobStage = '3 - Sales' then
    pnlSales.CaptionColor := clGreen;
  if sJobStage = '4 - Sales Engineering' then
    pnlSalesEng.CaptionColor := clGreen;

  Caption := 'Sales Follow-Up Form for Job# ' + sJobNumFull;

  bLoadingData := False;

  GetJobContacts(StrToIntDef(self.sJobID,0));
  GetProductLineSummary(StrToIntDef(self.sJobID,0));
end;

procedure TfrmSalesDEF.GetJobContacts(const aJobID: integer);
begin
  cdsJobContacts.Close;
  qryJobContacts.Parameters.ParamByName('JobID').Value := aJobID;
  cdsJobContacts.Open;
end;

procedure TfrmSalesDEF.GetProductLineSummary(const aJobID: integer);
begin
  spViewProductLines.Close;
  spViewProductLines.Parameters.ParamByName('@JobID').Value := aJobID;
  spViewProductLines.Parameters.ParamByName('@HideBlank').Value := 0;
  spViewProductLines.Open;
end;

procedure TfrmSalesDEF.UpdateJobRole(const aRole: String;
  const aJobID: integer);
var
  SQL : String;
begin
  SQL :=
    'UPDATE PCJobData SET Role_'+StringReplace(aRole,' ','_',[rfReplaceAll])+' = NULL WHERE ID = '+IntToStr(aJobID);

  updJobRole.CommandText := SQL;
  updJobRole.Execute;
end;

procedure TfrmSalesDEF.gvContractorEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmSalesDEF.gvFollowupCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
    (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmSalesDEF.gvFollowupColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmSalesDEF.gvFollowupEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if sender.Controller.SelectedRecordCount <> 0 then
    AAllow := False;
end;

procedure TfrmSalesDEF.gvFollowupEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
    Abort;
end;

procedure TfrmSalesDEF.gvFollowupFollowUp_DatePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sFollowup := DisplayValue;
end;

procedure TfrmSalesDEF.tvChangelogCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
    (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmSalesDEF.tvChangelogColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmSalesDEF.tvChangelogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if (tvChangelog.Controller.FocusedRowIndex = -1) and
      (AItem <> tvChangelogLogInDate) and
        (AItem <> tvChangelogLoggedInBy) and
          (AItem <> tvChangelogServices) then
//            (AItem <> tvChangelogMfgStart) and
//              (AItem <> tvChangelogPlannedInstall) and
//                (AItem <> tvChangelogCommittedDelivery) then
    AAllow := True
  else
    AAllow := False;
end;

procedure TfrmSalesDEF.tvChangelogEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmSalesDEF.tvChangelogKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if tvChangelog.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmSalesDEF.tvChangelogMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;

  if tvChangelog.Controller.FocusedRowIndex = -1 then
  begin
    frmSalesDEF.btnPost.Enabled := True;
    frmSalesDEF.btnCancel.Enabled := True;
  end;
end;

procedure TfrmSalesDEF.tvChangelogNextFollowUpPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sFollowup := DisplayValue;
end;

procedure TfrmSalesDEF.tvChangelogPlannedInstallGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer;
  var AText: string);
begin
  inherited;

  if (ARecordIndex = -1) and ((tvChangelog.DataController.GetValue(-1, tvChangelogServices.Index) = 'Delivery Only') or
  (tvChangelog.DataController.GetValue(-1, tvChangelogServices.Index) = 'Will Call'))  then
  AText := ''
  else
  begin
  end;
end;

procedure TfrmSalesDEF.FindCurrentDates;
var
  sTempDate : string;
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


function TfrmSalesDEF.NullDate(varValue: Variant): string;
begin
  if VarIsNull(varValue) then
    Result := '1/1/1900'
  else
    Result := varValue;
end;

function TfrmSalesDEF.VarNullToString(varValue: Variant): string;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmSalesDEF.SendEmail;
var
  sRecipients: String;
  slBody, slAttachments: TStringList;
  sSubject, sJobNumPart,
  sOldSite, sNewSite, sOldCommitted,
  sNewCommitted, sOldPlanned, sNewPlanned: String;
begin
  sRecipients := '';
  if Length(cbPart.Text) = 0 then
  begin
    sJobNumPart := edJobNum.Text
  end
  else
  begin
    sJobNumPart := edJobNum.Text+'-'+cbPart.Text;
  end;

  slBody := TStringList.Create;
  slAttachments := TStringList.Create;
  sSubject := 'Committed Delivery Date Change Notification for Job # '+sJobNumPart;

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

  qryOldNewSendMail.Close;
  qryOldNewSendMail.Parameters.ParamByName('JobID').Value := sJobID;
  qryOldNewSendMail.Open;

  if not(qryOldNewSendMail.FieldByName('OldSiteReady').IsNull) then
    sOldSite := FormatDateTime('mm/dd/yyyy',qryOldNewSendMail.FieldByName('OldSiteReady').AsDateTime);

  if not(qryOldNewSendMail.FieldByName('NewSiteReady').IsNull) then
    sNewSite := FormatDateTime('mm/dd/yyyy',qryOldNewSendMail.FieldByName('NewSiteReady').AsDateTime);

  if not(qryOldNewSendMail.FieldByName('OldCommitted').IsNull) then
    sOldCommitted := FormatDateTime('mm/dd/yyyy',qryOldNewSendMail.FieldByName('OldCommitted').AsDateTime);

  if not(qryOldNewSendMail.FieldByName('NewCommitted').IsNull) then
    sNewCommitted := FormatDateTime('mm/dd/yyyy',qryOldNewSendMail.FieldByName('NewCommitted').AsDateTime);

  if not(qryOldNewSendMail.FieldByName('OldPlanned').IsNull) then
    sOldPlanned := FormatDateTime('mm/dd/yyyy',qryOldNewSendMail.FieldByName('OldPlanned').AsDateTime);

  if not(qryOldNewSendMail.FieldByName('NewPlanned').IsNull) then
    sNewPlanned := FormatDateTime('mm/dd/yyyy',qryOldNewSendMail.FieldByName('NewPlanned').AsDateTime);

  // BODY
  with slBody do
  begin
    Add('<br>');
    Add('Job Information:');
    Add('<br>');
    Add('         Job # ' + sJobNumPart+'<br>');
    Add('     Job Name: ' + edJobName.Text+'<br>');
    Add('<br>');
    Add('=============================================================================<br>');
    Add('<br>');
    Add(' Old Site Ready Date was: ' + sOldSite);
    Add('<br>');
    Add(' New Site Ready Date is: ' + sNewSite);
    Add('<br>');
    Add('<br>');
    Add(' Old Committed Delivery Date was: ' + sOldCommitted);
    Add('<br>');
    Add(' New Committed Delivery Date is: ' + sNewCommitted);
    Add('<br>');
    Add('<br>');
    Add(' Old Planned Install Date was: ' + sOldPlanned);
    Add('<br>');
    Add(' New Planned Install Date is: ' + sNewPlanned);
    Add('<br>');
    Add('=============================================================================<br>');
  end; //with body

  //attachments  NONE

  SendSQLEmail(sRecipients, slBody, slAttachments, sSubject); // send email

  Screen.cursor := crDefault;

  FreeAndNil(slBody);
  FreeAndNil(slAttachments);
  qryOldNewSendMail.Close;
end;

procedure TfrmSalesDEF.SendHTMLEmail_Outlook;
var
  Outlook, Mail: OleVariant;
begin
  // Initialize COM
  CoInitialize(nil);
  try
    try
      // Connect to Outlook (running or not)
      Outlook := GetActiveOleObject('Outlook.Application');
    except
      // If Outlook is not running, start a new instance
      Outlook := CreateOleObject('Outlook.Application');
    end;

    // Create a new mail item
    Mail := Outlook.CreateItem(0); // 0 = olMailItem

    // Set recipients
    Mail.Recipients.Add('to@example.com');
    Mail.CC := 'cc@example.com';

    // Subject
    Mail.Subject := 'HTML Email Test';

    // HTML Body
    Mail.HTMLBody :=
      '<html>' +
      '<body>' +
      '<h2 style="color:blue;">Hello from Delphi!</h2>' +
      '<p>This is a <b>HTML-formatted</b> email sent using Outlook OLE.</p>' +
      '<p style="color:green;">Line with color</p>' +
      '</body>' +
      '</html>';

    // Display email (user can edit before sending)
    Mail.Display(True);

  finally
    CoUninitialize;
  end;

end;

procedure TfrmSalesDEF.SendSQLEmail(sRecipients: String; slBody,
  slAttachments: TStringList; sSubject: String);
begin
  spSendSQLEmail.Parameters.ParamByName('@USER').Value := gasBinder.UserID;
  spSendSQLEmail.Parameters.ParamByName('@SUBJECT').Value := sSubject;
  spSendSQLEmail.Parameters.ParamByName('@RECIPIENTS').Value := sRecipients;
  spSendSQLEmail.Parameters.ParamByName('@HTMLBODY').Value := slBody.Text;
  spSendSQLEmail.Parameters.ParamByName('@ATTACHMENT').Value := slAttachments.Text;
  spSendSQLEmail.ExecProc;
end;

procedure TfrmSalesDEF.tvJobContactsDblClick(Sender: TObject);
var
  iRecordID, FJobID : integer;
  sRole: String;
  frmJobContactList : TfrmJobContactList;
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
    frmJobContactList.SelectedContactID := StrToIntDef(sContactID,0);
    frmJobContactList.ShowModal;
  finally
    frmJobContactList.Release;
    Screen.Cursor := crDefault;
    GetJobContacts(FJobID);
  end;
end;

procedure TfrmSalesDEF.tvJobContactsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if (AItem = tvJobContactsEmail) or (AItem = tvJobContactsDelEmail) then AAllow := True;
end;

procedure TfrmSalesDEF.tvPLSummaryProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := (ARecord.Values[Aitem.Index]);
  if (ContainsText(ProductLine, 'Design Service')) then aStyle := styDesignService;
  if (ContainsText(ProductLine, 'Cabinet')) then aStyle := styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then aStyle := stySolidSurface;
  if (ContainsText(ProductLine, 'Floor')) then aStyle := styFloor;
  if (ContainsText(ProductLine, 'Wood')) then aStyle := styWood;
  if (ContainsText(ProductLine, 'Carpet')) then aStyle := styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then aStyle := styAppliances;
  if (ContainsText(ProductLine, 'Window Covering')) then aStyle := styWindow;
end;

end.


