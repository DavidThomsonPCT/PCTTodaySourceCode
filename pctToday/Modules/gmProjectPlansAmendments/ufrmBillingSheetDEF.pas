unit ufrmBillingSheetDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, Vcl.ComCtrls, Vcl.ToolWin,
  Vcl.ExtCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxGraphics, dxUIAClasses, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxCurrencyEdit, cxDBEdit, cxMemo,
  cxMaskEdit, cxDropDownEdit, cxCalendar, cxTextEdit, cxLabel, System.UITypes,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid;

type
  TfrmBillingSheetDEF = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlArchitectural: TJvCaptionPanel;
    datBillingSheet: TFDQuery;
    dsBillingSheet: TDataSource;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    edtLoggedBy: TcxDBTextEdit;
    edtLoggedDate: TcxDBDateEdit;
    mComments: TcxDBMemo;
    edtRevision: TcxDBCurrencyEdit;
    qryAlreadyExists: TFDQuery;
    cmdAdd: TFDCommand;
    pnlPlanNotes: TJvCaptionPanel;
    datPlans: TFDQuery;
    dsPlans: TDataSource;
    tvPlans: TcxGridDBTableView;
    lvPlans: TcxGridLevel;
    grdPlans: TcxGrid;
    tvPlansID: TcxGridDBColumn;
    tvPlansProjectID: TcxGridDBColumn;
    tvPlansPlanID: TcxGridDBColumn;
    tvPlansArchitecturalID: TcxGridDBColumn;
    tvPlansRevision: TcxGridDBColumn;
    tvPlansNotes: TcxGridDBColumn;
    tvPlansLoggedBy: TcxGridDBColumn;
    tvPlansLoggedDate: TcxGridDBColumn;
    tvPlansPlan: TcxGridDBColumn;
    qryNextRevision: TFDQuery;
    procedure datBillingSheetNewRecord(DataSet: TDataSet);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datBillingSheetBeforePost(DataSet: TDataSet);
    procedure datBillingSheetAfterPost(DataSet: TDataSet);
    procedure tvPlansDblClick(Sender: TObject);
    procedure tvPlansEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    FBillingSheetID: integer;
    FUserID: String;
    FProjectID: integer;
    function AlreadyExists(const aProjectID, aRevision: integer): boolean;
    function GetNextRevision(const aProjectID: integer): integer;
    { Private declarations }
  public
    { Public declarations }
    property BillingSheetID: integer read FBillingSheetID write FBillingSheetID;
    property ProjectID: integer read FProjectID write FProjectID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmBillingSheetDEF: TfrmBillingSheetDEF;

implementation

{$R *.dfm}

uses udmProjectPlansAmendments, ufrmPlanDEF;

procedure TfrmBillingSheetDEF.acCancelExecute(Sender: TObject);
begin
  datBillingSheet.Cancel;
  datPlans.Cancel;
end;

procedure TfrmBillingSheetDEF.acNewExecute(Sender: TObject);
begin
  if datBillingSheet.State in [dsEdit, dsInsert] then datBillingSheet.Post;
  if datPlans.State in [dsEdit, dsInsert] then datPlans.Post;
  datBillingSheet.Insert;
end;

procedure TfrmBillingSheetDEF.acSaveExecute(Sender: TObject);
begin
  if datBillingSheet.State in [dsEdit, dsInsert] then datBillingSheet.Post;
  if datPlans.State in [dsEdit, dsInsert] then datPlans.Post;
end;

