unit ufrmUpdating;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExControls,
  JvWaitingGradient;

type
  TfrmUpdating = class(TForm)
    Panel1: TPanel;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmUpdating: TfrmUpdating;

implementation

{$R *.dfm}

procedure TfrmUpdating.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Screen.Cursor := crDefault;
end;

procedure TfrmUpdating.FormCreate(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
end;

end.
