unit ufrmDeliveryForecastForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, cxMemo, cxDBEdit, cxLabel, cxControls,
  cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  ToolWin, ADODB, DB, cxCurrencyEdit, System.UITypes,
  StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxDBData, cxDBLookupComboBox, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid,
  cxLookupEdit, cxDBLookupEdit, cxHyperLinkEdit, cxLookAndFeelPainters,
  cxGroupBox, cxRadioGroup, cxLookAndFeels, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Vcl.AppEvnts;

type
  TfrmDeliveryForecastForm = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    pnlJobInfo: TJvCaptionPanel;
    lblFinalDate: TLabel;
    lblFinalAmount: TLabel;
    lblJobnum: TcxLabel;
    edJobnum: TcxDBTextEdit;
    lblPart: TcxLabel;
    lblSalesRep: TcxLabel;
    edSalesRep: TcxDBTextEdit;
    lblContractor: TcxLabel;
    edContractor: TcxDBTextEdit;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    edFinalizedDate: TcxDBDateEdit;
    edFinalizedAmount: TcxDBCurrencyEdit;
    lblJobLocation: TcxLabel;
    edJobLocation: TcxDBTextEdit;
    edPart: TcxDBTextEdit;
    pnlScheduling: TJvCaptionPanel;
    lblPlannedInstallDate: TcxLabel;
    edPlannedInstallDate: TcxDBDateEdit;
    lblSiteReadyDate: TcxLabel;
    lblCommittedDeliveryDate: TcxLabel;
    lblComments: TcxLabel;
    memoComments: TcxDBMemo;
    memoDelivery: TcxDBMemo;
    lblDeliveryComments: TcxLabel;
    lblDriver: TcxLabel;
    edDriver: TcxDBTextEdit;
    lblShipped: TcxLabel;
    edShipped: TcxDBDateEdit;
    edSiteReady: TcxDBDateEdit;
    edCommittedDelivery: TcxDBDateEdit;
    cxGrid3: TcxGrid;
    gvJobSuper: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridDBColumn6: TcxGridDBColumn;
    cxGridDBColumn7: TcxGridDBColumn;
    cxGridDBColumn8: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    Label3: TLabel;
    cxGrid4: TcxGrid;
    gvContractor: TcxGridDBTableView;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGridDBColumn9: TcxGridDBColumn;
    cxGridDBColumn10: TcxGridDBColumn;
    cxGridDBColumn11: TcxGridDBColumn;
    cxGridDBColumn12: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    Label1: TLabel;
    JvCaptionPanel2: TJvCaptionPanel;
    cxGrid1: TcxGrid;
    gvMasterChangeLog: TcxGridDBTableView;
    gvMasterChangeLogID: TcxGridDBColumn;
    gvMasterChangeLogJobID: TcxGridDBColumn;
    gvMasterChangeLogLogInDate: TcxGridDBColumn;
    gvMasterChangeLogLoggedInBy: TcxGridDBColumn;
    gvMasterChangeLogContact: TcxGridDBColumn;
    gvMasterChangeLogSiteReady: TcxGridDBColumn;
    gvMasterChangeLogMfgStart: TcxGridDBColumn;
    gvMasterChangeLogCommittedDelivery: TcxGridDBColumn;
    gvMasterChangeLogPlannedInstall: TcxGridDBColumn;
    gvMasterChangeLogComment: TcxGridDBColumn;
    gvMasterChangeLogCommit7: TcxGridDBColumn;
    gvMasterChangeLogSite7: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    cxLabel1: TcxLabel;
    edCommittedINstall: TcxDBDateEdit;
    rgPreSched: TcxDBRadioGroup;
    memPreSched: TcxDBMemo;
    spSendSQLEmail: TADOStoredProc;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure edCommittedDeliveryDatePropertiesInitPopup(Sender: TObject);
    procedure mitmAboutClick(Sender: TObject);
    procedure edPlannedShipDatePropertiesEditValueChanged(Sender: TObject);
    procedure gvSiteReadyEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure edShippedPropertiesEditValueChanged(Sender: TObject);
    procedure cbMainReasonPropertiesEditValueChanged(Sender: TObject);
    procedure cbSubReasonEnter(Sender: TObject);
    function VarNullToString(varValue: Variant):String;
    procedure Label3Click(Sender: TObject);
    procedure gvJobSuperEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnNotifyClick(Sender: TObject);
    procedure btnCopySRDClick(Sender: TObject);
    procedure Label1Click(Sender: TObject);
    procedure edPlannedInstallDatePropertiesPopup(Sender: TObject);
    procedure edPlannedInstallDateEnter(Sender: TObject);
    procedure edPlannedInstallDateEditing(Sender: TObject;
      var CanEdit: Boolean);
    procedure edPlannedInstallDatePropertiesInitPopup(Sender: TObject);
    procedure gvMasterChangeLogKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvMasterChangeLogMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure gvMasterChangeLogCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure gvMasterChangeLogColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvMasterChangeLogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvMasterChangeLogEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvMasterChangeLogSiteReadyGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure gvMasterChangeLogSiteReadyPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure gvMasterChangeLogMfgStartGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure gvMasterChangeLogMfgStartPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure gvMasterChangeLogCommittedDeliveryGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure gvMasterChangeLogCommittedDeliveryPropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvMasterChangeLogPlannedInstallGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure gvMasterChangeLogPlannedInstallPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure edClosedByDeliveryPropertiesEditValueChanged(Sender: TObject);
    procedure edClosedByDeliveryEnter(Sender: TObject);
    procedure FormCanResize(Sender: TObject; var NewWidth, NewHeight: Integer;
      var Resize: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    sJobID, sJobnum, sPart, sClass, sOldSiteReady, sReady, sStart : String;
    sDelivery, sInstall, sJobNumFull, sNewDelivery, sNewInstall : String;
    sNewStart, sNewReady, sSelNeeded : String;
    procedure SendSQLEmail(lstRecipients: String; slBody, slAttachments: TStringList;
      sSubject: String);
  end;

var
  frmDeliveryForecastForm: TfrmDeliveryForecastForm;

implementation

uses
  ufrmDeliveryForecast, udmGasBinder, udmContacts, uGasBinder, pctuserClass,
  ufrmJobContactDEF;

{$R *.dfm}

procedure TfrmDeliveryForecastForm.FormCreate(Sender: TObject);
begin
  FormRev := '1.0d';
  inherited;
end;

procedure TfrmDeliveryForecastForm.FormShow(Sender: TObject);
var sql1,sql2, sOriginal, sJobSuper, sContractor: String;
begin
  inherited;

  //FORM NO LONGER NEEDED

    btnPost.Enabled     := False;
    btnCancel.Enabled   := False;
    Toolbar1.SetFocus;

    with frmDeliveryForecast.qryMasterHistory do begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM ChangeLog_Master WHERE JobID = '''+sJobID+''' ORDER By LogInDate DESC ');
      Open;
    end;

    with frmDeliveryForecast.qryDelivery do begin
      Close;
      sql.Clear;
      sql.Add('SELECT *  ');
      sql.add('FROM PCJobData WHERE ID = ''' + sJobID + '''');
      Open;
    end;

  if sPart = '' then
    sJobnumFull := sJobNum
  //query for part also
  else
    sJobnumFull := sJobnum + '-' + sPart;

  //find Role ID for Job Super Contact
  with dmContacts.qrySearch do begin
    Close;
    sql.Clear;
    sql.add('SELECT Role_JobSuper, Role_Contractor ');
    sql.add('FROM DataEntryView WHERE ctJobID = ''' + sJobID + '''' );
    Open;
    sJobSuper   := VarNullToString(FieldValues['Role_JobSuper']);
    sContractor := VarNullToString(FieldValues['Role_Contractor']);
    end;
  with dmContacts.qryJobSuper do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Leads_Contacts where ID = ''' + sJobSuper + ''' ');
    Open;
  end;
  with dmContacts.qryContractor do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Leads_Contacts where ID = ''' + sContractor + ''' ');
    Open;
  end;

end;

procedure TfrmDeliveryForecastForm.gvJobSuperEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmDeliveryForecastForm.gvMasterChangeLogCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmDeliveryForecastForm.gvMasterChangeLogColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmDeliveryForecastForm.gvMasterChangeLogCommittedDeliveryGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if ((ARecordIndex = -1) AND( AText = '') AND (sDelivery <> '')) then AText := sDelivery;
  if ((ARecordIndex = -1) AND( AText = '') AND (sNewDelivery <> '')) then AText := sNewDelivery;
end;

procedure TfrmDeliveryForecastForm.gvMasterChangeLogCommittedDeliveryPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sNewDelivery := DisplayValue;
end;

procedure TfrmDeliveryForecastForm.gvMasterChangeLogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if ((gvMasterChangeLog.Controller.FocusedRowIndex = -1) AND ((AItem <> gvMasterChangeLogLogInDate) AND (AItem <> gvMasterChangeLogLoggedInBy)))
    then AAllow := True else AAllow := False;
end;

procedure TfrmDeliveryForecastForm.gvMasterChangeLogEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
    Abort;
end;

procedure TfrmDeliveryForecastForm.gvMasterChangeLogKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if gvMasterChangeLog.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmDeliveryForecastForm.gvMasterChangeLogMfgStartGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if ((ARecordIndex = -1) AND( AText = '') AND (sStart <> '')) then AText := sStart;
  if ((ARecordIndex = -1) AND( AText = '') AND (sNewStart <> '')) then AText := sNewStart;
end;

procedure TfrmDeliveryForecastForm.gvMasterChangeLogMfgStartPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sNewStart := DisplayValue;
end;

procedure TfrmDeliveryForecastForm.gvMasterChangeLogMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;

//  if gvMasterChangeLog.Controller.FocusedRowIndex = -1 then begin
//
//  frmDeliveryForecastForm.btnPost.Enabled := True;
//  frmDeliveryForecastForm.btnCancel.Enabled := True;
//
//  with frmDeliveryForecast.qryMasterHistory do begin
//    Edit;
//    FieldValues['LogInDate'] := Now;
//    FieldValues['LoggedInBy']:= gasBinder.UserID;
//
//    if ((sNewReady = '') AND (sReady <> '')) then FieldValues['SiteReady'] := sReady;
//    if (sNewReady <> '') then FieldValues['SiteReady'] := sNewReady;
//
//    if ((sNewStart = '') AND (sStart <> '')) then FieldValues['MfgStart'] := sStart;
//    if (sNewStart <> '') then FieldValues['MfgStart'] := sNewStart;
//
//    if ((sNewDelivery = '') AND (sDelivery <> '')) then FieldValues['CommittedDelivery'] := sDelivery;
//    if (sNewDelivery <> '') then FieldValues['CommittedDelivery'] := sNewDelivery;
//
//    if ((sNewInstall = '') AND (sInstall <> '')) then FieldValues['PlannedInstall'] := sInstall;
//    if (sNewInstall <> '') then FieldValues['PlannedInstall'] := sNewInstall;
//
//    end;
//  end;
end;

procedure TfrmDeliveryForecastForm.gvMasterChangeLogPlannedInstallGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if ((ARecordIndex = -1) AND( AText = '') AND (sInstall <> '')) then AText := sInstall;
  if ((ARecordIndex = -1) AND( AText = '') AND (sNewInstall <> '')) then AText := sNewInstall;
end;

procedure TfrmDeliveryForecastForm.gvMasterChangeLogPlannedInstallPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sNewInstall := DisplayValue;
end;

procedure TfrmDeliveryForecastForm.gvMasterChangeLogSiteReadyGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if ((ARecordIndex = -1) AND( AText = '') AND (sReady <> '')) then AText := sReady;
  if ((ARecordIndex = -1) AND( AText = '') AND (sNewReady <> '')) then AText := sNewReady;
end;

procedure TfrmDeliveryForecastForm.gvMasterChangeLogSiteReadyPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sNewReady := DisplayValue;
end;

procedure TfrmDeliveryForecastForm.gvSiteReadyEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
    if Sender.Controller.SelectedRecordCount <> 0 then
    AAllow := false;
end;

procedure TfrmDeliveryForecastForm.Label1Click(Sender: TObject);
var
  sContractor : String;
begin
  inherited;
  try
    if frmJobContactDEF = nil then frmJobContactDEF := TfrmJobContactDEF.Create(Self);

    with frmJobContactDEF do
    begin
      frmJobContactDEF.ContactID  := 0;
      frmJobContactDEF.JobID      :=  StrToIntDef(sJobID,0);
      frmJobContactDEF.Action     := 'ADDCONTRACTOR';
      frmJobContactDEF.Caller     := 'CONTRACTOR';
      frmJobContactDEF.ShowModal;
    end;
  finally
    FreeAndNil(frmJobContactDEF);

  //find Role ID for Job Cntractor Contact
  with dmContacts.qrySearch do begin
    Close;
    sql.Clear;
    sql.add('SELECT Role_Contractor ');
    sql.add('FROM DataEntryView WHERE ctJobID = ''' + sJobID + '''' );
    Open;
    sContractor := VarNullToString(FieldValues['Role_Contractor']);
    end;
  with dmContacts.qryContractor do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Leads_Contacts where ID = ''' + sContractor + ''' ');
    Open;
    end;
  end;
end;

procedure TfrmDeliveryForecastForm.Label3Click(Sender: TObject);
var sJobSuper : String;
begin
  inherited;
  try
    if frmJobContactDEF = nil then
      frmJobContactDEF := TfrmJobContactDEF.Create(Self);

    with frmJobContactDEF do
    begin
      frmJobContactDEF.ContactID  := 0;
      frmJobContactDEF.JobID      :=  StrToIntDef(sJobID,0);
      frmJobContactDEF.Action     := 'ADDJOBSUPER';
      frmJobContactDEF.ShowModal;
    end;
  finally
    FreeAndNil(frmJobContactDEF);

  //find Role ID for Job Super Contact
  with dmContacts.qrySearch do begin
    Close;
    sql.Clear;
    sql.add('SELECT Role_JobSuper ');
    sql.add('FROM DataEntryView WHERE ctJobID = ''' + sJobID + '''' );
    Open;
    sJobSuper := VarNullToString(FieldValues['Role_JobSuper']);
    end;
  with dmContacts.qryJobSuper do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Leads_Contacts where ID = ''' + sJobSuper + ''' ');
    Open;
    end;
  end;
end;

procedure TfrmDeliveryForecastForm.mitmAboutClick(Sender: TObject);
begin
  inherited;
  frmDeliveryForecast.mitmAboutClick(Self);
end;



procedure TfrmDeliveryForecastForm.SendSQLEmail(lstRecipients: String; slBody,
  slAttachments: TStringList; sSubject: String);
begin
  spSendSQLEmail.Parameters.ParamByName('@USER').Value := gasBinder.UserID;
  spSendSQLEmail.Parameters.ParamByName('@SUBJECT').Value := sSubject;
  spSendSQLEmail.Parameters.ParamByName('@RECIPIENTS').Value := lstRecipients;
  spSendSQLEmail.Parameters.ParamByName('@HTMLBODY').Value := slBody.Text;
  spSendSQLEmail.Parameters.ParamByName('@ATTACHMENT').Value := slAttachments.Text;
  spSendSQLEmail.ExecProc;
end;

// cancel all edits
procedure TfrmDeliveryForecastForm.btnCancelClick(Sender: TObject);
begin
  inherited;
  frmDeliveryForecast.qryDelivery.Cancel;
  frmDeliveryForecast.qryGrid.Cancel;
  frmDeliveryForecast.qryMasterHistory.Cancel;
  Self.Close;
end;


//  post changes
procedure TfrmDeliveryForecastForm.btnCopySRDClick(Sender: TObject);
var sLogInDate, sLoggedInBy, sContact, sComment, sOldDate, sNewDate, sStatusID, sSql1, sID, sSiteReady : String;
begin
  inherited;
end;

procedure TfrmDeliveryForecastForm.btnNotifyClick(Sender: TObject);
var
  sRecipients: String;
  slBody, slAttachments: TStringList;
  sSubject, sSql1, sGreenFolderComplete, sSalesRep, sCustomerExpected, sNewSiteReady, sPlannedInstall: String;
begin

  if edSiteReady.Text = '' then
  begin
    MessageDlg('You must have a Site Ready Date '+#13+#10+
               'before notifying the users.', mtInformation, [mbOK], 0);
    Exit;
  end;

  Screen.Cursor := crSqlWait;

  if edPart.Text <> '' then
    sJobNumFull := edJobNum.Text + '-' + edPart.Text
  else
    sJobNumFull:= edJobNum.Text;

  sNewSiteReady := edSiteReady.Text;
  slBody        := TSTringList.Create;
  sSubject      := 'Site Ready Date Change Notification for Job # ' + sJobNumFull;
  slAttachments := TSTringList.Create;

  // Find email address of Sales Rep
  with dmgasBinder.qrySearch1 do
  begin
    sql.Clear;
    sql.Add('Select * from Users where ((UserInitials = '''+edSalesRep.Text+''') OR (UserID = ''AMcNeil'')) ');
    Open;
    sSalesRep := FieldValues['FullName'];
    while not EOF do
    begin
      sRecipients := sRecipients + dmgasBinder.qrySearch1.FieldByName('email').AsString+';';
      Next;
    end;
  end;

  // body
  with slBody do
  begin
    Add('<br>');
    Add('Site Ready Date Change Notification:<br>');
    Add('         Job # ' + sJobNumFull+'<br>');
    Add('     Job Name: ' + edJobName.Text+'<br>');
    Add(' Job Location: ' + edJobLocation.Text+'<br>');
    Add('=====================================================================================<br>');
    Add('<br>');
    Add('The Site Ready Date for this job has changed!<br>');
    Add('<br>');
    Add('OLD Site Ready Date: ' + sOldSiteReady+'<br>');
    Add('<br>');
    Add('NEW Site Ready Date: ' + sNewSiteReady+'<br>');
    Add('=====================================================================================<br>');
    Add('<br>');

  end;  // with Body

  //attachments  NONE

  SendSQLEmail(sRecipients, slBody, slAttachments, sSubject);  // send email

  MessageDlg(sSalesRep + ' has been notified.', mtError, [mbOK], 0);

  Screen.Cursor := crDefault;

  FreeAndNil(slBody);
  FreeAndNil(slAttachments);
end;

procedure TfrmDeliveryForecastForm.btnPostClick(Sender: TObject);
var sSql1, sWonum, sShipDate : String; dOneWeek, dTwoWeeks, dOneMonth : TDateTime; 
begin
  inherited;

  Toolbar1.SetFocus;


//CHECK REQUIRED FIELDS
  

//POST MAIN GRID INFO
  with frmDeliveryForecast.qryDelivery do begin
    Edit;
//    FieldValues['driver']                 := VarNullToString(edDriver.DataBinding.Field.Value);
//    FieldValues['Shipped']                := VarNullToString(edShipped.DataBinding.Field.Value);
//    FieldValues['Comments']               := VarNullToString(memoComments.DataBinding.Field.Value);
//    FieldValues['delivery_comments']      := VarNullToString(memoDelivery.DataBinding.Field.Value);
//    FieldValues['InstallComments']        := VarNullToString(memoInstall.DataBinding.Field.Value);
//    FieldValues['Committed_CabInstall']   := VarNullToString(edCommittedInstall.DataBinding.Field.Value);
    Post;
    end;

  with frmDeliveryForecast.qryMasterHistory do begin
    if (State = dsInsert) or (State = dsEdit) then begin
    with gvMasterChangeLog.DataController do begin
//      if VarToStr(GetValue(-1, gvMasterChangeLogNextFollowUp.Index)) = '' then begin
//        MessageDlg('Please fill in the ''Next Follow-up Date'' field before posting a date change record.', mtError, [mbOK],0);
//        exit;
//      end else
      if VarToStr(GetValue(-1, gvMasterChangeLogComment.Index)) = '' then begin
        MessageDlg('Please fill in the ''Comments'' field before posting a date change record.', mtError, [mbOK],0);
        exit;
      end else if VarToStr(GetValue(-1, gvMasterChangeLogContact.Index)) = '' then begin
        MessageDlg('Please fill in the ''Contact'' field before posting a date change record.', mtError, [mbOK],0);
        exit;
      end;
    end;


  with frmDeliveryForecast.qryMasterHistory do begin
    Edit;
    FieldValues['LogInDate']      := Now;
    FieldValues['LoggedInBy']     := gasBinder.UserID;
    FieldValues['JobID']          := sJobID;
    FieldValues['Contact']        := gvMasterChangeLogContact.DataBinding.Field.Value;
    FieldValues['Comment']        := gvMasterChangeLogComment.DataBinding.Field.Value;
    if ((sNewDelivery = '') AND (sDelivery <> '')) then begin
      FieldValues['CommittedDelivery'] := sDelivery;
      sNewDelivery := sDelivery;
      end else
      if (sNewDelivery <> '') then begin
      FieldValues['CommittedDelivery'] := sNewDelivery;
      sDelivery := sNewDelivery;
      end;
    if ((sNewReady = '') AND (sReady <> '')) then begin
      FieldValues['SiteReady'] := sReady;
      sNewReady := sReady;
      end else
      if (sNewReady <> '') then begin
      FieldValues['SiteReady'] := sNewReady;
      sReady := sNewReady;
      end;
    if ((sNewStart = '') AND (sStart <> '')) then begin
      FieldValues['MfgStart'] := sStart;
      sNewStart := sStart;
      end else
      if (sNewStart <> '') then begin
      FieldValues['MfgStart'] := sNewStart;
      sStart := sNewStart;
      end;
    if ((sNewInstall = '') AND (sInstall <> '')) then begin
      FieldValues['PlannedInstall'] := sInstall;
      sNewInstall := sInstall;
      end else
      if (sNewInstall <> '') then begin
      FieldValues['PlannedInstall'] := sNewInstall;
      sInstall := sNewInstall;
      end;
    Post;
    end;    // with

  //POST MAIN GRID INFO
  with frmDeliveryForecast.qryDelivery do begin
    Edit;
    if ((sNewDelivery = '') AND (sDelivery <> '')) then begin
      FieldValues['Committed_Delivery_Date'] := sDelivery;
      sNewDelivery := sDelivery;
      end else
      if (sNewDelivery <> '') then begin
      FieldValues['Committed_Delivery_Date'] := sNewDelivery;
      sDelivery := sNewDelivery;
      end;
    if ((sNewReady = '') AND (sReady <> '')) then begin
      FieldValues['Site_Ready_Date'] := sReady;
      sNewReady := sReady;
      end else
      if (sNewReady <> '') then begin
      FieldValues['Site_Ready_Date'] := sNewReady;
      sReady := sNewReady;
      end;
    if ((sNewStart = '') AND (sStart <> '')) then begin
      FieldValues['Mfg_Start'] := sStart;
      sNewStart := sStart;
      end else
      if (sNewStart <> '') then begin
      FieldValues['Mfg_Start'] := sNewStart;
      sStart := sNewStart;
      end;
    if ((sNewInstall = '') AND (sInstall <> '')) then begin
      FieldValues['Planned_Install_Date'] := sInstall;
      sNewInstall := sInstall;
      end else
      if (sNewInstall <> '') then begin
      FieldValues['Planned_Install_Date'] := sNewInstall;
      sInstall := sNewInstall;
      end;
    Post;
    end;

    with frmDeliveryForecast.qryMasterHistory do begin
      Close;
      Open;
      end;
    end;
  end;
      

    //post Job Super Contact info
  with dmContacts.qryJobSuper do begin
    if (State = dsInsert) or (State = dsEdit) then Post;
    end;

  btnPost.Enabled := False;
  btnCancel.Enabled := False;
  Toolbar1.SetFocus;
end;

procedure TfrmDeliveryForecastForm.cbMainReasonPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
//// Pull Subreasons based on which MainReason is selected
//  with frmDeliverySchedule.qrySubReason do begin
//    Close;
//    sql.Clear;
//    sql.Add('SELECT SubReason FROM ChangeLog_Committed_Reasons ');
//    sql.Add('WHERE MainReason LIKE ''' + cbMainReason.Text + ''' ');
//    Open;
//  end;
end;

procedure TfrmDeliveryForecastForm.cbSubReasonEnter(Sender: TObject);
begin
  inherited;
//  if cbMainReason.Text = '' then begin
//      MessageDlg('Please select a Main Reason.', mtError, [mbOK], 0);
//  cbMainReason.SetFocus;
//  end;
end;

procedure TfrmDeliveryForecastForm.edClosedByDeliveryEnter(Sender: TObject);
begin
  inherited;
  if edShipped.Text = '' then begin
    MessageDlg('Please enter the Delivery Date.', mtWarning, [mbOK], 0);
    edShipped.SetFocus;
  end;
end;

procedure TfrmDeliveryForecastForm.edClosedByDeliveryPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmDeliveryForecastForm.edCommittedDeliveryDatePropertiesInitPopup(
  Sender: TObject);
var i: integer;
begin
  inherited;
//  if frmSiteReadyHistory = nil then
//    frmSiteReadyHistory := TfrmSiteReadyHistory.Create(Self);
//
//  with frmSiteReadyHistory do begin
////    frmSiteReadyHistory.Flag   := 'Follow-Up';
//    frmSiteReadyHistory.Part   := sPart;
//    frmSiteReadyHistory.JobNum := sJobNum;
//
//    gbSiteReady.Caption := 'Site Ready Date';
//    gbCommittedDelivery.Caption := 'Committed Delivery Date';
//    gvCommittedDelivery.NewItemRow.Visible := True;
//    gvSiteReady.NewItemRow.Visible := False;
//    Fielda    := 'Commit';
//    MainField := 'committeddeliverydate';
//    ShowModal;
//
//    if dtNewDateOut <> 0 then begin
//      edCommittedDeliveryDate.DataBinding.DataSource.DataSet.Edit;
//      edCommittedDeliveryDate.DataBinding.Field.Value := frmSiteReadyHistory.dtNewDateOut;
//      edCommittedDeliveryDate.DataBinding.DataSource.DataSet.Post;
//      btnPost.Enabled := False;
//     end;
//  end;
//
//  FreeAndNil(frmSiteReadyHistory);
//  for i := 0 to 5000 - 1 do ;  // pause for timing issue
//  Application.ProcessMessages;
end;

procedure TfrmDeliveryForecastForm.edPlannedInstallDateEditing(
  Sender: TObject; var CanEdit: Boolean);
begin
  inherited;
  CanEdit := False;
end;

procedure TfrmDeliveryForecastForm.edPlannedInstallDateEnter(Sender: TObject);
begin
  inherited;
//    Screen.Cursor := crHourglass;
//    if frmChangeLog = nil then
//        frmChangeLog := TfrmChangeLog.Create(Self);
//
//        with frmChangeLog do begin
//          frmChangeLog.sJobID := self.sJobID;
//          ShowModal;
//          end;
//        FreeAndNil(frmChangeLog);
//        frmDeliverySchedule.qryDelivery.Close;
//        frmDeliverySchedule.qryDelivery.Open;
//    Screen.Cursor := crArrow;
end;

procedure TfrmDeliveryForecastForm.edPlannedInstallDatePropertiesInitPopup(
  Sender: TObject);
begin
  inherited;
//    Screen.Cursor := crHourglass;
//    if frmChangeLog = nil then
//        frmChangeLog := TfrmChangeLog.Create(Self);
//
//        with frmChangeLog do begin
//          frmChangeLog.sJobID := self.sJobID;
//          ShowModal;
//          end;
//        FreeAndNil(frmChangeLog);
//        frmDeliverySchedule.qryDelivery.Close;
//        frmDeliverySchedule.qryDelivery.Open;
//    Screen.Cursor := crArrow;
end;

procedure TfrmDeliveryForecastForm.edPlannedInstallDatePropertiesPopup(
  Sender: TObject);
begin
  inherited;
//    Screen.Cursor := crHourglass;
//    if frmChangeLog = nil then
//        frmChangeLog := TfrmChangeLog.Create(Self);
//
//        with frmChangeLog do begin
//          frmChangeLog.sJobID := self.sJobID;
//          ShowModal;
//          end;
//        FreeAndNil(frmChangeLog);
//        frmDeliverySchedule.qryDelivery.Close;
//        frmDeliverySchedule.qryDelivery.Open;
//    Screen.Cursor := crArrow;
end;

procedure TfrmDeliveryForecastForm.edPlannedShipDatePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
//  if FLoadingData = False then begin

  btnPost.Enabled := True;
  btnCancel.Enabled := True;
//  end;
end;

procedure TfrmDeliveryForecastForm.edShippedPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;


  btnPost.Enabled := True;
  btnCancel.Enabled := True;

  Toolbar1.SetFocus;
end;

procedure TfrmDeliveryForecastForm.FormCanResize(Sender: TObject; var NewWidth,
  NewHeight: Integer; var Resize: Boolean);
begin
  inherited;
  Resize := False;
end;

procedure TfrmDeliveryForecastForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
//     if btnPost.Enabled then begin
//     if MessageDlg('You have new data that has not been posted to the database.'
//                 + #10 + #13 + 'Do you want to post this data now?',
//                  mtConfirmation, [mbYes, mbNo], 0) = mrYes then
//       btnPost.Click
//     else
//       btnCancel.Click;
//  end;

  // if dataset is in edit mode, then cancel.
//  if frmDeliverySchedule.qryDelivery.State = dsEdit then
//    frmDeliverySchedule.qryDelivery.Cancel;

  Self.Close;
//  Action := caHide;
end;


function TfrmDeliveryForecastForm.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

end.
