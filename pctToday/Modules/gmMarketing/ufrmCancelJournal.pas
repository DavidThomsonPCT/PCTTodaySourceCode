unit ufrmCancelJournal;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, StdCtrls,
  cxDBEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, cxControls, cxContainer,
  cxEdit, cxTextEdit, cxMemo, ToolWin, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.AppEvnts, Data.DB, Data.Win.ADODB, System.Actions,
  Vcl.ActnList;

type
  TfrmCancelJournal = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    datJournal: TADODataSet;
    dsJournal: TDataSource;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlJournal: TPanel;
    Label1: TLabel;
    edCancelDate: TcxDBDateEdit;
    Label3: TLabel;
    memCancelReason: TcxDBMemo;
    Label2: TLabel;
    edCancelledBy: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datJournalBeforePost(DataSet: TDataSet);
    procedure datJournalAfterOpen(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FIssueID: integer;
    FUserID: String;
    procedure SetIssueID(const Value: integer);
    procedure SetUserID(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property IssueID: integer read FIssueID write SetIssueID;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmCancelJournal: TfrmCancelJournal;

implementation

uses udmMarketing;

{$R *.dfm}

procedure TfrmCancelJournal.acCancelExecute(Sender: TObject);
begin
  datJournal.Cancel;
end;

procedure TfrmCancelJournal.acSaveExecute(Sender: TObject);
begin
  if datJournal.State in [dsEdit, dsInsert] then datJournal.Post;
end;

procedure TfrmCancelJournal.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datJournal.Active and (datJournal.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmCancelJournal.datJournalAfterOpen(DataSet: TDataSet);
begin
  if DataSet.FieldByName('Cancel_Date').IsNull then
    edCancelDate.Enabled := True
  else
    edCancelDate.Enabled := False;

  if Length(DataSet.FieldByName('Cancel_Reason').AsString) = 0 then
    memCancelReason.Enabled := True
  else
    memCancelReason.Enabled := False;
end;

procedure TfrmCancelJournal.datJournalBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('Cancel_Reason').AsString) = 0 then
  begin
    MessageDlg('Please enter a Cancel reason.', mtError, [mbOK], 0);
    memCancelReason.SetFocus;
    Abort;
  end;
  DataSet.FieldByName('Cancelled_By').AsString := FUserID;
end;

procedure TfrmCancelJournal.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datJournal.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datJournal.Post
    else
      datJournal.Cancel;
  end;
end;

procedure TfrmCancelJournal.FormShow(Sender: TObject);
begin
  Toolbar1.SetFocus;

  datJournal.Close;
  datJournal.Parameters.ParamByName('ID').Value := FIssueID;
  datJournal.Open;
end;

procedure TfrmCancelJournal.SetIssueID(const Value: integer);
begin
  FIssueID := Value;
end;

procedure TfrmCancelJournal.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
