unit ufrmProjectBidHistory;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Data.DB, Data.Win.ADODB,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, Vcl.Menus, Vcl.StdCtrls, cxButtons, cxTextEdit, cxDBEdit, cxLabel,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxCurrencyEdit, cxCalendar,
  cxHyperLinkEdit, cxMemo, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid, System.UITypes,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxMaskEdit,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, JvExControls, JvLabel, JvDBControls;

type
  TfrmProjectBidHistory = class(TForm)
    qryJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    qryRevisions: TADODataSet;
    dsRevisions: TDataSource;
    datDecision: TADODataSet;
    dsDecision: TDataSource;
    qryBidRevisions: TADODataSet;
    dsBidRevisions: TDataSource;
    qryPlanCount: TADODataSet;
    JvCaptionPanel1: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    edtJobNum: TcxDBTextEdit;
    cxLabel4: TcxLabel;
    edtPart: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    edtContractor: TcxDBTextEdit;
    cxLabel3: TcxLabel;
    edtJobName: TcxDBTextEdit;
    btnNewBidRevision: TcxButton;
    btnPlans: TcxButton;
    pnlDecision: TJvCaptionPanel;
    Label58: TLabel;
    Label59: TLabel;
    Label60: TLabel;
    Label61: TLabel;
    cbDecision: TcxDBComboBox;
    cbDecisionBidRevisionID: TcxDBLookupComboBox;
    edtDecisionDate: TcxDBDateEdit;
    edtDecisionBy: TcxDBTextEdit;
    pnlToolbar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    JvCaptionPanel2: TJvCaptionPanel;
    grdRevisions: TcxGrid;
    tvRevisions: TcxGridDBTableView;
    tvRevisionsID: TcxGridDBColumn;
    tvRevisionsJobID: TcxGridDBColumn;
    tvRevisionsBidRevision: TcxGridDBColumn;
    tvRevisionsProposal: TcxGridDBColumn;
    tvRevisionsStatus: TcxGridDBColumn;
    tvRevisionsComments: TcxGridDBColumn;
    tvRevisionsBidAmount: TcxGridDBColumn;
    tvRevisionsBidLF: TcxGridDBColumn;
    tvRevisionsBidDate: TcxGridDBColumn;
    tvRevisionsBidBy: TcxGridDBColumn;
    tvRevisionsBidPricePerLF: TcxGridDBColumn;
    tvRevisionsArchPlanSet: TcxGridDBColumn;
    tvRevisionsTakeOffSet: TcxGridDBColumn;
    lvRevisions: TcxGridLevel;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNewProposal: TAction;
    acPlans: TAction;
    btnCloseOut: TcxButton;
    Label1: TLabel;
    edtDecisionLoggedDate: TcxDBDateEdit;
    procedure FormShow(Sender: TObject);
    procedure tvRevisionsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvRevisionsDblClick(Sender: TObject);
    procedure tvRevisionsTakeOffSetGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure datDecisionBeforePost(DataSet: TDataSet);
    procedure datDecisionNewRecord(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acNewProposalExecute(Sender: TObject);
    procedure acPlansExecute(Sender: TObject);
    procedure datDecisionAfterPost(DataSet: TDataSet);
    procedure btnCloseOutClick(Sender: TObject);
  private
    FJobID: integer;
    FUserID: String;
    FProjectID: integer;
    FIsSupervisor: boolean;
    procedure GetAllData;
    procedure GetPlansCount;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
    property ProjectID: integer read FProjectID write FProjectID;
    property IsSupervisor: boolean read FIsSupervisor write FIsSupervisor;
  end;

var
  frmProjectBidHistory: TfrmProjectBidHistory;

implementation

{$R *.dfm}

uses udmProdSchedule, ufrmProjectBidRevisionDEF, ufrmProjectPlans, ufrmCloseOut;

procedure TfrmProjectBidHistory.acCancelExecute(Sender: TObject);
begin
  datDecision.Cancel;
end;

procedure TfrmProjectBidHistory.acNewProposalExecute(Sender: TObject);
var
  frmProjectBidRevisionDEF: TfrmProjectBidRevisionDEF;
begin
  frmProjectBidRevisionDEF :=TfrmProjectBidRevisionDEF.Create(Self);
  try
    frmProjectBidRevisionDEF.JobID := FJobID;
    frmProjectBidRevisionDEF.BidRevisionID := -1;
    frmProjectBidRevisionDEF.UserID := FUserID;
    frmProjectBidRevisionDEF.BuilderInitials := qryJobInfo.FieldByName('Builderinitials').AsString;
    frmProjectBidRevisionDEF.ProjectID := FProjectID;
    frmProjectBidRevisionDEF.ShowModal;
  finally
    frmProjectBidRevisionDEF.Release;
  end;

  qryRevisions.Close;
  qryRevisions.Parameters.ParamByName('JobID').Value := FJobID;
  qryRevisions.Open;
end;

procedure TfrmProjectBidHistory.acPlansExecute(Sender: TObject);
var
  frmProjectPlans: TfrmProjectPlans;
begin
  frmProjectPlans := TfrmProjectPlans.Create(Self);
  try
    frmProjectPlans.ProjectID := FProjectID;
    frmProjectPlans.UserID := FUserID;
    frmProjectPlans.ShowModal;
  finally
    frmProjectPlans.Release;
    GetPlansCount;
  end;
end;

procedure TfrmProjectBidHistory.datDecisionAfterPost(DataSet: TDataSet);
var
  frmCloseOut: TfrmCloseOut;
begin
  if datDecision.FieldByName('Decision').AsString = 'Lost' then
  begin
    if datDecision.State in dsEditmodes then datDecision.Post;
    frmCloseOut := TfrmCloseOut.Create(Self);
    try
      frmCloseOut.JobID := FJobID;
      frmCloseOut.UserID := FUserID;
      frmCloseOut.IsAdmin := False;
      frmCloseOut.Production := True;
      frmCloseOut.ShowDecision := False;
      frmCloseOut.ShowModal;
    finally
      frmCloseOut.Release;
      GetAllData;
    end;
  end;
end;

procedure TfrmProjectBidHistory.datDecisionBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('DecisionBy').AsString := FUserID;
  DataSet.FieldByName('JobID').AsInteger := FJobID;

  if DataSet.FieldByName('DecisionLoggedDate').IsNull then
    DataSet.FieldByName('DecisionLoggedDate').AsDateTime := Now;
end;

procedure TfrmProjectBidHistory.acSaveExecute(Sender: TObject);
begin
  if datDecision.State in dsEditModes then datDecision.Post;
end;

procedure TfrmProjectBidHistory.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datDecision.Active and (datDecision.State in dsEditModes);
  acCancel.Enabled := acSave.Enabled;
  acNewProposal.Enabled := not(acSave.Enabled);
  acPlans.Enabled := acNewProposal.Enabled;
end;

procedure TfrmProjectBidHistory.btnCloseOutClick(Sender: TObject);
var
  frmCloseOut: TfrmCloseOut;
begin
  Screen.Cursor := crHourglass;

  if datDecision.State in dsEditModes then datDecision.Post;

  frmCloseOut := TfrmCloseOut.Create(Self);
  try
    frmCloseOut.JobID := FJobID;
    frmCloseOut.UserID := FUserID;
    frmCloseOut.IsAdmin := FIsSupervisor;
    frmCloseOut.Production := True;
    frmCloseOut.ShowDecision := False;
    frmCloseOut.ShowModal;
  finally
    frmCloseOut.Release;
    GetAllData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProjectBidHistory.datDecisionNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmProjectBidHistory.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datDecision.State in dsEditModes) then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?',
       mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datDecision.State in dsEditModes then datDecision.Post
    else
      if datDecision.State in dsEditModes then datDecision.Cancel;
    end;
  end;
