unit ufrmLargeEditImage;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DBCtrls, ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxImage, cxDBEdit, dxUIAClasses,
  JclPeImage, Data.DB, Data.Win.ADODB, cxTextEdit, cxCurrencyEdit, dxGDIPlusClasses,
  cxGeometry, System.Types, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.ComCtrls, Vcl.ToolWin, System.Actions, Vcl.ActnList;

type
  TfrmLargeEditImage = class(TForm)
    Panel1: TPanel;
    dsPreview: TDataSource;
    imgPreview: TcxDBImage;
    datPreview: TFDQuery;
    Panel2: TPanel;
    ToolBar2: TToolBar;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    ToolButton1: TToolButton;
    delImageRecord: TFDCommand;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure datPreviewNewRecord(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure datPreviewAfterPost(DataSet: TDataSet);
  private
    FID, FEditID: integer;
    procedure DeleteImageRecord(const aID: integer);
    { Private declarations }
  public
    { Public declarations }
    FDefaultEvent: TNotifyEvent;
    procedure DoZoomChange(Sender: TObject);
    procedure DoMyCheckSize(AImage: TcxDBImage);
    property ID: integer read FID write FID;
    property EditID: integer read FEditID write FEditID;
  end;

var
  frmLargeEditImage: TfrmLargeEditImage;

implementation


{$R *.dfm}

uses udmMasterCabinetFileEdits;

procedure TfrmLargeEditImage.acCancelExecute(Sender: TObject);
begin
  datPreview.Cancel;
end;

procedure TfrmLargeEditImage.acNewExecute(Sender: TObject);
begin
  if datPreview.State in dsEditModes then datPreview.Post;
  datPreview.Insert;
end;

procedure TfrmLargeEditImage.acSaveExecute(Sender: TObject);
begin
  if datPreview.State in dsEditModes then datPreview.Post;
end;

procedure TfrmLargeEditImage.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := (datPreview.Active and (datPreview.State in dsEditModes));
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmLargeEditImage.datPreviewAfterPost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('EditImage').Isnull then
    DeleteImageRecord(DataSet.FieldByName('ID').AsInteger);
end;

procedure TfrmLargeEditImage.datPreviewNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('EditID').AsInteger := FEditID;
end;

procedure TfrmLargeEditImage.DeleteImageRecord(const aID: integer);
begin
  delImageRecord.ParamByName('ID').AsInteger := aID;
  delImageRecord.Execute();
end;

procedure TfrmLargeEditImage.DoMyCheckSize(AImage: TcxDBImage);
var
  R: TRect;
begin
  R := cxRectOffset(cxGetImageRect(AImage.ViewInfo.ClientRect, dxGetImageSize(AImage.ViewInfo.Picture),
    AImage.ViewInfo.FitMode, AImage.ViewInfo.Center, AImage.ViewInfo.ZoomPercent),
      AImage.ViewInfo.TopLeft, False);
  AImage.Properties.Center :=
    not ((R.Width > AImage.ViewInfo.ClientRect.Width) or (R.Height > AImage.ViewInfo.ClientRect.Height));
end;

procedure TfrmLargeEditImage.DoZoomChange(Sender: TObject);
begin
  FDefaultEvent(Sender);
  DoMyCheckSize(imgPreview);
end;

procedure TfrmLargeEditImage.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datPreview.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datPreview.Post
    else
      datPreview.Cancel;
  end;
end;

procedure TfrmLargeEditImage.FormCreate(Sender: TObject);
begin
  FDefaultEvent := imgPreview.ZoomingOptions.OnChanged;
  imgPreview.ZoomingOptions.OnChanged := DoZoomChange;
end;

procedure TfrmLargeEditImage.FormShow(Sender: TObject);
begin
  datPreview.Close;
  datPreview.ParamByName('ID').Value := FID;
  datPreview.Open;
end;

end.
