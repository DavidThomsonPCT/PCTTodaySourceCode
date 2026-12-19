unit ufrmCommittedChangeLog;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxCalendar, cxTextEdit, cxMemo, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, StdCtrls, ToolWin, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges, System.UITypes,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations;

type
  TfrmCommittedChangeLog = class(TPCTSecureForm)
    GroupBox2: TGroupBox;
    cxGrid2: TcxGrid;
    gvCommittedDelivery: TcxGridDBTableView;
    cxGridDBDateLogged: TcxGridDBColumn;
    cxGridDBUser: TcxGridDBColumn;
    cxGridDBChangeTo: TcxGridDBColumn;
    cxGridDBContact: TcxGridDBColumn;
    cxGridDBWhy: TcxGridDBColumn;
    Level3: TcxGridLevel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    btnCopyCDD: TToolButton;
    ToolButton3: TToolButton;
    procedure FormShow(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure gvCommittedDeliveryKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvCommittedDeliveryCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure gvCommittedDeliveryColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvCommittedDeliveryEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvCommittedDeliveryEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure btnCopyCDDClick(Sender: TObject);
    function VarNullToString(varValue: Variant):String;
  private
    { Private declarations }
  public
    { Public declarations }
    sJobID, sPart, sJobNum, sJobNumFull, sql1, sql2, sCommitted : String;
    dtNewCommitted, dtOldCommitted : Tdatetime;
  end;

var
  frmCommittedChangeLog: TfrmCommittedChangeLog;

implementation
uses udmJobDataEntry, ufrmJobDataEntry;

{$R *.dfm}

procedure TfrmCommittedChangeLog.FormCreate(Sender: TObject);
begin
  FormRev := '0.0b';
  inherited;

end;

procedure TfrmCommittedChangeLog.FormShow(Sender: TObject);
begin
  inherited;

//  if frmJobDataEntry.edCommittedDelivery.Text <> '' then
//    dtOldCommitted := frmJobDataEntry.edCommittedDelivery.DataBinding.Field.Value;

  //open resource tables and query
  if sPart = '' then
    sJobnumFull := sJobNum
  //query for part also
  else
    sJobnumFull := sJobnum + '-' + sPart;

  sql1 := 'SELECT * FROM ChangeLog_Commit WHERE jobid = ''' + sJobNumFull + '''';

  with dmJobDataEntry do begin
    qryCommittedDel.Close;
    qryCommittedDel.SQL.Clear;
    qryCommittedDel.SQL.Add(Sql1);
    qryCommittedDel.Open;
  end;
  Caption := 'Committed Delivery Date Change Log for Job# ' + sJobNumFull;
end;

procedure TfrmCommittedChangeLog.gvCommittedDeliveryCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
    if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmCommittedChangeLog.gvCommittedDeliveryColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmCommittedChangeLog.gvCommittedDeliveryEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if Sender.Controller.SelectedRecordCount <> 0 then
    AAllow := false;
end;

procedure TfrmCommittedChangeLog.gvCommittedDeliveryEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
    Abort;
end;

procedure TfrmCommittedChangeLog.gvCommittedDeliveryKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if gvCommittedDelivery.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmCommittedChangeLog.btnCancelClick(Sender: TObject);
begin
  inherited;
  btnPost.Enabled := False; 
end;

procedure TfrmCommittedChangeLog.btnCopyCDDClick(Sender: TObject);
var sLogInDate, sLoggedInBy, sContact, sComment, sOldDate, sNewDate, sOriginal, sSql1, sID : String;
begin
  inherited;

     sJobNumFull := sJobNum + '-' + sPart;

     //find most recent entry
     with dmJobDataEntry.qrySearch1 do begin
       Close;
       sql.Clear;
       sql.Add('SELECT TOP(1) * FROM ChangeLog_Commit WHERE JobID = '''+sJobNumFull+''' ORDER BY LogInDate DESC' );
       Open;
       sLogInDate   := FieldValues['LogInDate'];
       sLoggedInBy  := FieldValues['LoggedInBy'];
       sContact     := FieldValues['Contact'];
       sComment     := FieldValues['Comment'];
       sOldDate     := VarNullToString(FieldValues['OldCommitDate']);
       sNewDate     := FieldValues['NewCommitDate'];
       sOriginal    := VarNullToString(FieldValues['OriginalCommitDate']);
     end;

     //find other job records
    with dmJobDataEntry.qrySearch1 do begin
      Close;
      sql.Clear;
      sql.Add('SELECT ID, JobNum, Part FROM PCJobData WHERE (JobNum = '''+sJobNum+''') AND (Part <> '''+sPart+''') AND (SplitJob = 1)');
      Open;
      //insert new entries for affected job records
      while not eof do begin
          sID       := FieldValues['ID'];
          sJobNum   := FieldValues['JobNum'];
          sPart     := FieldValues['Part'];
          sJobNumFull := sJobNum + '-' + sPart;
          //update change log
          sSql1 := ' INSERT into ChangeLog_Commit (JobID, LogInDate, LoggedInBy, Contact, Comment, OldCommitDate, NewCommitDate, OriginalCommitDate) ';
          sSql1 := sSql1 + ' VALUES ('''+sJobNumFull+''', '''+sLogInDate+''', '''+sLoggedInBy+''', '''+sContact+''','''+sComment+''','''+sOldDate+''','''+sNewDate+''', '''+sOriginal+''') ';
          dmJobDataEntry.ADOCommand1.CommandText := sSql1;
          dmJobDataEntry.ADOCommand1.Execute;
          //update pcJobData
          sSql1 := ' UPDATE PCJobData SET Committed_Delivery_Date = '''+sCommitted+''' WHERE ID = '''+sID+''' ';
          dmJobDataEntry.ADOCommand1.CommandText := sSql1;
          dmJobDataEntry.ADOCommand1.Execute;
          Next;
      end;
    end;
end;


function TfrmCommittedChangeLog.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;


procedure TfrmCommittedChangeLog.btnPostClick(Sender: TObject);
begin
  inherited;

  Toolbar1.SetFocus;

  if (dmJobDataEntry.qryCommittedDel.State = dsInsert) or (dmJobDataEntry.qryCommittedDel.State = dsEdit) then begin
    with gvCommittedDelivery.DataController do begin
      if VarToStr(GetValue(-1, cxGridDBChangeTo.Index)) = '' then begin
        MessageDlg('Please fill in the ''Site Ready Date'' field before posting a new ' +
                   'follow-up record.', mtError, [mbOK],0);
        exit;
      end else if VarToStr(GetValue(-1, cxGridDBContact.Index)) = '' then begin
        MessageDlg('Please fill in the ''Contact'' field before posting a new ' +
                   'follow-up record.', mtError, [mbOK],0);
        exit;
      end else if VarToStr(GetValue(-1, cxGridDBWhy.Index)) = '' then begin
        MessageDlg('Please fill in the ''Comments'' field before posting a new ' +
                   'follow-up record.', mtError, [mbOK],0);
        exit;
      end;
    end;    // with
  end;


  if (dmJobDataEntry.qryCommittedDel.State = dsEdit) or (dmJobDataEntry.qryCommittedDel.State = dsInsert) then
      with dmJobDataEntry.qryCommittedDel do begin
        FieldValues['Job_ID'] := sJobID;
        Post;
        btnPost.Enabled := false;
      end;

  dtNewCommitted := dmJobDataEntry.qryCommittedDel.FieldValues['NewCommitDate'];

end;

end.
