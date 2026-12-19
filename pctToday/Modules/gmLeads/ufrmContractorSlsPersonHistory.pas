unit ufrmContractorSlsPersonHistory;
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
  dxScrollbarAnnotations;

type
  TfrmContractorSalesPersonHistory = class(TPCTSecureForm)
    tlbrButtons: TToolBar;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    grdStatusLog: TcxGrid;
    gvSalesPersonHistory: TcxGridDBTableView;
    Level1: TcxGridLevel;
    gvSalesPersonHistoryComments: TcxGridDBColumn;
    gvSalesPersonHistorylast_edit_date: TcxGridDBColumn;
    gvSalesPersonHistorylast_edit_user: TcxGridDBColumn;
    gvSalesPersonHistorySalesRep: TcxGridDBColumn;
    gvSalesPersonHistoryExternalID: TcxGridDBColumn;
    procedure btnCancelClick(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure gvSalesPersonHistoryKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvSalesPersonHistoryCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure gvSalesPersonHistoryColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvSalesPersonHistoryCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure gvSalesPersonHistoryEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvSalesPersonHistoryEditKeyDown(Sender: TcxCustomGridTableView;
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
    sOldRep, sOldStatus, sOldStage : String;
    procedure LoadForm(DataSet: TDataSet; SentForm: TPCTSecureForm);
  end;

var
  frmContractorSalesPersonHistory: TfrmContractorSalesPersonHistory;

implementation
uses ugasBinder, udmLeads, ufrmLeadsDataEntry, ufrmAbout, ufrmLeads;
{$R *.dfm}


procedure TfrmContractorSalesPersonHistory.FormCreate(Sender: TObject);
begin
  FormRev := '1.0a';
  inherited;
  bDataBaseHasBeenUpdated:= False;
  dmLeads.qryContSPHistory.Open;
  dmLeads.tblSalesReps.Open;
end;



procedure TfrmContractorSalesPersonHistory.gvSalesPersonHistoryCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;



procedure TfrmContractorSalesPersonHistory.gvSalesPersonHistoryColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;



procedure TfrmContractorSalesPersonHistory.gvSalesPersonHistoryCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;



procedure TfrmContractorSalesPersonHistory.gvSalesPersonHistoryEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if TcxGridDBTableView(Sender).Controller.SelectedRowCount <> 0 then
    AAllow:= False;

  if not TcxGridDBTableView(Sender).DataController.DataSet.Active then begin
    AAllow:= False;
    exit;
  end;

  if (TcxGridDBTableView(Sender).DataController.DataSet.State <> dsInsert) and
     (TcxGridDBTableView(Sender).DataController.DataSet.State <> dsEdit) then begin
    with TcxGridDBTableView(Sender).DataController.DataSet do begin
      Insert;
      FieldValues['last_edit_user'] := gasBinder.UserID;
      FieldValues['last_edit_date'] := Now;
    end;    // with
  end;
end;



procedure TfrmContractorSalesPersonHistory.gvSalesPersonHistoryEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
    Abort;
end;



procedure TfrmContractorSalesPersonHistory.gvSalesPersonHistoryKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if gvSalesPersonHistory.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;


// cancel edits
procedure TfrmContractorSalesPersonHistory.btnCancelClick(Sender: TObject);
begin
  inherited;
 TcxGridDBTableView(gvSalesPersonHistory).DataController.DataSet.Cancel;
end;


// post new record
procedure TfrmContractorSalesPersonHistory.btnPostClick(Sender: TObject);
begin
  inherited;
  bPostSuccessFull:= False;
  tlbrButtons.SetFocus;
  with TcxGridDBTableView(gvSalesPersonHistory).DataController.DataSet do begin
    if (State = dsInsert) or (State = dsEdit) then begin
      if FieldByName('SalesRep').IsNull then begin
        MessageBox(0, 'Please enter a sales rep before posting.', 'Enter a Sales Rep', MB_OK);
        Abort;
      end;
      if FieldByName('Comments').IsNull then begin
        MessageBox(0, 'Please enter a comment about this assignment.', 'Enter comments', MB_OK);
        Abort;
      end;

      TcxGridDBTableView(gvSalesPersonHistory).DataController.DataSet.Post;
      if (SentDS.State <> dsEdit) and (SentDS.State <> dsInsert) then
        SentDS.Edit;

      SentDS.FieldValues['sales_person'] := FieldValues['SalesRep'];
      SentDS.FieldValues['sales_person_last_assigned_dt'] := FieldValues['last_edit_date'];
      SentDS.FieldValues['sales_person_last_assigned']    := sOldRep;
      SentDS.Post;
      bDataBaseHasBeenUpdated:= True;
    end;
  end;
  bPostSuccessFull:= True;
  Close;
end;


// close form
procedure TfrmContractorSalesPersonHistory.FormClose(Sender: TObject;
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

  dmLeads.qryContSPHistory.Close; 
  dmLeads.tblSalesReps.Close;   
end;



// sets form properties
procedure TfrmContractorSalesPersonHistory.LoadForm(DataSet: TDataSet; SentForm: TPCTSecureForm);
begin
  SentDS:= DataSet;
  CallingFrm:= SentForm;
  iID:= DataSet.FieldByName('ID').AsInteger;
  Caption:= Caption + ' - ' + Dataset.FieldByName('Name').AsString;  //#' + IntToStr(iID);
  with dmLeads.qryContSPHistory do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM ContractorSalesPersonHistory WHERE ExternalID = ' + IntToStr(iID) + ' Order by last_edit_date DESC');
    Open;
  end;
  if NOT frmLeadsDataEntry.bUserIsAdmin  then begin
    gvSalesPersonHistory.OptionsData.Inserting := False;
    gvSalesPersonHistory.OptionsData.Editing:= False;
  end;
  Application.ProcessMessages;  
end;



procedure TfrmContractorSalesPersonHistory.mitmAboutClick(Sender: TObject);
begin
  inherited;
  frmLeads.mitmAboutClick(Self);  
//  frmAbout := TfrmAbout.Create(Application);
//  frmAbout.ShowModal;
//  FreeAndNil(frmAbout);
end;

function TfrmContractorSalesPersonHistory.NeedToPost: Boolean;
begin
  Result:= False;
  with dmLeads.qryContSPHistory do begin
    if (State = dsEdit) or (State = dsInsert) then
      Result:= True;
  end;
end;

end.
