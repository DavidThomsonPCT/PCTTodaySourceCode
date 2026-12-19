unit ufrmBillingSheetImages;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.ImageList, Vcl.ImgList,
  cxImageList, cxGraphics, Vcl.StdCtrls, dximctrl, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, Data.DB, Data.Win.ADODB, dxUIAClasses,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxImage, cxDBEdit;

type
  TfrmBillingSheetImages = class(TForm)
    pnlButtons: TPanel;
    btnClose: TButton;
    qryImages: TADODataSet;
    dsImages: TDataSource;
    updBuilderBillingsheetVersion: TADOCommand;
    ScrollBox1: TScrollBox;
    JvCaptionPanel1: TJvCaptionPanel;
    procedure FormShow(Sender: TObject);
    procedure ScrollBox1MouseWheel(Sender: TObject; Shift: TShiftState;
      WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
    procedure btnCloseClick(Sender: TObject);
  private
    FBuilderID: integer;
    procedure SelectedImage(Sender: TObject);
    { Private declarations }
  public
    { Public declarations }
    property BuilderID: integer read FBuilderID write FBuilderID;
  end;

var
  frmBillingSheetImages: TfrmBillingSheetImages;

implementation

{$R *.dfm}

uses udmAccounting;

procedure TfrmBillingSheetImages.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmBillingSheetImages.FormShow(Sender: TObject);
var
  BlobStream : TStream;
  cxI: TcxImage;
  iGap, iTop, iWidth, iHeight, iImageCount: Integer;
begin
  iImageCount := 0;
  iGap := 5;
  iTop := 25;
  iWidth := 500;
  iHeight := 500;

  qryImages.Close;
  qryImages.Open;
  while not qryImages.eof do
  begin

    BlobStream := qryImages.CreateBlobStream(qryImages.FieldByName('Image'),bmRead);
    cxI := TcxImage.Create(Self);
    cxI.Parent := JvCaptionPanel1;
    cxI.Top := iTop;
    cxI.Height := iHeight;
    cxI.Width := iWidth;
    cxI.Left := iGap+ (cxI.Width * iImageCount);
    cxI.Picture.LoadFromStream(BlobStream);
    cxI.Tag := qryImages.FieldByName('ID').AsInteger;
    cxI.OnDblClick := SelectedImage;
    qryImages.Next;
    BlobStream.Free;

    iImageCount := iImageCount + 1;
    if (iImageCount = 3) then
    begin
      iTop := iTop+iHeight+iGap;
      iImageCount := 0;
    end;
  end;
  JvCaptionPanel1.Height := Round((qryImages.RecordCount / 2)) * iHeight;
end;

procedure TfrmBillingSheetImages.ScrollBox1MouseWheel(Sender: TObject;
  Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint;
  var Handled: Boolean);
begin
  with (Sender AS TScrollBox).VertScrollBar do
  begin
    Position := ScrollPos - (WheelDelta div 5);
  end; // with
  Handled := True;
end;

procedure TfrmBillingSheetImages.SelectedImage(Sender: TObject);
begin
  updBuilderBillingsheetVersion.Parameters.ParamByName('BuilderID').Value := FBuilderID;
  updBuilderBillingsheetVersion.Parameters.ParamByName('Version').Value := TcxImage(Sender).Tag;
  updBuilderBillingsheetVersion.Execute;
  Close;
end;

end.