procedure TfrmBillingSheetDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datBillingSheet.Active and (datBillingSheet.State in [dsEdit, dsInsert])) or
     (datPlans.Active and (datPlans.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

function TfrmBillingSheetDEF.AlreadyExists(
  const aProjectID, aRevision: integer): boolean;
begin
  Result := False;
  qryAlreadyExists.Close;
  qryAlreadyExists.ParamByName('ProjectID').AsInteger := aProjectID;
  qryAlreadyExists.ParamByName('Revision').AsInteger := aRevision;
  qryAlreadyExists.Open();
  if (qryAlreadyExists.RecordCount = 1) then
  begin
    Result := qryAlreadyExists.FieldByName('RevisionCount').AsInteger > 0
  end;
  qryAlreadyExists.Close;
end;

procedure TfrmBillingSheetDEF.datBillingSheetAfterPost(DataSet: TDataSet);
begin
  FBillingSheetID := DataSet.FieldByName('ID').AsInteger;
  cmdAdd.ParamByName('ProjectID').AsInteger := DataSet.FieldByName('ProjectID').AsInteger;
  cmdAdd.ParamByName('BillingSheetID').AsInteger := FBillingSheetID;
  cmdAdd.ParamByName('UserID').AsString := FUserID;
  cmdAdd.Execute();

  if datBillingSheet.RecordCount = 1 then
  begin
    datPlans.Close;
    datPlans.ParamByName('BillingSheetID').AsInteger := FBillingSheetID;
    datPlans.Open();
  end;
end;

procedure TfrmBillingSheetDEF.datBillingSheetBeforePost(DataSet: TDataSet);
begin
  if (DataSet.FieldByName('ID').AsInteger < 1) and
       (AlreadyExists(FProjectID, DataSet.FieldByName('Revision').AsInteger)) then
  begin
    MessageDlg('Revision already exists.', mtError, [mbOK], 0);
    Abort;
  end;

  if Length(DataSet.FieldByName('Comments').AsString) = 0 then
  begin
    MessageDlg('Please enter a Comment.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmBillingSheetDEF.datBillingSheetNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('ProjectID').AsInteger := FProjectID;
  DataSet.FieldByName('Revision').AsInteger := GetNextRevision(FProjectID);
end;

procedure TfrmBillingSheetDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datBillingSheet.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datBillingSheet.Post
    else
      datBillingSheet.Cancel;
  end;
end;

procedure TfrmBillingSheetDEF.FormShow(Sender: TObject);
begin
  datBillingSheet.Close;
  datBillingSheet.ParamByName('BillingSheetID').AsInteger := FBillingSheetID;
  datBillingSheet.Open();

  if datBillingSheet.RecordCount = 1 then
  begin
    datPlans.Close;
    datPlans.ParamByName('BillingSheetID').AsInteger := FBillingSheetID;
    datPlans.Open();
  end;
end;

function TfrmBillingSheetDEF.GetNextRevision(
  const aProjectID: integer): integer;
begin
  Result := -1;
  qryNextRevision.Close;
  qryNextRevision.ParamByName('ProjectID').AsInteger := aProjectID;
  qryNextRevision.Open();
  if qryNextRevision.RecordCount = 1 then
  begin
    Result := qryNextRevision.FieldByName('MaxRevision').AsInteger +1;
  end;
  qryNextRevision.Close;
end;

procedure TfrmBillingSheetDEF.tvPlansDblClick(Sender: TObject);
var
  iRecordID: integer;
  sPlanID: String;
  frmPlanDEF: TfrmPlanDEF;
begin
  if tvPlans.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crHourGlass;
  iRecordID := tvPlans.Controller.SelectedRecords[0].RecordIndex;
  sPlanID := VarToStr(tvPlans.DataController.GetValue(iRecordID, tvPlansPlanID.Index));

  frmPlanDEF := TfrmPlanDEF.Create(self);
  try
    frmPlanDEF.ProjectID := FProjectID;
    frmPlanDEF.PlanID := StrTointDef(sPlanID,0);
    frmPlanDEF.UserID := FUserID;
    frmPlanDEF.ShowModal;
  finally
    frmPlanDEF.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmBillingSheetDEF.tvPlansEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := True;
  if AItem = tvPlansPlan then AAllow := False;
end;

end.
