unit ufrmContrStatusHistory;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, cxStyles, dxSkinsCore, dxSkinsDefaultPainters,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxDropDownEdit, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls, cxGridCustomView,
  cxGrid, ComCtrls, ToolWin, Menus, JvMenus, JvComponentBase, JvSystemPopup,
  JvExControls, JvGradient, cxDBLookupComboBox, ExtCtrls, dxSkinBlack,
  dxSkinBlue, dxSkinCaramel, dxSkinCoffee, dxSkinGlassOceans, dxSkiniMaginary,
  dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinSilver, dxSkinStardust, dxSkinSummer2008, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSpringTime, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges, dxScrollbarAnnotations;

type
  TfrmContrStatusHistory = class(TPCTSecureForm)
    tlbrButtons: TToolBar;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    grdChangeLog: TcxGrid;
    gvHistory: TcxGridDBTableView;
    Level1: TcxGridLevel;
    gvHistoryID: TcxGridDBColumn;
    gvHistoryStatusID: TcxGridDBColumn;
    gvHistoryExternalID: TcxGridDBColumn;
    gvHistoryComments: TcxGridDBColumn;
    gvHistorylast_edit_date: TcxGridDBColumn;
    gvHistorylast_edit_user: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure gvHistoryCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure gvHistoryColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvHistoryCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure gvHistoryEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvHistoryEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvHistoryKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure mitmAboutClick(Sender: TObject);
  private
    { Private declarations }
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
  frmContrStatusHistory: TfrmContrStatusHistory;

implementation
uses ugasBinder, udmLeads, ufrmDataEntry, ufrmAbout, ufrmLeads;
{$R *.dfm}

procedure TfrmContrStatusHistory.FormCreate(Sender: TObject);
begin
  FormRev := '1.0';
  inherited;
  bDataBaseHasBeenUpdated := False; 

  // only allow inserts for superuser.
  if frmDataEntry.btnSuperUser.Down = True  then begin
     gvHistory.OptionsData.Appending := True;
     gvHistory.OptionsData.Editing   := True;
  end
  else begin 
     gvHistory.OptionsData.Appending := False;
     gvHistory.OptionsData.Editing   := False;
  end;
end;



procedure TfrmContrStatusHistory.FormClose(Sender: TObject;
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
    if CallingFrm is TfrmDataEntry then
      TfrmDataEntry(CallingFrm).bDatabaseHasBeenUpdated:= True;

  dmLeads.tblContrStatusHist.Close;
end;



procedure TfrmContrStatusHistory.gvHistoryCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmContrStatusHistory.gvHistoryColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmContrStatusHistory.gvHistoryCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmContrStatusHistory.gvHistoryEditing(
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
      FieldValues['ExternalID']   := iID;
      FieldValues['last_edit_user'] := gasBinder.UserID;
      FieldValues['last_edit_date'] := Now;
    end;    // with
  end;
end;

procedure TfrmContrStatusHistory.gvHistoryEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
    Abort;
end;

procedure TfrmContrStatusHistory.gvHistoryKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if gvHistory.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmContrStatusHistory.btnCancelClick(Sender: TObject);
begin
  inherited;
  TcxGridDBTableView(gvHistory).DataController.DataSet.Cancel;
end;


// sets form properties and 
procedure TfrmContrStatusHistory.LoadForm(DataSet: TDataSet; SentForm: TPCTSecureForm);
begin
  SentDS:= DataSet;
  CallingFrm:= SentForm;
  iID:= DataSet.FieldByName('ID').AsInteger;
  Caption:= Caption + ' - ' + Dataset.FieldByName('Name').AsString;  //#' + IntToStr(iID);
  with dmLeads.qryContrStatusHist do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM ContractorStatusHistory WHERE ExternalID = ' + IntToStr(iID) + ' Order by last_edit_date DESC');
    Open;
  end;
  if NOT frmDataEntry.bUserIsAdmin  then
    gvHistory.OptionsData.Inserting := False;  
    
end;



procedure TfrmContrStatusHistory.btnPostClick(Sender: TObject);
begin
  inherited;
  bPostSuccessFull:= False;
  tlbrButtons.SetFocus;
  with TcxGridDBTableView(gvHistory).DataController.DataSet do begin
    if (State = dsInsert) or (State = dsEdit) then begin
      if FieldByName('StatusID').IsNull then begin
        MessageBox(0, 'Please enter a status before posting.', 'Enter a Sales Rep', MB_ICONSTOP or MB_OK);
        Exit;
      end;
      TcxGridDBTableView(gvHistory).DataController.DataSet.Post;
      if (SentDS.State <> dsEdit) and (SentDS.State <> dsInsert) then
        SentDS.Edit;

      SentDS.FieldValues['AcctStatus']   := FieldValues['StatusID'];
      SentDS.FieldValues['StatusDetail'] := NULL;    // reset the slave field

      SentDS.Post;
      
      bDataBaseHasBeenUpdated:= True;
    end;
  end;
  bPostSuccessFull:= True;
  Close;
end;


function TfrmContrStatusHistory.NeedToPost: Boolean;
begin
  Result:= False;
  with dmLeads.qryContrStatusHist do begin
    if (State = dsEdit) or (State = dsInsert) then
      Result:= True;
  end;
end;



procedure TfrmContrStatusHistory.mitmAboutClick(Sender: TObject);
begin
  inherited;
  frmAbout := TfrmAbout.Create(Application);
  frmAbout.ShowModal;
  FreeAndNil(frmAbout);
end;
end.
