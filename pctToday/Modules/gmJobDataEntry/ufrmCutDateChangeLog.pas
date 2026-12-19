unit ufrmCutDateChangeLog;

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
  System.UITypes, dxScrollbarAnnotations;

type
  TfrmCutDateChangeLog = class(TPCTSecureForm)
    GroupBox1: TGroupBox;
    cxGrid1: TcxGrid;
    gvCutDate: TcxGridDBTableView;
    gvCutDatedatelogged: TcxGridDBColumn;
    gvCutDateuserlogged: TcxGridDBColumn;
    gvCutDatechangeto: TcxGridDBColumn;
    gvCutDateContact: TcxGridDBColumn;
    gvCutDatewhy: TcxGridDBColumn;
    Level2: TcxGridLevel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    btnCopyCD: TToolButton;
    ToolButton3: TToolButton;
    procedure FormShow(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure gvCutDateEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnCancelClick(Sender: TObject);
    procedure gvCutDateKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvCutDateCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure gvCutDateColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvCutDateEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    function VarNullToString(varValue: Variant):String;
  private
    { Private declarations }
  public
    { Public declarations }
    sJobID, sPart, sJobNum, sJobNumFull, sql1, sql2, sCutDate : String;
    dtNewCutDate, dtOldCutDate : Tdatetime;
  end;

var
  frmCutDateChangeLog: TfrmCutDateChangeLog;

implementation
uses udmJobDataEntry, ufrmJobDataEntry;

{$R *.dfm}

procedure TfrmCutDateChangeLog.btnCancelClick(Sender: TObject);
begin
  inherited;
  btnPost.Enabled := False;
end;

function TfrmCutDateChangeLog.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmCutDateChangeLog.btnPostClick(Sender: TObject);
begin
  inherited;

  Toolbar1.SetFocus;

  if (dmJobDataEntry.qryCutDate.State = dsInsert) or (dmJobDataEntry.qryCutDate.State = dsEdit) then begin
    with gvCutDate.DataController do begin
      if VarToStr(GetValue(-1, gvCutDatechangeto.Index)) = '' then begin
        MessageDlg('Please fill in the ''Site Ready Date'' field before posting a new ' +
                   'follow-up record.', mtError, [mbOK],0);
        exit;
      end else if VarToStr(GetValue(-1, gvCutDateContact.Index)) = '' then begin
        MessageDlg('Please fill in the ''Contact'' field before posting a new ' +
                   'follow-up record.', mtError, [mbOK],0);
        exit;
      end else if VarToStr(GetValue(-1, gvCutDatewhy.Index)) = '' then begin
        MessageDlg('Please fill in the ''Comments'' field before posting a new ' +
                   'follow-up record.', mtError, [mbOK],0);
        exit;
      end;
    end;    // with
  end;

  if (dmJobDataEntry.qryCutDate.State = dsEdit) or (dmJobDataEntry.qryCutDate.State = dsInsert) then
      with dmJobDataEntry.qryCutDate do begin
        Post;
        btnPost.Enabled := false;
      end;
  dtNewCutDate := dmJobDataEntry.qryCutDate.FieldValues['NewCutDate'];
end;

procedure TfrmCutDateChangeLog.FormCreate(Sender: TObject);
begin
  FormRev := '0.0b';
  inherited;

end;

procedure TfrmCutDateChangeLog.FormShow(Sender: TObject);
begin
  inherited;

//  if frmJobDataEntry.edSiteReadyDate.Text <> '' then
//    dtOldSiteReady := frmJobDataEntry.edSiteReadyDate.DataBinding.Field.Value;

  //open resource tables and query

  if sPart = '' then
    sJobnumFull := sJobNum
  //query for part also
  else
    sJobnumFull := sJobnum + '-' + sPart;

  sql1 := 'SELECT * FROM ChangeLog_CutDate WHERE jobid = ''' + sJobNumFull + '''';

  with dmJobDataEntry do begin
    qryCutDate.Close;
    qryCutDate.SQL.Clear;
    qryCutDate.SQL.Add(Sql1);
    qryCutDate.Open;
  end;
  Caption := 'Cut Date Change Log for Job# ' + sJobNumFull;
end;

procedure TfrmCutDateChangeLog.gvCutDateCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
    if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmCutDateChangeLog.gvCutDateColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmCutDateChangeLog.gvCutDateEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if Sender.Controller.SelectedRecordCount <> 0 then
    AAllow := false;
end;

procedure TfrmCutDateChangeLog.gvCutDateEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
    Abort;
end;

procedure TfrmCutDateChangeLog.gvCutDateKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if gvCutDate.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

end.

