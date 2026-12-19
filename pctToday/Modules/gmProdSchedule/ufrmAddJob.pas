unit ufrmAddJob;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.Menus, Vcl.StdCtrls,
  cxButtons, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLabel;

type
  TfrmAddJob = class(TForm)
    cxLabel1: TcxLabel;
    cbJobToAdd: TcxComboBox;
    btnOK: TcxButton;
    procedure btnOKClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    FJobToAdd: String;
    { Private declarations }
  public
    { Public declarations }
    property JobToAdd: String read FJobToAdd write FJobToAdd;
  end;

var
  frmAddJob: TfrmAddJob;

implementation

{$R *.dfm}

procedure TfrmAddJob.btnOKClick(Sender: TObject);
begin
  FJobToAdd := cbJobToAdd.Text;
  Close;
end;

procedure TfrmAddJob.FormShow(Sender: TObject);
begin
  FJobToAdd := '';
end;

end.
