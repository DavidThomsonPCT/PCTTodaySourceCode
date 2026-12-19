unit ufrmContractRoomImage;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.ComCtrls,
  Vcl.ToolWin, cxImage, cxDBEdit, Data.DB, Data.Win.ADODB, System.Actions,
  Vcl.ActnList, Clipbrd, Vcl.StdCtrls, Vcl.DBCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.UITypes;

type
  TfrmContractRoomImage = class(TForm)
    pnlTop: TPanel;
    pnlMain: TPanel;
    dsImage: TDataSource;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    iLogo: TDBImage;
    btnClearLogo: TToolButton;
    ToolButton3: TToolButton;
    acClearLogo: TAction;
    datImage: TFDQuery;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure btnPasteLogoClick(Sender: TObject);
    procedure acClearLogoExecute(Sender: TObject);
    procedure datImageAfterOpen(DataSet: TDataSet);
    procedure FDQuery1NewRecord(DataSet: TDataSet);
  private
    FRoomID: integer;
    { Private declarations }
  public
    { Public declarations }
    property RoomID: integer read FRoomID write FRoomID;
  end;

var
  frmContractRoomImage: TfrmContractRoomImage;

implementation

{$R *.dfm}

uses udmCabinetContract;

{ TForm1 }

procedure TfrmContractRoomImage.acCancelExecute(Sender: TObject);
begin
  if datImage.State in [dsEdit, dsInsert] then datImage.Cancel;
end;

procedure TfrmContractRoomImage.acClearLogoExecute(Sender: TObject);
begin
  if (MessageDlg('Delete Logo?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    if not(datImage.State in [dsInsert, dsEdit]) then datImage.Edit;
    datImage.FieldByName('Logo').Clear;
  end;
end;

procedure TfrmContractRoomImage.acSaveExecute(Sender: TObject);
begin
  if datImage.State in [dsEdit, dsInsert] then datImage.Post;
end;

procedure TfrmContractRoomImage.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := (datImage.Active) and (datImage.State in [dsEdit, dsInsert]);
  acCancel.Enabled := (datImage.Active) and (datImage.State in [dsEdit, dsInsert]);
  acClearLogo.Enabled := not(acSave.Enabled);
end;

procedure TfrmContractRoomImage.btnPasteLogoClick(Sender: TObject);
var
  Bitmap: TBitmap;
begin
  if datImage.RecordCount = 1 then
    datImage.Edit
  else
    datImage.Insert;

  if Clipboard.HasFormat(CF_BITMAP)
  then { is there a bitmap on the Windows clipboard? }
  begin
    iLogo.Picture.Bitmap.Assign(Clipboard);
  end;
end;

procedure TfrmContractRoomImage.datImageAfterOpen(DataSet: TDataSet);
begin
  if (datImage.RecordCount > 0) then (btnClearLogo.Enabled);
end;

procedure TfrmContractRoomImage.FDQuery1NewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ID').AsInteger := FRoomID;
end;

procedure TfrmContractRoomImage.FormShow(Sender: TObject);
begin
  btnClearLogo.Enabled := False;

  datImage.Close;
  datImage.ParamByName('RoomID').Value := FRoomID;
  datImage.Open;
end;

end.
