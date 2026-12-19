unit ufrmSelectionsSchedForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxTextEdit, cxCalendar, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, cxMaskEdit, cxDropDownEdit, cxDBEdit,
  cxContainer, cxLabel, StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  ToolWin, cxMemo, PCTPrint, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSCore, dxPScxCommon, cxHyperLinkEdit, cxCurrencyEdit,
  cxTimeEdit, cxCheckBox, ADODB, System.StrUtils,
  dxPSContainerLnk, cxLookAndFeelPainters, cxGroupBox, cxSpinEdit,
  cxLookAndFeels, cxNavigator, dxDateRanges, System.UITypes,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxScrollbarAnnotations,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, dxBarBuiltInMenu, cxPC,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, dxUIAClasses;

type
  TfrmSelectionsSchedForm = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    PCTPrint1: TPCTPrint;
    ToolButton2: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    btnAddNewContact: TToolButton;
    ToolButton5: TToolButton;
    pnlCustomerMeeting: TJvCaptionPanel;
    cxGroupBox1: TcxGroupBox;
    cxLabel9: TcxLabel;
    edCustomerName: TcxDBTextEdit;
    cbSpecs: TcxDBComboBox;
    cxLabel5: TcxLabel;
    cxGroupBox2: TcxGroupBox;
    cxGroupBox3: TcxGroupBox;
    cxGroupBox5: TcxGroupBox;
    cxGroupBox4: TcxGroupBox;
    cxLabel22: TcxLabel;
    dbPOApproval: TcxDBDateEdit;
    dbCustomerMeeting: TcxDBDateEdit;
    cxLabel11: TcxLabel;
    cxLabel14: TcxLabel;
    dbCustomerMeetingTime: TcxDBTimeEdit;
    cxLabel25: TcxLabel;
    dbBuyerNotif: TcxDBDateEdit;
    cxLabel12: TcxLabel;
    dbSelectionsAuth: TcxDBDateEdit;
    cxLabel13: TcxLabel;
    dbProposalSent: TcxDBDateEdit;
    cxLabel16: TcxLabel;
    edCabQuote: TcxDBCurrencyEdit;
    cxLabel17: TcxLabel;
    cxLabel18: TcxLabel;
    cxLabel19: TcxLabel;
    dbDrawingsAuth: TcxDBDateEdit;
    edCabSold: TcxDBCurrencyEdit;
    edAppSold: TcxDBCurrencyEdit;
    cxLabel15: TcxLabel;
    dbDocsSentBuilder: TcxDBDateEdit;
    cxLabel6: TcxLabel;
    dbBuyerExhibitB: TcxDBDateEdit;
    cxLabel8: TcxLabel;
    dbSIApprovedSales: TcxDBDateEdit;
    cxLabel26: TcxLabel;
    dbSalesPacketPM: TcxDBDateEdit;
    cxLabel20: TcxLabel;
    dbSIApprovedField: TcxDBDateEdit;
    btnGoldenKey: TToolButton;
    ToolButton6: TToolButton;
    cxLabel23: TcxLabel;
    dbCabOrderCompleteBy: TcxDBDateEdit;
    cxLabel21: TcxLabel;
    dbCheckReceived: TcxDBDateEdit;
    cxLabel27: TcxLabel;
    dbSentPODocs: TcxDBDateEdit;
    cxLabel28: TcxLabel;
    dbSalesPacketAppr: TcxDBDateEdit;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    pnlBidFollowUp: TJvCaptionPanel;
    grdFollowUp: TcxGrid;
    gvSelectionsFollowup: TcxGridDBTableView;
    gvSelectionsFollowupLogin_Date: TcxGridDBColumn;
    gvSelectionsFollowupUser_Name: TcxGridDBColumn;
    gvSelectionsFollowupContact: TcxGridDBColumn;
    gvSelectionsFollowupComments: TcxGridDBColumn;
    gvSelectionsFollowupFollowUp_Date: TcxGridDBColumn;
    grdFollowUpLevel1: TcxGridLevel;
    dbPODueDate: TcxDBDateEdit;
    cxLabel29: TcxLabel;
    cxLabel31: TcxLabel;
    edPOAmount: TcxDBCurrencyEdit;
    cxLabel32: TcxLabel;
    dbNotifyCM: TcxDBDateEdit;
    memARComments: TcxDBMemo;
    cxLabel33: TcxLabel;
    spUpdateProductionStages: TADOStoredProc;
    qryProductLineSummary: TADODataSet;
    dsProductLineSummary: TDataSource;
    srProductLines: TcxStyleRepository;
    styDesignService: TcxStyle;
    styCabinets: TcxStyle;
    stySolidSurface: TcxStyle;
    styTile: TcxStyle;
    styWood: TcxStyle;
    styCarpet: TcxStyle;
    styAppliances: TcxStyle;
    styWindow: TcxStyle;
    cxStyleRepository1: TcxStyleRepository;
    cxLookAndFeelController1: TcxLookAndFeelController;
    cbCheckNA: TcxDBCheckBox;
    pnlJobInfo: TJvCaptionPanel;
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
    lblJobnum: TcxLabel;
    edJobnum: TcxDBTextEdit;
    lblPart: TcxLabel;
    edPart: TcxDBTextEdit;
    lblContractor: TcxLabel;
    edContractor: TcxDBTextEdit;
    lblJobLocation: TcxLabel;
    edOwner: TcxDBTextEdit;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    cbRequired: TcxDBCheckBox;
    cbOnHold: TcxDBCheckBox;
    cxLabel4: TcxLabel;
    edLotNum: TcxDBTextEdit;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    edRelease: TcxDBTextEdit;
    cxLabel3: TcxLabel;
    edPlan: TcxDBTextEdit;
    cxLabel7: TcxLabel;
    edElevation: TcxDBTextEdit;
    cxLabel24: TcxLabel;
    edBuildSequence: TcxDBTextEdit;
    cxLabel30: TcxLabel;
    lblSiteIssuesSent: TcxLabel;
    dbSiteIssuesSent: TcxDBDateEdit;
    lblContComp: TcxLabel;
    dbContractComp: TcxDBDateEdit;
    cxLabel34: TcxLabel;
    dbSentMeasure: TcxDBDateEdit;
    cxLabel35: TcxLabel;
    dbFinalMeasure: TcxDBDateEdit;
    cxLabel36: TcxLabel;
    cxDBMemo1: TcxDBMemo;
    qryJobContacts: TADODataSet;
    dsJobContacts: TDataSource;
    pmClearContacts: TPopupMenu;
    Clear1: TMenuItem;
    updJobRole: TADOCommand;
    pnlContacts: TPanel;
    pnlJobContacts: TJvCaptionPanel;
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
    pnlContactInfo: TJvCaptionPanel;
    cxGrid1: TcxGrid;
    gvContactInfo: TcxGridDBTableView;
    gvContactInfoID: TcxGridDBColumn;
    gvContactInfoName: TcxGridDBColumn;
    gvContactInfoTitle: TcxGridDBColumn;
    gvContactInfoPhone: TcxGridDBColumn;
    gvContactInfoCell: TcxGridDBColumn;
    gvContactInfoFax: TcxGridDBColumn;
    gvContactInfoEmail: TcxGridDBColumn;
    gvContactInfoType: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    cxGroupBox6: TcxGroupBox;
    memComments: TcxDBMemo;
    cxLabel10: TcxLabel;
    edtArchitecturalLayout: TcxDBTextEdit;
    cbPCTPM: TcxDBLookupComboBox;
    lcSpecHomeID: TcxDBLookupComboBox;
    qrySpecHome: TADODataSet;
    dsSpecHome: TDataSource;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvMeetingInfoEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnPostClick(Sender: TObject);
    procedure gvMeetingInfoCommittedDeliveryGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure gvMeetingInfoSiteReadyGetDataText(Sender: TcxCustomGridTableItem;
      ARecordIndex: Integer; var AText: string);
    procedure gvMeetingInfoMfgStartGetDataText(Sender: TcxCustomGridTableItem;
      ARecordIndex: Integer; var AText: string);
    procedure gvMeetingInfoPlannedInstallGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure gvMeetingInfoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvMeetingInfoColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvMeetingInfoEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvMeetingInfoCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure gvMeetingInfoSelectionsCompleteGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure gvMeetingInfoPOCompleteGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure gvMeetingInfoSignedDrawingsCompleteGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure gvMeetingInfoSentForFMGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure gvMeetingInfoFinalFieldMeasureGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure gvMasterChangeLogSiteReadyPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure gvMasterChangeLogMfgStartPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure gvMasterChangeLogCommittedDeliveryPropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvMasterChangeLogPlannedInstallPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure gvMasterChangeLogSentForFMPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure gvMasterChangeLogSignedDrawingsCompletePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvMasterChangeLogPOCompletePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure gvMasterChangeLogSelectionsCompletePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    function VarNullToString(varValue: Variant):String ;
    procedure gvMasterChangeLogNextFollowUpPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure btnCancelClick(Sender: TObject);
    procedure gvContactInfoEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnAddNewContactClick(Sender: TObject);
    procedure gvContactInfoDblClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure dbProposalSentEnter(Sender: TObject);
    procedure dbCustomerMeetingEnter(Sender: TObject);
    procedure dbCustomerApprovalEnter(Sender: TObject);
    procedure dbDocsSentBuilderEnter(Sender: TObject);
    procedure dbPOApprovalEnter(Sender: TObject);
    procedure cbPCTDesEnter(Sender: TObject);
    procedure dbBuyerNotifEnter(Sender: TObject);
    procedure dbSalesPacketPMEnter(Sender: TObject);
    procedure btnGoldenKeyClick(Sender: TObject);
    procedure cbRequiredPropertiesChange(Sender: TObject);
    procedure gvContactInfoTitleGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure gvSelectionsFollowupEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvSelectionsFollowupEditKeyDown(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
      AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
    procedure gvSelectionsFollowupColumnHeaderClick(
      Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure gvSelectionsFollowupCanFocusRecord(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      var AAllow: Boolean);
    procedure tvPLSummaryProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvJobContactsDblClick(Sender: TObject);
    procedure tvJobContactsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure Clear1Click(Sender: TObject);
    procedure UpdateJobRole(const aRole: String; const aJobID: Integer);
    procedure GetJobContacts(const aJobID: Integer);
    procedure cbpdpctPMPropertiesInitPopup(Sender: TObject);
    procedure cbpdpctPMPropertiesCloseUp(Sender: TObject);
    procedure cbpdpctPMPropertiesEditValueChanged(Sender: TObject);
    procedure lcSpecHomeIDEnter(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sJobID, sReady, sStart, sDelivery, sInstall, sJobNumFull, sNewDelivery,
    sNewInstall, sNewStart, sNewReady, sSelNeeded, sField : String;
    sSelComp, sPOComp, sSignedDraw, sSentFM, sFinalFM, sNewSelComp,
    sNewPOComp, sNewSignedDraw, sNewSentFM, sNewFinalFM, sFollowup, sProject : String;
    v1, v2 : Variant;
    sContactID, sType : String;
    dtLastChangeDate, dtNewDateOut : TDateTime;
  end;

var
  frmSelectionsSchedForm: TfrmSelectionsSchedForm;

implementation

uses
  ufrmProdSchedule, udmProdSchedule, uGasBinder, uHandleQuotes,
  ufrmPSJobContactDEF, ufrmSurveyForm, ufrmJobContactList, ufrmChangeLogSpecHome;

{$R *.dfm}

procedure TfrmSelectionsSchedForm.btnAddNewContactClick(Sender: TObject);
var
  frmPSJobContactDEF: TfrmPSJobContactDEF;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmPSJobContactDEF := TfrmPSJobContactDEF.Create(Self);
  try
    frmPSJobContactDEF.JobID  := StrTointDef(self.sJobID,0);
    frmPSJobContactDEF.ShowModal;
  finally
    frmPSJobContactDEF.Release;
    dmProdSchedule.qryAllContacts.Close;
    dmProdSchedule.qryAllContacts.Open;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmSelectionsSchedForm.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmProdSchedule.qryMeetingForm.Cancel;
  dmProdSchedule.qrySelectionsFollowup.Cancel;
end;

procedure TfrmSelectionsSchedForm.btnGoldenKeyClick(Sender: TObject);
begin
  inherited;
  //UNLOCK ALL FIELDS
  edCustomerName.Enabled := True;
  cbSpecs.Enabled := True;
  dbBuyerNotif.Enabled := True;
  dbCustomerMeeting.Enabled := True;
  dbCustomerMeetingTime.Enabled := True;
  edCabQuote.Enabled := True;
  dbProposalSent.Enabled := True;
  edCabSold.Enabled := True;
  edAppSold.Enabled := True;
  dbSelectionsAuth.Enabled := True;
  dbDrawingsAuth.Enabled := True;
  dbDocsSentBuilder.Enabled := True;
  dbBuyerExhibitB.Enabled := True;
  dbSIApprovedSales.Enabled := True;
  dbSalesPacketPM.Enabled := True;
  dbSIApprovedField.Enabled := True;
  dbPOApproval.Enabled := True;

end;

procedure TfrmSelectionsSchedForm.btnPostClick(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

    //CHECK FOLLOWUPS
  if (dmProdSchedule.qrySelectionsFollowUP.State = dsInsert) or (dmProdSchedule.qrySelectionsFollowUP.State = dsEdit) then
  begin
    with gvSelectionsFollowup.DataController do begin
      if VarToStr(GetValue(-1, gvSelectionsFollowUpComments.Index)) = '' then
      begin
        MessageDlg('Please fill in the ''Comments'' field before posting a new ' +
                   'follow-up record.', mtError, [mbOK],0);
        exit;
      end
      else
      if VarToStr(GetValue(-1, gvSelectionsFollowUpFollowUp_Date.Index)) = '' then
      begin
        MessageDlg('Please fill in the ''Follow-up Date'' field before posting a new ' +
                   'follow-up record.', mtError, [mbOK],0);
        exit;
      end
      else
      if VarToStr(GetValue(-1, gvSelectionsFollowUpContact.Index)) = '' then
      begin
        MessageDlg('Please fill in the ''Contact'' field before posting a new ' +
                   'follow-up record.', mtError, [mbOK],0);
        exit;
      end;
    end;    // with
  end;

  //POST FOLLOWUP
  with dmProdSchedule.qryMeetingForm do
  begin
    if (dmProdSchedule.qrySelectionsFollowUP.State = dsInsert)then
    begin
      if (State <> dsEdit) and (State <> dsInsert) then
        Edit;
      FieldValues['nextfollowupdate'] := dmProdSchedule.qrySelectionsFollowUP.FieldByName('ChangeTo').AsDateTime;
    end;
    if (State = dsEdit) or (State = dsInsert) then
      Post;
  end;    // with

  with dmProdSchedule.qrySelectionsFollowUp do
  begin
    if (State = dsEdit) or (State = dsInsert) then
    begin
      Post;
  end
  else
    if (State <> dsEdit) or (State <> dsInsert) then
    begin
      Cancel;
    end;
  end;

//  if ((cbLotStatus.Text = 'Unsold') AND (dbBuyerNotif.Text <> '')) then cbLotStatus.EditingText := 'Sold';

  //POST MAIN GRID INFO
  with dmProdSchedule.qryMeetingForm do
  begin
    Edit;
    Post;
  end;

  btnPost.Enabled := False;
  btnCancel.Enabled := False;
  spUpdateProductionStages.ExecProc;
  Toolbar1.SetFocus;
end;

procedure TfrmSelectionsSchedForm.cbPCTDesEnter(Sender: TObject);
begin
  inherited;
//    cbPCTDES.Properties.Items.Clear;
//    with dmProdSchedule.qrySearchGB do begin
//      Close;
//      SQL.Clear;
//      SQL.Add('SELECT FirstName FROM Users WHERE ProductionDES = 1 ORDER BY FirstName ');
//      Open;
//        while not Eof do begin
//          cbPCTDES.Properties.Items.Add(FieldByName('FirstName').AsString);
//          Next;
//         end;
//         cbPCTDES.Properties.Items.Add('Self-Managed');
//      end;
end;

procedure TfrmSelectionsSchedForm.cbpdpctPMPropertiesCloseUp(Sender: TObject);
begin
  inherited;
  dmProdSchedule.dsPM.DataSet := dmProdSchedule.qryPM;
end;

procedure TfrmSelectionsSchedForm.cbpdpctPMPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmSelectionsSchedForm.cbpdpctPMPropertiesInitPopup(Sender: TObject);
begin
  inherited;
  dmProdSchedule.dsPM.DataSet := dmProdSchedule.qryPCTPM;
end;

procedure TfrmSelectionsSchedForm.cbRequiredPropertiesChange(Sender: TObject);
begin
  inherited;
  if cbCheckNA.Checked then
  begin
    dbCheckReceived.Text := '1/1/1900';
    dbCheckReceived.Enabled := False;
  end else begin
    dbCheckReceived.Clear;
    dbCheckReceived.Enabled := True;
  end;
end;

procedure TfrmSelectionsSchedForm.Clear1Click(Sender: TObject);
var
  iRecordID: Integer;
  sRole: String;
begin
  inherited;
  iRecordID := tvJobContacts.Controller.SelectedRecords[0].RecordIndex;
  sRole := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsRoleType.Index));
  UpdateJobRole(sRole, StrToIntDEF(sJobID,0));
  GetJobContacts(StrToIntDef(sJobID,0));
end;

procedure TfrmSelectionsSchedForm.dbSalesPacketPMEnter(Sender: TObject);
begin
  inherited;
  if dbDocsSentBuilder.Text = '' then begin
    MessageDlg('Please enter Docs Sent to Builder date.', mtWarning, [mbOK], 0);
    dbProposalSent.SetFocus;
    exit;
  end;
end;

procedure TfrmSelectionsSchedForm.dbBuyerNotifEnter(Sender: TObject);
begin
  inherited;
  if edCustomerName.Text = '' then begin
    MessageDlg('Please enter Customer Name.', mtWarning, [mbOK], 0);
    edCustomerName.SetFocus;
    exit;
  end;
end;

procedure TfrmSelectionsSchedForm.dbCustomerApprovalEnter(Sender: TObject);
begin
  inherited;
  if dbProposalSent.Text = '' then begin
    MessageDlg('Please enter Proposal Sent Date.', mtWarning, [mbOK], 0);
    dbProposalSent.SetFocus;
    exit;
  end;
end;

procedure TfrmSelectionsSchedForm.dbDocsSentBuilderEnter(Sender: TObject);
begin
  inherited;
  if dbProposalSent.Text = '' then begin
    MessageDlg('Please enter Proposal Sent Date.', mtWarning, [mbOK], 0);
    dbProposalSent.SetFocus;
    exit;
  end;

  if ((edCabSold.Text = '') OR (edAppSold.Text = '')) then begin
    MessageDlg('Please complete entering Cabinet and Appliance Sold Amounts.', mtWarning, [mbOK], 0);
    edCabSold.SetFocus;
    exit;
  end;
end;

procedure TfrmSelectionsSchedForm.dbCustomerMeetingEnter(Sender: TObject);
begin
  inherited;
  if edCustomerName.Text = '' then begin
    MessageDlg('Please enter Customer Name.', mtWarning, [mbOK], 0);
    edCustomerName.SetFocus;
    exit;
  end;
end;

procedure TfrmSelectionsSchedForm.dbPOApprovalEnter(Sender: TObject);
begin
  inherited;
  if dbSalesPacketPM.Text = '' then begin
    MessageDlg('Please enter Sales Packet to PM Date.', mtWarning, [mbOK], 0);
    dbSalesPacketPM.SetFocus;
    exit;
  end;
end;

procedure TfrmSelectionsSchedForm.dbProposalSentEnter(Sender: TObject);
begin
  inherited;
  if dbBuyerNotif.Text = '' then begin
    MessageDlg('Please enter Buyer Notification Date.', mtWarning, [mbOK], 0);
    dbBuyerNotif.SetFocus;
    exit;
  end;

  if (edCabQuote.Text = '') then begin
    MessageDlg('Please enter Cabinet Upgrade Proposal Amount.', mtWarning, [mbOK], 0);
    edCabQuote.SetFocus;
    exit;
  end;

end;

function TfrmSelectionsSchedForm.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmSelectionsSchedForm.FormClose(Sender: TObject;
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

procedure TfrmSelectionsSchedForm.FormCreate(Sender: TObject);
begin
  FormRev := '2.5m';
  inherited;
end;

procedure TfrmSelectionsSchedForm.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  pnlJobContacts.Visible := False;
  pnlContactInfo.Align := alClient;

  btnGoldenKey.Enabled := dmProdSchedule.AllowProductionSched(gasBinder.UserID);

  with dmProdSchedule.qryMeetingForm do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Prod_Schedule_View WHERE ID = '''+sJobID+''' ');
    Open;
  end;

  with dmProdSchedule.qryDateUpdates do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM PCJobData WHERE ID = '''+sJobID+''' ');
    Open;
  end;

  with dmProdSchedule.qryAllContacts do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT ID, Company, Project, Contact_Type, Contact, Title, Phone, Cell, Fax, Email, First_Name, JobNum, ContactID FROM Leads_Contacts_PD_View WHERE Project like '''+sProject+''' ');
    sql.Add('UNION ALL');
    sql.Add('SELECT Leads_Contacts.ID, Company_Name AS Company, Contact_Type AS Project, Contact_Type, Name AS Contact, Title, Phone, Cell, Fax, Email, First_Name, JobNum, Leads_Contacts.ID AS ContactID FROM Leads_Contacts ');
    sql.Add('LEFT OUTER JOIN dbo.PCJobData ON dbo.Leads_Contacts.Job_Number = dbo.PCJobData.ID ');
    sql.Add('WHERE JobNum like '''+edJobNum.Text+''' ');
    Open;
  end;

  with dmProdSchedule.qryFollowup do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM ChangeLog_ProdSales WHERE JobID = '''+sJobID+''' ORDER By ID DESC ');
    Open;
  end;

  dxComponentPrinter1Link1.ReportTitle.Text := ': Contractor:' + edContractor.Text + '; Project: '+ edOwner.Text + '; Lot#: '+ edLotNum.Text  ;

  //Lock Down Panels
  if dbBuyerNotif.Text <> '' then
  begin
    edCustomerName.Enabled := False;
    cbSpecs.Enabled := False;
    dbBuyerNotif.Enabled := False;
  end;

  if dbProposalSent.Text <> '' then
  begin
    dbCustomerMeeting.Enabled := False;
    dbCustomerMeetingTime.Enabled := False;
    edCabQuote.Enabled := False;
    dbProposalSent.Enabled := False;
  end;

  if dbDocsSentBuilder.Text <> '' then
  begin
    edCabSold.Enabled := False;
    edAppSold.Enabled := False;
    dbSelectionsAuth.Enabled := False;
    dbDrawingsAuth.Enabled := False;
    dbDocsSentBuilder.Enabled := False;
  end;

  if dbSalesPacketPM.Text <> '' then
  begin
    dbBuyerExhibitB.Enabled := False;
    dbSIApprovedSales.Enabled := False;
    dbSalesPacketPM.Enabled := False;
  end;

  if dbPOApproval.Text <> '' then
  begin
    dbSIApprovedField.Enabled := False;
    dbPOApproval.Enabled := False;
  end;

  //ADMIN
  with dmProdSchedule.qrySearchGB do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Users WHERE UserID = '''+gasBinder.UserID+''' ');
    Open;
  end;

  //FOLLOWUPS
  if edPart.Text <> '' then
      sJobNumFull := edJobNum.Text + '-' + edPart.Text
    else
      sJobNumFull:= edJobNum.Text;

  with dmProdSchedule.qrySelectionsFollowUp do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM ChangeLog WHERE JobID_New = ' + sJobID + '');
    Open;
  end;    // with

//  if bAllow then btnGoldenKey.Enabled := True else btnGoldenKey.Enabled := False;

  if cbCheckNA.Checked then dbCheckReceived.Enabled := False;

  qryProductLineSummary.Close;
  qryProductLineSummary.Parameters.ParamByName('JobID').Value := sJobID;
  qryProductLineSummary.Open;

  qrySpecHome.Close;
  qrySpecHome.Open;

  GetJobContacts(StrToIntDef(sJobID,0));

  btnPost.Enabled := False;
  btnCancel.Enabled := False;
end;

procedure TfrmSelectionsSchedForm.GetJobContacts(const aJobID: Integer);
begin
  qryJobContacts.Close;
  qryJobContacts.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobContacts.Open;
end;

procedure TfrmSelectionsSchedForm.gvContactInfoDblClick(Sender: TObject);
var
  iRecordID, iContactID : Integer;
  sContactType: String;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    if frmPSJobContactDEF = nil then
      Application.CreateForm(TfrmPSJobContactDEF, frmPSJobContactDEF);

    iRecordID := gvContactInfo.Controller.SelectedRecords[0].RecordIndex;
    iContactID := StrToIntDef(VarToStr(gvContactInfo.DataController.GetValue(iRecordID, gvContactInfoID.Index)),0);
    sContactType := VarToStr(gvContactInfo.DataController.GetValue(iRecordID, gvContactInfoType.Index));

    frmPSJobContactDEF.ContactID := iContactID;
    frmPSJobContactDEF.ContactType := sContactType;
    frmPSJobContactDEF.ShowModal;
  finally
    FreeAndNil(frmPSJobContactDEF);
    dmProdSchedule.qryAllContacts.Close;
    dmProdSchedule.qryAllContacts.Open;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmSelectionsSchedForm.gvContactInfoEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if AItem = gvContactInfoEmail then AAllow := True else AAllow := False;
end;

procedure TfrmSelectionsSchedForm.gvContactInfoTitleGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText = 'Homeowner' then AText := '* Homeowner';
end;

procedure TfrmSelectionsSchedForm.gvMeetingInfoCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmSelectionsSchedForm.gvMeetingInfoColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmSelectionsSchedForm.gvMeetingInfoCommittedDeliveryGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if ((ARecordIndex = -1) AND( AText = '') AND (sDelivery <> '')) then AText := sDelivery;
  if ((ARecordIndex = -1) AND( AText = '') AND (sNewDelivery <> '')) then AText := sNewDelivery;
end;

procedure TfrmSelectionsSchedForm.gvMasterChangeLogCommittedDeliveryPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sNewDelivery := DisplayValue;
end;

procedure TfrmSelectionsSchedForm.gvMeetingInfoEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
//  if ((gvMeetingInfo.Controller.FocusedRowIndex = -1) AND ((AItem <> gvMeetingInfoLogInDate) AND (AItem <> gvMeetingInfoLoggedInBy)))
//   then AAllow := True else AAllow := False;
end;

procedure TfrmSelectionsSchedForm.gvMeetingInfoEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
    Abort;


end;

procedure TfrmSelectionsSchedForm.gvMeetingInfoFinalFieldMeasureGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if ((ARecordIndex = -1) AND( AText = '') AND (sFinalFM <> '')) then AText := sFinalFM;
  if ((ARecordIndex = -1) AND( AText = '') AND (sNewFinalFM <> '')) then AText := sNewFinalFM;  
end;

procedure TfrmSelectionsSchedForm.gvMeetingInfoPlannedInstallGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if ((ARecordIndex = -1) AND( AText = '') AND (sInstall <> '')) then AText := sInstall;
  if ((ARecordIndex = -1) AND( AText = '') AND (sNewInstall <> '')) then AText := sNewInstall;
end;

procedure TfrmSelectionsSchedForm.gvMasterChangeLogPlannedInstallPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sNewInstall := DisplayValue;
end;

procedure TfrmSelectionsSchedForm.gvMeetingInfoPOCompleteGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if ((ARecordIndex = -1) AND( AText = '') AND (sPOComp <> '')) then AText := sPOComp;
  if ((ARecordIndex = -1) AND( AText = '') AND (sNewPOComp <> '')) then AText := sNewPOComp;  
end;

procedure TfrmSelectionsSchedForm.gvMasterChangeLogPOCompletePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sNewPOComp := DisplayValue;
end;

procedure TfrmSelectionsSchedForm.gvMeetingInfoKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
//  if gvMeetingInfo.Controller.FocusedRowIndex = -1 then
//    if (key = VK_DOWN) or (key = VK_UP) then
//      Abort;
end;

procedure TfrmSelectionsSchedForm.gvMeetingInfoSelectionsCompleteGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if ((ARecordIndex = -1) AND( AText = '') AND (sSelComp <> '')) then AText := sSelComp;
  if ((ARecordIndex = -1) AND( AText = '') AND (sNewSelComp <> '')) then AText := sNewSelComp;  
end;

procedure TfrmSelectionsSchedForm.gvMasterChangeLogSelectionsCompletePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sNewSelComp := DisplayValue;
end;


procedure TfrmSelectionsSchedForm.gvMeetingInfoSentForFMGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if ((ARecordIndex = -1) AND( AText = '') AND (sSentFM <> '')) then AText := sSentFM;
  if ((ARecordIndex = -1) AND( AText = '') AND (sNewSentFM <> '')) then AText := sNewSentFM;
end;

procedure TfrmSelectionsSchedForm.gvMasterChangeLogSentForFMPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sNewSentFM := DisplayValue;
end;

procedure TfrmSelectionsSchedForm.gvMeetingInfoSignedDrawingsCompleteGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if ((ARecordIndex = -1) AND( AText = '') AND (sSignedDraw <> '')) then AText := sSignedDraw;
  if ((ARecordIndex = -1) AND( AText = '') AND (sNewSignedDraw <> '')) then AText := sNewSignedDraw;  
end;

procedure TfrmSelectionsSchedForm.gvMasterChangeLogSignedDrawingsCompletePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sNewSignedDraw := DisplayValue;
end;

procedure TfrmSelectionsSchedForm.gvMeetingInfoSiteReadyGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if ((ARecordIndex = -1) AND( AText = '') AND (sReady <> '')) then AText := sReady;
  if ((ARecordIndex = -1) AND( AText = '') AND (sNewReady <> '')) then AText := sNewReady;
end;

procedure TfrmSelectionsSchedForm.gvSelectionsFollowupCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmSelectionsSchedForm.gvSelectionsFollowupColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmSelectionsSchedForm.gvSelectionsFollowupEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  gvSelectionsFollowup.OptionsView.DataRowHeight := 0;
  if sender.Controller.SelectedRecordCount <> 0 then AAllow:= False;
  if (gvSelectionsFollowup.Controller.SelectedRecordCount = 0) and (AItem = gvSelectionsFollowupComments) then
    gvSelectionsFollowup.OptionsView.DataRowHeight := 75;
end;

procedure TfrmSelectionsSchedForm.gvSelectionsFollowupEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
    Abort;
end;

procedure TfrmSelectionsSchedForm.lcSpecHomeIDEnter(Sender: TObject);
var
  frmChangeLogSpecHome: TfrmChangeLogSpecHome;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  btnPost.Click;
  frmChangeLogSpecHome := TfrmChangeLogSpecHome.Create(Self);
  try
    frmChangeLogSpecHome.JobID := StrToIntDef(sJobID,-1);
    frmChangeLogSpecHome.UserID := gasBinder.UserID;
    frmChangeLogSpechome.ProductLineID := 1;
    frmChangeLogSpecHome.ShowModal;
  finally
    frmChangeLogSpecHome.Release;
    with dmProdSchedule.qryMeetingForm do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Prod_Schedule_View WHERE ID = '''+sJobID+''' ');
      Open;
    end;
  end;
  btnPost.Enabled := False;
  btnCancel.Enabled := False;
  Screen.Cursor := crDefault;
  edRelease.SetFocus;
end;

procedure TfrmSelectionsSchedForm.tvJobContactsDblClick(Sender: TObject);
var
  iRecordID: Integer;
  sRole, sContactID: String;
  frmJobContactList: TfrmJobContactList;
  SelectedContactID: Integer;
begin
  inherited;
  Screen.Cursor := crHourglass;
  iRecordID := tvJobContacts.Controller.SelectedRecords[0].RecordIndex;
  sRole := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsRoleType.Index));
  sContactID := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsID.Index));

  frmJobContactList := TfrmJobContactList.Create(Self);
  try
    frmJobContactList.JobID := StrTointDef(sJobID,0);
    frmJobContactList.Role := sRole;
    frmJobContactList.UserID := gasBinder.UserID;
    frmJobContactList.SelectedContactID := StrToIntDef(sContactID, 0);
    frmJobContactList.ShowModal;
  finally
    frmJobContactList.Release;
    Screen.Cursor := crDefault;
    if SelectedContactID <> -1 then
    begin
      GetJobContacts(StrToIntDef(sJobID,0));
    end;
  end;
end;

procedure TfrmSelectionsSchedForm.tvJobContactsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvJobContactsEmail then AAllow := True;
end;

procedure TfrmSelectionsSchedForm.tvPLSummaryProductLineStylesGetContentStyle(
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
  if (ContainsText(ProductLine, 'Tile')) then aStyle := styTile;
  if (ContainsText(ProductLine, 'Wood')) then aStyle := styWood;
  if (ContainsText(ProductLine, 'Carpet')) then aStyle := styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then aStyle := styAppliances;
  if (ContainsText(ProductLine, 'Window Covering')) then aStyle := styWindow;
end;

procedure TfrmSelectionsSchedForm.UpdateJobRole(const aRole: String;
  const aJobID: Integer);
var
  SQL: String;
begin
  SQL := 'UPDATE PCJobData SET Role_' + StringReplace(aRole, ' ', '_',
    [rfReplaceAll]) + ' = NULL WHERE ID = ' + IntToStr(aJobID);

  updJobRole.CommandText := SQL;
  updJobRole.Execute;
end;

procedure TfrmSelectionsSchedForm.gvMasterChangeLogSiteReadyPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sNewReady := DisplayValue;
end;

procedure TfrmSelectionsSchedForm.gvMeetingInfoMfgStartGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if ((ARecordIndex = -1) AND( AText = '') AND (sStart <> '')) then AText := sStart;
  if ((ARecordIndex = -1) AND( AText = '') AND (sNewStart <> '')) then AText := sNewStart;
end;

procedure TfrmSelectionsSchedForm.gvMasterChangeLogMfgStartPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sNewStart := DisplayValue;
end;

procedure TfrmSelectionsSchedForm.gvMasterChangeLogNextFollowUpPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sFollowup := DisplayValue;
end;

end.
