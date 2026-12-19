unit ufrmMasterCabinetFileDEF;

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
  cxButtons, cxHyperLinkEdit;

type
  TfrmMasterCabinetFileDEF = class(TForm)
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
    datMasterCabinetFile: TFDQuery;
    dsMasterCabinetFile: TDataSource;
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
    tvPlansMasterCabinetFileID: TcxGridDBColumn;
    tvPlansPlan: TcxGridDBColumn;
    qryNextVersion: TFDQuery;
    tvPlansSortOrder: TcxGridDBColumn;
    qryPCOStatus: TFDQuery;
    dsPCOStatus: TDataSource;
    cxStyleRepository1: TcxStyleRepository;
    styApproved: TcxStyle;
    styRequested: TcxStyle;
    styComplete: TcxStyle;
    JvCaptionPanel1: TJvCaptionPanel;
    btnNew: TcxButton;
    tvMaster: TcxGridDBTableView;
    lvMaster: TcxGridLevel;
    grdMaster: TcxGrid;
    tvMasterID: TcxGridDBColumn;
    tvMasterProjectID: TcxGridDBColumn;
    tvMasterVersion: TcxGridDBColumn;
    tvMasterPCOStatusID: TcxGridDBColumn;
    tvMasterBaseDrawings: TcxGridDBColumn;
    tvMasterMerchandisingDrawings: TcxGridDBColumn;
    tvMasterReverseDrawings: TcxGridDBColumn;
    datMasterCabinetFileID: TFDAutoIncField;
    datMasterCabinetFileProjectID: TIntegerField;
    datMasterCabinetFileVersion: TIntegerField;
    datMasterCabinetFileComments: TStringField;
    datMasterCabinetFileLoggedDate: TSQLTimeStampField;
    datMasterCabinetFileLoggedBy: TStringField;
    datMasterCabinetFilePCOStatusID: TIntegerField;
    datMasterCabinetFileBaseDrawingsStatusID: TIntegerField;
    datMasterCabinetFileReverseDrawingsStatusID: TIntegerField;
    datMasterCabinetFileBaseDrawings: TStringField;
    datMasterCabinetFileMerchandisingDrawings: TStringField;
    datMasterCabinetFileReverseDrawings: TStringField;
    datMasterCabinetFileOverallStatus: TStringField;
    tvPlansOverallStatus: TcxGridDBColumn;
    tvPlansBaseDrawingsStatus: TcxGridDBColumn;
    tvPlansMerchandisingDrawingsStatus: TcxGridDBColumn;
    tvPlansReverseDrawingsStatus: TcxGridDBColumn;
    datMasterCabinetFileMerchDrawingsStatusID: TIntegerField;
    cxLabel5: TcxLabel;
    edtMasterFileLink: TcxDBHyperLinkEdit;
    procedure datMasterCabinetFileNewRecord(DataSet: TDataSet);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datMasterCabinetFileBeforePost(DataSet: TDataSet);
    procedure datMasterCabinetFileAfterPost(DataSet: TDataSet);
    procedure tvPlansEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure datChangelogNewRecord(DataSet: TDataSet);
    procedure tvChangelogCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvChangelogColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvChangelogCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datChangelogAfterPost(DataSet: TDataSet);
    procedure tvMasterPCOStatusIDStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvMasterEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvMasterCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvPlansCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
  private
    FMasterCabinetFileID: integer;
    FUserID: String;
    FProjectID: integer;
    function AlreadyExists(const aProjectID, aVersion: integer): boolean;
    function GetNextVersion(const aProjectID: integer): integer;
    { Private declarations }
  public
    { Public declarations }
    property MasterCabinetFileID: integer read FMasterCabinetFileID write FMasterCabinetFileID;
    property ProjectID: integer read FProjectID write FProjectID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmMasterCabinetFileDEF: TfrmMasterCabinetFileDEF;

implementation

{$R *.dfm}

uses udmProjectPlansAmendments, ufrmChangeLogMasterCabinetFilesStatus, ufrmChangeLogMCFPlansStatus;

procedure TfrmMasterCabinetFileDEF.acCancelExecute(Sender: TObject);
begin
  datMasterCabinetFile.Cancel;
end;

procedure TfrmMasterCabinetFileDEF.acNewExecute(Sender: TObject);
begin
  if datMasterCabinetFile.State in [dsEdit, dsInsert] then datMasterCabinetFile.Post;
  datMasterCabinetFile.Insert;
