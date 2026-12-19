unit ufrmIgnoreReason;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, cxMemo, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, Vcl.StdCtrls, Vcl.ExtCtrls;

type
  TfrmIgnoreReason = class(TForm)
    pnlBottom: TPanel;
    btnOK: TButton;
    btnCancel: TButton;
    JvCaptionPanel1: TJvCaptionPanel;
    mReason: TcxMemo;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FReason: String;
    procedure SetReason(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property Reason: String read FReason write SetReason;
  end;

var
  frmIgnoreReason: TfrmIgnoreReason;

implementation

{$R *.dfm}

procedure TfrmIgnoreReason.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  FReason := mReason.Lines.Text;
end;

procedure TfrmIgnoreReason.FormShow(Sender: TObject);
begin
  mReason.Lines.Clear;
  mReason.SetFocus;
end;

procedure TfrmIgnoreReason.SetReason(const Value: String);
begin
  FReason := Value;
end;

end.
