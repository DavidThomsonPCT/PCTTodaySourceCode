unit ufrmTotalInstallHours;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, Vcl.ExtCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxTextEdit, cxCurrencyEdit, cxDBEdit;

type
  TfrmTotalInstallHours = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    datInstallHours: TADODataSet;
    dsInstallHours: TDataSource;
    Label1: TLabel;
    edtInstallHours: TcxDBCurrencyEdit;
    Panel1: TPanel;
    btnOK: TButton;
    procedure FormShow(Sender: TObject);
    procedure btnOKClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FJobID: integer;
    procedure SetJobID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write SetJobID;
  end;

var
  frmTotalInstallHours: TfrmTotalInstallHours;

implementation

{$R *.dfm}

uses udmInstallSchedule;

{ TfrmTotalInstallHours }

procedure TfrmTotalInstallHours.btnOKClick(Sender: TObject);
begin
  if datInstallHours.State in [dsEdit] then datInstallHours.Post;
end;

procedure TfrmTotalInstallHours.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  datInstallHours.Cancel;
end;

procedure TfrmTotalInstallHours.FormShow(Sender: TObject);
begin
  datInstallHours.Close;
  datInstallHours.Parameters.ParamByName('JobID').Value := FJobID;
  datInstallHours.Open;

  edtInstallHours.SetFocus;
end;

procedure TfrmTotalInstallHours.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

end.
