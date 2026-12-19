unit ufrmLocation;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxTextEdit, cxCurrencyEdit, dxUIAClasses;

type
  TfrmLocation = class(TForm)
    Panel1: TPanel;
    btnCancel: TButton;
    btnOK: TButton;
    Label1: TLabel;
    lblMessage: TLabel;
    edtLocation: TcxTextEdit;
    procedure btnOKClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtLocationKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnCancelClick(Sender: TObject);
  private
    FLocationCode: String;
    FMaxQty: Integer;
    FAlreadyScannedQty: Integer;
    function IsLocationValid(const aLocationCode: String): boolean;
    procedure SetLocationCode(const Value: String);
    procedure SetMaxQty(const Value: Integer);
    procedure SetAlreadyScannedQty(const Value: Integer);
    { Private declarations }
  public
    { Public declarations }
    property LocationCode: String read FLocationCode write SetLocationCode;
    property MaxQty: Integer read FMaxQty write SetMaxQty;
    property AlreadyScannedQty: Integer read FAlreadyScannedQty write SetAlreadyScannedQty;
  end;

var
  frmLocation: TfrmLocation;

implementation

{$R *.dfm}

procedure TfrmLocation.btnCancelClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

procedure TfrmLocation.btnOKClick(Sender: TObject);
begin
  FLocationCode := EdtLocation.Text;
  ModalResult := mrOK;
end;

procedure TfrmLocation.edtLocationKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    if not IsLocationValid(edtLocation.Text) then
    begin
      lblMessage.Caption := 'Please Scan a Location';
      FLocationCode := '';
    end
    else
    begin
      FLocationCode := edtLocation.Text;
      ModalResult := mrOK;
    end;
  end;
end;

procedure TfrmLocation.FormShow(Sender: TObject);
begin
  lblMessage.Caption := '';
  edtLocation.SetFocus;
end;

function TfrmLocation.IsLocationValid(const aLocationCode: String): boolean;
var
  C: Char;
  FC: String;
begin
  Result := False;
  FC := Copy(aLocationCode,1,1);
  for C in FC do
  begin
    Result := CharInSet(C,['a'..'z','A'..'Z']);
  end;
//  for C in aLocationCode do
//  begin
//    Result := CharInSet(C,['a'..'z','A'..'Z']);
//  end;
end;

procedure TfrmLocation.SetAlreadyScannedQty(const Value: Integer);
begin
  FAlreadyScannedQty := Value;
end;

procedure TfrmLocation.SetMaxQty(const Value: Integer);
begin
  FMaxQty := Value;
end;

procedure TfrmLocation.SetLocationCode(const Value: String);
begin
  FLocationCode := Value;
end;

end.
