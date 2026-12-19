unit ufrmMerchandisingDrawingsDEF;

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
  TfrmMerchandisingDrawingsDEF = class(TForm)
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
    datMerchandisingDrawings: TFDQuery;
    dsMerchandisingDrawings: TDataSource;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    edtLoggedBy: TcxDBTextEdit;
    edtLoggedDate: TcxDBDateEdit;
    mComments: TcxDBMemo;
    edtVersion: TcxDBCurrencyEdit;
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
    tvPlansMerchandisingDrawingsID: TcxGridDBColumn;
    tvPlansVersion: TcxGridDBColumn;
    tvPlansNotes: TcxGridDBColumn;
    tvPlansLoggedBy: TcxGridDBColumn;
    tvPlansLoggedDate: TcxGridDBColumn;
    tvPlansPlan: TcxGridDBColumn;
    qryNextVersion: TFDQuery;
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
    procedure datMerchandisingDrawingsNewRecord(DataSet: TDataSet);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datMerchandisingDrawingsBeforePost(DataSet: TDataSet);
    procedure datMerchandisingDrawingsAfterPost(DataSet: TDataSet);
    procedure tvPlansEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPlansDblClick(Sender: TObject);
    procedure tvChangelogPCOStatusIDStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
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
    procedure datChangelogAfterPost(DataSet: TDataSet);
  private
    FMerchandisingDrawingsID: integer;
    FUserID: String;
    FProjectID: integer;
    function AlreadyExists(const aProjectID, aVersion: integer): boolean;
    function GetNextVersion(const aProjectID: integer): integer;
    { Private declarations }
  public
    { Public declarations }
    property MerchandisingDrawingsID: integer read FMerchandisingDrawingsID write FMerchandisingDrawingsID;
    property ProjectID: integer read FProjectID write FProjectID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmMerchandisingDrawingsDEF: TfrmMerchandisingDrawingsDEF;

implementation

{$R *.dfm}

uses udmProjectPlansAmendments, ufrmChangeLogPCOStatus;

procedure TfrmMerchandisingDrawingsDEF.acCancelExecute(Sender: TObject);
begin
  datMerchandisingDrawings.Cancel;
  datChangelog.Cancel;
end;

procedure TfrmMerchandisingDrawingsDEF.acNewExecute(Sender: TObject);
begin
  if datMerchandisingDrawings.State in [dsEdit, dsInsert] then datMerchandisingDrawings.Post;
  if datChangelog.State in [dsEdit, dsInsert] then datChangelog.Post;

  datMerchandisingDrawings.Insert;
end;

procedure TfrmMerchandisingDrawingsDEF.acSaveExecute(Sender: TObject);
begin
  if datMerchandisingDrawings.State in [dsEdit, dsInsert] then datMerchandisingDrawings.Post;
  if datChangelog.State in [dsEdit, dsInsert] then datChangelog.Post;
end;

procedure TfrmMerchandisingDrawingsDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datMerchandisingDrawings.Active and (datMerchandisingDrawings.State in [dsEdit, dsInsert])) or
     (datChangelog.Active and (datChangelog.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

function TfrmMerchandisingDrawingsDEF.AlreadyExists(
  const aProjectID, aVersion: integer): boolean;
begin
  Result := False;
  qryAlreadyExists.Close;
  qryAlreadyExists.ParamByName('ProjectID').AsInteger := aProjectID;
  qryAlreadyExists.ParamByName('Version').AsInteger := aVersion;
  qryAlreadyExists.Open();
  if (qryAlreadyExists.RecordCount = 1) then
  begin
    Result := qryAlreadyExists.FieldByName('VersionCount').AsInteger > 0
  end;
  qryAlreadyExists.Close;
end;

procedure TfrmMerchandisingDrawingsDEF.datChangelogAfterPost(DataSet: TDataSet);
begin
  datMerchandisingDrawings.Edit;
  datMerchandisingDrawings.FieldByName('PCOStatusID').AsInteger := DataSet.FieldByName('PCOStatusID').AsInteger;
  datMerchandisingDrawings.Post;
end;

procedure TfrmMerchandisingDrawingsDEF.datChangelogNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('MerchandisingDrawingsID').AsInteger := FMerchandisingDrawingsID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmMerchandisingDrawingsDEF.datMerchandisingDrawingsAfterPost(DataSet: TDataSet);
begin
  FMerchandisingDrawingsID := DataSet.FieldByName('ID').AsInteger;
  cmdAdd.ParamByName('ProjectID').AsInteger := DataSet.FieldByName('ProjectID').AsInteger;
  cmdAdd.ParamByName('MerchandisingDrawingsID').AsInteger := FMerchandisingDrawingsID;
  cmdAdd.ParamByName('UserID').AsString := FUserID;
  cmdAdd.Execute();

  if datMerchandisingDrawings.RecordCount = 1 then
  begin
    qryPlans.Close;
    qryPlans.ParamByName('MerchandisingDrawingsID').AsInteger := FMerchandisingDrawingsID;
    qryPlans.Open();
  end;
end;

procedure TfrmMerchandisingDrawingsDEF.datMerchandisingDrawingsBeforePost(DataSet: TDataSet);
begin
  if (DataSet.FieldByName('ID').AsInteger < 1) and
       (AlreadyExists(FProjectID, DataSet.FieldByName('Version').AsInteger)) then
  begin
    MessageDlg('Version already exists.', mtError, [mbOK], 0);
    Abort;
  end;

  if Length(DataSet.FieldByName('Comments').AsString) = 0 then
  begin
    MessageDlg('Please enter a Comment.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmMerchandisingDrawingsDEF.datMerchandisingDrawingsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('ProjectID').AsInteger := FProjectID;
  DataSet.FieldByName('Version').AsInteger := GetNextVersion(FProjectID);
end;

procedure TfrmMerchandisingDrawingsDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datMerchandisingDrawings.State in dsEditModes) or (datChangelog.State in dsEditModes) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datMerchandisingDrawings.State in [dsEdit, dsInsert] then datMerchandisingDrawings.Post;
      if datChangelog.State in [dsEdit, dsInsert] then datChangelog.Post;
    end
    else
    begin
      datMerchandisingDrawings.Cancel;
      datChangelog.Cancel;
    end;
  end;
end;

procedure TfrmMerchandisingDrawingsDEF.FormShow(Sender: TObject);
begin
  qryPCOStatus.Close;
  qryPCOStatus.Open();

  datChangelog.Close;
  datChangelog.ParamByName('MerchandisingDrawingsID').AsInteger := FMerchandisingDrawingsID;
  datChangelog.Open();

  datMerchandisingDrawings.Close;
  datMerchandisingDrawings.ParamByName('MerchandisingDrawingsID').AsInteger := FMerchandisingDrawingsID;
  datMerchandisingDrawings.Open();

  qryPlans.Close;
  if datMerchandisingDrawings.RecordCount = 1 then
  begin
    qryPlans.ParamByName('MerchandisingDrawingsID').AsInteger := FMerchandisingDrawingsID;
    qryPlans.Open();
  end;
end;

function TfrmMerchandisingDrawingsDEF.GetNextVersion(
  const aProjectID: integer): integer;
begin
  Result := -1;
  qryNextVersion.Close;
  qryNextVersion.ParamByName('ProjectID').AsInteger := aProjectID;
  qryNextVersion.Open();
  if qryNextVersion.RecordCount = 1 then
  begin
    Result := qryNextVersion.FieldByName('MaxVersion').AsInteger +1;
  end;
  qryNextVersion.Close;
end;

procedure TfrmMerchandisingDrawingsDEF.tvChangelogCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
   (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmMerchandisingDrawingsDEF.tvChangelogColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmMerchandisingDrawingsDEF.tvChangelogCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmMerchandisingDrawingsDEF.tvChangelogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;

  if ((tvChangeLog.Controller.FocusedRowIndex = -1) and
      ((AItem = tvChangeLogPCOStatusID) or
       (AItem = tvChangeLogNotes))) then
      AAllow := True;
end;

procedure TfrmMerchandisingDrawingsDEF.tvChangelogEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmMerchandisingDrawingsDEF.tvChangelogKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if tvChangeLog.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmMerchandisingDrawingsDEF.tvChangelogPCOStatusIDStylesGetContentStyle(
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

procedure TfrmMerchandisingDrawingsDEF.tvPlansDblClick(Sender: TObject);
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
    frmChangeLogPCOStatus.Category := 'Merchandising Drawings';
    frmChangeLogPCOStatus.ID := StrToIntDef(sID,0);
    frmChangeLogPCOStatus.UserID := FUserID;
    frmChangeLogPCOStatus.PlanID := StrToIntDef(sPlanID,0);
    frmChangeLogPCOStatus.Plan := sPlan;
    frmChangeLogPCOStatus.ShowModal;
  finally
    frmChangeLogPCOStatus.Release;
    qryPlans.Close;
    qryPlans.ParamByName('MerchandisingDrawingsID').AsInteger := FMerchandisingDrawingsID;
    qryPlans.Open();
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmMerchandisingDrawingsDEF.tvPlansEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
