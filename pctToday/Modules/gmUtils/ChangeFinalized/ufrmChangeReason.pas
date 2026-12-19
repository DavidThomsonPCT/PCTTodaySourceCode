unit ufrmChangeReason;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls, Vcl.ExtCtrls,
  cxTextEdit, cxLabel, JvExExtCtrls, JvExtComponent, JvCaptionPanel;

type
  TfrmChangeReason = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    edtRequestedBy: TcxTextEdit;
    edtReason: TcxTextEdit;
    Panel1: TPanel;
    btnOK: TButton;
    procedure btnOKClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FRequestedBy: String;
    FReason: String;
    { Private declarations }
  public
    { Public declarations }
    property RequestedBy: String read FRequestedBy write FRequestedBy;
    property Reason: String read FReason write FReason;
  end;

var
  frmChangeReason: TfrmChangeReason;

implementation

{$R *.dfm}

procedure TfrmChangeReason.btnOKClick(Sender: TObject);
begin
  FRequestedBy := edtRequestedBy.Text;
  FReason := edtReason.Text;
end;

procedure TfrmChangeReason.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  FRequestedBy := edtRequestedBy.Text;
  FReason := edtReason.Text;
end;

end.
