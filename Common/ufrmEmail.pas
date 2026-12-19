unit ufrmEmail;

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
  cxEdit, cxTextEdit, cxMemo, cxRichEdit, Data.DB, Data.Win.ADODB;

type
  TfrmEmail = class(TForm)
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
    HTMBody: THTMLabel;
    qryEmailData: TADODataSet;
    Label1: TLabel;
    edtCC: TEdit;
    procedure btnSendClick(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    FRecipients: string;
    procedure ConfigureSMTPForIPRelay;
    procedure BuildMessageFromForm;
  public
    property Recipients: string read FRecipients write FRecipients;
  end;

var
  frmEmail: TfrmEmail;

const
  Host = 'precisioncabinets-com.mail.protection.outlook.com';
  Port = '25';
  FromText = 'noreply@4pct.com';

implementation

{$R *.dfm}

uses udmSalesDEF;

procedure TfrmEmail.ConfigureSMTPForIPRelay;
begin
  IdSMTP1.Host := Host;
  IdSMTP1.Port := StrToIntDef(Trim(Port), 25);

  IdSMTP1.Username := '';
  IdSMTP1.Password := '';
  IdSMTP1.AuthType := satNone;
//  IdSMTP1.UseTLS   := utNoTLSSupport;
end;

procedure TfrmEmail.FormShow(Sender: TObject);
begin
  edtTo.Text := FRecipients;
end;

procedure TfrmEmail.BuildMessageFromForm;
begin
  IdMessage1.Clear;

  IdMessage1.From.Address := Trim(FromText);
  IdMessage1.From.Name    := '';

  IdMessage1.Recipients.Clear;
  if Trim(edtTo.Text) <> '' then
    IdMessage1.Recipients.EmailAddresses := Trim(edtTo.Text);

  IdMessage1.Subject := edtSubject.Text;

  // RichEdit → plain text body
  IdMessage1.ContentType := 'text/html';
  IdMessage1.Body.Text :=  HTMBody.HTMLText.Text; //redBody.Lines.Text;
end;

procedure TfrmEmail.btnSendClick(Sender: TObject);
begin
  if Trim(edtTo.Text) = '' then
  begin
    ShowMessage('Please enter a recipient address.');
    Exit;
  end;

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
end;

procedure TfrmEmail.btnCloseClick(Sender: TObject);
begin
  Close;
end;

end.

