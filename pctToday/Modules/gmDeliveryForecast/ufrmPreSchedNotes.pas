unit ufrmPreSchedNotes;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Data.DB, Data.Win.ADODB,
  cxTextEdit, cxMemo, cxDBEdit, System.Actions, Vcl.ActnList, Vcl.ComCtrls,
  Vcl.ToolWin, System.UITypes;

type
  TfrmPreSchedNotes = class(TForm)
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
    procedure datCommentsAfterOpen(DataSet: TDataSet);
  private
    FJobID: integer;
    procedure SetJobID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write SetJobID;
  end;

var
  frmPreSchedNotes: TfrmPreSchedNotes;

implementation

{$R *.dfm}

uses udmDeliveryForecast;

{ TfrmApplianceMarginComments }

procedure TfrmPreSchedNotes.acCancelExecute(Sender: TObject);
begin
  if datComments.State in [dsEdit, dsInsert] then datComments.Cancel;
end;

procedure TfrmPreSchedNotes.acSaveExecute(Sender: TObject);
begin
  if datComments.State in [dsEdit, dsInsert] then datComments.Post;
end;

procedure TfrmPreSchedNotes.alDBUpdate(Action: TBasicAction;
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

procedure TfrmPreSchedNotes.datCommentsAfterOpen(DataSet: TDataSet);
var
  sJobNumPart: string;
begin
  if Length(DataSet.FieldByName('Part').AsString) = 0 then
  begin
    sJobNumPart := DataSet.FieldByName('JobNum').AsString;
  end
  else
  begin
    sJobNumPart := DataSet.FieldByName('JobNum').AsString+'-'+DataSet.FieldByName('Part').AsString;
  end;
  pnlComments.Caption := 'Delivery Status Notes for Job# '+sJobNumPart;
end;

procedure TfrmPreSchedNotes.datCommentsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmPreSchedNotes.FormClose(Sender: TObject;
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

procedure TfrmPreSchedNotes.FormShow(Sender: TObject);
begin
  datComments.Close;
  datComments.Parameters.ParamByName('JobID').Value := FJobID;
  datComments.Open;
end;

procedure TfrmPreSchedNotes.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

end.
