unit ufrmSplitHours;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls, Vcl.ExtCtrls,
  cxTextEdit, cxCurrencyEdit, cxLabel, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel;

type
  TfrmSplitHours = class(TForm)
    pnlHours: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    edtHours1: TcxCurrencyEdit;
    Panel1: TPanel;
    btnOK: TButton;
    btnCancel: TButton;
    edtHours2: TcxCurrencyEdit;
    procedure btnOKClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    FHours1, FHours2: integer;
    FInstallerName: String;
    { Private declarations }
  public
    { Public declarations }
    property InstallerName: String read FInstallerName write FInstallerName;
    property Hours1: integer read FHours1 write FHours1;
    property Hours2: integer read FHours2 write FHours2;
  end;

var
  frmSplitHours: TfrmSplitHours;

implementation

{$R *.dfm}

uses udmInstallersSchedule;

procedure TfrmSplitHours.btnOKClick(Sender: TObject);
begin
  FHours1 := Round(edtHours1.Value);
  FHours2 := Round(edtHours2.Value);
end;

procedure TfrmSplitHours.FormShow(Sender: TObject);
begin
  FHours1 := 0;
  FHours2 := 0;
  pnlHours.Caption := 'Hours on Jobs for: '+FInstallerName;
end;

end.
