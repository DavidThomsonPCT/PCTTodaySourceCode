unit ufrmShowEmailInfo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxLabel, Vcl.ExtCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxTextEdit, cxMemo, Vcl.ComCtrls;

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
    tsText: TTabSheet;
    mBody: TcxMemo;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
    FRecipients: String;
    FSubject: String;
    FBody: TStringList;
    FAttachments: TStringList;
    { Private declarations }
  public
    { Public declarations }
    property Recipients: String read FRecipients write FRecipients;
    property Subject: String read FSubject write FSubject;
    property Body: TStringList read FBody write FBody;
    property Attachments: TStringList read FAttachments write FAttachments;
  end;

var
  frmShowEmailInfo: TfrmShowEmailInfo;

implementation

{$R *.dfm}

{ TfrmShowEmailInfo }

procedure TfrmShowEmailInfo.FormCreate(Sender: TObject);
begin
  FAttachments := TStringList.Create;
end;

procedure TfrmShowEmailInfo.FormDestroy(Sender: TObject);
begin
  FAttachments.Free;
end;

procedure TfrmShowEmailInfo.FormShow(Sender: TObject);
begin
  lbRecipients.Caption := FRecipients;
  lbSubject.Caption := FSubject;
  mBody.Lines := FBody;
  if FAttachments <> nil then mAttachments.Lines := FAttachments;
//  HtmlViewer1.LoadFromString(FBody.Text);
//  HtmlViewer1.LoadFromFile('C:\Users\SQLDEV03\Downloads\HtmlViewer\HtmlViewer-HtmlViewer-11.9\Demos\Compiled Framedemo\sample2.htm')
end;

end.
