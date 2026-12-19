unit ufrmSiteIssuesNotification;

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
  cxEdit, cxTextEdit, cxMemo, cxRichEdit, Data.DB, Data.Win.ADODB, Vcl.Buttons,
  IdAttachmentFile;

type
  TfrmSiteIssuesNotification = class(TForm)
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
    Label1: TLabel;
    edtCC: TEdit;
    mBody: TcxMemo;
    Label2: TLabel;
    edtAttachment: TEdit;
    qryFromEmail: TADODataSet;
    procedure btnSendClick(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    FRecipients: String;
    FUserID: String;
    FAttachment: String;
    procedure ConfigureSMTPForIPRelay;
    function GetFromEmail(const aUserID: String): String;
  public
    property UserID: String read FUserID write FUserID;
    property Attachment: String read FAttachment write FAttachment;
  end;

var
  frmSiteIssuesNotification: TfrmSiteIssuesNotification;

const
  Host = 'precisioncabinets-com.mail.protection.outlook.com';
  Port = '25';

implementation

{$R *.dfm}

uses udmSalesDEF, udmProdSchedule;

procedure TfrmSiteIssuesNotification.ConfigureSMTPForIPRelay;
begin
  IdSMTP1.Host := Host;
  IdSMTP1.Port := StrToIntDef(Trim(Port), 25);

  IdSMTP1.Username := '';
  IdSMTP1.Password := '';
  IdSMTP1.AuthType := satNone;
//  IdSMTP1.UseTLS   := utNoTLSSupport;
end;

procedure TfrmSiteIssuesNotification.FormShow(Sender: TObject);
begin
  edtTo.Text := FRecipients;
  edtFrom.Text := GetFromEmail(FUserID);
  edtAttachment.Text := FAttachment;
end;

function TfrmSiteIssuesNotification.GetFromEmail(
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

procedure TfrmSiteIssuesNotification.btnSendClick(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  if Trim(edtTo.Text) = '' then
  begin
    ShowMessage('Please enter a recipient address.');
    Exit;
  end;

  ConfigureSMTPForIPRelay;

  IdMessage1.Clear;

  IdMessage1.From.Address := Trim(edtFrom.Text);
  IdMessage1.From.Name    := '';
  idMessage1.CCList.EmailAddresses := Trim(edtCC.Text);

  IdMessage1.Recipients.Clear;
  if Trim(edtTo.Text) <> '' then
    IdMessage1.Recipients.EmailAddresses := Trim(edtTo.Text);

  IdMessage1.Subject := edtSubject.Text;

  IdMessage1.ContentType := 'text/html';
  IdMessage1.Body.Text :=  mBody.Text;
  IdMessage1.ContentType := 'multipart/mixed';
  if FileExists(edtAttachment.Text) then
      TIdAttachmentFile.Create(IdMessage1.MessageParts, edtAttachment.Text)
    else
      raise Exception.Create('Attachment file not found.');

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

procedure TfrmSiteIssuesNotification.btnCloseClick(Sender: TObject);
begin
  Close;
end;

end.

