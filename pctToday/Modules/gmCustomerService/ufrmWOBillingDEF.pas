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
  cxMemo;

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
    qryWOInfo: TADODataSet;
    dsWOInfo: TDataSource;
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
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    qryContact: TADODataSet;
    dsContact: TDataSource;
    cxLabel2: TcxLabel;
    btnContacts: TButton;
    edtContactName: TcxDBTextEdit;
    edtContactEmail: TcxDBTextEdit;
    cxLabel3: TcxLabel;
    cxLabel5: TcxLabel;
    edtContactPhone: TcxDBTextEdit;
    cxLabel6: TcxLabel;
    edtContactCell: TcxDBTextEdit;
    cxLabel7: TcxLabel;
    edtwoFinalizedAmount: TcxDBCurrencyEdit;
    edtMiscChargeBillMethod: TcxDBComboBox;
    cxLabel8: TcxLabel;
    pnlApproval: TPanel;
    cxLabel9: TcxLabel;
    edtwoLinkToApproval: TcxDBHyperLinkEdit;
    cxLabel10: TcxLabel;
    edtwoLinkToApprovalDate: TcxDBDateEdit;
    cxLabel11: TcxLabel;
    edtwoLinkToApprovalBy: TcxDBTextEdit;
    btnClearApproval: TButton;
    pnlMiscCharge: TPanel;
    cxLabel12: TcxLabel;
    edtwoLinktoMiscCharges: TcxDBHyperLinkEdit;
    cxLabel13: TcxLabel;
    woLinktoMiscChargesDate: TcxDBDateEdit;
    cxLabel14: TcxLabel;
    edtwoLinktoMiscChargesBy: TcxDBTextEdit;
    btnClearMiscCharge: TButton;
    pnlBuilderPO: TPanel;
    cxLabel15: TcxLabel;
    edtpd_LinkToBuilderPO: TcxDBHyperLinkEdit;
    cxLabel16: TcxLabel;
    edtpd_LinkToBuilderPODate: TcxDBDateEdit;
    cxLabel17: TcxLabel;
    edtpd_LinkToBuilderPOBy: TcxDBTextEdit;
    Button1: TButton;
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
    procedure Button1Click(Sender: TObject);
  private
    FWONum, FJobID: Integer;
    FUserID: String;
    FApprovalDocsPath: String;
    FFromProdSchedule: boolean;
    FFromCustomSales: boolean;
    procedure GetBillInfo(const aWONum: integer);
    procedure GetJobInfo(const aJobID: integer);
    procedure GetContactInfo(const aContactID: integer);
    function GetWOFolder(const aJobNum: String): String;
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

uses uDMWorkorder, ufrmJobContactList;

procedure TfrmWOBillingDEF.acCancelExecute(Sender: TObject);
begin
  datBillInfo.Cancel;
end;

procedure TfrmWOBillingDEF.acSaveExecute(Sender: TObject);
begin
  if datBillInfo.State in [dsEdit, dsInsert] then datBillInfo.Post;
end;

procedure TfrmWOBillingDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datBillInfo.Active and (datBillInfo.State in [dsEdit, dsInsert]);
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

procedure TfrmWOBillingDEF.Button1Click(Sender: TObject);
begin
  if not(datBillInfo.State in [dsEdit, dsinsert]) then datBillInfo.Edit;
  datBillInfo.FieldByName('pd_LinkToBuilderPO').Clear;
  datBillInfo.FieldByName('pd_LinkToBuilderPODate').Clear;
  datBillInfo.FieldByName('pd_LinkToBuilderPOBy').Clear;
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
  end;end;

procedure TfrmWOBillingDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datBillInfo.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datBillInfo.Post
    else
      datBillInfo.Cancel;
  end;
end;

procedure TfrmWOBillingDEF.FormCreate(Sender: TObject);
begin
  DragAcceptFiles(Handle, True);
end;

