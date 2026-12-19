unit ufrmLargeImageHR;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DBCtrls, ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxImage, cxDBEdit,
  JclPeImage, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Data.DB, dxUIAClasses;

type
  TfrmLargeImageHR = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    btnOK: TButton;
    dsEmployee: TDataSource;
    edtEmployeePhoto: TcxImage;
    qryEmployee: TFDQuery;
    procedure FormShow(Sender: TObject);
  private
    FID: integer;
    procedure SetID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property ID: integer read FID write SetID;
  end;

var
  frmLargeImageHR: TfrmLargeImageHR;

implementation

uses udmManagerEmployees;

{$R *.dfm}

{ TfrmLargeImageForm }

procedure TfrmLargeImageHR.FormShow(Sender: TObject);
begin
  qryEmployee.Close;
  qryEmployee.ParamByName('ID').Value := FID;
  qryEmployee.Open;

  if FileExists(qryEmployee.FieldByName('PhotoFileName').AsString) then
    edtEmployeePhoto.Picture.LoadFromFile(qryEmployee.FieldByName('PhotoFileName').AsString);

  qryEmployee.Close;
end;

procedure TfrmLargeImageHR.SetID(const Value: integer);
begin
  FID := Value;
end;

end.
