unit ufrmRepeatableCount;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, dxUIAClasses, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxCurrencyEdit, Vcl.StdCtrls, Vcl.ExtCtrls, cxLabel;

type
  TfrmRepeatableCount = class(TForm)
    cxLabel1: TcxLabel;
    Panel1: TPanel;
    btnOK: TButton;
    Button2: TButton;
    edtCopies: TcxCurrencyEdit;
    procedure btnOKClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    FCopies: integer;
    { Private declarations }
  public
    { Public declarations }
    property Copies: integer read FCopies write FCopies;
  end;

var
  frmRepeatableCount: TfrmRepeatableCount;

implementation

{$R *.dfm}

procedure TfrmRepeatableCount.btnOKClick(Sender: TObject);
begin
  FCopies := Round(edtCopies.Value);
end;

procedure TfrmRepeatableCount.Button2Click(Sender: TObject);
begin
  FCopies := 0;
end;

end.
