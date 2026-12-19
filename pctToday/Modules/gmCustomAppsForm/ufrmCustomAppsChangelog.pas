unit ufrmCustomAppsChangelog;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, ToolWin, cxTextEdit, cxCalendar, JvPanel, dxSkinscxPCPainter,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, Vcl.AppEvnts, dxUIAClasses;

type
  TfrmCustomAppsChangelog = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    pnlRevisions: TJvCaptionPanel;
    cxGrid1: TcxGrid;
    gvCAChangelog: TcxGridDBTableView;
    gvCAChangelogID: TcxGridDBColumn;
    gvCAChangelogCAID: TcxGridDBColumn;
    gvCAChangelogLoggedInDate: TcxGridDBColumn;
    gvCAChangelogLoggedInBy: TcxGridDBColumn;
    gvCAChangelogContact: TcxGridDBColumn;
    gvCAChangelogRevisionNum: TcxGridDBColumn;
    gvCAChangelogRevisionComments: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    gvCAChangelogRevLogOut: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvCAChangelogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnPostClick(Sender: TObject);
    procedure gvCAChangelogEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvCAChangelogCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure gvCAChangelogColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvCAChangelogMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure gvCAChangelogKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvCAChangelogRevisionNumGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer;
      var AText: string);
    procedure gvCAChangelogRevisionNumPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure btnCancelClick(Sender: TObject);
    procedure gvCAChangelogCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    var sCAID, uGASBinder, sRevision, sNewRevision : String;
  end;

var
  frmCustomAppsChangelog: TfrmCustomAppsChangelog;

implementation
uses udmCustomAppsForm, uGASBinder;
{$R *.dfm}

procedure TfrmCustomAppsChangelog.btnCancelClick(Sender: TObject);
begin
  inherited;
    dmCustomAppsForm.qryCAChangelog.Cancel;
    btnPost.Enabled   := False;
    btnCancel.Enabled := False;
    Toolbar1.SetFocus;
end;

procedure TfrmCustomAppsChangelog.btnPostClick(Sender: TObject);
begin
  inherited;

  Toolbar1.SetFocus;

  with dmCustomAppsForm.qryCAChangelog do begin
    Edit;
//    FieldValues['LoggedInDate']      := Now;
    FieldValues['LoggedInBy']     := gasBinder.UserID;
    FieldValues['CAID']           := sCAID;
    if ((sNewRevision = '') AND (sRevision <> '')) then begin
      FieldValues['RevisionNum'] := sRevision;
      sNewRevision := sRevision;
      end else
      if (sNewRevision <> '') then begin
      FieldValues['RevisionNum'] := sNewRevision;
      sRevision := sNewRevision;
    end;
    Post;
  end;

  with dmCustomAppsForm.qryCustomApp do begin
    Edit;
    if ((sNewRevision = '') AND (sRevision <> '')) then begin
      FieldValues['Revision_Num'] := sRevision;
      sNewRevision := sRevision;
      end else
      if (sNewRevision <> '') then begin
      FieldValues['Revision_Num'] := sNewRevision;
      sRevision := sNewRevision;
    end;
    Post;
  end;

end;

procedure TfrmCustomAppsChangelog.FormCreate(Sender: TObject);
begin
  FormRev := '0.0e';
  inherited;

end;

procedure TfrmCustomAppsChangelog.FormShow(Sender: TObject);
begin
  inherited;
  if sCAID = '' then sCAID := '1';
  
  Toolbar1.SetFocus;

  with dmCustomAppsForm.qryCAChangelog do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT *');
    Sql.Add('FROM Changelog_CustomApps');
    Sql.Add('WHERE CAID LIKE '''+sCAID+''' ');
    Open;
  end;

end;

procedure TfrmCustomAppsChangelog.gvCAChangelogCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmCustomAppsChangelog.gvCAChangelogColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmCustomAppsChangelog.gvCAChangelogCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCustomAppsChangelog.gvCAChangelogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;

  btnPost.Enabled   := True;
  btnCancel.Enabled := True;

  if gvCAChangelog.Controller.SelectedRowCount <> 0 then
    AAllow:= False;
//
//  if gvCAChangelog.DataController.FocusedRowIndex = -1 then begin
//    if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) then begin
//      with TcxGridDBTableView(Sender).DataController.DataSet do begin
//        FieldValues['CAID']  := sCAID;
//        FieldValues['LoggedInBy']   := GASBinder.UserID;
//        FieldValues['LoggedInDate'] := now;
//      end;
//    end;
//  end;

  if (gvCAChangelog.DataController.FocusedRowIndex = -1) then begin
    if (AItem = gvCAChangelogRevLogOut) OR (AItem = gvCAChangelogLoggedInDate) OR (AItem = gvCAChangelogLoggedInBy) then AAllow := False else AAllow := True;
  end;

  if gvCAChangelog.DataController.FocusedRowIndex >= 0 then begin
    if ((AItem = gvCAChangelogRevisionComments) OR (AItem = gvCAChangelogRevLogOut)) then AAllow := True else AAllow := False;
  end;

end;

procedure TfrmCustomAppsChangelog.gvCAChangelogEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
    Abort;
end;

procedure TfrmCustomAppsChangelog.gvCAChangelogKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if gvCAChangeLog.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmCustomAppsChangelog.gvCAChangelogMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  if gvCAChangelog.Controller.FocusedRowIndex = -1 then begin

  btnPost.Enabled   := True;
  btnCancel.Enabled := True;

    with dmCustomAppsForm.qryCAChangelog do begin
    Edit;
    FieldValues['LoggedInDate'] := Now;
    FieldValues['LoggedInBy']:= gasBinder.UserID;

    if ((sNewRevision = '') AND (sRevision <> '')) then FieldValues['RevisionNum'] := sRevision;
    if (sNewRevision <> '') then FieldValues['RevisionNum'] := sNewRevision;
    end;
  end;

  if gvCAChangelog.Controller.FocusedRowIndex > -1 then begin
    btnPost.Enabled   := True;
    btnCancel.Enabled := True;

    with dmCustomAppsForm.qryCAChangelog do begin
      Edit;
    end;
  end; 
end;

procedure TfrmCustomAppsChangelog.gvCAChangelogRevisionNumGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer;
  var AText: string);
begin
  inherited;
  if ((ARecordIndex = -1) AND( AText = '') AND (sRevision <> '')) then AText := sRevision;
  if ((ARecordIndex = -1) AND( AText = '') AND (sNewRevision <> '')) then AText := sNewRevision;
end;

procedure TfrmCustomAppsChangelog.gvCAChangelogRevisionNumPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sNewRevision := DisplayValue;
end;

//function DateTimeDiff(Start, Stop : TDateTime) : int64;
//var TimeStamp : TTimeStamp;
//begin
//  TimeStamp := DateTimeToTimeStamp(Stop - Start);
//  Dec(TimeStamp.Date, TTimeStamp(DateTimeToTimeStamp(0)).Date);
//  Result := (TimeStamp.Date*24*60*60) + (TimeStamp.Time div 1000);
//end;

end.
