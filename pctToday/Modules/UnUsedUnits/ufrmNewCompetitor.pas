unit ufrmNewCompetitor;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, System.Actions,
  Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, System.UITypes;

type
  TfrmNewCompetitor = class(TForm)
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    datCompetitor: TADODataSet;
    dsCompetitor: TDataSource;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    FUserID: String;
    FCompetitorID: integer;
    procedure SetUserID(const Value: String);
    procedure SetCompetitorID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write SetUserID;
    property CompetitorID: integer read FCompetitorID write SetCompetitorID;
  end;

var
  frmNewCompetitor: TfrmNewCompetitor;

implementation

{$R *.dfm}

{ TfrmNewCompetitor }

procedure TfrmNewCompetitor.acCancelExecute(Sender: TObject);
begin
  datCompetitor.Cancel;
end;

procedure TfrmNewCompetitor.acNewExecute(Sender: TObject);
begin
  if datCompetitor.State in [dsEdit, dsInsert] then datCompetitor.Post;
  datCompetitor.Insert;
end;

procedure TfrmNewCompetitor.acSaveExecute(Sender: TObject);
begin
  if datCompetitor.State in [dsEdit, dsInsert] then datCompetitor.Post;
end;

procedure TfrmNewCompetitor.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datCompetitor.Active and (datCompetitor.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmNewCompetitor.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datCompetitor.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datCompetitor.Post;
    end;
  end;
end;

procedure TfrmNewCompetitor.FormShow(Sender: TObject);
begin
  datCompetitor.Close;
  datCompetitor.Parameters.ParamByName('CompetitorID').Value := FCompetitorID;
  datCompetitor.Open;
  if datCompetitor.RecordCount = 0 then datCompetitor.Insert;
end;

procedure TfrmNewCompetitor.SetCompetitorID(const Value: integer);
begin
  FCompetitorID := Value;
end;

procedure TfrmNewCompetitor.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
