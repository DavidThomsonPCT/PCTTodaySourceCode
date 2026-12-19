unit ufrmSiteReadyChangeLog;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxCalendar, cxTextEdit, cxMemo, cxDBLookupComboBox,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxControls, cxGridCustomView, cxGrid, StdCtrls, ToolWin,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, Vcl.AppEvnts, System.UITypes;

type
  TfrmSiteReadyChangeLog = class(TPCTSecureForm)
    GroupBox1: TGroupBox;
    cxGrid1: TcxGrid;
    gvSiteReady: TcxGridDBTableView;
    gvSiteReadydatelogged: TcxGridDBColumn;
    gvSiteReadyuserlogged: TcxGridDBColumn;
    gvSiteReadychangeto: TcxGridDBColumn;
    gvSiteReadyContact: TcxGridDBColumn;
    gvSiteReadywhy: TcxGridDBColumn;
    gvSiteReadyStatusID: TcxGridDBColumn;
    Level2: TcxGridLevel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    btnCopySRD: TToolButton;
    ToolButton3: TToolButton;
    procedure FormShow(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure gvSiteReadyEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnCancelClick(Sender: TObject);
    procedure gvSiteReadyColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvSiteReadyEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvSiteReadyKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvSiteReadyCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure btnCopySRDClick(Sender: TObject);
    function VarNullToString(varValue: Variant):String;
  private
    { Private declarations }
  public
    { Public declarations }
    sJobID, sPart, sJobNum, sJobNumFull, sql1, sql2, sSiteReady : String;
    dtNewSiteReady, dtOldSiteReady : Tdatetime;
  end;

var
  frmSiteReadyChangeLog: TfrmSiteReadyChangeLog;

implementation
uses udmJobDataEntry, ufrmJobDataEntry;

{$R *.dfm}

procedure TfrmSiteReadyChangeLog.btnCancelClick(Sender: TObject);
begin
  inherited;
  btnPost.Enabled := False;
end;

procedure TfrmSiteReadyChangeLog.btnCopySRDClick(Sender: TObject);
var sLogInDate, sLoggedInBy, sContact, sComment, sOldDate, sNewDate, sStatusID, sSql1, sID : String;
begin
  inherited;

     sJobNumFull := sJobNum + '-' + sPart;

     //find most recent entry
     with dmJobDataEntry.qrySearch1 do begin
       Close;
       sql.Clear;
       sql.Add('SELECT TOP(1) * FROM ChangeLog_Ready WHERE JobID = '''+sJobNumFull+''' ORDER BY LogInDate DESC' );
       Open;
       sLogInDate   := FieldValues['LogInDate'];
       sLoggedInBy  := FieldValues['LoggedInBy'];
       sContact     := FieldValues['Contact'];
       sComment     := FieldValues['Comment'];
       sOldDate     := VarNullToString(FieldValues['OldReadyDate']);
       sNewDate     := FieldValues['NewReadyDate'];
       sStatusID    := FieldValues['StatusID'];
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
          sSql1 := ' INSERT into ChangeLog_Ready (JobID, LogInDate, LoggedInBy, Contact, Comment, OldReadyDate, NewReadyDate, StatusID) ';
          sSql1 := sSql1 + ' VALUES ('''+sJobNumFull+''', '''+sLogInDate+''', '''+sLoggedInBy+''', '''+sContact+''','''+sComment+''','''+sOldDate+''','''+sNewDate+''', '''+sStatusID+''') ';
          dmJobDataEntry.ADOCommand1.CommandText := sSql1;
          dmJobDataEntry.ADOCommand1.Execute;
          //update pcJobData
          sSql1 := ' UPDATE PCJobData SET Site_Ready_Date = '''+sSiteReady+''' WHERE ID = '''+sID+''' ';
          dmJobDataEntry.ADOCommand1.CommandText := sSql1;
          dmJobDataEntry.ADOCommand1.Execute;
          Next;
      end;
    end;
end;


function TfrmSiteReadyChangeLog.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;


procedure TfrmSiteReadyChangeLog.btnPostClick(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  if (dmJobDataEntry.qrySiteReady.State = dsInsert) or (dmJobDataEntry.qrySiteReady.State = dsEdit) then begin
    with gvSiteReady.DataController do begin
      if VarToStr(GetValue(-1, gvSiteReadychangeto.Index)) = '' then begin
        MessageDlg('Please fill in the ''Site Ready Date'' field before posting a new ' +
                   'follow-up record.', mtError, [mbOK],0);
        exit;
      end else if VarToStr(GetValue(-1, gvSiteReadyContact.Index)) = '' then begin
        MessageDlg('Please fill in the ''Contact'' field before posting a new ' +
                   'follow-up record.', mtError, [mbOK],0);
        exit;
      end else if VarToStr(GetValue(-1, gvSiteReadyStatusID.Index)) = '' then begin
        MessageDlg('Please fill in the ''Job Status'' field before posting a new ' +
                   'follow-up record.', mtError, [mbOK],0);
        exit;
      end else if VarToStr(GetValue(-1, gvSiteReadywhy.Index)) = '' then begin
        MessageDlg('Please fill in the ''Comments'' field before posting a new ' +
                   'follow-up record.', mtError, [mbOK],0);
        exit;
      end;
    end;    // with
  end;

  if (dmJobDataEntry.qrySiteReady.State = dsEdit) or (dmJobDataEntry.qrySiteReady.State = dsInsert) then
      with dmJobDataEntry.qrySiteReady do begin
        Post;
        btnPost.Enabled := false;
      end;
  dtNewSiteReady := dmJobDataEntry.qrySiteReady.FieldValues['NewReadyDate'];
end;

procedure TfrmSiteReadyChangeLog.FormCreate(Sender: TObject);
begin
  FormRev := '0.0b';
  inherited;

end;

procedure TfrmSiteReadyChangeLog.FormShow(Sender: TObject);
begin
  inherited;

//  if frmJobDataEntry.edSiteReadyDate.Text <> '' then
//    dtOldSiteReady := frmJobDataEntry.edSiteReadyDate.DataBinding.Field.Value;

  //open resource tables and query

  dmJobDataEntry.tblStatusList.Open;

  if sPart = '' then
    sJobnumFull := sJobNum
  //query for part also
  else
    sJobnumFull := sJobnum + '-' + sPart;

  sql1 := 'SELECT * FROM ChangeLog_Ready WHERE jobid = ''' + sJobNumFull + '''';

  with dmJobDataEntry do begin
    qrySiteReady.Close;
    qrySiteReady.SQL.Clear;
    qrySiteReady.SQL.Add(Sql1);
    qrySiteReady.Open;
  end;
  Caption := 'Site Ready Date Change Log for Job# ' + sJobNumFull;
end;

procedure TfrmSiteReadyChangeLog.gvSiteReadyCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
    if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmSiteReadyChangeLog.gvSiteReadyColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmSiteReadyChangeLog.gvSiteReadyEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if Sender.Controller.SelectedRecordCount <> 0 then
    AAllow := false;
end;

procedure TfrmSiteReadyChangeLog.gvSiteReadyEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
    Abort;
end;

procedure TfrmSiteReadyChangeLog.gvSiteReadyKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if gvSiteReady.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

end.

