unit ufrmBadgeNumber;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls;

type
  TfrmBadgeNumber = class(TForm)
    Panel1: TPanel;
    btnCancel: TButton;
    btnLogin: TButton;
    Label1: TLabel;
    edtBadgeNumber: TEdit;
    procedure btnCancelClick(Sender: TObject);
    procedure btnLoginClick(Sender: TObject);
    procedure edtBadgeNumberKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    FValidUser: boolean;
    FBadgeNumber: string;
    procedure SetValidUser(const Value: boolean);
    procedure SetBadgeNumber(const Value: string);
    function ValidBadgeNumber(const aBadgeNumber: String): boolean;
    { Private declarations }
  public
    { Public declarations }
    property BadgeNumber: string read FBadgeNumber write SetBadgeNumber;
    property ValidUser: boolean read FValidUser write SetValidUser;
  end;

var
  frmBadgeNumber: TfrmBadgeNumber;

implementation

{$R *.dfm}

procedure TfrmBadgeNumber.btnLoginClick(Sender: TObject);
begin
  FValidUser := False;
  FBadgeNumber := '';
  if ValidBadgeNumber(edtBadgeNumber.Text) then
  begin
    FValidUser := True;
    FBadgeNumber := edtBadgeNumber.Text;
  end
  else
    edtBadgeNumber.SetFocus;
end;

procedure TfrmBadgeNumber.edtBadgeNumberKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    btnLogin.Click;
  end;
end;

procedure TfrmBadgeNumber.FormCreate(Sender: TObject);
begin
  Self.Left := 200;
  Self.Top := 200;
end;

procedure TfrmBadgeNumber.FormShow(Sender: TObject);
begin
  edtBadgeNumber.SetFocus;
end;

procedure TfrmBadgeNumber.SetBadgeNumber(const Value: string);
begin
  FBadgeNumber := Value;
end;

procedure TfrmBadgeNumber.SetValidUser(const Value: boolean);
begin
  FValidUser := Value;
end;

procedure TfrmBadgeNumber.btnCancelClick(Sender: TObject);
begin
  FValidUser := False;
  FBadgeNumber := '';
end;

function TfrmBadgeNumber.ValidBadgeNumber(const aBadgeNumber: String): boolean;
begin
  Result := False;
  if Length(aBadgeNumber) <> 0 then
    Result := True;
end;

end.
