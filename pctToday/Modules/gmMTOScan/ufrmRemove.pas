unit ufrmRemove;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxTextEdit, cxCurrencyEdit;

type
  TfrmRemove = class(TForm)
    Panel1: TPanel;
    btnCancel: TButton;
    btnRemove: TButton;
    Label1: TLabel;
    procedure btnCancelClick(Sender: TObject);
    procedure btnRemoveClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    FRemoveScanned: boolean;
    procedure SetRemoveScanned(const Value: boolean);
    { Private declarations }
  public
    { Public declarations }
    property RemoveScanned: boolean read FRemoveScanned write SetRemoveScanned;
  end;

var
  frmRemove: TfrmRemove;

implementation

{$R *.dfm}

procedure TfrmRemove.btnRemoveClick(Sender: TObject);
begin
  FRemoveScanned := True;
  ModalResult := mrOK;
end;

procedure TfrmRemove.FormShow(Sender: TObject);
begin
  btnCancel.SetFocus;
end;

procedure TfrmRemove.SetRemoveScanned(const Value: boolean);
begin
  FRemoveScanned := Value;
end;

procedure TfrmRemove.btnCancelClick(Sender: TObject);
begin
  FRemoveScanned := False;
  ModalResult := mrCancel;
end;

end.
