unit ufrmEmailContent;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Data.DB, Data.Win.ADODB,
  cxTextEdit, cxMemo, cxDBEdit, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, System.Actions, Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin;

type
  TfrmEmailContent = class(TForm)
    pnlContent: TJvCaptionPanel;
    edtEmailContent: TcxDBMemo;
    datEmailContent: TADODataSet;
    dsEmailContent: TDataSource;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
  private
    FID: Integer;
    procedure SetID(const Value: Integer);
    { Private declarations }
  public
    { Public declarations }
    property ID: Integer read FID write SetID;
  end;

var
  frmEmailContent: TfrmEmailContent;

implementation

{$R *.dfm}

uses udmEmailManager;

{ TForm1 }

procedure TfrmEmailContent.acCancelExecute(Sender: TObject);
begin
  datEmailContent.Cancel;
end;

procedure TfrmEmailContent.acSaveExecute(Sender: TObject);
begin
  if datEmailContent.State in [dsEdit, dsInsert] then datEmailContent.Post;
end;

procedure TfrmEmailContent.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datEmailContent.Active and (datEmailContent.State in [dsEdit, dsInsert]));

  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmEmailContent.FormShow(Sender: TObject);
begin
  datEmailContent.Close;
  datEmailContent.Parameters.ParamByName('ID').Value := FID;
  datEmailContent.Open;
end;

procedure TfrmEmailContent.SetID(const Value: Integer);
begin
  FID := Value;
end;

end.
