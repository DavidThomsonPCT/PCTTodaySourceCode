unit ufrmSiteReady;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxCalendar, cxTextEdit, cxMemo, cxDBLookupComboBox,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxControls, cxGridCustomView, cxGrid, StdCtrls, ToolWin,
  cxContainer, cxLabel, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations;

type
  TfrmSiteReady = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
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
    pnlSalesProcessTimeLine: TJvCaptionPanel;
    Label1: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    cxLabel6: TcxLabel;
    edMfgLeadTime: TcxTextEdit;
    Shape1: TShape;
    Shape2: TShape;
    Shape3: TShape;
    Shape4: TShape;
    Shape5: TShape;
    Shape6: TShape;
    Shape7: TShape;
    Shape8: TShape;
    cxLabel1: TcxLabel;
    cxLabel7: TcxLabel;
    cxLabel8: TcxLabel;
    cxLabel9: TcxLabel;
    cxLabel10: TcxLabel;
    cxLabel11: TcxLabel;
    cxLabel12: TcxLabel;
    cxLabel13: TcxLabel;
    procedure gvSiteReadyCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure gvSiteReadyColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvSiteReadyEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvSiteReadyEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure btnCancelClick(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
     dtNewSiteReady, dtOldSiteReady : Tdatetime;
     sJobID, sPart, sJobNum, sJobNumFull, sql1, sql2 : String;
  end;

var
  frmSiteReady: TfrmSiteReady;

implementation
uses udmSalesDEF, ufrmSalesDEF;

{$R *.dfm}

procedure TfrmSiteReady.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmSalesDEF.qrySiteReady.Cancel;

  btnPost.Enabled   := False;
  btnCancel.Enabled := False;

end;

procedure TfrmSiteReady.btnPostClick(Sender: TObject);
var I: Integer;
begin
  inherited;

  Toolbar1.SetFocus;

  if (dmSalesDEF.qrySiteReady.State = dsInsert) or (dmSalesDEF.qrySiteReady.State = dsEdit) then begin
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

  if (dmSalesDEF.qrySiteReady.State = dsEdit) or (dmSalesDEF.qrySiteReady.State = dsInsert) then
      with dmSalesDEF.qrySiteReady do begin
        Post;
        btnPost.Enabled := false;
      end;
  dtNewSiteReady := dmSalesDEF.qrySiteReady.FieldValues['NewReadyDate'];
end;


procedure TfrmSiteReady.FormCreate(Sender: TObject);
begin
  FormRev := '1.0a';
  inherited;

end;

procedure TfrmSiteReady.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;
  dmSalesDEF.tblStatusList.Open;

  if sPart = '' then
    sJobnumFull := sJobNum
  //query for part also
  else
    sJobnumFull := sJobnum + '-' + sPart;

  sql1 := 'SELECT * FROM ChangeLog_Ready WHERE jobid = ''' + sJobNumFull + ''' ';

  with dmSalesDEF do begin
    qrySiteReady.Close;
    qrySiteReady.SQL.Clear;
    qrySiteReady.SQL.Add(Sql1);
    qrySiteReady.Open;
  end;
  Caption := 'Site Ready Date for Job# ' + sJobNumFull;
end;

procedure TfrmSiteReady.gvSiteReadyCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
    if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmSiteReady.gvSiteReadyColumnHeaderClick(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmSiteReady.gvSiteReadyEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if Sender.Controller.SelectedRecordCount <> 0 then
    AAllow := false;
end;

procedure TfrmSiteReady.gvSiteReadyEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
    Abort;
end;

end.

