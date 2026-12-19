unit ufrmWindowMarginComments;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Data.DB, Data.Win.ADODB,
  cxTextEdit, cxMemo, cxDBEdit, System.Actions, Vcl.ActnList, Vcl.ComCtrls,
  Vcl.ToolWin, System.UITypes;

type
  TfrmWindowMarginComments = class(TForm)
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
    FWindowID: integer;
    procedure SetWindowID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property WindowID: integer read FWindowID write SetWindowID;
  end;

var
  frmWindowMarginComments: TfrmWindowMarginComments;

implementation

{$R *.dfm}

uses udmWindowMarginReport;

{ TfrmWindowMarginComments }

procedure TfrmWindowMarginComments.acCancelExecute(Sender: TObject);
begin
  if datComments.State in [dsEdit, dsInsert] then datComments.Cancel;
end;

procedure TfrmWindowMarginComments.acSaveExecute(Sender: TObject);
begin
  if datComments.State in [dsEdit, dsInsert] then datComments.Post;
end;

procedure TfrmWindowMarginComments.alDBUpdate(Action: TBasicAction;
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

procedure TfrmWindowMarginComments.datCommentsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('WindowID').AsInteger := FWindowID;
end;

procedure TfrmWindowMarginComments.FormClose(Sender: TObject;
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

procedure TfrmWindowMarginComments.FormShow(Sender: TObject);
begin
  datComments.Close;
  datComments.Parameters.ParamByName('WindowID').Value := FWindowID;
  datComments.Open;
end;

procedure TfrmWindowMarginComments.SetWindowID(const Value: integer);
begin
  FWindowID := Value;
end;

end.
