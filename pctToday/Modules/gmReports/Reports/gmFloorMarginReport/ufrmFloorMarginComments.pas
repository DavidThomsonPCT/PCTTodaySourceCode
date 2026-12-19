unit ufrmFloorMarginComments;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Data.DB, Data.Win.ADODB,
  cxTextEdit, cxMemo, cxDBEdit, System.Actions, Vcl.ActnList, Vcl.ComCtrls,
  Vcl.ToolWin, System.UITypes;

type
  TfrmFloorMarginComments = class(TForm)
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
    FFloorID: integer;
    procedure SetFloorID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property FloorID: integer read FFloorID write SetFloorID;
  end;

var
  frmFloorMarginComments: TfrmFloorMarginComments;

implementation

{$R *.dfm}

uses udmFloorMarginReport;

{ TfrmFloorMarginComments }

procedure TfrmFloorMarginComments.acCancelExecute(Sender: TObject);
begin
  if datComments.State in [dsEdit, dsInsert] then datComments.Cancel;
end;

procedure TfrmFloorMarginComments.acSaveExecute(Sender: TObject);
begin
  if datComments.State in [dsEdit, dsInsert] then datComments.Post;
end;

procedure TfrmFloorMarginComments.alDBUpdate(Action: TBasicAction;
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

procedure TfrmFloorMarginComments.datCommentsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('FloorID').AsInteger := FFloorID;
end;

procedure TfrmFloorMarginComments.FormClose(Sender: TObject;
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

procedure TfrmFloorMarginComments.FormShow(Sender: TObject);
begin
  datComments.Close;
  datComments.Parameters.ParamByName('FloorID').Value := FFloorID;
  datComments.Open;
end;

procedure TfrmFloorMarginComments.SetFloorID(const Value: integer);
begin
  FFloorID := Value;
end;

end.
