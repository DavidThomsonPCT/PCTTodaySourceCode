unit ufrmCancelEMarketing;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, StdCtrls,
  cxDBEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, cxControls, cxContainer,
  cxEdit, cxTextEdit, cxMemo, ToolWin, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.AppEvnts, Data.DB, Data.Win.ADODB, System.Actions,
  Vcl.ActnList, System.UITypes;

type
  TfrmCancelEMarketing = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    datEMarketing: TADODataSet;
    dsEMarketing: TDataSource;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlCancel: TPanel;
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
    procedure datEMarketingBeforePost(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datEMarketingAfterOpen(DataSet: TDataSet);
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
  frmCancelEMarketing: TfrmCancelEMarketing;

implementation

uses udmMarketing;

{$R *.dfm}

procedure TfrmCancelEMarketing.acCancelExecute(Sender: TObject);
begin
  datEMarketing.Cancel;
end;

procedure TfrmCancelEMarketing.acSaveExecute(Sender: TObject);
begin
  if datEMarketing.State in [dsEdit, dsInsert] then datEMarketing.Post;
end;

procedure TfrmCancelEMarketing.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := (datEMarketing.Active) and (datEMarketing.State in [dsInsert, dsEdit]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmCancelEMarketing.datEMarketingAfterOpen(DataSet: TDataSet);
begin
  edCancelDate.Enabled := DataSet.FieldByName('Cancel_Date').IsNull;
  memCancelReason.Enabled := DataSet.FieldByName('Cancel_Reason').IsNull;
end;

procedure TfrmCancelEMarketing.datEMarketingBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('Cancel_Reason').AsString) = 0 then
  begin
    MessageDlg('Please enter a Cancel Reason.', mtError, [mbOK], 0);
    memCancelReason.SetFocus;
    Abort;
  end;

  DataSet.FieldByName('Cancelled_By').AsString := FUserID;
end;

procedure TfrmCancelEMarketing.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datEMarketing.State in [dsEdit,dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datEMarketing.Post
    else
      datEMarketing.Cancel;
  end;
end;

procedure TfrmCancelEMarketing.FormShow(Sender: TObject);
begin
  Toolbar1.SetFocus;

  datEMarketing.Close;
  datEMarketing.Parameters.ParamByName('ID').Value := FIssueID;
  datEMarketing.Open;
end;

procedure TfrmCancelEMarketing.SetIssueID(const Value: integer);
begin
  FIssueID := Value;
end;

procedure TfrmCancelEMarketing.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
