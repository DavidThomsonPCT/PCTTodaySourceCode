unit ufrmCommonCauseDataEntry;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, ToolWin, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxGridLevel, cxClasses, cxControls, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, StdCtrls,
  cxTextEdit, cxMemo, cxDBEdit, cxContainer, cxCalendar, cxCurrencyEdit,
  cxGridCustomPopupMenu, cxGridPopupMenu, Buttons, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, dxBarBuiltInMenu, Vcl.AppEvnts;

type
  TfrmCommonCauseDataEntry = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    pnlInformation: TPanel;
    gvLogEntries: TcxGridDBTableView;
    Level1: TcxGridLevel;
    grdChangelog: TcxGrid;
    Label1: TLabel;
    Label2: TLabel;
    lblQuantity: TLabel;
    lblTotalErrorCost: TLabel;
    lblAverageErrorCost: TLabel;
    lblPossibleSolutions: TLabel;
    lblDateCreated: TLabel;
    edCauseTitle: TcxDBTextEdit;
    memCauseDefinition: TcxDBMemo;
    gvLogEntriesID: TcxGridDBColumn;
    gvLogEntriesCauseID: TcxGridDBColumn;
    gvLogEntriesEntryDate: TcxGridDBColumn;
    gvLogEntriesEntryBy: TcxGridDBColumn;
    edQuantity: TcxDBTextEdit;
    edTotCost: TcxDBCurrencyEdit;
    edAvgCost: TcxDBCurrencyEdit;
    edDateCreated: TcxDBTextEdit;
    edPossibleSolutions: TcxDBTextEdit;
    PCTSecureGridPopUp: TcxGridPopupMenu;
    gvLogEntriesNewTitle: TcxGridDBColumn;
    gvLogEntriesOldTitle: TcxGridDBColumn;
    btnStoriesList: TBitBtn;
    btnPoliciesList: TBitBtn;
    procedure btnPostClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnStoriesListClick(Sender: TObject);
    procedure mitmAboutClick(Sender: TObject);
    procedure gvLogEntriesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvLogEntriesKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnPoliciesClick(Sender: TObject);
    procedure btnHelpClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sCauseID, sCauseDesc, sMainDeptID, sSubDeptID, sTmp: String;
  end;

var
  frmCommonCauseDataEntry: TfrmCommonCauseDataEntry;

implementation
uses udmErrors, ufrmCommonCauses, ufrmStories,
     ufrmErrorPolicies, ugasBinder, pctUserClass, ufrmSuggestedSolutions;
{$R *.dfm}

// creeate form
procedure TfrmCommonCauseDataEntry.FormCreate(Sender: TObject);
begin
  FormRev := '1.1a';
  inherited;

end;

