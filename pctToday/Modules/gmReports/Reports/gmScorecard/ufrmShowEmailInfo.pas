unit ufrmShowEmailInfo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxLabel, Vcl.ExtCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxTextEdit, cxMemo, HTMLUn2,
  HtmlView, Vcl.ComCtrls;

type
  TfrmShowEmailInfo = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    JvCaptionPanel3: TJvCaptionPanel;
    JvCaptionPanel4: TJvCaptionPanel;
    lbRecipients: TcxLabel;
    lbSubject: TcxLabel;
    mAttachments: TcxMemo;
    PageControl1: TPageControl;
    tsHTML: TTabSheet;
    tsText: TTabSheet;
    HtmlViewer1: THtmlViewer;
    mBody: TcxMemo;
    procedure FormShow(Sender: TObject);
  private
    FRecipients: String;
    FSubject: String;
    FBody: TStringList;
    FAttachments: TStringList;
    procedure SetRecipients(const Value: String);
    procedure SetSubject(const Value: String);
    procedure SetBody(const Value: TStringList);
    procedure SetAttachments(const Value: TStringList);
    { Private declarations }
  public
    { Public declarations }
    property Recipients: String read FRecipients write SetRecipients;
    property Subject: String read FSubject write SetSubject;
    property Body: TStringList read FBody write SetBody;
    property Attachments: TStringList read FAttachments write SetAttachments;
  end;

var
  frmShowEmailInfo: TfrmShowEmailInfo;

implementation

{$R *.dfm}

{ TfrmShowEmailInfo }

procedure TfrmShowEmailInfo.FormShow(Sender: TObject);

begin
  lbRecipients.Caption := FRecipients;
  lbSubject.Caption := FSubject;
  mBody.Lines := FBody;
  mAttachments.Lines := FAttachments;
  HtmlViewer1.LoadFromString(FBody.Text);
//  HtmlViewer1.LoadFromFile('C:\Users\SQLDEV03\Downloads\HtmlViewer\HtmlViewer-HtmlViewer-11.9\Demos\Compiled Framedemo\sample2.htm')
end;

procedure TfrmShowEmailInfo.SetAttachments(const Value: TStringList);
begin
  FAttachments := Value;
end;

procedure TfrmShowEmailInfo.SetBody(const Value: TStringList);
begin
  FBody := Value;
end;

procedure TfrmShowEmailInfo.SetRecipients(const Value: String);
begin
  FRecipients := Value;
end;

procedure TfrmShowEmailInfo.SetSubject(const Value: String);
begin
  FSubject := Value;
end;

end.
