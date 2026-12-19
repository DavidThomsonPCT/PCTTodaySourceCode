unit ufrmCustomMaterialRequestDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  System.UITypes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxCurrencyEdit, ShellAPI,
  Vcl.Grids, Vcl.DBGrids;

type
  TfrmCustomMaterialRequestDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsRequest: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlJobInfo: TJvCaptionPanel;
    pnlCustomMaterialRequest: TJvCaptionPanel;
    datRequestID: TFDQuery;
    qryJobInfo: TFDQuery;
    qryVendor: TFDQuery;
    qryRequestType: TFDQuery;
    dsJobInfo: TDataSource;
    dsVendor: TDataSource;
    dsRequestType: TDataSource;
    Label8: TLabel;
    edtJobNum: TcxDBTextEdit;
    Label17: TLabel;
    edtPart: TcxDBTextEdit;
    Label5: TLabel;
    edtJobName: TcxDBTextEdit;
    Label6: TLabel;
    edtJobLocation: TcxDBTextEdit;
    Label3: TLabel;
    edtContractor: TcxDBTextEdit;
    Label1: TLabel;
    edtStreetNum: TcxDBTextEdit;
    Label2: TLabel;
    edtStreetName: TcxDBTextEdit;
    Label4: TLabel;
    edtZip: TcxDBTextEdit;
    Label7: TLabel;
    Label9: TLabel;
    btnJobFolderLink: TButton;
    btnSendEmail: TButton;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    cbRequestTypeID: TcxDBLookupComboBox;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    qryProductLine: TFDQuery;
    dsProductLine: TDataSource;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    cbProductLineID: TcxDBLookupComboBox;
    cbVendorID: TcxDBLookupComboBox;
    edtMaterialType: TcxDBTextEdit;
    edtMaterialDescription: TcxDBTextEdit;
    edtSquareFoot: TcxDBCurrencyEdit;
    mComments: TcxDBMemo;
    edtPriceNeededDate: TcxDBDateEdit;
    edtSampleNeededDate: TcxDBDateEdit;
    edtLoggedIn: TcxDBDateEdit;
    edtSentToVendorDate: TcxDBDateEdit;
    edtAckByVendorDate: TcxDBDateEdit;
    edtCompleteDate: TcxDBDateEdit;
    edtReceivedDate: TcxDBDateEdit;
    edtDeliveryToCustomerDate: TcxDBDateEdit;
    edtLoggedBy: TcxDBTextEdit;
    edtSentToVendorBy: TcxDBTextEdit;
    edtAckByVendorBy: TcxDBTextEdit;
    edtCompleteBy: TcxDBTextEdit;
    edtReceivedBy: TcxDBTextEdit;
    edtDeliveryToCustomerBy: TcxDBTextEdit;
    edtCancelledDate: TcxDBDateEdit;
    Label33: TLabel;
    edtCancelledBy: TcxDBTextEdit;
    btnCancelRequest: TButton;
    datRequestJobID: TFDQuery;
    spSendSQLEmail: TFDStoredProc;
    qryCMRSendMail: TFDQuery;
    qryCMRRecipients: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datBeforePost(DataSet: TDataSet);
    procedure cbProductLineIDPropertiesChange(Sender: TObject);
    procedure datRequestIDNewRecord(DataSet: TDataSet);
    procedure btnJobFolderLinkClick(Sender: TObject);
    procedure cbRequestTypeIDPropertiesCloseUp(Sender: TObject);
    procedure edtSentToVendorDatePropertiesCloseUp(Sender: TObject);
    procedure edtAckByVendorDatePropertiesCloseUp(Sender: TObject);
    procedure edtCompleteDatePropertiesCloseUp(Sender: TObject);
    procedure edtReceivedDatePropertiesCloseUp(Sender: TObject);
    procedure edtDeliveryToCustomerDatePropertiesCloseUp(Sender: TObject);
    procedure btnCancelRequestClick(Sender: TObject);
    procedure datRequestIDAfterPost(DataSet: TDataSet);
    procedure btnSendEmailClick(Sender: TObject);
    procedure datRequestJobIDAfterOpen(DataSet: TDataSet);
    procedure datRequestIDAfterOpen(DataSet: TDataSet);
  private
    FRequestID: integer;
    FUserID: String;
    FJobID: integer;
    FProductLineID: integer;
    procedure GetRequest(aRequestID: integer); OverLoad;
    procedure GetRequest(aJobID, aProductLineID: integer); OverLoad;
    procedure SendCMREmail;
    procedure SendSQLEmail(sRecipients: String; slBody, slAttachments: TStringList;
      sSubject: String);
    { Private declarations }
  public
    { Public declarations }
    property RequestID: integer read FRequestID write FRequestID;
    property JobID: integer read FJobID write FJobID;
    property ProductLineID: integer read FProductLineID write FProductLineID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmCustomMaterialRequestDEF: TfrmCustomMaterialRequestDEF;

