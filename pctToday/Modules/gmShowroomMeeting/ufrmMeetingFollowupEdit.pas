unit ufrmMeetingFollowupEdit;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, System.Actions,
  Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxDropDownEdit, cxDBEdit, cxMemo,
  cxMaskEdit, cxCalendar, cxTextEdit, Vcl.StdCtrls, dxUIAClasses,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmMeetingFollowupEdit = class(TForm)
    pnlTop: TPanel;
    tbTour: TToolBar;
    ToolButton2: TToolButton;
    btnTourSave: TToolButton;
    btnTourCancel: TToolButton;
    ToolButton3: TToolButton;
    alFollowup: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlMain: TPanel;
    dsFollowup: TDataSource;
    Label1: TLabel;
    edtContact: TcxDBTextEdit;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    edtNextFollowup: TcxDBDateEdit;
    Label5: TLabel;
    mComments: TcxDBMemo;
    cbTeam: TcxDBComboBox;
    dsActionTaken: TDataSource;
    cbActionTaken: TcxDBLookupComboBox;
    datFollowUp: TFDQuery;
    qryActionTaken: TFDQuery;
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure alFollowupUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FFollowupID: integer;
    procedure SetFollowupID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property FollowupID: integer read FFollowupID write SetFollowupID;
  end;

var
  frmMeetingFollowupEdit: TfrmMeetingFollowupEdit;

implementation

{$R *.dfm}

uses udmShowroomMeeting;

procedure TfrmMeetingFollowupEdit.acCancelExecute(Sender: TObject);
begin
  datFollowup.Cancel;
end;

procedure TfrmMeetingFollowupEdit.acSaveExecute(Sender: TObject);
begin
  if datFollowup.State in [dsEdit, dsInsert] then datFollowup.Post;
end;

procedure TfrmMeetingFollowupEdit.alFollowupUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acCancel.Enabled :=
    (datFollowup.Active) and (datFollowup.State in [dsEdit, dsInsert]);

  acSave.Enabled :=
    (datFollowup.Active) and (datFollowup.State in [dsEdit, dsInsert]);
end;

procedure TfrmMeetingFollowupEdit.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datFollowup.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datFollowup.Post;
    end;
  end;
end;

procedure TfrmMeetingFollowupEdit.FormShow(Sender: TObject);
begin
  qryActionTaken.Close;
  qryActionTaken.Open;

  datFollowup.Close;
  datFollowup.ParamByName('FollowupID').Value := FFollowupID;
  datFollowup.Open;
end;

procedure TfrmMeetingFollowupEdit.SetFollowupID(const Value: integer);
begin
  FFollowupID := Value;
end;

end.
