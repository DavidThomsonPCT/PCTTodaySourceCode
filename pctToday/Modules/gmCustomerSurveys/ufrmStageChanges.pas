unit ufrmStageChanges;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, Menus, JvMenus, JvComponentBase, JvSystemPopup,
  ComCtrls, JvExControls, JvGradient, ToolWin, ufrmCustSurvey,
  cxGridDBTableView, DB, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, cxDBEdit, cxGraphics,
  cxMemo, cxHyperLinkEdit, cxLabel, cxGrid, cxCurrencyEdit, JvSearchFiles,
  cxDBLabel, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, StdCtrls,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxDBData,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxClasses,
  cxGridCustomView, ExtCtrls, dxSkinsCore, dxSkinscxPCPainter, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Vcl.AppEvnts, Data.Win.ADODB, System.Actions, Vcl.ActnList;

type
  TfrmStageChanges = class(TPCTSecureForm)
    tlbrButtons: TToolBar;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    Separator1: TToolButton;
    Panel1: TPanel;
    grdStages: TcxGrid;
    tvStages: TcxGridDBTableView;
    tvStagesID: TcxGridDBColumn;
    tvStagesJobNumber: TcxGridDBColumn;
    tvStagesStage: TcxGridDBColumn;
    tvStagesDate: TcxGridDBColumn;
    tvStagesUserName: TcxGridDBColumn;
    tvStagesComments: TcxGridDBColumn;
    tvStagesJobID: TcxGridDBColumn;
    lvStages: TcxGridLevel;
    datSurveyStageChanges: TADODataSet;
    dsSurveyStageChanges: TDataSource;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    procedure FormShow(Sender: TObject);
    procedure tvStagesKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvStagesCanFocusRecord(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      var AAllow: Boolean);
    procedure tvStagesColumnHeaderClick(
      Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure tvStagesCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure tvStagesEditKeyDown(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
      AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
    procedure tvStagesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datSurveyStageChangesNewRecord(DataSet: TDataSet);
    procedure datSurveyStageChangesBeforePost(DataSet: TDataSet);
    procedure datSurveyStageChangesAfterPost(DataSet: TDataSet);
  private
    { Private declarations }
    bDataBaseHasBeenUpdated,
    bPostSuccessfull: Boolean;
    sSurveyID: String;
    FJobID: integer;
    FMailDate: TDateTime;
    FCurrentStage: integer;
    FJobNum: integer;
    FUserID: String;
    procedure SetJobID(const Value: integer);
    procedure SetMailDate(const Value: TDateTime);
    procedure SetCurrentStage(const Value: integer);
    procedure SetJobNum(const Value: integer);
    procedure SetUserID(const Value: String);
  public
    { Public declarations }
    SentView: TcxGridDBTableView;
    iStageSelected: Integer;
    property JobID: integer read FJobID write SetJobID;
    property JobNum: integer read FJobNum write SetJobNum;
    property MailDate: TDateTime read FMailDate write SetMailDate;
    property CurrentStage: integer read FCurrentStage write SetCurrentStage;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmStageChanges: TfrmStageChanges;

implementation

uses udmCustomerSurveys;

{$R *.dfm}

procedure TfrmStageChanges.acCancelExecute(Sender: TObject);
begin
  inherited;
  datSurveyStageChanges.Cancel;
end;

procedure TfrmStageChanges.acSaveExecute(Sender: TObject);
begin
  inherited;
  if datSurveyStageChanges.State in [dsEdit, dsInsert] then datSurveyStageChanges.Post;
end;

procedure TfrmStageChanges.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled :=
    datSurveyStageChanges.Active and (datSurveyStageChanges.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmStageChanges.datSurveyStageChangesAfterPost(DataSet: TDataSet);
begin
  inherited;
  FMailDate := DataSet.FieldByName('Date').AsDateTime;
  FCurrentStage := DataSet.FieldByName('Stage').AsInteger;
end;

procedure TfrmStageChanges.datSurveyStageChangesBeforePost(DataSet: TDataSet);
begin
  inherited;
  if DataSet.FieldByName('Stage').IsNull then
  begin
    MessageDlg('Please enter a current stage before posting a new stage record.', mtError, [mbOK], 0);
    Abort;
  end;

  if DataSet.FieldByName('Date').IsNull then
  begin
    MessageDlg('Please enter a date for this stage before posting a new stage record.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmStageChanges.datSurveyStageChangesNewRecord(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('JobNumber').AsInteger := FJobNum;
  DataSet.FieldByName('UserName').AsString := FUserID;
end;

procedure TfrmStageChanges.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if datSurveyStageChanges.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datSurveyStageChanges.Post
    else
      datSurveyStageChanges.Cancel;
  end;
end;

procedure TfrmStageChanges.FormCreate(Sender: TObject);
begin
  FormRev:= '4.9b';
  inherited;
end;

procedure TfrmStageChanges.FormShow(Sender: TObject);
begin
  inherited;
  datSurveyStageChanges.Close;
  datSurveyStageChanges.Parameters.ParamByName('JobID').Value := FJobID;
  datSurveyStageChanges.Open;
end;

procedure TfrmStageChanges.tvStagesCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;

  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
      (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmStageChanges.tvStagesColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmStageChanges.tvStagesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmStageChanges.tvStagesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if TcxGridDBTableView(Sender).Controller.SelectedRowCount <> 0 then AAllow:= False;
end;

procedure TfrmStageChanges.tvStagesEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmStageChanges.tvStagesKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if tvStages.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmStageChanges.SetCurrentStage(const Value: integer);
begin
  FCurrentStage := Value;
end;

procedure TfrmStageChanges.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmStageChanges.SetJobNum(const Value: integer);
begin
  FJobNum := Value;
end;

procedure TfrmStageChanges.SetMailDate(const Value: TDateTime);
begin
  FMailDate := Value;
end;

procedure TfrmStageChanges.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
