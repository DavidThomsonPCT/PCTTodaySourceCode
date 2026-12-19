unit ufrmLargeImage;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DBCtrls, ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxImage, cxDBEdit, dxUIAClasses,
  JclPeImage, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TfrmLargeImage = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    btnOK: TButton;
    qryRoomImage: TFDQuery;
    dsRoomImage: TDataSource;
    img: TcxDBImage;
    procedure FormShow(Sender: TObject);
  private
    FRoomID: integer;
    { Private declarations }
  public
    { Public declarations }
    property RoomID: integer read FRoomID write FRoomID;
  end;

var
  frmLargeImage: TfrmLargeImage;

implementation


{$R *.dfm}

uses udmProjectPlansAmendments;

procedure TfrmLargeImage.FormShow(Sender: TObject);
begin
  qryRoomImage.Close;
  qryRoomImage.ParamByName('RoomID').AsInteger := FRoomID;
  qryRoomImage.Open();
end;

end.
