unit ufrmWOBillingDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Data.DB, Data.Win.ADODB,
  cxMaskEdit, cxDropDownEdit, cxCalendar, cxDBEdit, cxTextEdit, cxLabel,
  Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel, System.Actions,
  Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin, Vcl.StdCtrls, cxHyperLinkEdit,
  cxCurrencyEdit, WinApi.ShellAPI, System.IOUtils, System.UITypes, System.StrUtils,
  cxMemo, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxDBLookupComboBox,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxGridCustomView, cxGrid, dxUIAClasses, cxLookupEdit,
  cxDBLookupEdit;

type
  TfrmWOBillingDEF = class(TForm)
    pnlJobInfo: TJvCaptionPanel;
    lblWoNumber: TcxLabel;
    lblContractor: TcxLabel;
    edtWONum: TcxDBTextEdit;
    edtContractor: TcxDBTextEdit;
    lblJobNumber: TcxLabel;
    edtJobNum: TcxDBTextEdit;
    lblPart: TcxLabel;
    lblBuyer: TcxLabel;
    edtBuyer: TcxDBTextEdit;
    lblOwner: TcxLabel;
    edtOwner: TcxDBTextEdit;
    lblJobName: TcxLabel;
    edtJobName: TcxDBTextEdit;
    lblJobLocation: TcxLabel;
    lblStreetAddress: TcxLabel;
    edtAddress: TcxDBTextEdit;
    cxLabel4: TcxLabel;
    edPLComp: TcxDBDateEdit;
    edtJobLocation: TcxDBTextEdit;
    edtPart: TcxDBTextEdit;
    cxLabel1: TcxLabel;
    edtSalesInitial: TcxDBTextEdit;
    qryJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    datBillInfo: TADODataSet;
    dsBillInfo: TDataSource;
    pnlMiscChargeBillInfo: TJvCaptionPanel;
    pnlPaymentInfo: TJvCaptionPanel;
    qryContact: TADODataSet;
    dsContact: TDataSource;
    cxLabel18: TcxLabel;
    edtwoInvoiceDate: TcxDBDateEdit;
    cxLabel19: TcxLabel;
    edtwoPaymentReceived: TcxDBDateEdit;
    cxLabel20: TcxLabel;
    edtwoInvoiceBy: TcxDBTextEdit;
    cxLabel21: TcxLabel;
    edtwoPaymentReceivedBy: TcxDBTextEdit;
    cxLabel22: TcxLabel;
    edtInvNumber: TcxDBTextEdit;
    mpd_MISC_Comments: TcxDBMemo;
    cxLabel23: TcxLabel;
    pnlFollowUps: TJvCaptionPanel;
    datWOFollowUps: TADODataSet;
    dsWOFollowUps: TDataSource;
    grdFollowUps: TcxGrid;
    tvFollowUps: TcxGridDBTableView;
    tvFollowUpsID: TcxGridDBColumn;
    tvFollowUpsLogInDate: TcxGridDBColumn;
    tvFollowUpsLoggedInBy: TcxGridDBColumn;
    tvFollowUpscontact: TcxGridDBColumn;
    tvFollowUpsComment: TcxGridDBColumn;
    tvFollowUpsactiontaken: TcxGridDBColumn;
    tvFollowUpsNewWorkOrderDate: TcxGridDBColumn;
    tvFollowUpsProductType: TcxGridDBColumn;
    lvFollowUps: TcxGridLevel;
    updWONext: TADOCommand;
    datWOInfo: TADODataSet;
    dsWOInfo: TDataSource;
    cxLabel27: TcxLabel;
    edtWOStage: TcxDBTextEdit;
    qryActionTaken: TADOQuery;
    dsActionTaken: TDataSource;
    Label6: TLabel;
    lblWhoRequested: TcxLabel;
    cxLabel31: TcxLabel;
    edWhoRequestedPhone: TcxDBTextEdit;
    edtWhoRequested: TcxDBTextEdit;
    lblComments: TcxLabel;
    memComments: TcxDBMemo;
    datRequests: TADODataSet;
    dsRequests: TDataSource;
    pnlMain: TPanel;
    ScrollBox1: TScrollBox;
    cxLabel32: TcxLabel;
    edtwoRegion: TcxDBTextEdit;
    edtwoClass: TcxDBTextEdit;
    cxLabel33: TcxLabel;
    cxLabel34: TcxLabel;
    edtCust_Request_Billable: TcxDBTextEdit;
    qryRecipients: TADODataSet;
    spSendSQLEmail: TADOStoredProc;
    cbLogistics: TcxDBComboBox;
    qryWOClasses: TADODataSet;
    dsWOClasses: TDataSource;
    cbWOClass: TcxDBLookupComboBox;
    Splitter1: TSplitter;
    Splitter2: TSplitter;
    Splitter3: TSplitter;
    pnlGrid: TPanel;
    grdRequests: TcxGrid;
    tvRequests: TcxGridDBTableView;
    tvRequestsID: TcxGridDBColumn;
    tvRequestswoID: TcxGridDBColumn;
    tvRequestsType: TcxGridDBColumn;
    tvRequestsComments: TcxGridDBColumn;
    tvRequestsRoom_Num: TcxGridDBColumn;
    tvRequestsCab_Num: TcxGridDBColumn;
    lvRequests: TcxGridLevel;
    pnlBillInfo: TPanel;
    cxLabel2: TcxLabel;
    edtContactName: TcxDBTextEdit;
    cxLabel5: TcxLabel;
    edtContactPhone: TcxDBTextEdit;
    cxLabel3: TcxLabel;
    edtContactEmail: TcxDBTextEdit;
    cxLabel6: TcxLabel;
    edtContactCell: TcxDBTextEdit;
    btnContacts: TButton;
    cxLabel7: TcxLabel;
    edtwoFinalizedAmount: TcxDBCurrencyEdit;
    cxLabel24: TcxLabel;
    edtwoFinalizedDate: TcxDBDateEdit;
    cxLabel8: TcxLabel;
    edtMiscChargeBillMethod: TcxDBComboBox;
    cxLabel25: TcxLabel;
    edtStage1CompleteDate: TcxDBDateEdit;
    btnEmail: TButton;
    cxLabel26: TcxLabel;
    edtwoCancel: TcxDBDateEdit;
    pnlRFA: TPanel;
    cxLabel28: TcxLabel;
    edtwoLinktoRFA: TcxDBHyperLinkEdit;
    cxLabel29: TcxLabel;
    edtwoLinktoRFADate: TcxDBDateEdit;
    cxLabel30: TcxLabel;
    edtwoLinktoRFABy: TcxDBTextEdit;
    btnClearRFA: TButton;
    pnlMiscCharge: TPanel;
    cxLabel12: TcxLabel;
    edtwoLinktoMiscCharges: TcxDBHyperLinkEdit;
    cxLabel13: TcxLabel;
    woLinktoMiscChargesDate: TcxDBDateEdit;
    cxLabel14: TcxLabel;
    edtwoLinktoMiscChargesBy: TcxDBTextEdit;
    btnClearMiscCharge: TButton;
    pnlApproval: TPanel;
    cxLabel9: TcxLabel;
    edtwoLinkToApproval: TcxDBHyperLinkEdit;
    cxLabel10: TcxLabel;
    edtwoLinkToApprovalDate: TcxDBDateEdit;
    cxLabel11: TcxLabel;
    edtwoLinkToApprovalBy: TcxDBTextEdit;
    btnClearApproval: TButton;
    pnlBuilderPO: TPanel;
    cxLabel15: TcxLabel;
    edtpd_LinkToBuilderPO: TcxDBHyperLinkEdit;
    cxLabel16: TcxLabel;
    edtpd_LinkToBuilderPODate: TcxDBDateEdit;
    cxLabel17: TcxLabel;
    edtpd_LinkToBuilderPOBy: TcxDBTextEdit;
    btnClearBuilderPODoc: TButton;
    Splitter4: TSplitter;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acCancelExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnContactsClick(Sender: TObject);
    procedure btnClearApprovalClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnClearMiscChargeClick(Sender: TObject);
    procedure edtwoPaymentReceivedPropertiesChange(Sender: TObject);
    procedure edtwoInvoiceDatePropertiesCloseUp(Sender: TObject);
    procedure tvFollowUpsCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvFollowUpsColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvFollowUpsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvFollowUpsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvFollowUpsEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure datWOFollowUpsBeforePost(DataSet: TDataSet);
    procedure datWOFollowUpsNewRecord(DataSet: TDataSet);
    procedure btnClearRFAClick(Sender: TObject);
    procedure datRequestsBeforePost(DataSet: TDataSet);
    procedure btnClearBuilderPODocClick(Sender: TObject);
    procedure btnEmailClick(Sender: TObject);
    procedure edtContactEmailDblClick(Sender: TObject);
    procedure datRequestsNewRecord(DataSet: TDataSet);
    procedure cbWOClassPropertiesChange(Sender: TObject);
    procedure datWOInfoAfterPost(DataSet: TDataSet);
    procedure cbWOClassPropertiesValidate(Sender: TObject;
      var DisplayValue: TcxEditValue; var ErrorText: TCaption;
      var Error: Boolean);
  private
    FWONum, FJobID, FWOID: Integer;
    FUserID: String;
    FDocsPath: String;
    FFromProdSchedule: boolean;
    FFromCustomSales: boolean;
    bClassChanged: boolean;
    procedure GetBillInfo(const aWONum: integer);
    procedure GetJobInfo(const aJobID: integer);
    procedure GetWOInfo(const aWONum: integer);
    procedure GetFollowUps(const aWONum: integer);
    procedure GetContactInfo(const aContactID: integer);
    procedure GetRequests(const aWOID: integer);
    function GetDocsFolder(const aJobNum: String): String;
    procedure EmailCS;
    procedure SendSQLEmail(lstRecipients: String; slBody: TStringList; sAttachment,
        sSubject: String);
    { Private declarations }
  protected
    procedure WMDropFiles(var Msg: TMessage); message WM_DROPFILES;
  public
    { Public declarations }
    property WONum: Integer read FWONum write FWONum;
    property UserID: String read FUserID write FUserID;
    property FromProdSchedule: boolean read FFromProdSchedule write FFromProdSchedule;
    property FromCustomSales: boolean read FFromCustomSales write FFromCustomSales;
  end;

