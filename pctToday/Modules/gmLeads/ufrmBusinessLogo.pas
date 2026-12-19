unit ufrmBusinessLogo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.ComCtrls,
  Vcl.ToolWin, cxImage, cxDBEdit, Data.DB, Data.Win.ADODB, System.Actions,
  Vcl.ActnList, Clipbrd, Vcl.StdCtrls, Vcl.DBCtrls;

type
  TfrmBusinessLogo = class(TForm)
    pnlTop: TPanel;
    pnlMain: TPanel;
    datLogo: TADODataSet;
    dsLogo: TDataSource;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    iLogo: TDBImage;
    btnAdmin: TToolButton;
    btnPasteLogo: TToolButton;
    ToolButton4: TToolButton;
    ToolButton3: TToolButton;
    btnClearLogo: TToolButton;
    acClearLogo: TAction;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datLogoNewRecord(DataSet: TDataSet);
    procedure btnPasteLogoClick(Sender: TObject);
    procedure btnAdminClick(Sender: TObject);
    procedure acClearLogoExecute(Sender: TObject);
    procedure datLogoAfterOpen(DataSet: TDataSet);
  private
    FBusinessID: integer;
    FIsAdmin: boolean;
    procedure SetBusinessID(const Value: integer);
    procedure SetIsAdmin(const Value: boolean);
    { Private declarations }
  public
    { Public declarations }
    property BusinessID: integer read FBusinessID write SetBusinessID;
    property IsAdmin: boolean read FIsAdmin write SetIsAdmin;
  end;

var
  frmBusinessLogo: TfrmBusinessLogo;

implementation

{$R *.dfm}

uses udmLeads;

{ TForm1 }

procedure TfrmBusinessLogo.acCancelExecute(Sender: TObject);
begin
  if datLogo.State in [dsEdit, dsInsert] then datLogo.Cancel;
end;

procedure TfrmBusinessLogo.acClearLogoExecute(Sender: TObject);
begin
  if (MessageDlg('Delete Logo?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    if not(datLogo.State in [dsInsert, dsEdit]) then datLogo.Edit;
    datLogo.FieldByName('Logo').Clear;
  end;
end;

procedure TfrmBusinessLogo.acSaveExecute(Sender: TObject);
begin
  if datLogo.State in [dsEdit, dsInsert] then datLogo.Post;
end;

procedure TfrmBusinessLogo.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := (datLogo.Active) and (datLogo.State in [dsEdit, dsInsert]);
  acCancel.Enabled := (datLogo.Active) and (datLogo.State in [dsEdit, dsInsert]);
  acClearLogo.Enabled := not(acSave.Enabled) and (FIsAdmin);
end;

procedure TfrmBusinessLogo.btnAdminClick(Sender: TObject);
begin
  btnPasteLogo.Enabled := btnAdmin.Down;
  btnAdmin.Enabled := btnAdmin.Down;
  pnlMain.Enabled := btnAdmin.Down;
  btnClearLogo.Enabled := btnAdmin.Down;
end;

procedure TfrmBusinessLogo.btnPasteLogoClick(Sender: TObject);
var
  Bitmap: TBitmap;
begin
  if datLogo.RecordCount = 1 then
    datLogo.Edit
  else
    datLogo.Insert;

  if Clipboard.HasFormat(CF_BITMAP)
  then { is there a bitmap on the Windows clipboard? }
  begin
    iLogo.Picture.Bitmap.Assign(Clipboard);
  end;
end;

procedure TfrmBusinessLogo.datLogoAfterOpen(DataSet: TDataSet);
begin
  if (datLogo.RecordCount > 0) and (btnAdmin.Down) then (btnClearLogo.Enabled);
end;

procedure TfrmBusinessLogo.datLogoNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('BusinessID').AsInteger := FBusinessID;
end;

procedure TfrmBusinessLogo.FormShow(Sender: TObject);
begin
  btnPasteLogo.Enabled := False;
  btnAdmin.Enabled := FIsAdmin;
  pnlMain.Enabled := FIsAdmin;
  btnClearLogo.Enabled := False;

  datLogo.Close;
  datLogo.Parameters.ParamByName('BusinessID').Value := FBusinessID;
  datLogo.Open;
end;

procedure TfrmBusinessLogo.SetBusinessID(const Value: integer);
begin
  FBusinessID := Value;
end;

procedure TfrmBusinessLogo.SetIsAdmin(const Value: boolean);
begin
  FIsAdmin := Value;
end;

end.
