unit ufrmBidChangeLog;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, ToolWin, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB,
  cxDBData, cxGridLevel, cxClasses, cxControls, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxCalendar,
  cxTextEdit, cxMemo, cxDBLookupComboBox, cxDropDownEdit, dxSkinsCore,
  dxSkinscxPCPainter, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  System.UITypes, dxScrollbarAnnotations;

type
  TfrmBidChangelog = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    gvBidChangelog: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    gvBidChangelogID: TcxGridDBColumn;
    gvBidChangelogJobID: TcxGridDBColumn;
    gvBidChangelogtxfr_from: TcxGridDBColumn;
    gvBidChangelogtxfr_to: TcxGridDBColumn;
    gvBidChangelogjob_status: TcxGridDBColumn;
    gvBidChangelogLoggedInBy: TcxGridDBColumn;
    gvBidChangelogLoggedInDate: TcxGridDBColumn;
    gvBidChangelogComments: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure gvBidChangelogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvBidChangelogCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure gvBidChangelogColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvBidChangelogCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure gvBidChangelogEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvBidChangelogKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnPostClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure gvBidChangelogtxfr_toPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    sJobID: String;
    sOldRep,sNewRep: String;
  end;

var
  frmBidChangelog: TfrmBidChangelog;

implementation
uses udmLeads, ufrmSalesForm;
{$R *.dfm}


procedure TfrmBidChangelog.FormCreate(Sender: TObject);
begin
  FormRev := '0.9';
  inherited;
  with dmleads do begin
    tblSalesReps.Open;
  end;
  btnPost.Enabled   := False;
  btnCancel.Enabled := False;
end;

procedure TfrmBidChangelog.FormShow(Sender: TObject);
begin
  inherited;
  //
  with dmLeads.qryBidChangelog do begin
    sql.Clear;
    sql.Add('Select * from bidchangelog where JobID = ' + sJobID);
    sql.Add('Order by ID DESC');
    Open;
  end;
  with dmLeads.qryBidlog do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * FROM Bidlog WHERE ID = ''' + sJobID + ''' ');
    Open;
  end;
end;

procedure TfrmBidChangelog.gvBidChangelogCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmBidChangelog.gvBidChangelogColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmBidChangelog.gvBidChangelogCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmBidChangelog.gvBidChangelogEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if Sender.Controller.SelectedRecordCount <> 0 then
    AAllow := false;
  if AItem.Index = 2 then
    AAllow := false;
end;

procedure TfrmBidChangelog.gvBidChangelogEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
    Abort;
end;

procedure TfrmBidChangelog.gvBidChangelogKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if gvBidChangelog.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmBidChangelog.gvBidChangelogtxfr_toPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sNewRep := DisplayValue;
  
end;

procedure TfrmBidChangelog.btnCancelClick(Sender: TObject);
begin
  inherited;
  gvBidChangeLog.DataController.DataSet.Cancel;
  btnPost.Enabled   := False;
  btnCancel.Enabled := False;
end;

procedure TfrmBidChangelog.btnPostClick(Sender: TObject);
begin
  inherited;
  btnPost.Enabled   := False;
  btnCancel.Enabled := False;
  gvBidChangeLog.DataController.DataSet.Post;

  // post the main grids dataset
//  dmLeads.qryJobInfo.Edit;
//  dmLeads.qryJobInfo.FieldValues['Sales_Initial'] := sNewRep;
//  dmLeads.qryJobInfo.Post;
  with dmLeads.qryBidLog do begin
     Edit;
     FieldValues['Sales_Initial'] := sNewRep;
     Post;
  end;
end;

procedure TfrmBidChangelog.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  // is data saved?
  if btnPost.Enabled = True then begin
    if (MessageDlg('          You have unsaved data. '+#13+#10+'Would you like to save before you exit?', mtConfirmation, [mbYes, mbNo], 0) in [mrYes]) then
      btnPost.Click;
  end;
  Action := caHide;
end;

end.