implementation

uses udmCustomMaterialRequest, ufrmCancelRequest, ufrmShowEmailInfo,
  udmGASBinder;

{$R *.dfm}

procedure TfrmCustomMaterialRequestDEF.acCancelExecute(Sender: TObject);
begin
  dsRequest.DataSet.Cancel;
end;

procedure TfrmCustomMaterialRequestDEF.acNewExecute(Sender: TObject);
begin
  if dsRequest.DataSet.State in [dsEdit, dsInsert] then dsRequest.DataSet.Post;
  dsRequest.DataSet.Insert;
//  edtDescription.SetFocus;
end;

procedure TfrmCustomMaterialRequestDEF.acSaveExecute(Sender: TObject);
begin
  if dsRequest.DataSet.State in [dsEdit, dsInsert] then dsRequest.DataSet.Post;
end;

procedure TfrmCustomMaterialRequestDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := dsRequest.DataSet.Active and (dsRequest.DataSet.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmCustomMaterialRequestDEF.btnCancelRequestClick(Sender: TObject);
var
  frmCancelRequest : TfrmCancelRequest;
begin
  if dsRequest.DataSet.State in [dsEdit, dsInsert] then dsRequest.DataSet.Post;

  frmCancelRequest := TfrmCancelRequest.Create(Self);
  try
    frmCancelRequest.UserID := FUserID;
    frmCancelRequest.RequestID := FRequestID;
    frmCancelRequest.ShowModal;
  finally
    frmCancelRequest.Release;
    GetRequest(FRequestID);
  end;
end;

procedure TfrmCustomMaterialRequestDEF.btnJobFolderLinkClick(Sender: TObject);
begin
  ShellExecute(Handle, 'open', PChar(qryJobInfo.FieldByName('JobFolderLink').AsString), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmCustomMaterialRequestDEF.btnSendEmailClick(Sender: TObject);
begin
  SendCMREmail;
end;

procedure TfrmCustomMaterialRequestDEF.cbProductLineIDPropertiesChange(
  Sender: TObject);
begin
  qryVendor.Close;
  qryVendor.ParamByName('ProductLine').AsString := cbProductLineID.Text;
  qryVendor.Open();
end;

procedure TfrmCustomMaterialRequestDEF.cbRequestTypeIDPropertiesCloseUp(
  Sender: TObject);
begin
  if dsRequest.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(cbRequestTypeID.Text) = 0 then
    begin
      dsRequest.DataSet.FieldByName('LoggedIn').Clear;
      dsRequest.DataSet.FieldByName('LoggedBy').Clear;
    end
    else
    begin
      dsRequest.DataSet.FieldByName('LoggedIn').AsDateTime := Now;
      dsRequest.DataSet.FieldByName('LoggedBy').AsString := FUserID;
    end;
  end;
end;

procedure TfrmCustomMaterialRequestDEF.datBeforePost(
  DataSet: TDataSet);
begin
  if DataSet.FieldByName('ClosedDate').IsNull then
    DataSet.FieldByName('ClosedBy').Clear;
end;

procedure TfrmCustomMaterialRequestDEF.datRequestIDAfterOpen(DataSet: TDataSet);
begin
  FJobID := DataSet.FieldByName('JobID').AsInteger;
end;

procedure TfrmCustomMaterialRequestDEF.datRequestIDAfterPost(DataSet: TDataSet);
begin
  FRequestID := DataSet.FieldByName('ID').AsInteger;
end;

procedure TfrmCustomMaterialRequestDEF.datRequestIDNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmCustomMaterialRequestDEF.datRequestJobIDAfterOpen(
  DataSet: TDataSet);
begin
  FRequestID := DataSet.FieldByName('ID').AsInteger;
end;

procedure TfrmCustomMaterialRequestDEF.edtAckByVendorDatePropertiesCloseUp(
  Sender: TObject);
begin
  if dsRequest.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(edtAckByVendorDate.Text) = 0 then
      dsRequest.DataSet.FieldByName('AckByVendorBy').Clear
    else
      dsRequest.DataSet.FieldByName('AckByVendorBy').AsString := FUserID;
  end;
end;

procedure TfrmCustomMaterialRequestDEF.edtCompleteDatePropertiesCloseUp(
  Sender: TObject);
begin
  if dsRequest.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(edtCompleteDate.Text) = 0 then
      dsRequest.DataSet.FieldByName('CompleteBy').Clear
    else
      dsRequest.DataSet.FieldByName('CompleteBy').AsString := FUserID;
  end;
end;

procedure TfrmCustomMaterialRequestDEF.edtDeliveryToCustomerDatePropertiesCloseUp(
  Sender: TObject);
begin
  if dsRequest.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(edtDeliveryToCustomerDate.Text) = 0 then
      dsRequest.DataSet.FieldByName('DeliveryToCustomerBy').Clear
    else
      dsRequest.DataSet.FieldByName('DeliveryToCustomerBy').AsString := FUserID;
  end;
end;

procedure TfrmCustomMaterialRequestDEF.edtReceivedDatePropertiesCloseUp(
  Sender: TObject);
begin
  if dsRequest.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(edtReceivedDate.Text) = 0 then
      dsRequest.DataSet.FieldByName('ReceivedBy').Clear
    else
      dsRequest.DataSet.FieldByName('ReceivedBy').AsString := FUserID;
  end;
end;

procedure TfrmCustomMaterialRequestDEF.edtSentToVendorDatePropertiesCloseUp(
  Sender: TObject);
begin
  if dsRequest.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(edtSentToVendorDate.Text) = 0 then
      dsRequest.DataSet.FieldByName('SentToVendorBy').Clear
    else
      dsRequest.DataSet.FieldByName('SentToVendorBy').AsString := FUserID;
  end;
end;

procedure TfrmCustomMaterialRequestDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if dsRequest.DataSet.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      dsRequest.DataSet.Post
    else
      dsRequest.DataSet.Cancel;
  end;
end;

procedure TfrmCustomMaterialRequestDEF.FormShow(Sender: TObject);
begin
  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').AsInteger := FJobID;
  qryJobInfo.Open();

  btnJobFolderLink.Enabled := Length(qryJobInfo.FieldByName('JobFolderLink').AsString) > 0;

  qryRequestType.Close;
  qryRequestType.Open();

  qryProductLine.Close;
  qryProductLine.Open();

  if FRequestID < 1 then
    GetRequest(FJobID, FProductLineID)
  else
    GetRequest(FRequestID);
end;

procedure TfrmCustomMaterialRequestDEF.GetRequest(aJobID,
  aProductLineID: integer);
begin
  dsRequest.DataSet := datRequestJobID;
  dsRequest.DataSet.Close;
  TFDQuery(dsRequest.DataSet).ParamByName('JobID').Value := aJobID;
  dsRequest.DataSet.Open;
end;

procedure TfrmCustomMaterialRequestDEF.SendCMREmail;
var
  sJobNumFull, sSubject, sRecipients: String;
  slBody, slAttachments: TStringList;
  frmShowEmailInfo: TfrmShowEmailInfo;
begin
  Screen.cursor := crSQLWait;

  if edtPart.Text <> '' then
    sJobNumFull := edtJobNum.Text + '-' + edtPart.Text
  else
    sJobNumFull:= edtJobNum.Text;

  qryCMRSendMail.Close;
  qryCMRSendMail.ParamByName('RequestID').Value := FRequestID;
  qryCMRSendMail.Open;

  qryCMRRecipients.Close;
  qryCMRRecipients.Open();
  while not qryCMRRecipients.Eof do
  begin
    sRecipients := sRecipients + qryCMRRecipients.FieldByName('email').AsString+';';
    qryCMRRecipients.Next;
  end;

  slBody := TStringList.Create;
  slAttachments := TStringList.Create;
  sSubject := 'Custom Material Request Job# ' + sJobNumFull;

  qryCMRSendMail.Close;
  qryCMRSendMail.ParamByName('RequestID').AsInteger := FRequestID;
  qryCMRSendMail.Open();
  // body
  with slBody do
  begin
    Add('Request # '+IntToStr(FRequestID)+'<br>');
    Add('<br>');
    Add('Job # ' + sJobNumFull + '     Job Name: ' + qryJobInfo.FieldByName('Job_Name').AsString +
      '     Job Location: ' + qryJobInfo.FieldByName('Job_Location').AsString+'<br>');
    Add('<br>');
    Add('Request Type: '+qryCMRSendMail.FieldByName('RequestType').AsString+'<br>');
    Add('<br>');
    Add('Product Line: '+qryCMRSendMail.FieldByName('ProductLine').AsString+'<br>');
    Add('<br>');
    Add('Vendor: '+qryCMRSendMail.FieldByName('Vendor').AsString+'<br>');
    Add('<br>');
    Add('Material Type: '+qryCMRSendMail.FieldByName('MaterialType').AsString+'<br>');
    Add('<br>');
    Add('Material Description: '+qryCMRSendMail.FieldByName('MaterialDescription').AsString+'<br>');
    Add('<br>');
    Add('Sq Ft: '+qryCMRSendMail.FieldByName('SquareFoot').AsString+'<br>');
    Add('<br>');
    Add('Comments: '+qryCMRSendMail.FieldByName('Comments').AsString+'<br>');
    Add('<br>');
    Add('Price Needed Date: '+qryCMRSendMail.FieldByName('PriceNeededDate').AsString+'<br>');
    Add('<br>');
    Add('Sample Needed Date: '+qryCMRSendMail.FieldByName('SampleNeededDate').AsString+'<br>');
    Add('<br>');
  end;  // with Body
  qryCMRSendMail.Close;

  //attachments  NONE

  if ContainsText(dmGasBinder.sServer,'SQLPROD') then
  begin
    SendSQLEmail(sRecipients, slBody, slAttachments, sSubject);
  end
  else
  begin
    frmShowEmailInfo := TfrmShowEmailInfo.Create(self);
    try
      frmShowEmailInfo.Recipients := sRecipients;
      frmShowEmailInfo.Subject := sSubject;
      frmShowEmailInfo.Body := slBody;
      frmShowEmailInfo.Attachments := slAttachments;
      frmShowEmailInfo.ShowModal;
    finally
      frmShowEmailInfo.Release;
    end;
  end;

  FreeAndNil(slBody);
  FreeAndNil(slAttachments);
  MessageDlg('Custom Mater. Req. Notification email has been sent.', mtError, [mbOK], 0);
  Screen.Cursor := crDefault;
end;

procedure TfrmCustomMaterialRequestDEF.SendSQLEmail(sRecipients: String; slBody,
  slAttachments: TStringList; sSubject: String);
begin
  spSendSQLEmail.UnPrepare;
  spSendSQLEmail.ParamByName('@USER').Value := FUserID;
  spSendSQLEmail.ParamByName('@SUBJECT').Value := sSubject;
  spSendSQLEmail.ParamByName('@RECIPIENTS').Value := sRecipients;
  spSendSQLEmail.ParamByName('@HTMLBODY').Value := slBody.Text;
  spSendSQLEmail.ParamByName('@ATTACHMENT').Value := slAttachments.Text;
  spSendSQLEmail.Prepare;
  spSendSQLEmail.ExecProc;
end;

procedure TfrmCustomMaterialRequestDEF.GetRequest(aRequestID: integer);
begin
  dsRequest.DataSet := datRequestID;
  dsRequest.DataSet.Close;
  TFDQuery(dsRequest.DataSet).ParamByName('RequestID').Value := aRequestID;
  dsRequest.DataSet.Open;
end;

end.