procedure TfrmWOBillingDEF.FormShow(Sender: TObject);
begin
  GetBillInfo(FWOnum);
  FJobID := datBillINfo.FieldByName('woJobID').AsInteger;
  GetJobInfo(FJobID);
  GetContactInfo(datBillInfo.FieldByName('MiscChargeBillContactID').AsInteger);

  if FFromProdSchedule or FFromCustomSales then
  begin
    edtwoInvoiceDate.Enabled := False;
    edtwoPaymentReceived.Enabled := False;
    edtInvNumber.Enabled := False;
    mpd_MISC_Comments.Enabled := False;
  end;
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

procedure TfrmWOBillingDEF.GetJobInfo(const aJobID: integer);
begin
  qryWOInfo.Close;
  qryWOInfo.Parameters.ParamByName('JobID').Value := aJobID;
  qryWOInfo.Open;
  FApprovalDocsPath := GetWOFolder(qryWOInfo.FieldByName('JobNum').AsString);
end;

function TfrmWOBillingDEF.GetWOFolder(const aJobNum: String): String;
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

    dmWorkorder.qryJobDocs.Close;
    dmWorkorder.qryJobDocs.Open;
    if dmWorkorder.qryJobDocs.RecordCount = 1 then
    begin
      sServerArray_A := dmWorkorder.qryJobDocs.FieldByName('JobDocsServer1').AsString;
      sServerArray_B := dmWorkorder.qryJobDocs.FieldByName('JobDocsServer2').AsString;
    end;
    dmWorkorder.qryJobDocs.Close;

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
        Result := '';
      end;
    end
    else
      Result := stTopFolder;
  end;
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

    if (ctrl.Name = 'pnlApproval') or (ctrl.Name = 'edtwoLinkToApproval') then
    begin
//      if datBillInfo.State in [dsEdit,dsinsert] then datBillInfo.Post;
      if not(datBillInfo.State in [dsEdit,dsinsert]) then datBillInfo.Edit;
      datBillInfo.FieldByName('woLinkToApproval').AsString := FApprovalDocsPath+'\'+FileName;
      datBillInfo.FieldByName('woLinkToApprovalDate').AsDateTime := Now;
      datBillInfo.FieldByName('woLinkToApprovalBy').AsString := FUserID;
      if not(TDirectory.Exists(FApprovalDocsPath)) then TDirectory.CreateDirectory(FApprovalDocsPath);
      TFile.Copy(Trim(s),FApprovalDocsPath+'\'+FileName,True);
    end
    else
    if (ctrl.Name = 'pnlMiscCharge') or (ctrl.Name = 'edtwoLinktoMiscCharges') then
    begin
//      if datBillInfo.State in [dsEdit,dsinsert] then datBillInfo.Post;
      if not(datBillInfo.State in [dsEdit,dsinsert]) then datBillInfo.Edit;
      datBillInfo.FieldByName('woLinktoMiscCharges').AsString := FApprovalDocsPath+'\'+FileName;
      datBillInfo.FieldByName('woLinktoMiscChargesDate').AsDateTime := Now;
      datBillInfo.FieldByName('woLinktoMiscChargesBy').AsString := FUserID;
      if not(TDirectory.Exists(FApprovalDocsPath)) then TDirectory.CreateDirectory(FApprovalDocsPath);
      TFile.Copy(Trim(s),FApprovalDocsPath+'\'+FileName,True);
    end
    else
    if (ctrl.Name = 'pnlBuilderPO') or (ctrl.Name = 'edtpd_LinkToBuilderPO') then
    begin
//      if datBillInfo.State in [dsEdit,dsinsert] then datBillInfo.Post;
      if not(datBillInfo.State in [dsEdit,dsinsert]) then datBillInfo.Edit;
      datBillInfo.FieldByName('pd_LinkToBuilderPO').AsString := FApprovalDocsPath+'\'+FileName;
      datBillInfo.FieldByName('pd_LinkToBuilderPODate').AsDateTime := Now;
      datBillInfo.FieldByName('pd_LinkToBuilderPOBy').AsString := FUserID;
      if not(TDirectory.Exists(FApprovalDocsPath)) then TDirectory.CreateDirectory(FApprovalDocsPath);
      TFile.Copy(Trim(s),FApprovalDocsPath+'\'+FileName,True);
    end;
  end;
  DragFinish(hDrop);
end;

end.

