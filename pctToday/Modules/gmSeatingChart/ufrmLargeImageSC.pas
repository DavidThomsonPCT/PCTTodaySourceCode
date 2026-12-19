unit ufrmLargeImageSC;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DBCtrls, ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxImage, cxDBEdit, dxUIAClasses,
  JclPeImage;

type
  TfrmLargeImageSC = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    btnOK: TButton;
    img: TcxImage;
    procedure FormShow(Sender: TObject);
  private
    FPhotoFileName: String;
    { Private declarations }
  public
    { Public declarations }
    property PhotoFileName: String read FPhotoFileName write FPhotoFileName;
  end;

var
  frmLargeImageSC: TfrmLargeImageSC;

implementation


{$R *.dfm}

procedure TfrmLargeImageSC.FormShow(Sender: TObject);
begin
  if FileExists(FPhotoFileName) then
  begin
    img.Picture.LoadFromFile(FPhotoFileName);
  end
end;

end.
