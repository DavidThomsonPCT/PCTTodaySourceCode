unit ufrmWOIPartsComment;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Data.DB, Data.Win.ADODB,
  System.ImageList, Vcl.ImgList, cxTextEdit, cxMemo, cxDBEdit, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, Vcl.ComCtrls, Vcl.ToolWin, System.Actions,
  Vcl.ActnList, Vcl.ExtCtrls, dxUIAClasses;

type
  TfrmWOIPartsComment = class(TForm)
    pnlToolBar: TPanel;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    pnlMemo: TJvCaptionPanel;
    mPartsComment: TcxDBMemo;
    ButtonImageList: TImageList;
    datWI: TADODataSet;
    dsWI: TDataSource;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FID: integer;
    procedure SetID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property ID: integer read FID write SetID;
  end;

var
  frmWOIPartsComment: TfrmWOIPartsComment;

implementation

{$R *.dfm}

uses udmManufQuantities;

{ TfrmWOIFinishNotes }

procedure TfrmWOIPartsComment.acCancelExecute(Sender: TObject);
begin
  datWI.Cancel;
  Close;
end;

procedure TfrmWOIPartsComment.acSaveExecute(Sender: TObject);
begin
  if datWI.State in [dsEdit, dsInsert] then datWI.Post;
  Close;
end;

procedure TfrmWOIPartsComment.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datWI.Active and (datWI.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmWOIPartsComment.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datWI.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datWI.Post
    else
      datWI.Cancel;
  end;
end;

procedure TfrmWOIPartsComment.FormShow(Sender: TObject);
begin
  datWI.Close;
  datWI.Parameters.ParamByName('ID').Value := FID;
  datWI.Open;
end;

procedure TfrmWOIPartsComment.SetID(const Value: integer);
begin
  FID := Value;
end;

end.
