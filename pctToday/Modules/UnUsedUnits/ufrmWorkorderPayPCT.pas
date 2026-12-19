unit ufrmWorkorderPayPCT;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, ToolWin, dxSkinsCore, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, cxDBEdit, StdCtrls,
  cxCheckBox, cxCurrencyEdit, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters,
  Data.DB, Data.Win.ADODB, Vcl.AppEvnts, System.Actions, Vcl.ActnList,
  System.StrUtils, System.UITypes, cxLabel, cxMemo, dxUIAClasses, udmAccounting;

type
  TfrmWorkorderPayPCT = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    pnlPayment: TJvCaptionPanel;
    lblInCollections: TLabel;
    edPaymentReceived: TcxDBDateEdit;
    cbOverride: TcxDBCheckBox;
    Label1: TLabel;
    edInvoiceDate: TcxDBDateEdit;
    Label7: TLabel;
    edBuilderPO: TcxDBTextEdit;
    Label6: TLabel;
    edPCTInvoice: TcxDBTextEdit;
    Label5: TLabel;
    edBuilderCost: TcxDBCurrencyEdit;
    spSendSQLEmail: TADOStoredProc;
    datWorkorder: TADODataSet;
    dsWorkorder: TDataSource;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    cxLabel5: TcxLabel;
    edtwoInvoiceBy: TcxDBTextEdit;
    cxLabel6: TcxLabel;
    edtwoPaymentReceivedBy: TcxDBTextEdit;
    Label2: TLabel;
    mpdMISCComments: TcxDBMemo;
    pnlWOInfo: TJvCaptionPanel;
    qryWOInfo: TADODataSet;
    dsWOInfo: TDataSource;
    cxLabel1: TcxLabel;
    edtWONum: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    edtJobNum: TcxDBTextEdit;
    cxLabel3: TcxLabel;
    edtPart: TcxDBTextEdit;
    cxLabel4: TcxLabel;
    edtJobName: TcxDBTextEdit;
    qryRecipients: TADODataSet;
    procedure FormShow(Sender: TObject);
    procedure cxDBCheckBox1PropertiesChange(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edInvoiceDatePropertiesCloseUp(Sender: TObject);
    procedure edPaymentReceivedPropertiesCloseUp(Sender: TObject);
  private
    FWONum: integer;
    FRegion: String;
    FUserID: String;
    FdmAccounting: TdmAccounting;
    { Private declarations }
    procedure SendSQLEmail(lstRecipients: String; slBody, slAttachments: TStringList;
      sSubject: String);
  public
    { Public declarations }
    property WONum: integer read FWONum write FWONum;
    property Region: String read FRegion write FRegion;
    property UserID: String read FUserID write FUserID;
    property dmAccounting: TdmAccounting read FdmAccounting write FdmAccounting;
  end;

var
  frmWorkorderPayPCT: TfrmWorkorderPayPCT;

implementation

uses ufrmAccounting, ugasBinder, udmGasBinder;

{$R *.dfm}

procedure TfrmWorkorderPayPCT.cxDBCheckBox1PropertiesChange(Sender: TObject);
begin
  inherited;
  if cbOverride.Checked then edPaymentReceived.Text := '1/1/1900';
end;

procedure TfrmWorkorderPayPCT.edInvoiceDatePropertiesCloseUp(Sender: TObject);
begin
  if datWorkorder.State in [dsEdit, dsInsert] then
  begin
    if Length(edInvoiceDate.Text) = 0 then
      datWorkorder.FieldByName('woInvoiceBy').Clear
    else
      datWorkorder.FieldByName('woInvoiceBy').AsString := FUserID;
  end;
end;

procedure TfrmWorkorderPayPCT.edPaymentReceivedPropertiesCloseUp(
  Sender: TObject);
begin
  if datWorkorder.State in [dsEdit, dsInsert] then
  begin
    if Length(edPaymentReceived.Text) = 0 then
      datWorkorder.FieldByName('woPaymentReceivedBy').Clear
    else
      datWorkorder.FieldByName('woPaymentReceivedBy').AsString := FUserID;
  end;
end;

procedure TfrmWorkorderPayPCT.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if datWorkorder.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datWorkorder.Post
    else
      datWorkorder.Cancel;
  end;
end;

procedure TfrmWorkorderPayPCT.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  qryWOInfo.Close;
  qryWOInfo.Parameters.ParamByName('WONum').Value := FWONum;
  qryWOInfo.Open;

  datWorkorder.Close;
  datWorkorder.Parameters.ParamByName('WONum').Value := FWONum;
  datWorkorder.Open;
end;

procedure TfrmWorkorderPayPCT.SendSQLEmail(lstRecipients: String; slBody,
  slAttachments: TStringList; sSubject: String);
begin
  spSendSQLEmail.Parameters.ParamByName('@USER').Value := gasBinder.UserID;
  spSendSQLEmail.Parameters.ParamByName('@SUBJECT').Value := sSubject;
  spSendSQLEmail.Parameters.ParamByName('@RECIPIENTS').Value := lstRecipients;
  spSendSQLEmail.Parameters.ParamByName('@HTMLBODY').Value := slBody.Text;
  spSendSQLEmail.Parameters.ParamByName('@ATTACHMENT').Value := slAttachments.Text;
  spSendSQLEmail.ExecProc;
end;

procedure TfrmWorkorderPayPCT.acCancelExecute(Sender: TObject);
begin
  inherited;
  datWorkorder.Cancel;
end;

procedure TfrmWorkorderPayPCT.acSaveExecute(Sender: TObject);
var
  sRecipients: String;
  slBody, slAttachments: TStringList;
  sSubject: String;
  tmpwoRegion: String;
begin
  inherited;
  if datWorkorder.State in [dsEdit, dsInsert] then datWorkorder.Post;
  Toolbar1.SetFocus;


  //SEND EMAIL TO CS REP IF PAYMENT RECEIVED
  if ((edPaymentReceived.Text <> '1/1/1900') AND (edPaymentReceived.Text <> '')) then
  begin
    slAttachments := TStringList.Create;
    sRecipients   := '';
    slBody        := TStringList.Create;
    sSubject      := 'Payment Received Notification for WO # ' + IntToStr(FWONum);

    if not(qryWoInfo.Active) then
    begin
      qryWOInfo.Close;
      qryWOInfo.Parameters.ParamByName('WONum').Value := FWONum;
      qryWOInfo.Open;
    end;

    qryRecipients.Close;
    qryRecipients.Parameters.ParamByName('SalesRep').Value := qryWOInfo.FieldByName('Sales_Initial').AsString;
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
        Add('Automated System Message: Precision Cabinets<br>');
        Add('<br>');
        Add('Payment has been received for WO # ' + IntToStr(FWONum) + ' <br>');
        Add('<br>');
        Add('<br>');
      end;  // with Body

      if ContainsText(dmGasBinder.sServer,'SQLPROD') then
      begin
        SendSQLEmail(sRecipients, slBody, slAttachments, sSubject);  // send email
      end;

      MessageDlg('Customer Service has been notified.', mtError, [mbOK], 0);
    end;

    Screen.cursor := crDefault;

    FreeAndNil(slBody);
    FreeAndNil(slAttachments);
  end;
end;

procedure TfrmWorkorderPayPCT.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled := datWorkorder.Active and (datWorkorder.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

end.
