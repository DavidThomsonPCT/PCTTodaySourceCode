unit ufrmSettings;

interface

uses
  Winapi.Windows,
  System.SysUtils,
  System.Classes,

  Vcl.Forms,
  Vcl.StdCtrls,
  Vcl.Controls,

  uConfig;

type
  TfrmSettings = class(TForm)
    edtServer: TEdit;
    edtRootFolder: TEdit;
    edtInboundFolder: TEdit;
    edtServiceServer: TEdit;
    edtEmailServer: TEdit;
    edtEmailPort: TEdit;

    btnSave: TButton;
    btnCancel: TButton;
    lblServiceServer: TLabel;
    lblEmailServer: TLabel;
    lblEmailPort: TLabel;

    procedure FormShow(Sender: TObject);
    procedure btnSaveClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);

  private
    FConfig: TDocumentProcessConfig;

  public
    constructor Create(
      AOwner: TComponent;
      AConfig: TDocumentProcessConfig); reintroduce;
  end;

var
  frmSettings: TfrmSettings;

implementation

{$R *.dfm}

constructor TfrmSettings.Create(
  AOwner: TComponent;
  AConfig: TDocumentProcessConfig);
begin
  inherited Create(AOwner);

  FConfig := AConfig;
end;

procedure TfrmSettings.FormShow(Sender: TObject);
begin
  edtServer.Text := FConfig.Server;
  edtRootFolder.Text := FConfig.RootFolder;
  edtInboundFolder.Text := FConfig.InboundFolder;
  edtServiceServer.Text := FConfig.ServiceServer;
  edtEmailServer.Text := FConfig.EmailServerName;
  edtEmailPort.Text := IntToStr(FConfig.EmailServerPort);
end;

procedure TfrmSettings.btnSaveClick(Sender: TObject);
begin
  FConfig.Server := Trim(edtServer.Text);
  FConfig.RootFolder := Trim(edtRootFolder.Text);
  FConfig.InboundFolder := Trim(edtInboundFolder.Text);
  FConfig.ServiceServer := Trim(edtServiceServer.Text);
  FConfig.EmailServerName := Trim(edtEmailServer.Text);

  FConfig.EmailServerPort :=
    StrToIntDef(
      edtEmailPort.Text,
      25);

  ModalResult := mrOk;
end;

procedure TfrmSettings.btnCancelClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

end.
