unit ufrmSolidSurfaceMarginComments;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Data.DB, Data.Win.ADODB,
  cxTextEdit, cxMemo, cxDBEdit, System.Actions, Vcl.ActnList, Vcl.ComCtrls,
  Vcl.ToolWin, System.UITypes;

type
  TfrmSolidSurfaceMarginComments = class(TForm)
    pnlComments: TJvCaptionPanel;
    pnlToolBar: TPanel;
    edtComments: TcxDBMemo;
    datComments: TADODataSet;
    dsComments: TDataSource;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datCommentsNewRecord(DataSet: TDataSet);
  private
    FSolidSurfaceID: integer;
    procedure SetSolidSurfaceID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property SolidSurfaceID: integer read FSolidSurfaceID write SetSolidSurfaceID;
  end;

var
  frmSolidSurfaceMarginComments: TfrmSolidSurfaceMarginComments;

implementation

{$R *.dfm}

uses udmSolidSurfaceMarginReport;

{ TfrmSolidSurfaceMarginComments }

procedure TfrmSolidSurfaceMarginComments.acCancelExecute(Sender: TObject);
begin
  if datComments.State in [dsEdit, dsInsert] then datComments.Cancel;
end;

procedure TfrmSolidSurfaceMarginComments.acSaveExecute(Sender: TObject);
begin
  if datComments.State in [dsEdit, dsInsert] then datComments.Post;
end;

procedure TfrmSolidSurfaceMarginComments.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  if (datComments.Active)  then
  begin
    acCancel.Enabled :=
      ((datComments.State in [dsEdit, dsInsert]));

    acSave.Enabled :=
      ((datComments.State in [dsEdit, dsInsert]));
  end;
end;

procedure TfrmSolidSurfaceMarginComments.datCommentsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('CounterTopID').AsInteger := FSolidSurfaceID;
end;

procedure TfrmSolidSurfaceMarginComments.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datComments.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datComments.Post
    else
      datComments.Cancel;
  end;
end;

procedure TfrmSolidSurfaceMarginComments.FormShow(Sender: TObject);
begin
  datComments.Close;
  datComments.Parameters.ParamByName('CounterTopID').Value := FSolidSurfaceID;
  datComments.Open;
end;

procedure TfrmSolidSurfaceMarginComments.SetSolidSurfaceID(const Value: integer);
begin
  FSolidSurfaceID := Value;
end;

end.
