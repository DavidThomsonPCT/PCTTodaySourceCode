unit ufrmMoveAddCancel;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls;

type
  TfrmMoveAddCancel = class(TForm)
    btnMove: TButton;
    btnAddItem: TButton;
    btnCancel: TButton;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmMoveAddCancel: TfrmMoveAddCancel;

implementation

{$R *.dfm}

end.