var
  frmWOBillingDEF: TfrmWOBillingDEF;

implementation

{$R *.dfm}

uses udmProdSchedule, ufrmJobContactList, ufrmShowEmailInfo, udmGASBinder;

procedure TfrmWOBillingDEF.acCancelExecute(Sender: TObject);
begin
  datBillInfo.Cancel;
  datWOFollowUps.Cancel;
  datWOInfo.Cancel;
  datRequests.Cancel;
  bClassChanged := False;
end;

procedure TfrmWOBillingDEF.acSaveExecute(Sender: TObject);
begin
  if datBillInfo.State in [dsEdit, dsInsert] then datBillInfo.Post;
  if datWOFollowUps.State in [dsEdit, dsInsert] then datWOFollowUps.Post;
  if datWOInfo.State in [dsEdit, dsInsert] then datWOInfo.Post;
  if datWOInfo.State in [dsEdit, dsInsert] then datWOInfo.Post;
  if datRequests.State in [dsEdit, dsInsert] then datRequests.Post;
end;

procedure TfrmWOBillingDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datBillInfo.Active and (datBillInfo.State in [dsEdit, dsInsert])) or
     (datWOFollowUps.Active and (datWOFollowUps.State in [dsEdit, dsInsert])) or
      (datWOInfo.Active and (datWOInfo.State in [dsInsert, dsEdit])) or
       (datRequests.Active and (datRequests.State in [dsInsert, dsEdit]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmWOBillingDEF.btnClearApprovalClick(Sender: TObject);
begin
  if not(datBillInfo.State in [dsEdit, dsinsert]) then datBillInfo.Edit;
  datBillInfo.FieldByName('woLinkToApproval').Clear;
  datBillInfo.FieldByName('woLinkToApprovalDate').Clear;
  datBillInfo.FieldByName('woLinkToApprovalBy').Clear;
end;

procedure TfrmWOBillingDEF.btnClearMiscChargeClick(Sender: TObject);
begin
  if not(datBillInfo.State in [dsEdit, dsinsert]) then datBillInfo.Edit;
  datBillInfo.FieldByName('woLinktoMiscCharges').Clear;
  datBillInfo.FieldByName('woLinktoMiscChargesDate').Clear;
  datBillInfo.FieldByName('woLinktoMiscChargesBy').Clear;
end;

procedure TfrmWOBillingDEF.btnClearRFAClick(Sender: TObject);
begin
  if not(datBillInfo.State in [dsEdit, dsinsert]) then datBillInfo.Edit;
  datBillInfo.FieldByName('woLinktoRFA').Clear;
  datBillInfo.FieldByName('woLinktoRFADate').Clear;
  datBillInfo.FieldByName('woLinktoRFABy').Clear;
end;

procedure TfrmWOBillingDEF.btnContactsClick(Sender: TObject);
var
  frmJobContactList: TfrmJobContactList;
  FSelectedContactID: Integer;
begin
  Screen.Cursor := crHourglass;
  if datBillInfo.State in [dsEdit, dsInsert] then datBillInfo.Post;
  frmJobContactList := TfrmJobContactList.Create(Self);
  try
    frmJobContactList.JobID := FJobID;
    frmJobContactList.Role := 'Billing Contact';
    frmJobContactList.UserID := UserID;
    frmJobContactList.SelectedContactID := datBillInfo.FieldByName('MiscChargeBillContactID').AsInteger;
    frmJobContactList.ShowModal;
  finally
    FSelectedContactID := frmJobContactList.SelectedContactID;
    frmJobContactList.Release;
    Screen.Cursor := crDefault;
    if FSelectedContactID <> -1 then
    begin
      if not(datBillInfo.State in [dsEdit, dsInsert]) then datBillInfo.Edit;
      datBillInfo.FieldByName('MiscChargeBillContactID').AsInteger := FSelectedContactID;
      GetContactInfo(datBillInfo.FieldByName('MiscChargeBillContactID').AsInteger);
    end;
  end;
end;

procedure TfrmWOBillingDEF.btnEmailClick(Sender: TObject);
begin
  EmailCS;
  MessageDlg('Email to Customer Service Sent.', mtInformation, [mbOK], 0);
end;

procedure TfrmWOBillingDEF.cbWOClassPropertiesChange(Sender: TObject);
begin
  if (datWOInfo.State in [dsEdit, dsinsert]) then
  begin
    if (ContainsText(cbWOClass.Text,'MISC')) then
    begin
      datWOInfo.FieldByName('Cust_Request_Billable').AsString := 'Yes'
    end
    else
    begin
      datWOInfo.FieldByName('Cust_Request_Billable').AsString := 'No'
    end;
  end;
end;

procedure TfrmWOBillingDEF.cbWOClassPropertiesValidate(Sender: TObject;
  var DisplayValue: TcxEditValue; var ErrorText: TCaption; var Error: Boolean);
begin
  bClassChanged := True;
end;

procedure TfrmWOBillingDEF.btnClearBuilderPODocClick(Sender: TObject);
begin
  if not(datBillInfo.State in [dsEdit, dsinsert]) then datBillInfo.Edit;
  datBillInfo.FieldByName('pd_LinkToBuilderPO').Clear;
  datBillInfo.FieldByName('pd_LinkToBuilderPODate').Clear;
  datBillInfo.FieldByName('pd_LinkToBuilderPOBy').Clear;
end;

procedure TfrmWOBillingDEF.datRequestsBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('woID').AsInteger := FWOID;
end;

procedure TfrmWOBillingDEF.datRequestsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('woID').AsInteger := datWOInfo.FieldByName('ID').AsInteger;
end;

procedure TfrmWOBillingDEF.datWOFollowUpsBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('Comment').AsString) = 0 then
  begin
    MessageDlg('Please fill in the ''Comments'' field before posting a new Follow-Up record.', mtError, [mbOK],0);
    Abort;
  end;

  if DataSet.FieldByName('NewWorkOrderDate').IsNull then
  begin
    MessageDlg('Please fill in the ''Follow-up Date'' field before posting a new Follow-Up record.', mtError, [mbOK],0);
    Abort;
  end;

  updWONext.Parameters.ParamByName('ID').Value := datWOInfo.FieldByName('ID').AsInteger;
  updWONext.Parameters.ParamByName('NextFollowUpDate').Value := DataSet.FieldByName('NewWorkOrderDate').AsDateTime;
  updWONext.Parameters.ParamByName('LastFollowDate').Value := DataSet.FieldByName('LogInDate').AsDateTime;
  updWONext.Parameters.ParamByName('LastFollowBy').Value := DataSet.FieldByName('LoggedInBy').AsString;
  updWONext.Execute;
end;

procedure TfrmWOBillingDEF.datWOFollowUpsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsString := qryJobInfo.FieldByName('JobNumPart').AsString;
  DataSet.FieldByName('WONum').AsInteger := FWONum;
  DataSet.FieldByName('WOID').AsInteger := datWOInfo.FieldByName('ID').AsInteger;
  DataSet.FieldByName('LoggedInBy').AsString := FUserID;
  DataSet.FieldByName('LogInDate').AsDateTime := Now;
end;

procedure TfrmWOBillingDEF.datWOInfoAfterPost(DataSet: TDataSet);
begin
  if bClassChanged then
  begin
    EmailCS;
    MessageDlg('Email to Customer Service Sent.', mtInformation, [mbOK], 0);
    bClassChanged := False;
  end;
end;

procedure TfrmWOBillingDEF.edtContactEmailDblClick(Sender: TObject);
var
  sEmail: String;
begin
  if Length(TcxDBTextEdit(Sender).Text) > 0 then
  begin
    sEmail := 'mailto:'+TcxDBTextEdit(Sender).Text;
    ShellExecute(Handle, PChar('open'), PChar(sEmail),nil,nil,0);
  end;
end;

procedure TfrmWOBillingDEF.edtwoInvoiceDatePropertiesCloseUp(Sender: TObject);
begin
  if datBillInfo.State in [dsEdit, dsInsert] then
  begin
    if Length(edtwoInvoiceDate.Text) = 0 then
      datBillInfo.FieldByName('woInvoiceBy').Clear
    else
      datBillInfo.FieldByName('woInvoiceBy').AsString := FUserID;
  end;
end;

procedure TfrmWOBillingDEF.edtwoPaymentReceivedPropertiesChange(
  Sender: TObject);
begin
  if datBillInfo.State in [dsEdit, dsInsert] then
  begin
    if Length(edtwoPaymentReceived.Text) = 0 then
      datBillInfo.FieldByName('woPaymentReceivedBy').Clear
    else
      datBillInfo.FieldByName('woPaymentReceivedBy').AsString := FUserID;
  end;
end;

procedure TfrmWOBillingDEF.EmailCS;
var
  sRecipients, sAttachment: String;
  slBody : TStringList;
  sSubject: String;
  frmShowEmailInfo: TfrmShowEmailInfo;
begin
  Screen.Cursor := crSQLWait;

  sRecipients := '';
  slBody := TStringList.Create;
  sSubject := 'Misc Charge Work Order #  '''+IntToStr(FWoNum)+ ' Ready to Process';
  sAttachment := '';

  qryRecipients.Close;
  qryRecipients.Parameters.ParamByName('SalesRep').Value := qryJobInfo.FieldByName('Sales_initial').AsString;
  qryRecipients.Open;

  if qryRecipients.RecordCount = 0 then
  begin
    MessageDlg('There are no CS recipients for the Sales Rep.', mtInformation, [mbOK], 0);
  end
  else
  begin
    while not qryRecipients.eof do
    begin
      sRecipients := sRecipients + qryRecipients.FieldByName('email').AsString+';';
      qryRecipients.Next;
    end;
    qryRecipients.Close;

    // body
    with slBody do
    begin
      Add('<br>');
      Add('Contractor: ' + qryJobInfo.FieldByName('Contractor').AsString+'<br>');
      Add('Job Name: ' + qryJobInfo.FieldByName('Job_Name').AsString+'<br>');
      Add('Job #: ' + qryJobInfo.FieldByName('JobNumPart').AsString+'<br>');
      Add('WO #: ' + IntToStr(FWoNum)+'<br>');
      Add('Comments #: ' + datBillInfo.FieldByName('woComments').AsString+'<br>');
      Add('<br>');
      Add('WO Logged Date:' + datBillInfo.FieldByName('woLoggedIn').AsString+'<br>');
      Add('<br>');
      Add('<br>');
//      Add('Misc Charge Folder:'+Trim(datBillInfo.FieldByName('woLinktoMiscCharges').AsString));
      Add('<br>');
      Add('<a href="file://'+Trim(datBillInfo.FieldByName('woLinktoMiscCharges').AsString)+'">Open File</a>');
    end;  // with Body

//    sAttachment := Trim(datBillInfo.FieldByName('woLinktoMiscCharges').AsString);

    if ContainsText(dmGasBinder.sServer,'SQLPROD') then
    begin
      SendSQLEmail(sRecipients, slBody, sAttachment, sSubject);
    end
    else
    begin
      frmShowEmailInfo := TfrmShowEmailInfo.Create(self);
      try
        frmShowEmailInfo.Recipients := sRecipients;
        frmShowEmailInfo.Subject := sSubject;
        frmShowEmailInfo.Body := slBody;
        frmShowEmailInfo.Attachments.Add(sAttachment);
        frmShowEmailInfo.ShowModal;
      finally
        frmShowEmailInfo.Release;
      end;
    end;
  end;
  Screen.Cursor := crDefault;
  FreeAndNil(slBody);
end;

procedure TfrmWOBillingDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datBillInfo.State in [dsEdit, dsInsert]) or
      (datWOFollowUps.State in [dsEdit, dsInsert]) or
       (datWOInfo.State in [dsEdit, dsInsert]) or
        (datRequests.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datBillInfo.State in [dsEdit, dsInsert] then datBillInfo.Post;
      if datWOFollowUps.State in [dsEdit, dsInsert] then datWOFollowUps.Post;
      if datWOInfo.State in [dsEdit, dsInsert] then datWOInfo.Post;
      if datRequests.State in [dsEdit, dsInsert] then datRequests.Post;
    end
    else
    begin
      datBillInfo.Cancel;
      datWOFollowUps.Cancel;
      datWOInfo.Cancel;
      datRequests.Cancel;
    end;
  end;
end;

procedure TfrmWOBillingDEF.FormCreate(Sender: TObject);
begin
  DragAcceptFiles(Handle, True);
end;

procedure TfrmWOBillingDEF.FormShow(Sender: TObject);
begin
  bClassChanged := False;
  qryActionTaken.Close;
  qryActionTaken.Open;

  qryWOClasses.Close;
  qryWOClasses.Open;

  GetBillInfo(FWOnum);
  FJobID := datBillINfo.FieldByName('woJobID').AsInteger;
  GetJobInfo(FJobID);
  GetContactInfo(datBillInfo.FieldByName('MiscChargeBillContactID').AsInteger);
  GetWoInfo(FWONum);
  GetFollowUps(FWONum);
  GetRequests(FWOID);

  if FFromProdSchedule or FFromCustomSales then
  begin
    edtwoInvoiceDate.Enabled := False;
    edtwoPaymentReceived.Enabled := False;
    edtInvNumber.Enabled := False;
    mpd_MISC_Comments.Enabled := False;
  end;
  ToolBar1.SetFocus;
end;

procedure TfrmWOBillingDEF.GetBillInfo(const aWONum: integer);
begin
  datBillInfo.Close;
  datBillInfo.Parameters.ParamByName('WONum').Value := aWONum;
  datBillInfo.Open;
end;

procedure TfrmWOBillingDEF.GetContactInfo(const aContactID: integer);
begin
  qryContact.Close;
  qryContact.Parameters.ParamByName('ContactID').Value := aContactID;
  qryContact.Open;
end;

procedure TfrmWOBillingDEF.GetFollowUps(const aWONum: integer);
begin
  datWOFollowUps.Close;
  datWOFollowUps.Parameters.ParamByName('WONum').Value := FWOnum;
  datWOFollowUps.Open;
end;

procedure TfrmWOBillingDEF.GetJobInfo(const aJobID: integer);
begin
  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobInfo.Open;
  FDocsPath := GetDocsFolder(qryJobInfo.FieldByName('JobNum').AsString);
end;

procedure TfrmWOBillingDEF.GetRequests(const aWOID: integer);
begin
  datRequests.Close;
  datRequests.Parameters.ParamByName('WOID').Value := aWOID;
  datRequests.Open;
end;

function TfrmWOBillingDEF.GetDocsFolder(const aJobNum: String): String;
var
  stTopFolder, sServerArray_A, sServerArray_B: String;
  intJobnum: Integer;
begin
  // validate
  if Length(aJobNum) = 0 then
  begin
    Result := '';
  end
  else
  begin
    if Pos('-', aJobNum) = 0 then
      intJobNum:= StrToInt(aJobNum)
    else
      intJobNum:= StrToInt(LeftStr(aJobNum, (Pos('-', aJobNum)-1)));

    dmProdSchedule.qryJobDocs.Close;
    dmProdSchedule.qryJobDocs.Open;
    if dmProdSchedule.qryJobDocs.RecordCount = 1 then
    begin
      sServerArray_A := dmProdSchedule.qryJobDocs.FieldByName('JobDocsServer1').AsString;
      sServerArray_B := dmProdSchedule.qryJobDocs.FieldByName('JobDocsServer2').AsString;
    end;
    dmProdSchedule.qryJobDocs.Close;

    stTopFolder := sServerArray_A;
    stTopFolder := stTopFolder + IntToStr((intJobNum div 1000) * 1000);
    stTopFolder := stTopFolder + '\' + aJobNum;
    // if destination folder does not exist in old array, then reset to new array
    if not DirectoryExists(stTopFolder) then
    begin
      stTopFolder := sServerArray_B;
      stTopFolder := stTopFolder + IntToStr((intJobNum div 1000) * 1000);
      stTopFolder := stTopFolder + '\' + aJobNum;
      if DirectoryExists(stTopFolder) then
        Result := stTopFolder
      else
      begin
        ForceDirectories(stTopFolder);
        Result := FDocsPath;
      end;
    end
    else
      Result := stTopFolder;
  end;
end;

procedure TfrmWOBillingDEF.GetWOInfo(const aWONum: integer);
begin
  datWOinfo.Close;
  datWOInfo.Parameters.ParamByName('WONum').Value := aWONum;
  datWOInfo.Open;
  FWOID := datWOinfo.FieldByName('ID').AsInteger;
end;

procedure TfrmWOBillingDEF.SendSQLEmail(lstRecipients: String; slBody:TStringList;
  sAttachment, sSubject: String);
begin
  spSendSQLEmail.Parameters.ParamByName('@USER').Value := FUserID;
  spSendSQLEmail.Parameters.ParamByName('@SUBJECT').Value := sSubject;
  spSendSQLEmail.Parameters.ParamByName('@RECIPIENTS').Value := lstRecipients;
  spSendSQLEmail.Parameters.ParamByName('@HTMLBODY').Value := slBody.Text;
  spSendSQLEmail.Parameters.ParamByName('@ATTACHMENT').Value := Trim(sAttachment);
  spSendSQLEmail.ExecProc;
end;

procedure TfrmWOBillingDEF.tvFollowUpsCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
      (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmWOBillingDEF.tvFollowUpsColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmWOBillingDEF.tvFollowUpsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmWOBillingDEF.tvFollowUpsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  if ((tvFollowUps.Controller.FocusedRowIndex = -1) and
      (AItem <> tvFollowUpsLogInDate) and
        (AItem <> tvFollowUpsLoggedInBy)) then
    AAllow := True
  else
    AAllow := False;
end;

procedure TfrmWOBillingDEF.tvFollowUpsEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmWOBillingDEF.WMDropFiles(var Msg: TMessage);
var
  hDrop: THandle;
  I, FileCount, NameLen: Integer;
  S, FileName: string;
  ctrl: TWinControl;
begin
  hDrop:= Msg.wParam;
  FileCount:= DragQueryFile (hDrop , $FFFFFFFF, nil, 0);

  for I:= 0 to FileCount - 1 do
  begin
    NameLen:= DragQueryFile(hDrop, I, nil, 0) + 1;
    SetLength(S, NameLen);
    DragQueryFile(hDrop, I, Pointer(S), NameLen);

    ctrl := FindVCLWindow(Mouse.CursorPos);
    FileName := Trim(ExtractFileName(s));

    if ctrl.Name = 'pnlRFA' then
    begin
      if datBillInfo.State in [dsEdit,dsinsert] then datBillInfo.Post;
      if not(datBillInfo.State in [dsEdit,dsinsert]) then datBillInfo.Edit;
      datBillInfo.FieldByName('woLinkToRFA').AsString := FDocsPath+'\'+FileName;
      datBillInfo.FieldByName('woLinkToRFADate').AsDateTime := Now;
      datBillInfo.FieldByName('woLinkToRFABy').AsString := FUserID;
      if not(TDirectory.Exists(FDocsPath)) then TDirectory.CreateDirectory(FDocsPath);
      if not(FileExists(FDocsPath+'\'+FileName)) then
        TFile.Copy(Trim(s),FDocsPath+'\'+FileName,True);
    end
    else
    if ctrl.Name = 'pnlApproval' then
    begin
      if datBillInfo.State in [dsEdit,dsinsert] then datBillInfo.Post;
      if not(datBillInfo.State in [dsEdit,dsinsert]) then datBillInfo.Edit;
      datBillInfo.FieldByName('woLinkToApproval').AsString := FDocsPath+'\'+FileName;
      datBillInfo.FieldByName('woLinkToApprovalDate').AsDateTime := Now;
      datBillInfo.FieldByName('woLinkToApprovalBy').AsString := FUserID;
      if not(TDirectory.Exists(FDocsPath)) then TDirectory.CreateDirectory(FDocsPath);
      if not(FileExists(FDocsPath+'\'+FileName)) then
        TFile.Copy(Trim(s),FDocsPath+'\'+FileName,True);
    end
    else
    if ctrl.Name = 'pnlMiscCharge' then
    begin
      if datBillInfo.State in [dsEdit,dsinsert] then datBillInfo.Post;
      if not(datBillInfo.State in [dsEdit,dsinsert]) then datBillInfo.Edit;
      datBillInfo.FieldByName('woLinktoMiscCharges').AsString := FDocsPath+'\'+FileName;
      datBillInfo.FieldByName('woLinktoMiscChargesDate').AsDateTime := Now;
      datBillInfo.FieldByName('woLinktoMiscChargesBy').AsString := FUserID;
      if not(TDirectory.Exists(FDocsPath)) then TDirectory.CreateDirectory(FDocsPath);
      if not(FileExists(FDocsPath+'\'+FileName)) then
        TFile.Copy(Trim(s),FDocsPath+'\'+FileName,True);
    end
    else
    if ctrl.Name = 'pnlBuilderPO' then
    begin
      if datBillInfo.State in [dsEdit,dsinsert] then datBillInfo.Post;
      if not(datBillInfo.State in [dsEdit,dsinsert]) then datBillInfo.Edit;
      datBillInfo.FieldByName('pd_LinkToBuilderPO').AsString := FDocsPath+'\'+FileName;
      datBillInfo.FieldByName('pd_LinkToBuilderPODate').AsDateTime := Now;
      datBillInfo.FieldByName('pd_LinkToBuilderPOBy').AsString := FUserID;
      if not(TDirectory.Exists(FDocsPath)) then TDirectory.CreateDirectory(FDocsPath);
      if not(FileExists(FDocsPath+'\'+FileName)) then
        TFile.Copy(Trim(s),FDocsPath+'\'+FileName,True);
    end;
  end;
  DragFinish(hDrop);
end;

end.
