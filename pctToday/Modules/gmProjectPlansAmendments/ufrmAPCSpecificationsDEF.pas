unit ufrmAPCSpecificationsDEF;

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
  TfrmAPCSpecificationsDEF = class(TForm)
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
    datAPCSpecifications: TFDQuery;
    dsAPCSpecifications: TDataSource;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    edtLoggedBy: TcxDBTextEdit;
    edtLoggedDate: TcxDBDateEdit;
    mComments: TcxDBMemo;
    edtRevision: TcxDBCurrencyEdit;
    qryRevisionAlreadyExists: TFDQuery;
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
    tvPlansAPCSpecificationsID: TcxGridDBColumn;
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
    procedure datAPCSpecificationsNewRecord(DataSet: TDataSet);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datAPCSpecificationsBeforePost(DataSet: TDataSet);
    procedure datAPCSpecificationsAfterPost(DataSet: TDataSet);
    procedure tvPlansEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPlansDblClick(Sender: TObject);
    procedure datChangelogNewRecord(DataSet: TDataSet);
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
    procedure tvChangelogPCOStatusIDStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure datChangelogAfterPost(DataSet: TDataSet);
  private
    FAPCSpecificationsID: integer;
    FUserID: String;
    FProjectID: integer;
    function AlreadyExists(const aProjectID, aRevision: integer): boolean;
    function GetNextRevision(const aProjectID: integer): integer;
    { Private declarations }
  public
    { Public declarations }
    property APCSpecificationsID: integer read FAPCSpecificationsID write FAPCSpecificationsID;
    property ProjectID: integer read FProjectID write FProjectID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmAPCSpecificationsDEF: TfrmAPCSpecificationsDEF;

implementation

{$R *.dfm}

uses udmProjectPlansAmendments, ufrmChangeLogPCOStatus;

procedure TfrmAPCSpecificationsDEF.acCancelExecute(Sender: TObject);
begin
  datAPCSpecifications.Cancel;
  datChangelog.Cancel;
end;

procedure TfrmAPCSpecificationsDEF.acNewExecute(Sender: TObject);
begin
  if datAPCSpecifications.State in [dsEdit, dsInsert] then datAPCSpecifications.Post;
  if datChangelog.State in [dsEdit, dsInsert] then datChangelog.Post;
  datAPCSpecifications.Insert;
end;

procedure TfrmAPCSpecificationsDEF.acSaveExecute(Sender: TObject);
begin
  if datAPCSpecifications.State in [dsEdit, dsInsert] then datAPCSpecifications.Post;
  if datChangelog.State in [dsEdit, dsInsert] then datChangelog.Post;
end;

procedure TfrmAPCSpecificationsDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datAPCSpecifications.Active and (datAPCSpecifications.State in [dsEdit, dsInsert])) or
     (datChangelog.Active and (datChangelog.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

function TfrmAPCSpecificationsDEF.AlreadyExists(
  const aProjectID, aRevision: integer): boolean;
begin
  Result := False;
  qryRevisionAlreadyExists.Close;
  qryRevisionAlreadyExists.ParamByName('ProjectID').AsInteger := aProjectID;
  qryRevisionAlreadyExists.ParamByName('Revision').AsInteger := aRevision;
  qryRevisionAlreadyExists.Open();
  if (qryRevisionAlreadyExists.RecordCount = 1) then
  begin
    Result := qryRevisionAlreadyExists.FieldByName('RevisionCount').AsInteger > 0
  end;
  qryRevisionAlreadyExists.Close;
end;

procedure TfrmAPCSpecificationsDEF.datAPCSpecificationsAfterPost(DataSet: TDataSet);
begin
  FAPCSpecificationsID := DataSet.FieldByName('ID').AsInteger;
  cmdAdd.ParamByName('ProjectID').AsInteger := DataSet.FieldByName('ProjectID').AsInteger;
  cmdAdd.ParamByName('APCSpecificationsID').AsInteger := FAPCSpecificationsID;
  cmdAdd.ParamByName('UserID').AsString := FUserID;
  cmdAdd.Execute();

  if datAPCSpecifications.RecordCount = 1 then
  begin
    qryPlans.Close;
    qryPlans.ParamByName('APCSpecificationsID').AsInteger := FAPCSpecificationsID;
    qryPlans.Open();
  end;
end;

procedure TfrmAPCSpecificationsDEF.datAPCSpecificationsBeforePost(DataSet: TDataSet);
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

procedure TfrmAPCSpecificationsDEF.datAPCSpecificationsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('ProjectID').AsInteger := FProjectID;
  DataSet.FieldByName('Revision').AsInteger := GetNextRevision(FProjectID);
end;

procedure TfrmAPCSpecificationsDEF.datChangelogAfterPost(DataSet: TDataSet);
begin
  datAPCSpecifications.Edit;
  datAPCSpecifications.FieldByName('PCOStatusID').AsInteger := DataSet.FieldByName('PCOStatusID').AsInteger;
  datAPCSpecifications.Post;
end;

procedure TfrmAPCSpecificationsDEF.datChangelogNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('APCSpecificationsID').AsInteger := FAPCSpecificationsID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmAPCSpecificationsDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datAPCSpecifications.State in dsEditModes) or (datChangelog.State in dsEditModes) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datAPCSpecifications.State in [dsEdit, dsInsert] then datAPCSpecifications.Post;
      if datChangelog.State in [dsEdit, dsInsert] then datChangelog.Post;
    end
    else
    begin
      datAPCSpecifications.Cancel;
      datChangelog.Cancel;
    end;
  end;
end;

procedure TfrmAPCSpecificationsDEF.FormShow(Sender: TObject);
begin
  qryPCOStatus.Close;
  qryPCOStatus.Open();

  datChangelog.Close;
  datChangelog.ParamByName('APCSpecificationsID').AsInteger := FAPCSpecificationsID;
  datChangelog.Open();

  datAPCSpecifications.Close;
  datAPCSpecifications.ParamByName('APCSpecificationsID').AsInteger := FAPCSpecificationsID;
  datAPCSpecifications.Open();

  if datAPCSpecifications.RecordCount = 1 then
  begin
    qryPlans.Close;
    qryPlans.ParamByName('APCSpecificationsID').AsInteger := FAPCSpecificationsID;
    qryPlans.Open();
  end;
end;

function TfrmAPCSpecificationsDEF.GetNextRevision(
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

procedure TfrmAPCSpecificationsDEF.tvChangelogCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
   (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmAPCSpecificationsDEF.tvChangelogColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmAPCSpecificationsDEF.tvChangelogCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmAPCSpecificationsDEF.tvChangelogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;

  if ((tvChangeLog.Controller.FocusedRowIndex = -1) and
      ((AItem = tvChangeLogPCOStatusID) or
       (AItem = tvChangeLogNotes))) then
      AAllow := True;
end;

procedure TfrmAPCSpecificationsDEF.tvChangelogEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmAPCSpecificationsDEF.tvChangelogKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if tvChangeLog.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmAPCSpecificationsDEF.tvChangelogPCOStatusIDStylesGetContentStyle(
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

procedure TfrmAPCSpecificationsDEF.tvPlansDblClick(Sender: TObject);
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
    frmChangeLogPCOStatus.Category := 'APC Specifications';
    frmChangeLogPCOStatus.ID := StrToIntDef(sID,0);
    frmChangeLogPCOStatus.UserID := FUserID;
    frmChangeLogPCOStatus.PlanID := StrToIntDef(sPlanID,0);
    frmChangeLogPCOStatus.Plan := sPlan;
    frmChangeLogPCOStatus.ShowModal;
  finally
    frmChangeLogPCOStatus.Release;
    qryPlans.Close;
    qryPlans.ParamByName('APCSpecificationsID').AsInteger := FAPCSpecificationsID;
    qryPlans.Open();
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmAPCSpecificationsDEF.tvPlansEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
