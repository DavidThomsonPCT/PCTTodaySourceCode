unit ufrmProposalsForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPSContainerLnk, PCTPrint,
  ToolWin, dxSkinsCore, cxGraphics, cxStyles, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit,
  cxHyperLinkEdit, cxLookAndFeelPainters, cxDropDownEdit, cxCalendar, cxDBEdit,
  cxGroupBox, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxControls, cxGridCustomView, cxGrid,
  cxMaskEdit, cxContainer, cxLabel, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxMemo, ADODB, cxLookAndFeels, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPScxDBEditorLnks, dxPSTextLnk, Vcl.StdCtrls,
  dxScrollbarAnnotations, System.StrUtils, System.Actions, Vcl.ActnList,
  cxDBLookupComboBox, cxLookupEdit, cxDBLookupEdit, ShellAPI, cxBlobEdit,
  dxPSPrVwAdv, dxPSPrVwRibbon, cxCurrencyEdit, cxEditRepositoryItems,
  System.UITypes;

type
  TfrmProposalsForm = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    PCTPrint1: TPCTPrint;
    ToolButton2: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    pnlJobInfo: TJvCaptionPanel;
    lblJobnum: TcxLabel;
    edJobnum: TcxDBTextEdit;
    lblPart: TcxLabel;
    lblContractor: TcxLabel;
    edContractor: TcxDBTextEdit;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    edPart: TcxDBTextEdit;
    pnlContacts: TJvCaptionPanel;
    grdContacts: TcxGrid;
    tvContacts: TcxGridDBTableView;
    tvContactsID: TcxGridDBColumn;
    tvContactsName: TcxGridDBColumn;
    tvContactsTitle: TcxGridDBColumn;
    tvContactsPhone: TcxGridDBColumn;
    tvContactsCell: TcxGridDBColumn;
    tvContactsFax: TcxGridDBColumn;
    tvContactsEmail: TcxGridDBColumn;
    tvContactsType: TcxGridDBColumn;
    lvContacts: TcxGridLevel;
    pnlFollowUp: TJvCaptionPanel;
    grdFollowUps: TcxGrid;
    tvFollowUps: TcxGridDBTableView;
    tvFollowUpsLogin_Date: TcxGridDBColumn;
    tvFollowUpsUser_Name: TcxGridDBColumn;
    tvFollowUpsContact: TcxGridDBColumn;
    tvFollowUpsComments: TcxGridDBColumn;
    tvFollowUpsFollowUp_Date: TcxGridDBColumn;
    lvFollowUps: TcxGridLevel;
    cxLabel1: TcxLabel;
    edJobLocation: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    edNumUnits: TcxDBTextEdit;
    cxLabel4: TcxLabel;
    edNumPlans: TcxDBTextEdit;
    edNumModels: TcxDBTextEdit;
    cxLabel6: TcxLabel;
    dbModelHome: TcxDBDateEdit;
    cxLabel7: TcxLabel;
    cxLabel11: TcxLabel;
    edHomeRange: TcxDBTextEdit;
    cxLabel12: TcxLabel;
    edSalesRange: TcxDBTextEdit;
    btnCloseBid: TToolButton;
    ToolButton5: TToolButton;
    cbProdSalesInitial: TcxDBComboBox;
    cxLabel14: TcxLabel;
    spUpdateProductionStages: TADOStoredProc;
    dsProductLineSummary: TDataSource;
    gbProductLines: TGroupBox;
    grdPLSummary: TcxGrid;
    tvPLSummary: TcxGridDBTableView;
    tvPLSummaryJobID: TcxGridDBColumn;
    tvPLSummaryProductLine: TcxGridDBColumn;
    tvPLSummarySortOrder: TcxGridDBColumn;
    tvPLSummaryStageDate: TcxGridDBColumn;
    tvPLSummaryStage: TcxGridDBColumn;
    tvPLSummaryScheduledDeliveryDate: TcxGridDBColumn;
    lvPLSummary: TcxGridLevel;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    tvFollowUpsFollowUpSource: TcxGridDBColumn;
    tvFollowUpsActionTaken: TcxGridDBColumn;
    qryActionTaken: TADOQuery;
    dsActionTaken: TDataSource;
    datFollowUp: TADODataSet;
    dsFollowUp: TDataSource;
    qryStages: TADODataSet;
    dsStages: TDataSource;
    edtStage: TcxDBLookupComboBox;
    datProductionProcess: TADODataSet;
    dsProductionProcess: TDataSource;
    qryJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    qryLeadsContacts: TADODataSet;
    dsLeadsContacts: TDataSource;
    datCustomTeamLog: TADODataSet;
    dsCustomTeamLog: TDataSource;
    spViewProductLines: TADOStoredProc;
    srProductLines: TcxStyleRepository;
    styDesignService: TcxStyle;
    styCabinets: TcxStyle;
    stySolidSurface: TcxStyle;
    styFloor: TcxStyle;
    styAppliances: TcxStyle;
    styWindow: TcxStyle;
    styAccountManager: TcxStyle;
    styAdmin: TcxStyle;
    styWood: TcxStyle;
    styCarpet: TcxStyle;
    styTile: TcxStyle;
    tvPLSummaryProductSalesRep: TcxGridDBColumn;
    edtBidAmount: TcxDBCurrencyEdit;
    edtbidsubmitted: TcxDBDateEdit;
    cxLabel5: TcxLabel;
    cxLabel8: TcxLabel;
    cxEditRepository1: TcxEditRepository;
    procedure FormShow(Sender: TObject);
    procedure tvFollowUpsCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvFollowUpsColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvFollowUpsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvFollowUpsEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure btnCloseBidClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tvPLSummaryProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure tvFollowUpsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datFollowUpNewRecord(DataSet: TDataSet);
    procedure datFollowUpBeforePost(DataSet: TDataSet);
    procedure datProductionProcessNewRecord(DataSet: TDataSet);
    procedure acCancelExecute(Sender: TObject);
    procedure tvContactsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvContactsMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
  private
    FJobID: integer;
    FUserID: String;
    FContractorID : integer;
    procedure SetJobID(const Value: integer);
    function JobNumPart(const aJobNum, aPart: String): String;
    procedure SetUserID(const Value: String);
    procedure GetJobInfo(const aJobID: integer);
    procedure GetCustomTeamLog(const aJobID : integer);
    procedure GetProductionProcess(const aJobID: integer);
    procedure GetLeadsContacts(const aContractorID: integer);
    procedure GetFollowUps(const aJobID: integer);
    procedure GetProductLineSummary(const aJobID: integer);
    procedure GetLookups;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write SetJobID;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmProposalsForm: TfrmProposalsForm;

