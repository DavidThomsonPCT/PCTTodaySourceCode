unit ufrmProjectCoordinatorHistory;
(* Provides a history log of changes made to a contractors assigned
   salesperson
*)   
interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, upctSecureForm, Menus, JvMenus, JvComponentBase, JvSystemPopup,
  ComCtrls, JvExControls, JvGradient, ToolWin, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB,
  cxDBData, cxGridCustomPopupMenu, cxGridPopupMenu, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxDBLookupComboBox, cxCalendar, cxTextEdit, cxMemo,
  dxSkinsCore, dxSkinscxPCPainter, ExtCtrls, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, Vcl.AppEvnts;

type
  TfrmProjectCoordHistory = class(TPCTSecureForm)
    tlbrButtons: TToolBar;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    grdStatusLog: TcxGrid;
    gvProjCoordHistory: TcxGridDBTableView;
    Level1: TcxGridLevel;
    gvProjCoordHistoryID: TcxGridDBColumn;
    gvProjCoordHistoryExternalID: TcxGridDBColumn;
    gvProjCoordHistoryName: TcxGridDBColumn;
    gvProjCoordHistoryComments: TcxGridDBColumn;
    gvProjCoordHistoryLast_edit_user: TcxGridDBColumn;
    gvProjCoordHistoryLast_edit_date: TcxGridDBColumn;
    procedure btnCancelClick(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure gvProjCoordHistoryKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvProjCoordHistoryCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure gvProjCoordHistoryColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvProjCoordHistoryCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure gvProjCoordHistoryEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvProjCoordHistoryEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure mitmAboutClick(Sender: TObject);
  private
    { Private declarations }
    SentDS: TDataSet;              // parent dataset (contractors)
    CallingFrm: TPCTSecureForm;    // who called 
    iID: Integer;                  // contractor ID
    bDataBaseHasBeenUpdated,
    bPostSuccessFull: Boolean;
    Function NeedToPost: Boolean;  // True if dataset is in edit or insert  
  public
    { Public declarations }
    procedure LoadForm(DataSet: TDataSet; SentForm: TPCTSecureForm);
  end;

var
  frmProjectCoordHistory: TfrmProjectCoordHistory;

implementation
uses ugasBinder, udmLeads, ufrmLeadsDataEntry, ufrmAbout, ufrmLeads;
{$R *.dfm}


procedure TfrmProjectCoordHistory.FormCreate(Sender: TObject);
begin
  FormRev := '1.0';
  inherited;
  bDataBaseHasBeenUpdated:= False;
  dmLeads.qryProjCoordHistory.Open;
  dmLeads.qryProjCoord.Open;
end;

procedure TfrmProjectCoordHistory.gvProjCoordHistoryCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmProjectCoordHistory.gvProjCoordHistoryColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmProjectCoordHistory.gvProjCoordHistoryCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProjectCoordHistory.gvProjCoordHistoryEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if TcxGridDBTableView(Sender).Controller.SelectedRowCount <> 0 then
    AAllow:= False;

  if not TcxGridDBTableView(Sender).DataController.DataSet.Active then
  begin
    AAllow:= False;
    exit;
  end;

  if (TcxGridDBTableView(Sender).DataController.DataSet.State <> dsInsert) and
     (TcxGridDBTableView(Sender).DataController.DataSet.State <> dsEdit) then
  begin
    with TcxGridDBTableView(Sender).DataController.DataSet do begin
      Insert;
      FieldValues['ExternalID']   := iID;
      FieldValues['last_edit_user'] := gasBinder.UserID;
      FieldValues['last_edit_date'] := Now;
    end;    // with
    btnPost.Enabled := True;
  end;
end;

procedure TfrmProjectCoordHistory.gvProjCoordHistoryEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmProjectCoordHistory.gvProjCoordHistoryKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if gvProjCoordHistory.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmProjectCoordHistory.btnCancelClick(Sender: TObject);
begin
  inherited;
 TcxGridDBTableView(gvProjCoordHistory).DataController.DataSet.Cancel;
 btnPost.Enabled := False;
end;

procedure TfrmProjectCoordHistory.btnPostClick(Sender: TObject);
begin
  inherited;
  bPostSuccessFull:= False;
  tlbrButtons.SetFocus;
  with TcxGridDBTableView(gvProjCoordHistory).DataController.DataSet do
  begin
    if (State = dsInsert) or (State = dsEdit) then begin
      if FieldByName('Name').IsNull then begin
        MessageBox(0, 'Please enter a coordinator before posting.', 'Enter a Project Coordinator', MB_ICONSTOP or MB_OK);
        Exit;
      end;
      TcxGridDBTableView(gvProjCoordHistory).DataController.DataSet.Post;
      if (SentDS.State <> dsEdit) and (SentDS.State <> dsInsert) then
        SentDS.Edit;

      SentDS.FieldValues['Project_Coord'] := FieldValues['Name'];
      SentDS.Post;
      bDataBaseHasBeenUpdated:= True;
    end;
  end;
  bPostSuccessFull:= True;
  btnPost.Enabled := False;
  Close;
end;


procedure TfrmProjectCoordHistory.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if NeedToPost then begin
    if (MessageBox(0, 'You have data that has not yet been saved to the database.'+#13+#10+'          Would you like to save this data now?', 'Post Data Now?', MB_ICONQUESTION or MB_YESNO or MB_TOPMOST) = idYes) then begin
      btnPost.Click;
      if not bPostSuccessFull then begin
        Action:= caNone;
        Exit;
      end;
    end else
      btnCancel.Click;
  end;

  if bDataBaseHasBeenUpdated then
    if CallingFrm is TfrmLeadsDataEntry then
      TfrmLeadsDataEntry(CallingFrm).bDatabaseHasBeenUpdated:= True;

  dmLeads.qryProjCoordHistory.Close;
//  dmLeads.qryProjCoord.Close;
end;



// sets form properties
procedure TfrmProjectCoordHistory.LoadForm(DataSet: TDataSet; SentForm: TPCTSecureForm);
begin
  SentDS:= DataSet;
  CallingFrm:= SentForm;
  iID:= DataSet.FieldByName('ID').AsInteger;
  Caption:= Caption + ' - ' + Dataset.FieldByName('Name').AsString;  //#' + IntToStr(iID);
  with dmLeads.qryProjCoordHistory do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM ProjectCoordHistory WHERE ExternalID = ' + IntToStr(iID) + ' Order by last_edit_date DESC');
    Open;
  end;
  Application.ProcessMessages;
end;

procedure TfrmProjectCoordHistory.mitmAboutClick(Sender: TObject);
begin
  inherited;

  frmLeads.mitmAboutClick(Self);
end;

function TfrmProjectCoordHistory.NeedToPost: Boolean;
begin
  Result:= False;
  with dmLeads.qryProjCoordHistory do begin
    if (State = dsEdit) or (State = dsInsert) then
      Result:= True;
  end;
end;

end.
