unit ufrmLargeImagePreview;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DBCtrls, ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxImage, cxDBEdit, dxUIAClasses,
  JclPeImage, Data.DB, Data.Win.ADODB, cxTextEdit, cxCurrencyEdit, dxGDIPlusClasses,
  cxGeometry, System.Types;

type
  TfrmLargeImagePreview = class(TForm)
    Panel1: TPanel;
    datPreview: TADODataSet;
    dsPreview: TDataSource;
    imgPreview: TcxDBImage;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    FID: integer;
    { Private declarations }
  public
    { Public declarations }
    FDefaultEvent: TNotifyEvent;
    procedure DoZoomChange(Sender: TObject);
    procedure DoMyCheckSize(AImage: TcxDBImage);
    property ID: integer read FID write FID;
  end;

var
  frmLargeImagePreview: TfrmLargeImagePreview;

implementation


{$R *.dfm}

uses udmProdSchedule;

procedure TfrmLargeImagePreview.DoMyCheckSize(AImage: TcxDBImage);
var
  R: TRect;
begin
  R := cxRectOffset(cxGetImageRect(AImage.ViewInfo.ClientRect, dxGetImageSize(AImage.ViewInfo.Picture),
    AImage.ViewInfo.FitMode, AImage.ViewInfo.Center, AImage.ViewInfo.ZoomPercent),
      AImage.ViewInfo.TopLeft, False);
  AImage.Properties.Center :=
    not ((R.Width > AImage.ViewInfo.ClientRect.Width) or (R.Height > AImage.ViewInfo.ClientRect.Height));
end;

procedure TfrmLargeImagePreview.DoZoomChange(Sender: TObject);
begin
  FDefaultEvent(Sender);
  DoMyCheckSize(imgPreview);
end;

procedure TfrmLargeImagePreview.FormCreate(Sender: TObject);
begin
  FDefaultEvent := imgPreview.ZoomingOptions.OnChanged;
  imgPreview.ZoomingOptions.OnChanged := DoZoomChange;
end;

procedure TfrmLargeImagePreview.FormShow(Sender: TObject);
begin
  datPreview.Close;
  datPreview.Parameters.ParamByName('ID').Value := FID;
  datPreview.Open;
end;

end.
