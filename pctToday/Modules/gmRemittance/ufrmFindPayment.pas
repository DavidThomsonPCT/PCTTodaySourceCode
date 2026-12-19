unit ufrmFindPayment;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.Menus, Vcl.StdCtrls,
  cxButtons, cxTextEdit, cxCurrencyEdit, cxLabel;

type
  TfrmFindPayment = class(TForm)
    cxLabel1: TcxLabel;
    edtPaymentID: TcxCurrencyEdit;
    btnOk: TcxButton;
    procedure edtPaymentIDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnOkClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    FPaymentID: integer;
    { Private declarations }
  public
    { Public declarations }
    property PaymentID: integer read FPaymentID write FPaymentID;
  end;

var
  frmFindPayment: TfrmFindPayment;

implementation

{$R *.dfm}

procedure TfrmFindPayment.btnOkClick(Sender: TObject);
begin
  FPaymentID := Round(edtPaymentID.Value);
end;

procedure TfrmFindPayment.edtPaymentIDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then btnOk.Click;
end;

procedure TfrmFindPayment.FormShow(Sender: TObject);
begin
  FPaymentID := 0;
end;

end.
