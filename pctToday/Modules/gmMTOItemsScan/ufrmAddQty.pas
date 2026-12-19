unit ufrmAddQty;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, dxUIAClasses, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxCurrencyEdit, cxDBEdit, Vcl.StdCtrls;

type
  TfrmAddQty = class(TForm)
    Label21: TLabel;
    edtPutQty: TcxCurrencyEdit;
    procedure edtPutQtyKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
  private
    FQty: integer;
    { Private declarations }
  public
    { Public declarations }
    property Qty: integer read FQty write FQty;
  end;

var
  frmAddQty: TfrmAddQty;

implementation

{$R *.dfm}

procedure TfrmAddQty.edtPutQtyKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  {$region 'Cancel'}
  if KEY = VK_ESCAPE then
  begin
    FQty := 0;
    Close;
  end;
  {$endregion}

  {$region 'Enter Qty'}
  if (Key = VK_RETURN) or (Key = VK_TAB) then
  begin
    FQty := Round(edtPutQty.Value);
    Close;
  end;
  {$endregion}
end;

procedure TfrmAddQty.FormShow(Sender: TObject);
begin
  edtPutQty.Clear;
end;

end.