end;

procedure TfrmMasterCabinetFileDEF.acSaveExecute(Sender: TObject);
begin
  if datMasterCabinetFile.State in [dsEdit, dsInsert] then datMasterCabinetFile.Post;
end;

procedure TfrmMasterCabinetFileDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datMasterCabinetFile.Active and (datMasterCabinetFile.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

function TfrmMasterCabinetFileDEF.AlreadyExists(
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

procedure TfrmMasterCabinetFileDEF.datChangelogAfterPost(DataSet: TDataSet);
begin
  datMasterCabinetFile.Edit;
  datMasterCabinetFile.FieldByName('PCOStatusID').AsInteger := DataSet.FieldByName('PCOStatusID').AsInteger;
  datMasterCabinetFile.Post;
end;

procedure TfrmMasterCabinetFileDEF.datChangelogNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('MasterCabinetFileID').AsInteger := FMasterCabinetFileID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmMasterCabinetFileDEF.datMasterCabinetFileAfterPost(DataSet: TDataSet);
begin
  FMasterCabinetFileID := DataSet.FieldByName('ID').AsInteger;
  cmdAdd.ParamByName('ProjectID').AsInteger := DataSet.FieldByName('ProjectID').AsInteger;
  cmdAdd.ParamByName('MasterCabinetFileID').AsInteger := FMasterCabinetFileID;
  cmdAdd.ParamByName('UserID').AsString := FUserID;
  cmdAdd.Execute();

  if datMasterCabinetFile.RecordCount = 1 then
  begin
    qryPlans.Close;
    qryPlans.ParamByName('MasterCabinetFileID').AsInteger := FMasterCabinetFileID;
    qryPlans.Open();
  end;
end;

procedure TfrmMasterCabinetFileDEF.datMasterCabinetFileBeforePost(DataSet: TDataSet);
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

procedure TfrmMasterCabinetFileDEF.datMasterCabinetFileNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('ProjectID').AsInteger := FProjectID;
  DataSet.FieldByName('Version').AsInteger := GetNextVersion(FProjectID);
end;

procedure TfrmMasterCabinetFileDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datMasterCabinetFile.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datMasterCabinetFile.State in [dsEdit, dsInsert] then datMasterCabinetFile.Post;
    end
    else
    begin
      datMasterCabinetFile.Cancel;
    end;
  end;
end;

procedure TfrmMasterCabinetFileDEF.FormShow(Sender: TObject);
begin
  qryPCOStatus.Close;
  qryPCOStatus.Open();

  datMasterCabinetFile.Close;
  datMasterCabinetFile.ParamByName('MasterCabinetFileID').AsInteger := FMasterCabinetFileID;
  datMasterCabinetFile.Open();

  if datMasterCabinetFile.RecordCount = 1 then
  begin
    qryPlans.Close;
    qryPlans.ParamByName('MasterCabinetFileID').AsInteger := FMasterCabinetFileID;
    qryPlans.Open();
  end;
end;

function TfrmMasterCabinetFileDEF.GetNextVersion(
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

procedure TfrmMasterCabinetFileDEF.tvChangelogCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
   (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmMasterCabinetFileDEF.tvChangelogColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmMasterCabinetFileDEF.tvChangelogCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmMasterCabinetFileDEF.tvMasterCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID: integer;
  sMasterCabinetFileID, sProjectID: String;
  frmChangeLogMasterCabinetFilesStatus: TfrmChangeLogMasterCabinetFilesStatus;
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
begin
  if tvMaster.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crHourGlass;
  APoint := GetMouseCursorPos;
  APoint := Sender.Site.ScreenToClient((APoint));
  AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);

  if AHitTest is TcxGridRecordHitTest then
  begin
    AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;

    iRecordID := tvMaster.Controller.SelectedRecords[0].RecordIndex;
    sMasterCabinetFileID := VarToStr(tvMaster.DataController.GetValue(iRecordID, tvMasterID.Index));
    sProjectID := VarToStr(tvMaster.DataController.GetValue(iRecordID, tvMasterProjectID.Index));

    var sCategory := '';
    if AColumn.DataBinding.FieldName = 'OverallStatus' then sCategory := 'Overall'
    else
    if AColumn.DataBinding.FieldName = 'BaseDrawings' then sCategory := 'BaseDrawings'
    else
    if AColumn.DataBinding.FieldName = 'MerchandisingDrawings' then sCategory := 'MerchandisingDrawings'
    else
    if AColumn.DataBinding.FieldName = 'ReverseDrawings' then sCategory := 'ReverseDrawings';

    frmChangeLogMasterCabinetFilesStatus := TfrmChangeLogMasterCabinetFilesStatus.Create(self);
    try
      frmChangeLogMasterCabinetFilesStatus.Category := sCategory;
      frmChangeLogMasterCabinetFilesStatus.MasterCabinetFileID := StrToIntDef(sMasterCabinetFileID,0);
      frmChangeLogMasterCabinetFilesStatus.ProjectID := StrToIntDef(sProjectID,0);
      frmChangeLogMasterCabinetFilesStatus.UserID := FUserID;
      frmChangeLogMasterCabinetFilesStatus.ShowModal;
    finally
      frmChangeLogMasterCabinetFilesStatus.Release;
      datMasterCabinetFile.Close;
      datMasterCabinetFile.ParamByName('MasterCabinetFileID').AsInteger := FMasterCabinetFileID;
      datMasterCabinetFile.Open();
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmMasterCabinetFileDEF.tvMasterEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmMasterCabinetFileDEF.tvMasterPCOStatusIDStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  var cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if ContainsText(cellValue, 'Req') then aStyle := styRequested
  else
  if ContainsText(cellValue, 'Appr') then aStyle := styApproved
  else
  if ContainsText(cellValue, 'Comp') then aStyle := styComplete
end;

procedure TfrmMasterCabinetFileDEF.tvPlansCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID: integer;
  sPlansMasterCabinetFileID, sProjectID, sPlan, sPlanID: String;
  frmChangeLogMCFPlansStatus: TfrmChangeLogMCFPlansStatus;
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
begin
  if tvPlans.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crHourGlass;
  APoint := GetMouseCursorPos;
  APoint := Sender.Site.ScreenToClient((APoint));
  AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);

  if AHitTest is TcxGridRecordHitTest then
  begin
    AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;

    iRecordID := tvPlans.Controller.SelectedRecords[0].RecordIndex;
    sPlansMasterCabinetFileID := VarToStr(tvPlans.DataController.GetValue(iRecordID, tvPlansID.Index));
    sProjectID := VarToStr(tvPlans.DataController.GetValue(iRecordID, tvPlansProjectID.Index));
    sPlanID := VarToStr(tvPlans.DataController.GetValue(iRecordID, tvPlansPlanID.Index));
    sPlan := VarToStr(tvPlans.DataController.GetValue(iRecordID, tvPlansPlan.Index));

    var sCategory := '';
    if AColumn.DataBinding.FieldName = 'OverallStatus' then sCategory := 'Overall'
    else
    if AColumn.DataBinding.FieldName = 'BaseDrawingsStatus' then sCategory := 'BaseDrawings'
    else
    if AColumn.DataBinding.FieldName = 'MerchandisingDrawingsStatus' then sCategory := 'MerchandisingDrawings'
    else
    if AColumn.DataBinding.FieldName = 'ReverseDrawingsStatus' then sCategory := 'ReverseDrawings'
    else
    exit;

    Screen.Cursor := crSQLWait;

    frmChangeLogMCFPlansStatus := TfrmChangeLogMCFPlansStatus.Create(self);
    try
      frmChangeLogMCFPlansStatus.Category := sCategory;
      frmChangeLogMCFPlansStatus.PlansMasterCabinetFileID := StrToIntDef(sPlansMasterCabinetFileID,0);
      frmChangeLogMCFPlansStatus.ProjectID := StrToIntDef(sProjectID,0);
      frmChangeLogMCFPlansStatus.UserID := FUserID;
      frmChangeLogMCFPlansStatus.PlanID := StrToIntDef(sPlanID,0);
      frmChangeLogMCFPlansStatus.Plan := sPlan;
      frmChangeLogMCFPlansStatus.ShowModal;
    finally
      frmChangeLogMCFPlansStatus.Release;
      qryPlans.Close;
      qryPlans.ParamByName('MasterCabinetFileID').AsInteger := FMasterCabinetFileID;
      qryPlans.Open();
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmMasterCabinetFileDEF.tvPlansEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
   AAllow := False;
end;

end.
