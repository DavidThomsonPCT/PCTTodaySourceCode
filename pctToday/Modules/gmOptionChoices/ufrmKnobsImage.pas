unit ufrmKnobsImage;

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
  TfrmKnobsImage = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    btnOK: TButton;
    qryKnobImage: TFDQuery;
    dsKnobImage: TDataSource;
    img: TcxDBImage;
    procedure FormShow(Sender: TObject);
  private
    FID: integer;
    { Private declarations }
  public
    { Public declarations }
    property ID: integer read FID write FID;
  end;

var
  frmKnobsImage: TfrmKnobsImage;

implementation


{$R *.dfm}

uses udmProjectPlansAmendments;

procedure TfrmKnobsImage.FormShow(Sender: TObject);
begin
  qryKnobImage.Close;
  qryKnobImage.ParamByName('ID').AsInteger := FID;
  qryKnobImage.Open();
end;

end.