// show form
procedure TfrmCommonCauseDataEntry.FormShow(Sender: TObject);
begin
  inherited;
  ShowStatusMsg('Loading data...');

  with dmErrors do begin
    // load the error causes
    qrySearch.sql.clear;
    qrySearch.sql.Add('Select * from ErrorCausesView where CauseID=''' + sCauseID + '''');
    qrySearch.Open;

    // load the error cause changelog
    qryErrorCauseChangeLog.SQL.Clear;
    qryErrorCauseChangeLog.SQL.Add('Select * from ErrorCauseChangelog where CauseID=''' + sCauseID + '''');
    qryErrorCauseChangeLog.SQL.Add('Order By  EntryDate DESC');
    qryErrorCauseChangeLog.Open;
  end;

  btnPost.Enabled := False;
  btnCancel.Enabled := False;
  btnStoriesList.Enabled := True;

  if pctUser.SecLvl <> 111 then
    btnPoliciesList.Visible := False  // off for now..
  else
    btnPoliciesList.Visible := True;

  ShowStatusMsg('Viewing Cause #' + sCauseID);
end;


// cannot edit entrydate or entryby.. auto-assigned
procedure TfrmCommonCauseDataEntry.gvLogEntriesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if (gvLogEntries.Controller.SelectedRecordCount = 0) then begin
    if (gvLogEntries.Controller.FocusedColumn <> gvLogEntriesEntryDate) AND
       (gvLogEntries.Controller.FocusedColumn <> gvLogEntriesEntryBy) then
      AAllow := True;
    btnPost.Enabled := True;
    btnCancel.Enabled := True;
    btnStoriesList.Enabled := False;
    btnPoliciesList.Visible := False;  // off for now..
  end
end;

// abort grid posts on record change, allow return key to move to next control
procedure TfrmCommonCauseDataEntry.gvLogEntriesKeyUp(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_UP) OR (Key=VK_DOWN) then
    Abort;
  if (key = VK_RETURN) then begin
    SendMessage(Self.Handle,WM_NEXTDLGCTL,0,0);
  end;
end;

// cancel changes
procedure TfrmCommonCauseDataEntry.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmErrors.qrySearch.Cancel;
//  dmErrors.qryErrorCauseChangelog.Cancel;
  TcxGridDBTableView(Self.level1.GridView).DataController.dataset.Cancel;
  btnPost.Enabled := False;
  btnCancel.Enabled := False;
  btnStoriesList.Enabled := True;
  if pctUser.SecLvl <> 111 then
    btnPoliciesList.Visible := False;  // off for now..
end;

// post changes
procedure TfrmCommonCauseDataEntry.btnPostClick(Sender: TObject);
begin
  inherited;
  SendMessage(Self.Handle,WM_NEXTDLGCTL,0,0);  // move to next control to save text

  if (VarIsNull(dmErrors.qryErrorCauseChangelog.FieldValues['NewDefinition'])) or
     (dmErrors.qryErrorCauseChangelog.FieldValues['NewDefinition']= '') then begin
//  if VarIsNull(TcxGridDBTableView(Self.level1.GridView).DataController.dataset.FieldValues['NewTitle']) then begin
    MessageDlg('You must enter a definition for this cause.', mtError, [mbOK], 0);
    Abort;
  end;

  // assign other fields and cascade posts...
  try
    if dmErrors.qryErrorCauseChangelog.State <> dsBrowse then begin
      gvLogEntriesCauseID.DataBinding.Field.Value := sCauseID;
      with dmErrors do begin  // post change to table
        qrySearch.Edit;
        qrySearch.FieldValues['CauseDef'] := TcxGridDBTableView(Self.level1.GridView).DataController.dataset.FieldValues['NewDefinition'];
        qrySearch.Post;
      end;
      dmErrors.qryErrorCauseChangelog.Post;
    end;
  finally
    btnPost.Enabled := False;
    btnCancel.Enabled := False;
    btnStoriesList.Enabled := True;
    if pctUser.SecLvl = 111 then
      btnPoliciesList.Visible := True;
  end;
end;

// show stories/suggested solutions grid
procedure TfrmCommonCauseDataEntry.btnStoriesListClick(Sender: TObject);
var oldCursor : TCursor;
begin
  inherited;
  oldCursor := Screen.Cursor;
  Screen.Cursor := crSQLWait;   // cursor wait
  frmStories := TfrmStories.Create(Self);
  with frmStories do begin
    sSubDeptID   := dmErrors.qrySearch.FieldValues['SubDeptID'];
    sDeptID      := dmErrors.qrySearch.FieldValues['DeptID'];
    sSubDeptDesc := dmErrors.qrySearch.FieldValues['SubDeptDesc'];
    sDeptDesc    := dmErrors.qrySearch.FieldValues['DeptDesc'];
    sCauseID     := dmErrors.qrySearch.FieldValues['CauseID'];
    ShowModal;
  end;
  Screen.Cursor := oldCursor;
  FreeAndNil(frmStories);
end;



procedure TfrmCommonCauseDataEntry.btnHelpClick(Sender: TObject);
begin
  inherited;
  WinExec(PAnsiChar('gmHelpSystem.exe Key=pctToday User='+ gasBinder.UserID), SW_SHOW);
end;

procedure TfrmCommonCauseDataEntry.btnPoliciesClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmErrorPolicies := TfrmErrorPolicies.Create(Self);
  frmErrorPolicies.ShowModal;

  FreeAndNil(frmErrorPolicies);
  Screen.Cursor := crArrow;
end;

// NO resize
procedure TfrmCommonCauseDataEntry.FormResize(Sender: TObject);
begin
  inherited;
  Abort;
end;

// show about formo
procedure TfrmCommonCauseDataEntry.mitmAboutClick(Sender: TObject);
begin
  inherited;
  frmCommonCauses.mitmAboutClick(Self);
end;

end.
