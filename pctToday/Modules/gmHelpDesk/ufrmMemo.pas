unit ufrmMemo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls, cxTextEdit, cxMemo,
  Vcl.ExtCtrls, dxUIAClasses;

type
  TfrmMemo = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    cxMemo: TcxMemo;
    btnOK: TButton;
    btnCancel: TButton;
    Panel3: TPanel;
    procedure FormShow(Sender: TObject);
    procedure btnOKClick(Sender: TObject);
  private
    FText: TStrings;
    procedure SetText(const Value: TStrings);
    { Private declarations }
  public
    { Public declarations }
    property Text: TStrings read FText write SetText;
  end;

var
  frmMemo: TfrmMemo;

implementation

{$R *.dfm}

{ TfrmMemo }

procedure TfrmMemo.btnOKClick(Sender: TObject);
begin
  FText := cxMemo.Lines;
end;

procedure TfrmMemo.FormShow(Sender: TObject);
begin
  cxMemo.Lines.Clear;
  cxMemo.Lines := FText;
end;

procedure TfrmMemo.SetText(const Value: TStrings);
begin
  FText := Value;
end;

end.