end;

procedure TfrmProjectBidHistory.FormShow(Sender: TObject);
begin
  GetAllData;
  GetPlansCount;
end;

procedure TfrmProjectBidHistory.GetAllData;
begin
  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
  qryJobInfo.Open;

  qryRevisions.Close;
  qryRevisions.Parameters.ParamByName('JobID').Value := FJobID;
  qryRevisions.Open;

  qryBidRevisions.Close;
  qryBidRevisions.Parameters.ParamByName('JobID').Value := FJobID;
  qryBidRevisions.Open;

  datDecision.Close;
  datDecision.Parameters.ParamByName('JobID').Value := FJobID;
  datDecision.Open;
end;

procedure TfrmProjectBidHistory.GetPlansCount;
begin
  qryPlanCount.Close;
  qryPlanCount.Parameters.ParamByName('ProjectID').Value := FProjectID;
  qryPlanCount.Open;
  btnPlans.Caption := 'Plans ('+qryPlanCount.FieldByName('PlanCount').AsString+')';
  qryPlanCount.Close;
end;

procedure TfrmProjectBidHistory.tvRevisionsDblClick(Sender: TObject);
var
  frmProjectBidRevisionDEF: TfrmProjectBidRevisionDEF;
  iRecordID: integer;
  sJobID, sBidRevisionID: String;
begin
  if tvRevisions.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvRevisions.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvRevisions.DataController.GetValue(iRecordID, tvRevisionsJobID.Index));
  sBidRevisionID := VarToStr(tvRevisions.DataController.GetValue(iRecordID, tvRevisionsID.Index));

  frmProjectBidRevisionDEF :=TfrmProjectBidRevisionDEF.Create(Self);
  try
    frmProjectBidRevisionDEF.JobID := StrToIntDef(sJobID,0);
    frmProjectBidRevisionDEF.BidRevisionID := StrToIntDef(sBidRevisionID,0);
    frmProjectBidRevisionDEF.UserID := FUserID;
    frmProjectBidRevisionDEF.BuilderInitials := qryJobInfo.FieldByName('Builderinitials').AsString;
    frmProjectBidRevisionDEF.ProjectID := FProjectID;
    frmProjectBidRevisionDEF.ShowModal;
  finally
    frmProjectBidRevisionDEF.Release;
  end;

  qryRevisions.Close;
  qryRevisions.Parameters.ParamByName('JobID').Value := FJobID;
  qryRevisions.Open;

  tvRevisions.DataController.Search.Locate(tvRevisionsID.Index, sBidRevisionID);
end;

procedure TfrmProjectBidHistory.tvRevisionsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmProjectBidHistory.tvRevisionsTakeOffSetGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  AText := ExtractFileName(AText);
end;

end.
