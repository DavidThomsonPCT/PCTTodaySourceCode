unit ufrmQty;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxTextEdit, cxCurrencyEdit, dxUIAClasses;

type
  TfrmQty = class(TForm)
    Panel1: TPanel;
    btnCancel: TButton;
    btnOK: TButton;
    Label1: TLabel;
    edtQty: TcxCurrencyEdit;
    lblMessage: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    lbWOQty: TLabel;
    lbAlreadyScanned: TLabel;
    procedure btnCancelClick(Sender: TObject);
    procedure btnOKClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtQtyKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    FQty: Integer;
    FMaxQty: Integer;
    FAlreadyScannedQty: Integer;
    procedure SetQty(const Value: Integer);
    procedure SetMaxQty(const Value: Integer);
    procedure SetAlreadyScannedQty(const Value: Integer);
    { Private declarations }
  public
    { Public declarations }
    property Qty: Integer read FQty write SetQty;
    property MaxQty: Integer read FMaxQty write SetMaxQty;
    property AlreadyScannedQty: Integer read FAlreadyScannedQty write SetAlreadyScannedQty;
  end;

var
  frmQty: TfrmQty;

implementation

{$R *.dfm}

procedure TfrmQty.btnOKClick(Sender: TObject);
begin
  FQty := Round(edtQty.Value);
  ModalResult := mrOK;
end;

procedure TfrmQty.edtQtyKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    if edtQty.Value > FMaxQty then
    begin
      lblMessage.Caption := 'More Scanned than Ordered';
      FQty := Round(edtQty.Value);
    end
    else
    begin
      FQty := Round(edtQty.Value);
      ModalResult := mrOK;
    end;
  end;
end;

procedure TfrmQty.FormShow(Sender: TObject);
begin
  lblMessage.Caption := '';
  lbWOQty.Caption := IntToStr(FMaxQty);
  lbAlreadyScanned.Caption := IntToStr(FAlreadyScannedQty);
  if FAlreadyScannedQty <> 0 then
    lblMessage.Caption := IntToStr(FAlreadyScannedQty)+ ' already Scanned';
  edtQty.Value := 0;
  edtQty.SetFocus;
end;

procedure TfrmQty.SetAlreadyScannedQty(const Value: Integer);
begin
  FAlreadyScannedQty := Value;
end;

procedure TfrmQty.SetMaxQty(const Value: Integer);
begin
  FMaxQty := Value;
end;

procedure TfrmQty.SetQty(const Value: Integer);
begin
  FQty := Value;
end;

procedure TfrmQty.btnCancelClick(Sender: TObject);
begin
  FQty := 0;
  ModalResult := mrCancel;
end;

end.
