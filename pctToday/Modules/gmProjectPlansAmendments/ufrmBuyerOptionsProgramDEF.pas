unit ufrmBuyerOptionsProgramDEF;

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
  cxGrid, cxDBLookupComboBox, System.StrUtils, Vcl.Menus, Vcl.StdCtrls,
  cxButtons;

type
  TfrmBuyerOptionsProgramDEF = class(TForm)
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
    pnlArchitectural: TJvCaptionPanel;
    datBuyerOptionsProgram: TFDQuery;
    dsBuyerOptionsProgram: TDataSource;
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
    qryPlans: TFDQuery;
    dsPlans: TDataSource;
    tvPlans: TcxGridDBTableView;
    lvPlans: TcxGridLevel;
    grdPlans: TcxGrid;
    tvPlansID: TcxGridDBColumn;
    tvPlansProjectID: TcxGridDBColumn;
    tvPlansPlanID: TcxGridDBColumn;
    tvPlansBuyerOptionsProgramID: TcxGridDBColumn;
    tvPlansRevision: TcxGridDBColumn;
    tvPlansNotes: TcxGridDBColumn;
    tvPlansLoggedBy: TcxGridDBColumn;
    tvPlansLoggedDate: TcxGridDBColumn;
    tvPlansPlan: TcxGridDBColumn;
    qryNextRevision: TFDQuery;
    tvPlansSortOrder: TcxGridDBColumn;
    tvPlansPCOStatus: TcxGridDBColumn;
    tvPlansStatusNotes: TcxGridDBColumn;
    datChangelog: TFDQuery;
    dsChangelog: TDataSource;
    qryPCOStatus: TFDQuery;
    dsPCOStatus: TDataSource;
    cxStyleRepository1: TcxStyleRepository;
    styApproved: TcxStyle;
    styRequested: TcxStyle;
    styComplete: TcxStyle;
    JvCaptionPanel1: TJvCaptionPanel;
    grdChangelog: TcxGrid;
    tvChangelog: TcxGridDBTableView;
    tvChangelogID: TcxGridDBColumn;
    tvChangelogContractAmendmentID: TcxGridDBColumn;
    tvChangelogPCOStatusID: TcxGridDBColumn;
    tvChangelogNotes: TcxGridDBColumn;
    tvChangelogLoggedBy: TcxGridDBColumn;
    tvChangelogLoggedDate: TcxGridDBColumn;
    lvChangelog: TcxGridLevel;
    btnNew: TcxButton;
    procedure datBuyerOptionsProgramNewRecord(DataSet: TDataSet);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datBuyerOptionsProgramBeforePost(DataSet: TDataSet);
    procedure datBuyerOptionsProgramAfterPost(DataSet: TDataSet);
    procedure tvPlansEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPlansDblClick(Sender: TObject);
    procedure datChangelogNewRecord(DataSet: TDataSet);
    procedure tvChangelogPCOStatusIDStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvChangelogCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvChangelogColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvChangelogCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvChangelogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvChangelogEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvChangelogKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure datChangelogAfterPost(DataSet: TDataSet);
  private
    FBuyerOptionsProgramID: integer;
    FUserID: String;
    FProjectID: integer;
    function AlreadyExists(const aProjectID, aRevision: integer): boolean;
    function GetNextRevision(const aProjectID: integer): integer;
    { Private declarations }
  public
    { Public declarations }
    property BuyerOptionsProgramID: integer read FBuyerOptionsProgramID write FBuyerOptionsProgramID;
    property ProjectID: integer read FProjectID write FProjectID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmBuyerOptionsProgramDEF: TfrmBuyerOptionsProgramDEF;

implementation

{$R *.dfm}

uses udmProjectPlansAmendments, ufrmChangeLogPCOStatus;

procedure TfrmBuyerOptionsProgramDEF.acCancelExecute(Sender: TObject);
begin
  datBuyerOptionsProgram.Cancel;
  datChangelog.Cancel;
end;

procedure TfrmBuyerOptionsProgramDEF.acNewExecute(Sender: TObject);
begin
  if datBuyerOptionsProgram.State in [dsEdit, dsInsert] then datBuyerOptionsProgram.Post;
  if datChangelog.State in [dsEdit, dsInsert] then datChangelog.Post;
  datBuyerOptionsProgram.Insert;
end;

procedure TfrmBuyerOptionsProgramDEF.acSaveExecute(Sender: TObject);
begin
  if datBuyerOptionsProgram.State in [dsEdit, dsInsert] then datBuyerOptionsProgram.Post;
  if datChangelog.State in [dsEdit, dsInsert] then datChangelog.Post;
end;

procedure TfrmBuyerOptionsProgramDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datBuyerOptionsProgram.Active and (datBuyerOptionsProgram.State in [dsEdit, dsInsert])) or
     (datChangelog.Active and (datChangelog.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

function TfrmBuyerOptionsProgramDEF.AlreadyExists(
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

procedure TfrmBuyerOptionsProgramDEF.datBuyerOptionsProgramAfterPost(DataSet: TDataSet);
begin
  FBuyerOptionsProgramID := DataSet.FieldByName('ID').AsInteger;
  cmdAdd.ParamByName('ProjectID').AsInteger := DataSet.FieldByName('ProjectID').AsInteger;
  cmdAdd.ParamByName('BuyerOptionsProgramID').AsInteger := FBuyerOptionsProgramID;
  cmdAdd.ParamByName('UserID').AsString := FUserID;
  cmdAdd.Execute();

  if datBuyerOptionsProgram.RecordCount = 1 then
  begin
    qryPlans.Close;
    qryPlans.ParamByName('BuyerOptionsProgramID').AsInteger := FBuyerOptionsProgramID;
    qryPlans.Open();
  end;
end;

procedure TfrmBuyerOptionsProgramDEF.datBuyerOptionsProgramBeforePost(DataSet: TDataSet);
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

procedure TfrmBuyerOptionsProgramDEF.datBuyerOptionsProgramNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('ProjectID').AsInteger := FProjectID;
  DataSet.FieldByName('Revision').AsInteger := GetNextRevision(FProjectID);
end;

procedure TfrmBuyerOptionsProgramDEF.datChangelogAfterPost(DataSet: TDataSet);
begin
  datBuyerOptionsProgram.Edit;
  datBuyerOptionsProgram.FieldByName('PCOStatusID').AsInteger := DataSet.FieldByName('PCOStatusID').AsInteger;
  datBuyerOptionsProgram.Post;
end;

procedure TfrmBuyerOptionsProgramDEF.datChangelogNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('BuyerOptionsProgramID').AsInteger := FBuyerOptionsProgramID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmBuyerOptionsProgramDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datBuyerOptionsProgram.State in dsEditModes) or (datChangelog.State in dsEditModes) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datBuyerOptionsProgram.State in [dsEdit, dsInsert] then datBuyerOptionsProgram.Post;
      if datChangelog.State in [dsEdit, dsInsert] then datChangelog.Post;
    end
    else
    begin
      datBuyerOptionsProgram.Cancel;
      datChangelog.Cancel;
    end;
  end;
end;

procedure TfrmBuyerOptionsProgramDEF.FormShow(Sender: TObject);
begin
  qryPCOStatus.Close;
  qryPCOStatus.Open();

  datChangelog.Close;
  datChangelog.ParamByName('BuyerOptionsProgramID').AsInteger := FBuyerOptionsProgramID;
  datChangelog.Open();

  datBuyerOptionsProgram.Close;
  datBuyerOptionsProgram.ParamByName('BuyerOptionsProgramID').AsInteger := FBuyerOptionsProgramID;
  datBuyerOptionsProgram.Open();

  if datBuyerOptionsProgram.RecordCount = 1 then
  begin
    qryPlans.Close;
    qryPlans.ParamByName('BuyerOptionsProgramID').AsInteger := FBuyerOptionsProgramID;
    qryPlans.Open();
  end;
end;

function TfrmBuyerOptionsProgramDEF.GetNextRevision(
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

procedure TfrmBuyerOptionsProgramDEF.tvChangelogCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
   (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmBuyerOptionsProgramDEF.tvChangelogColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmBuyerOptionsProgramDEF.tvChangelogCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmBuyerOptionsProgramDEF.tvChangelogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;

  if ((tvChangeLog.Controller.FocusedRowIndex = -1) and
      ((AItem = tvChangeLogPCOStatusID) or
       (AItem = tvChangeLogNotes))) then
      AAllow := True;
end;

procedure TfrmBuyerOptionsProgramDEF.tvChangelogEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmBuyerOptionsProgramDEF.tvChangelogKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if tvChangeLog.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmBuyerOptionsProgramDEF.tvChangelogPCOStatusIDStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  var cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if ContainsText(cellValue, '6') then aStyle := styRequested
  else
  if ContainsText(cellValue, '1') then aStyle := styApproved
  else
  if ContainsText(cellValue, '5') then aStyle := styComplete
end;

procedure TfrmBuyerOptionsProgramDEF.tvPlansDblClick(Sender: TObject);
var
  iRecordID: integer;
  sID, sPlan, sPlanID: String;
  frmChangeLogPCOStatus: TfrmChangeLogPCOStatus;
begin
  if tvPlans.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crHourGlass;
  iRecordID := tvPlans.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvPlans.DataController.GetValue(iRecordID, tvPlansID.Index));
  sPlanID := VarToStr(tvPlans.DataController.GetValue(iRecordID, tvPlansPlanID.Index));
  sPlan := VarToStr(tvPlans.DataController.GetValue(iRecordID, tvPlansPlan.Index));

  frmChangeLogPCOStatus := TfrmChangeLogPCOStatus.Create(self);
  try
    frmChangeLogPCOStatus.Category := 'Buyer Options';
    frmChangeLogPCOStatus.ID := StrToIntDef(sID,0);
    frmChangeLogPCOStatus.UserID := FUserID;
    frmChangeLogPCOStatus.PlanID := StrToIntDef(sPlanID,0);
    frmChangeLogPCOStatus.Plan := sPlan;
    frmChangeLogPCOStatus.ShowModal;
  finally
    frmChangeLogPCOStatus.Release;
    qryPlans.Close;
    qryPlans.ParamByName('BuyerOptionsProgramID').AsInteger := FBuyerOptionsProgramID;
    qryPlans.Open();
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmBuyerOptionsProgramDEF.tvPlansEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
