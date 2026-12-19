unit ufrmFollowupChangeLog;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles, dxSkinsCore,
  
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxCalendar, cxTextEdit, cxMemo, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, StdCtrls, ToolWin, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog;

type
  TfrmFollowUpChangeLog = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    GroupBox1: TGroupBox;
    cxGrid1: TcxGrid;
    gvFollowUp: TcxGridDBTableView;
    Level2: TcxGridLevel;
    gvFollowUpdatelogged: TcxGridDBColumn;
    gvFollowUpuserlogged: TcxGridDBColumn;
    gvFollowUpContact: TcxGridDBColumn;
    gvFollowUpwhy: TcxGridDBColumn;
    gvFollowUpchangeto: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure gvFollowUpKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvFollowUpCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure gvFollowUpColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvFollowUpEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvFollowUpEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
    sJobID, sPart, sJobNum, sJobNumFull, sql1, sql2 : String;
    dtNewFollowUpDate, dtOldFollowUpDate : Tdatetime;
  end;

var
  frmFollowUpChangeLog: TfrmFollowUpChangeLog;

implementation
uses udmJobDataEntry, ufrmJobDataEntry;

{$R *.dfm}

procedure TfrmFollowUpChangeLog.btnCancelClick(Sender: TObject);
begin
  inherited;
  btnPost.Enabled := False;
end;

procedure TfrmFollowUpChangeLog.btnPostClick(Sender: TObject);
begin
  inherited;

  Toolbar1.SetFocus;

  if (dmJobDataEntry.qryFollowUp.State = dsInsert) or (dmJobDataEntry.qryFollowUp.State = dsEdit) then begin
    with gvFollowUp.DataController do begin
      if VarToStr(GetValue(-1, gvFollowUpchangeto.Index)) = '' then begin
        MessageDlg('Please fill in the ''Follow-Up Date'' field before posting a new ' +
                   'follow-up record.', mtError, [mbOK],0);
        exit;
      end else if VarToStr(GetValue(-1, gvFollowUpContact.Index)) = '' then begin
        MessageDlg('Please fill in the ''Contact'' field before posting a new ' +
                   'follow-up record.', mtError, [mbOK],0);
        exit;
      end else if VarToStr(GetValue(-1, gvFollowUpwhy.Index)) = '' then begin
        MessageDlg('Please fill in the ''Comments'' field before posting a new ' +
                   'follow-up record.', mtError, [mbOK],0);
        exit;
      end;
    end;    // with
  end;

  if (dmJobDataEntry.qryFollowUp.State = dsEdit) or (dmJobDataEntry.qryFollowUp.State = dsInsert) then
      with dmJobDataEntry.qryFollowUp do begin
        Post;
        btnPost.Enabled := false;
      end;
  dtNewFollowUpDate := dmJobDataEntry.qryFollowUp.FieldValues['changeto'];
end;

procedure TfrmFollowUpChangeLog.FormCreate(Sender: TObject);
begin
  FormRev := '0.0a';
  inherited;

end;

procedure TfrmFollowUpChangeLog.FormShow(Sender: TObject);
begin
  inherited;

  if sPart = '' then
    sJobnumFull := sJobNum
  //query for part also
  else
    sJobnumFull := sJobnum + '-' + sPart;

  sql1 := 'SELECT * FROM ChangeLog WHERE fielda = ''Followup'' AND jobid = ''' + sJobNumFull + '''';

  with dmJobDataEntry do begin
    qryFollowup.Close;
    qryFollowup.SQL.Clear;
    qryFollowup.SQL.Add(Sql1);
    qryFollowup.Open;
  end;
  Caption := 'Follow-Up Change Log for Job# ' + sJobNumFull;
end;

procedure TfrmFollowUpChangeLog.gvFollowUpCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
    if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmFollowUpChangeLog.gvFollowUpColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmFollowUpChangeLog.gvFollowUpEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if Sender.Controller.SelectedRecordCount <> 0 then
    AAllow := false;
end;

procedure TfrmFollowUpChangeLog.gvFollowUpEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
    Abort;
end;

procedure TfrmFollowUpChangeLog.gvFollowUpKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if gvFollowUp.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

end.
