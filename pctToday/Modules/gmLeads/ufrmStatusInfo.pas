unit ufrmStatusInfo;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxDBLookupComboBox, cxTextEdit, cxCalendar, ToolWin,
  ADODB, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, Vcl.AppEvnts;

type
  TfrmStatusInfo = class(TPCTSecureForm)
    gvHistory: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxStyleRepository1: TcxStyleRepository;
    styOddRow: TcxStyle;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    ToolButton3: TToolButton;
    btnCancel: TToolButton;
    gvHistoryStatusID: TcxGridDBColumn;
    gvHistoryStageID: TcxGridDBColumn;
    gvHistoryComments: TcxGridDBColumn;
    gvHistoryLast_Edit_Date: TcxGridDBColumn;
    gvHistoryLast_Edit_User: TcxGridDBColumn;
    gvHistoryID: TcxGridDBColumn;
    gvHistoryExternalID: TcxGridDBColumn;
    gvHistoryOld_Status: TcxGridDBColumn;
    gvHistoryOld_Stage: TcxGridDBColumn;
    gvHistoryOld_Rep: TcxGridDBColumn;
    gvHistoryNew_Status: TcxGridDBColumn;
    gvHistoryNew_Stage: TcxGridDBColumn;
    gvHistoryNew_Rep: TcxGridDBColumn;
    gvHistoryPDS_Old_Rep: TcxGridDBColumn;
    gvHistoryPDS_New_Rep: TcxGridDBColumn;
    procedure btnCancelClick(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure gvHistoryCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure gvHistoryEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvHistoryCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure gvHistoryEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvHistoryStageIDPropertiesPopup(Sender: TObject);
    procedure gvHistoryKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvHistoryColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure FormShow(Sender: TObject);
    procedure gvHistoryNew_StagePropertiesInitPopup(Sender: TObject);
  private
    { Private declarations }
    CallingForm: TPctSecureForm;
    FPCTorPDS: String;
    function NeedToPost: Boolean;
    procedure SetPCTorPDS(const Value: String);
  public
    { Public declarations }
    iContractorID: Integer;
    SentDS: TDataSet;
    sCaller, sOldRep, sOldPDSRep, sOldStatus, sOldStage, sContractorID : String;
    property PCTorPDS: String read FPCTorPDS write SetPCTorPDS;
  end;

var
  frmStatusInfo: TfrmStatusInfo;

implementation

uses udmLeads, ugasBinder, udmgasBinder, ufrmLeadsDataEntry;
{$R *.dfm}

procedure TfrmStatusInfo.FormCreate(Sender: TObject);
begin
  FormRev := '1.2f';
  inherited;
end;

procedure TfrmStatusInfo.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  dmLeads.tblSalesReps.Open;

  gvHistoryNew_Rep.Visible := False;
  gvHistoryPDS_New_Rep.Visible := False;
  with dmLeads.qryContractorStatusInfo do
  begin
    sql.Clear;
    sql.Add('Select * from contractorStatusStageHistory where ExternalID = '''+sContractorID+''' ') ;
    sql.Add('Order by last_edit_date DESC');
    Open;
  end;

  dmLeads.qryAcctStatus.Open;
  dmLeads.qryAcctStage.Open;
end;

procedure TfrmStatusInfo.gvHistoryCanFocusRecord(Sender: TcxCustomGridTableView;
  ARecord: TcxCustomGridRecord; var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmStatusInfo.gvHistoryColumnHeaderClick(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmStatusInfo.gvHistoryCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmStatusInfo.gvHistoryEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if not(frmLeadsDataEntry.bAllow) and (FPCTorPDS = 'PCT') then AAllow := False
  else
  begin
    if TcxGridDBTableView(Sender).Controller.SelectedRowCount <> 0 then
      AAllow := False
    else
    if not TcxGridDBTableView(Sender).DataController.DataSet.Active then
    begin
      AAllow := False;
      exit;
    end
    else
    if (TcxGridDBTableView(Sender).DataController.DataSet.State <> dsInsert) and
       (TcxGridDBTableView(Sender).DataController.DataSet.State <> dsEdit) then
    begin
      with TcxGridDBTableView(Sender).DataController.DataSet do
      begin
        Insert;
        FieldValues['ExternalID'] := sContractorID;
        FieldValues['Old_Status'] := sOldStatus;
        FieldValues['Old_Stage'] := sOldStage;
        FieldValues['Old_Rep'] := sOldRep;
        FieldValues['New_Rep'] := sOldRep;
        FieldValues['New_Status'] := sOldStatus;
        FieldValues['New_Stage'] := sOldStage;
        FieldValues['last_edit_user'] := gasBinder.UserID;
        FieldValues['last_edit_date'] := Now;
        FieldValues['PDS_Old_Rep'] := sOldPDSRep;
        FieldValues['PDS_New_Rep'] := sOldPDSRep;
      end;    // with
      btnPost.Enabled := True;
      btnCancel.Enabled := True;
    end;
  end;
end;

procedure TfrmStatusInfo.gvHistoryEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmStatusInfo.gvHistoryKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if gvHistory.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmStatusInfo.gvHistoryNew_StagePropertiesInitPopup(Sender: TObject);
var
  iRecordID : Integer;
  sStatus : String;
begin
  inherited;
  gvHistoryNew_Stage.DataBinding.Field.Clear;
  iRecordID := gvHistory.Controller.FocusedRecordIndex;
  sStatus   := gvHistory.DataController.GetValue(iRecordID, gvHistoryNew_Status.Index);
  if sStatus = '' then
  begin
    MessageDlg('Please enter Contractor Status.', mtWarning, [mbOK], 0);
    exit;
  end;

  with dmLeads.qryAcctStage do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM ContractorStatusDetail WHERE StatusID = '''+sStatus+''' ORDER BY StageSort ');
    Open;
  end;
end;

procedure TfrmStatusInfo.gvHistoryStageIDPropertiesPopup(Sender: TObject);
var
  RecordID: Integer;
  vSelectedValue: Variant;
begin
  inherited;
  RecordID:= gvHistory.Controller.FocusedRecordIndex;
  vSelectedValue := gvHistory.DataController.GetValue(RecordID, gvHistoryStatusID.Index);
  if (VarIsNull(vSelectedValue)) or (vSelectedValue = '') then
  begin
    MessageDlg('You must select a status before selecting a stage.', mtWarning, [mbOK], 0);
    exit;
  end;

  with dmLeads do
  begin
    qryContractorStatusDetail.sql.clear;
    qryContractorStatusDetail.sql.Add('Select * from ContractorStatusDetail where StatusID = ''' +
        vSelectedValue +'''');
    qryContractorStatusDetail.Open;
  end;
end;

function TfrmStatusInfo.NeedToPost: Boolean;
begin
  Result:= False;
  with dmLeads.qryContractorStatusInfo do
  begin
    if (State = dsEdit) or (State = dsInsert) then Result:= True;
  end;
end;

procedure TfrmStatusInfo.SetPCTorPDS(const Value: String);
begin
  FPCTorPDS := Value;
end;

procedure TfrmStatusInfo.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmLeads.qryContractorStatusInfo.Cancel;
  btnPost.Enabled := False;
  btnCancel.Enabled := False;
  gvHistory.DataController.RefreshExternalData;
end;

procedure TfrmStatusInfo.btnPostClick(Sender: TObject);
var
  dsDataSetState: TDataSetState;
begin
  inherited;

  // post the new record
  if (dmLeads.qryContractorStatusInfo.State = dsEdit) OR (dmLeads.qryContractorStatusInfo.State = dsInsert) then
  begin
    with dmLeads.qryContractorStatusInfo do
    begin
      Post;
    end;
    // update the calling dataset
    with dmLeads.dsQryContractor do
    begin
      if dmLeads.dsQryContractor.State in [dsBrowse] then dmLeads.dsQryContractor.DataSet.Edit;
      if dmLeads.dsQryContractor.State in [dsEdit] then
      begin
        dmLeads.dsQryContractor.DataSet.FieldByName('AcctStatus').AsString :=
          gvHistory.DataController.DataSet.FieldByName('New_Status').AsString;

        dmLeads.dsQryContractor.DataSet.FieldByName('AcctStage').AsString :=
          gvHistory.DataController.DataSet.FieldByName('New_Stage').AsString;

        dmLeads.dsQryContractor.DataSet.FieldByName('Status_Note').AsString :=
          gvHistory.DataController.DataSet.FieldByName('Comments').AsString;

//        dmLeads.dsQryContractor.DataSet.FieldByName('Sales_Person').AsString :=
//          gvHistory.DataController.DataSet.FieldByName('New_Rep').AsString;

        dmLeads.dsQryContractor.DataSet.FieldByName('Stage_Last_Change_DT').AsDateTime  := Now;

        dmLeads.dsQryContractor.DataSet.FieldByName('StatusDetail').AsString := '0';

//        dmLeads.dsQryContractor.DataSet.FieldByName('PDSSalesRep').AsString :=
//          gvHistory.DataController.DataSet.FieldByName('PDS_New_Rep').AsString;

        dmLeads.dsQryContractor.DataSet.Post;
      end;
    btnPost.Enabled   := False;
    btnCancel.Enabled := False;
    end;
  end;
  // reset the stage query to show all values
  with dmLeads.qryContractorStatusInfo do
  begin
    sql.Clear;
    sql.Add('Select * from contractorStatusStageHistory where ExternalID = '''+sContractorID+''' ');
    sql.Add('Order by last_edit_date DESC');
    Open;
  end;
end;

end.
