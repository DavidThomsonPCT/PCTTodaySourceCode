unit ufrmBadgeNumber;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Data.DB,
  Data.Win.ADODB, Vcl.ComCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TfrmBadgeNumber = class(TForm)
    Panel1: TPanel;
    btnCancel: TButton;
    btnLogin: TButton;
    Label1: TLabel;
    edtBadgeNumber: TEdit;
    Timer1: TTimer;
    StatusBar1: TStatusBar;
    qryEmployee: TFDQuery;
    procedure btnCancelClick(Sender: TObject);
    procedure btnLoginClick(Sender: TObject);
    procedure edtBadgeNumberKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
  private
    iCount: integer;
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

uses udmFinishingWOScan;

procedure TfrmBadgeNumber.btnLoginClick(Sender: TObject);
begin
  dmFinishingWOScan.conMPCS.Close;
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
  if Key = VK_RETURN then btnLogin.Click;
end;

procedure TfrmBadgeNumber.FormCreate(Sender: TObject);
begin
  Self.Left := 200;
  Self.Top := 200;
end;

procedure TfrmBadgeNumber.FormShow(Sender: TObject);
begin
  iCount := 0;
  btnLogin.Enabled := (dmFinishingWOScan.conMPCS.Ping);
  if dmFinishingWOScan.conMPCS.Ping then
  begin
    StatusBar1.Panels[0].Text := 'Network Connection';
  end
  else
  begin
    StatusBar1.Panels[0].Text := 'No Network Connection';
    Timer1.Enabled := True;
  end;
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

procedure TfrmBadgeNumber.Timer1Timer(Sender: TObject);
begin
  Inc(iCount);
  StatusBar1.Panels[1].Text := IntToStr(iCount);

  if not(dmFinishingWOScan.conMPCS.Ping) then
  begin
    StatusBar1.Panels[0].Text := 'No Network Connection';
  end
  else
  begin
    StatusBar1.Panels[0].Text := 'Network Connection';
  end;

  btnLogin.Enabled := (dmFinishingWOScan.conMPCS.Ping);
  Timer1.Enabled := not(btnLogin.Enabled);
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