implementation
uses ufrmProdSchedule, udmProdSchedule, ufrmClosePDBid;

{$R *.dfm}

procedure TfrmProposalsForm.acCancelExecute(Sender: TObject);
begin
  datFollowUp.Cancel;
  datProductionProcess.Cancel;
  datCustomTeamLog.Cancel;
  Toolbar1.SetFocus;
end;

procedure TfrmProposalsForm.acSaveExecute(Sender: TObject);
begin
  if datFollowUp.State  in [dsEdit, dsInsert] then datFollowUp.Post;
  if datProductionProcess.State  in [dsEdit, dsInsert] then datProductionProcess.Post;
  if datCustomTeamLog.State  in [dsEdit, dsInsert] then datCustomTeamLog.Post;

  spUpdateProductionStages.ExecProc;
  Toolbar1.SetFocus;
end;

procedure TfrmProposalsForm.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datProductionProcess.Active and (datProductionProcess.State in [dsEdit, dsInsert])) or
    (datFollowup.Active and (datFollowup.State in [dsEdit, dsInsert])) or
    (datCustomTeamLog.Active and (datCustomTeamLog.State in [dsEdit, dsInsert]));

  acCancel.Enabled :=  acSave.Enabled;
end;

procedure TfrmProposalsForm.datFollowUpBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('why').AsString) = 0 then
  begin
    MessageDlg('Please enter a Comment.', mtError, [mbOK], 0);
    Abort;
  end;

  if DataSet.FieldByName('changeto').IsNull then
  begin
    MessageDlg('Please enter a Follow-Up Date.', mtError, [mbOK], 0);
    Abort;
  end;

  if Length(DataSet.FieldByName('Contact').AsString) = 0 then
  begin
    MessageDlg('Please enter a Contact.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmProposalsForm.datFollowUpNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('datelogged').AsDateTime := Now;
  DataSet.FieldByName('userlogged').AsString := FUserID;
  DataSet.FieldByName('FollowUpSource').AsString := 'Cab';
  DataSet.FieldByName('JobID_New').AsInteger := FJobID;
  DataSet.FieldByName('JobID').AsString := JobNumPart(edJobNum.Text,edPart.Text);
  DataSet.FieldByName('fielda').Value := 'FollowUp';
end;

procedure TfrmProposalsForm.datProductionProcessNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmProposalsForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datFollowUp.State in [dsEdit, dsInsert]) or
      (datProductionProcess.State in [dsEdit, dsInsert]) or
        (datCustomTeamLog.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtInformation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datFollowUp.Post;
      datProductionProcess.Post;
      datCustomTeamLog.Post;
    end
    else
    begin
      datFollowUp.Cancel;
      datProductionProcess.Cancel;
      datCustomTeamLog.Cancel;
    end;
  end;
end;

procedure TfrmProposalsForm.FormShow(Sender: TObject);
begin
  Toolbar1.SetFocus;

  tvFollowUps.DataController.Filter.BeginUpdate;
  try
    tvFollowUps.DataController.Filter.Root.AddItem(tvFollowUpsFollowUpSource, foEqual, 'Cab','Cab');
  finally
    tvFollowUps.DataController.Filter.Active := True;
    tvFollowUps.DataController.Filter.EndUpdate;
  end;

  GetProductionProcess(FJobID);
  GetJobInfo(FJobID);
  GetLeadsContacts(FContractorID);
  GetCustomTeamLog(FJobID);
  GetFollowUps(FJobID);
  GetProductLineSummary(FJobID);
  GetLookups;
end;

procedure TfrmProposalsForm.GetCustomTeamLog(const aJobID: integer);
begin
  datCustomTeamLog.Close;
  datCustomTeamLog.Parameters.ParamByName('JobID').Value := aJobID;
  datCustomTeamLog.Open;
end;

procedure TfrmProposalsForm.GetFollowUps(const aJobID: integer);
begin
  datFollowUp.Close;
  datFollowUp.Parameters.ParamByName('JobID').Value := aJobID;
  datFollowUp.Open;
end;

procedure TfrmProposalsForm.GetJobInfo(const aJobID: integer);
begin
  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobInfo.Open;
  FContractorID := qryJobInfo.FieldByName('ContractorID').AsInteger;
end;

procedure TfrmProposalsForm.GetLeadsContacts(const aContractorID: integer);
begin
  qryLeadsContacts.Close;
  qryLeadsContacts.Parameters.ParamByName('ContractorID').Value := aContractorID;
  qryLeadsContacts.Open;
end;

procedure TfrmProposalsForm.GetLookups;
begin
  qryStages.Close;
  qryStages.Open;

  qryActionTaken.Close;
  qryActionTaken.Open;
end;

procedure TfrmProposalsForm.GetProductionProcess(const aJobID: integer);
begin
  datProductionProcess.Close;
  datProductionProcess.Parameters.ParamByName('JobID').Value := aJobID;
  datProductionProcess.Open;
end;

procedure TfrmProposalsForm.GetProductLineSummary(const aJobID: integer);
begin
  spViewProductLines.Close;
  spViewProductLines.Parameters.ParamByName('@JobID').Value := aJobID;
  spViewProductLines.Parameters.ParamByName('@HideBlank').Value := 0;
  spViewProductLines.Open;
end;

procedure TfrmProposalsForm.tvContactsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvContactsEmail then AAllow := True;
end;

procedure TfrmProposalsForm.tvContactsMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
//var
//  HitTest: TcxCustomGridHitTest;
//  S: String;
begin
//  if Button = mbLeft then
//  begin
//    HitTest := TcxGridDBTableView(TcxgridSite(Sender).GridView).ViewInfo.GetHitTest(X,Y);
//    if (HitTest.HitTestCode = htCell) and
//      (TcxGridRecordCellHitTest(HitTest).Item.PropertiesClass = TcxHyperLinkEditProperties) then
//    begin
//      S := trim(VarToStr(TcxGridRecordCellHitTest(HitTest).GridRecord.Values[TcxgridRecordCellHitTest(hitTest).Item.Index]));
//      S := 'mailto:'+S;
//    end;
//    ShellExecute(Handle, PChar('open'), PChar(S),nil,nil,0);
//  end;
end;

procedure TfrmProposalsForm.tvFollowUpsCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
      (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmProposalsForm.tvFollowUpsColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmProposalsForm.tvFollowUpsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProposalsForm.tvFollowUpsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  tvFollowUps.OptionsView.DataRowHeight := 0;
  if sender.Controller.SelectedRecordCount <> 0 then AAllow:= False;
  if (tvFollowUps.Controller.SelectedRecordCount = 0) and (AItem = tvFollowUpsComments) then
    tvFollowUps.OptionsView.DataRowHeight := 75;
end;

procedure TfrmProposalsForm.tvFollowUpsEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

function TfrmProposalsForm.JobNumPart(const aJobNum, aPart: String): String;
begin
  Result := '';
  if Length(aPart) > 0 then
    Result := aJobNum+'-'+aPart
  else
    Result := aJobNum;
end;

procedure TfrmProposalsForm.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmProposalsForm.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmProposalsForm.btnCloseBidClick(Sender: TObject);
begin
  Screen.Cursor := crSQLWait;
  try
    if frmClosePDBid = nil then
      Application.CreateForm(TfrmClosePDBid, frmClosePDBid);

    with frmClosePDBid do
    begin
      frmClosePDBid.sJobID   := IntToStr(FJobID);
      frmClosePDBid.ShowModal;
      end;
  finally
    FreeAndNil(frmClosePDBid);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProposalsForm.tvPLSummaryProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  ProductLine := VarToStr(ARecord.Values[AItem.Index]);
  if (ContainsText(ProductLine, 'Manager')) then aStyle := styAccountManager;
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := styDesignService;
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := stySolidSurface;
  if (ContainsText(ProductLine, 'Flooring')) then AStyle := styFloor;
  if (ContainsText(ProductLine, 'Tile')) then AStyle := styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := styAppliances;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := styWindow;
end;

end.
