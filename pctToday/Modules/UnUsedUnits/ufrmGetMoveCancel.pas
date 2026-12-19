unit ufrmGetMoveCancel;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls;

type
  TfrmGetMoveCancel = class(TForm)
    btnGet: TButton;
    btnMove: TButton;
    btnAddItem: TButton;
    btnCancel: TButton;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmGetMoveCancel: TfrmGetMoveCancel;

implementation

{$R *.dfm}

end.
