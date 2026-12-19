unit ufrmEmailDeliveryNotification;

interface

uses
  Winapi.Windows, Winapi.Messages,
  System.SysUtils, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  Vcl.StdCtrls, Vcl.ComCtrls,
  IdSMTP, IdMessage, IdBaseComponent, IdComponent, IdTCPConnection, IdTCPClient,
  IdExplicitTLSClientServerBase, IdMessageClient, IdSMTPBase, HTMLabel,
  dbhtmlab, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, cxTextEdit, cxMemo, cxRichEdit, Data.DB, Data.Win.ADODB, Vcl.Buttons;

type
  TfrmEmailDeliveryNotification = class(TForm)
    IdSMTP1: TIdSMTP;
    IdMessage1: TIdMessage;
    JvCaptionPanel1: TJvCaptionPanel;
    lblFrom: TLabel;
    edtFrom: TEdit;
    lblTo: TLabel;
    edtTo: TEdit;
    lblSubject: TLabel;
    edtSubject: TEdit;
    lblBody: TLabel;
    Panel1: TPanel;
    btnSend: TButton;
    btnClose: TButton;
    HTMLBody: THTMLabel;
    qryEmailData: TADODataSet;
    Label1: TLabel;
    edtCC: TEdit;
    qryFromEmail: TADODataSet;
    Label2: TLabel;
    edtCabinetDelivery: TEdit;
    btnRefreshCabDelv: TBitBtn;
    procedure btnSendClick(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnRefreshCabDelvClick(Sender: TObject);
  private
    FJobID: integer;
    FRecipients: String;
    FUserID: String;
    procedure ConfigureSMTPForIPRelay;
    procedure BuildMessageFromForm;
    function GetFromEmail(const aUserID: String): String;
    procedure LoadandUpdateHTML;
  public
    property JobID: integer read FJobID write FJobID;
    property Recipients: String read FRecipients write FRecipients;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmEmailDeliveryNotification: TfrmEmailDeliveryNotification;

const
  Host = 'precisioncabinets-com.mail.protection.outlook.com';
  Port = '25';
  HTML =
    '<IND x="10"><b>Jobsite Information:</b><br><br>	<IND x="15"><b>Job #:  </b> jobnumpart<br><IND x="15"><b>Job Name:  </b> jobname<br><IND x="15"><b>Job Location:  </b> address<br><IND x="15"><b>Cabinet Delivery:  </b> deliverydates<br><IND x="15"><b>Cabinet Install:  </b>Day After Delivery (Duration Typically 1-3 Days)<br><IND x="15"><b>Site Ready Date:  </b> sitereadydate<br><br><IND x="10"><b>Communication Schedule:</b><br><br><IND x="10"><b>10 through 2 Weeks prior to Delivery and Install</b><br><IND x="10">Our Manufacturing Scheduler will regularly reach out to ensure that your project is running on schedule.<br><br><IND x="10"><b>2 - 5 Days prior to Delivery and Install</b><br><IND x="10">Our Delivery and Install Schedulers will reach out to confirm your jobsite will be ready to accept product.<br><br><IND x="10">Reminder: To avoid delays, the payment of your remaining balance must be paid prior to delivery.<br><br><IND x="10"><b>Delivery Questions?</b><br><br><IND x="10"><br><IND x="10">Michele Jensen<br><IND x="10">Customer Service Supervisor<br><IND x="10">Main: (925) 240-4500<br><IND x="10">michelejensen@precisioncabinets.com<br><br><IND x="10"><b>Billing Questions?</b><br><IND x="10">Xavier Hernandez<br><IND x="10">Accounts Receivable Specialist<br><IND x="10">Main: (925) 634-5552 x284<br><IND x="10">xavierhernandez@precisioncabinets.com<br><br><IND x="10">';

//  FromEmail = 'noreply@4pct.com';

implementation

{$R *.dfm}

uses udmSalesDEF;

procedure TfrmEmailDeliveryNotification.ConfigureSMTPForIPRelay;
begin
  IdSMTP1.Host := Host;
  IdSMTP1.Port := StrToIntDef(Trim(Port), 25);

  IdSMTP1.Username := '';
  IdSMTP1.Password := '';
  IdSMTP1.AuthType := satNone;
//  IdSMTP1.UseTLS   := utNoTLSSupport;
end;

procedure TfrmEmailDeliveryNotification.FormShow(Sender: TObject);
begin
  edtTo.Text := FRecipients;
  edtFrom.Text := GetFromEmail(FUserID);

  qryEmailData.Close;
  qryEmailData.Parameters.ParaMByName('JobID').Value := FJobID;
  qryEmailData.Open;

  edtCC.Text := qryEmailData.FieldByName('CC').AsString;
  edtSubject.Text := StringReplace(edtSubject.Text,'jobnumpart',qryEmailData.FieldByName('JobNumPart').AsString,[]);
  edtCabinetDelivery.Text := qryEmailData.FieldByName('DeliveryDates').AsString;

  LoadandUpdateHTML;
end;

function TfrmEmailDeliveryNotification.GetFromEmail(
  const aUserID: String): String;
begin
  Result := 'NoReply@4pct.com';
  qryFromEmail.Close;
  qryFromEmail.Parameters.ParamByName('UserID').Value := aUserID;
  qryFromEmail.Open;
  if qryFromEmail.RecordCount = 1 then
  begin
    if Length(qryFromEmail.FieldByName('Email').AsString) > 0 then
    begin
      Result := qryFromEmail.FieldByName('Email').AsString;
    end;
  end;
  qryFromEmail.Close;
end;

procedure TfrmEmailDeliveryNotification.LoadandUpdateHTML;
begin
  if FileExists(ExtractFilePath(Application.ExeName)+ 'CabinetDeliveryNotifications.html') then
    HTMLBody.HTMLText.LoadFromFile(ExtractFilePath(Application.ExeName)+ 'CabinetDeliveryNotifications.html')
  else
    HTMLBody.HTMLText.Text := HTML;

  HTMLBody.HTMLText.Text := StringReplace(
    HTMLBody.HTMLText.Text,
    'jobnumpart',
    qryEmailData.FieldByName('JobNumPart').AsString, []);

  HTMLBody.HTMLText.Text := StringReplace(
    HTMLBody.HTMLText.Text,
    'jobname',
    qryEmailData.FieldByName('JobName').AsString, []);

  HTMLBody.HTMLText.Text := StringReplace(
    HTMLBody.HTMLText.Text,
    'address',
    qryEmailData.FieldByName('Address').AsString, []);

  HTMLBody.HTMLText.Text := StringReplace(
    HTMLBody.HTMLText.Text,
    'deliverydates',
    edtCabinetDelivery.Text, []);

  HTMLBody.HTMLText.Text := StringReplace(
    HTMLBody.HTMLText.Text,
    'sitereadydate',
    qryEmailData.FieldByName('SiteReadyDate').AsString, []);
end;

procedure TfrmEmailDeliveryNotification.BuildMessageFromForm;
begin
  IdMessage1.Clear;

  IdMessage1.From.Address := Trim(edtFrom.Text);
  IdMessage1.From.Name    := '';
  idMessage1.CCList.EmailAddresses := Trim(edtCC.Text);

  IdMessage1.Recipients.Clear;
  if Trim(edtTo.Text) <> '' then
    IdMessage1.Recipients.EmailAddresses := Trim(edtTo.Text);

  IdMessage1.Subject := edtSubject.Text;

  IdMessage1.ContentType := 'text/html';
  IdMessage1.Body.Text :=  HTMLBody.HTMLText.Text;
end;

procedure TfrmEmailDeliveryNotification.btnSendClick(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  if Trim(edtTo.Text) = '' then
  begin
    ShowMessage('Please enter a recipient address.');
    Exit;
  end;

  if Trim(edtCabinetDelivery.Text) = '' then
  begin
    ShowMessage('Please enter Cabinet Delivery Dates.');
    Exit;
  end;

  LoadandUpdateHTML;

  ConfigureSMTPForIPRelay;
  BuildMessageFromForm;

  try
    IdSMTP1.Connect;
    try
      IdSMTP1.Send(IdMessage1);
      ShowMessage('Email sent.');
    finally
      IdSMTP1.Disconnect;
    end;
  except
    on E: Exception do
      ShowMessage('Error sending email: ' + E.Message);
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmEmailDeliveryNotification.btnRefreshCabDelvClick(Sender: TObject);
begin
  LoadandUpdateHTML;
end;

procedure TfrmEmailDeliveryNotification.btnCloseClick(Sender: TObject);
begin
  Close;
end;

end.

