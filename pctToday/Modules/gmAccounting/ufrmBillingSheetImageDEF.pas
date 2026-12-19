unit ufrmBillingSheetImageDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.ComCtrls,
  Vcl.ToolWin, cxImage, cxDBEdit, Data.DB, Data.Win.ADODB, System.Actions,
  Vcl.ActnList, Clipbrd, Vcl.StdCtrls, Vcl.DBCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, dxUIAClasses, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxCurrencyEdit, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, udmAccounting;

type
  TfrmBillingSheetImageDEF = class(TForm)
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
    acClearLogo: TAction;
    datImage: TADODataSet;
    acNew: TAction;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    tvImages: TcxGridDBTableView;
    lvImages: TcxGridLevel;
    grdImages: TcxGrid;
    tvImagesID: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure btnPasteLogoClick(Sender: TObject);
    procedure acClearLogoExecute(Sender: TObject);
    procedure datImageAfterOpen(DataSet: TDataSet);
    procedure acNewExecute(Sender: TObject);
  private
    FRoomID: integer;
    FdmAccounting: TdmAccounting;
    { Private declarations }
  public
    { Public declarations }
    property RoomID: integer read FRoomID write FRoomID;
    property dmAccounting: TdmAccounting read FdmAccounting write FdmAccounting;
  end;

var
  frmBillingSheetImageDEF: TfrmBillingSheetImageDEF;

implementation

{$R *.dfm}


{ TForm1 }

procedure TfrmBillingSheetImageDEF.acCancelExecute(Sender: TObject);
begin
  if datImage.State in [dsEdit, dsInsert] then datImage.Cancel;
end;

procedure TfrmBillingSheetImageDEF.acClearLogoExecute(Sender: TObject);
begin
  if (MessageDlg('Delete Image?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    if not(datImage.State in [dsInsert, dsEdit]) then datImage.Edit;
    datImage.FieldByName('Image').Clear;
  end;
end;

procedure TfrmBillingSheetImageDEF.acNewExecute(Sender: TObject);
begin
  if datImage.State in [dsEdit, dsInsert] then datImage.Post;
  datImage.Insert;
end;

procedure TfrmBillingSheetImageDEF.acSaveExecute(Sender: TObject);
begin
  if datImage.State in [dsEdit, dsInsert] then datImage.Post;
end;

procedure TfrmBillingSheetImageDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := (datImage.Active) and (datImage.State in [dsEdit, dsInsert]);
  acCancel.Enabled := (datImage.Active) and (datImage.State in [dsEdit, dsInsert]);
  acClearLogo.Enabled := not(acSave.Enabled);
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmBillingSheetImageDEF.btnPasteLogoClick(Sender: TObject);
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

procedure TfrmBillingSheetImageDEF.datImageAfterOpen(DataSet: TDataSet);
begin
  if (datImage.RecordCount > 0) then (btnClearLogo.Enabled);
end;

procedure TfrmBillingSheetImageDEF.FormShow(Sender: TObject);
begin
  btnClearLogo.Enabled := False;

  datImage.Close;
  datImage.Open;
end;

end.
