unit ufrmMaintenance;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, PCTExpandAll,
  PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid,
  PCTRefreshButton, ToolWin, dxSkinsCore, dxSkinscxPCPainter, cxControls, cxPC,
  cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit,
  DB, cxDBData, cxTextEdit, cxCalendar, cxMemo, cxDropDownEdit, cxCurrencyEdit,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, System.StrUtils,
  cxGridLevel, cxGridBandedTableView, cxGridDBBandedTableView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, dxPSContainerLnk, cxImage, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxScrollbarAnnotations, dxBarBuiltInMenu,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, Data.Win.ADODB;

type
  TfrmMaintenance = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton4: TToolButton;
    grdEquipment: TcxGrid;
    tvEquipment: TcxGridDBTableView;
    lvEquipment: TcxGridLevel;
    PCTSecureGridPopUp: TcxGridPopupMenu;
    tvEquipmentID: TcxGridDBColumn;
    tvEquipmentName: TcxGridDBColumn;
    tvEquipmentDept: TcxGridDBColumn;
    btnAddNew: TToolButton;
    ToolButton6: TToolButton;
    JvMainMenu1: TJvMainMenu;
    mitmReports: TMenuItem;
    EmployeeTraining1: TMenuItem;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    tvEquipmentTotalTime: TcxGridDBColumn;
    tvEquipmentRequestCount: TcxGridDBColumn;
    tvRequests: TcxGridDBTableView;
    tvRequestsID: TcxGridDBColumn;
    tvRequestsDept: TcxGridDBColumn;
    tvRequestsEquipment: TcxGridDBColumn;
    tvRequestsEquipID: TcxGridDBColumn;
    tvRequestsRequestedBy: TcxGridDBColumn;
    tvRequestsRequestedDate: TcxGridDBColumn;
    tvRequestsComments: TcxGridDBColumn;
    tvRequestsStage: TcxGridDBColumn;
    tvRequestsTotalTime: TcxGridDBColumn;
    tvRequestsPriority: TcxGridDBColumn;
    tvRequestsStageDate: TcxGridDBColumn;
    tvRequestsNextFollowUp: TcxGridDBColumn;
    MaintenanceRequests1: TMenuItem;
    tvEquipmentTotalCount: TcxGridDBColumn;
    tvEquipmentAssetTag: TcxGridDBColumn;
    tvEquipmentStatus: TcxGridDBColumn;
    tvEquipmentImage: TcxGridDBColumn;
    tvEquipmentImagePath: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    qryEquipment: TADODataSet;
    dsEquipment: TDataSource;
    qryRequests: TADODataSet;
    dsRequests: TDataSource;
    lvRequest: TcxGridLevel;
    lvSchedule: TcxGridLevel;
    tvSchedule: TcxGridDBTableView;
    qrySchedule: TADODataSet;
    dsSchedule: TDataSource;
    tvScheduleID: TcxGridDBColumn;
    tvScheduleEquipmentID: TcxGridDBColumn;
    tvScheduleFrequency: TcxGridDBColumn;
    tvScheduleTask: TcxGridDBColumn;
    tvScheduleScheduledDate: TcxGridDBColumn;
    tvScheduleStartDate: TcxGridDBColumn;
    tvScheduleCompleteDate: TcxGridDBColumn;
    tvScheduleCompleteBy: TcxGridDBColumn;
    tvScheduleTimeTaken: TcxGridDBColumn;
    tvScheduleNotes: TcxGridDBColumn;
    tvScheduleComments: TcxGridDBColumn;
    tvScheduleLoggedBy: TcxGridDBColumn;
    tvScheduleLoggedDate: TcxGridDBColumn;
    tvScheduleDept: TcxGridDBColumn;
    tvScheduleName: TcxGridDBColumn;
    tvEquipmentTasks: TcxGridDBColumn;
    tvScheduleStatus: TcxGridDBColumn;
    procedure tvEquipmentCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvEquipmentDblClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnAddNewClick(Sender: TObject);
    procedure EmployeeTraining1Click(Sender: TObject);
    procedure tvRequestsDblClick(Sender: TObject);
    procedure tvRequestsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure MaintenanceRequests1Click(Sender: TObject);
    procedure LoadPictures(ADataController: TcxCustomDataController;
      AFileNameColumnIndex, APictureColumnIndex: Integer);
    procedure UpdateRecordPicture(ADataController: TcxCustomDataController;
      ARecordIndex, AFileNameColumnIndex, APictureColumnIndex: Integer);
    procedure UpdateRecordPictureByFileName(ADataController: TcxCustomDataController;
      AFileName: string; ARecordIndex, APictureColumnIndex: Integer);
    procedure tvEquipmentStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvRequestsPriorityStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure grdEquipmentActiveTabChanged(Sender: TcxCustomGrid;
      ALevel: TcxGridLevel);
    procedure tvScheduleDblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    FEquipID: integer;
    sRequestID, sEquipmentID : String;
  end;

var
  frmMaintenance: TfrmMaintenance;

implementation

uses udmMaintenance, ufrmMaintReport, uGasbinder, uGridOperations, ufrmMaintForm,
    ufrmMaintAddItem, ufrmMaintRequestHistory, ufrmRequestReport;

{$R *.dfm}

procedure TfrmMaintenance.btnAddNewClick(Sender: TObject);
var
  frmMaintAddItem: TfrmMaintAddItem;
begin
  inherited;
  var iNewID: integer := 0;
  Screen.Cursor := crSQLWait;
  frmMaintAddItem := TfrmMaintAddItem.Create(Self);
  try
    frmMaintAddItem.ShowModal;
    iNewID := frmMaintAddItem.MaintenanceID;
  finally
    frmMaintAddItem.Release;

    PCTExpandAll1.Click;
    PCTRefreshButton1.Click;

    tvEquipment.DataController.DataSet.Locate('ID', IntToStr(iNewID),[]);
  end;

  Screen.Cursor := crDefault;
end;

procedure TfrmMaintenance.LoadPictures(ADataController: TcxCustomDataController;
  AFileNameColumnIndex, APictureColumnIndex: Integer);
var
  I: Integer;
begin
  ADataController.BeginUpdate;
  try
    for I := 0 to ADataController.RecordCount - 1 do
    begin
      if VarIsNull(ADataController.Values[I, AFileNameColumnIndex]) then
      else
        UpdateRecordPicture(ADataController, I, AFileNameColumnIndex,
          APictureColumnIndex);
    end;
  finally
    ADataController.EndUpdate;
  end;
end;

procedure TfrmMaintenance.UpdateRecordPicture(ADataController: TcxCustomDataController;
  ARecordIndex, AFileNameColumnIndex, APictureColumnIndex: Integer);
begin
  UpdateRecordPictureByFileName(ADataController,
    ADataController.Values[ARecordIndex, AFileNameColumnIndex],
    ARecordIndex, APictureColumnIndex);
end;

procedure TfrmMaintenance.UpdateRecordPictureByFileName(ADataController: TcxCustomDataController;
  AFileName: string; ARecordIndex, APictureColumnIndex: Integer);
var
  AValue: AnsiString;
  APicture: TPicture;
  sAppServer: String;
begin
  sAppServer := gasBinder.sAppServerName;
  AFileName := '\\'+sAppServer+'\Manufacturing Share\Equipment Photos\'+AFileName + '.jpg';
  if FileExists(aFileName) then
  begin
    APicture := TPicture.Create;
    try
      APicture.LoadFromFile(AFileName);
      SavePicture(APicture, AValue);
    finally
      FreeAndNil(APicture);
    end;
  end
  else
    AValue := '';
  ADataController.Values[ARecordIndex, APictureColumnIndex] := AValue;
end;

procedure TfrmMaintenance.EmployeeTraining1Click(Sender: TObject);
var
  frmMaintReport: TfrmMaintReport;
begin
  inherited;
  frmMaintReport := TfrmMaintReport.Create(Self);
  try
    frmMaintReport.ShowModal;
  finally
    frmMaintReport.Release;
  end;
end;

procedure TfrmMaintenance.FormCreate(Sender: TObject);
begin
  FormRev := '1.2q';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmMaintenance.FormShow(Sender: TObject);
begin
  inherited;

  with tvEquipment.DataController.Filter do
  begin
    Clear;
    Root.AddItem(tvEquipmentStatus,foNotEqual,'Terminated','Terminated');
    Active := True;
  end;

  with tvRequests.DataController.Filter do
  begin
    Clear;
    Root.BoolOperatorKind := fboAND;
    Root.AddItem(tvRequestsStage, foNotEqual, '5 - Request Complete', '5 - Request Complete');
    Root.AddItem(tvRequestsEquipment, foNotEqual, 'Admin', 'Admin');
    Active := True;
  end;

  with tvSchedule.DataController.Filter do
  begin
    Clear;
    Root.AddItem(tvScheduleCompleteDate, foEqual, Null, 'Open');
    Root.AddItem(tvScheduleStatus, foNotEqual, 'Terminated', 'Terminated');
    Root.AddItem(tvScheduleStatus, foNotEqual, 'Out of Service', 'Out of Service');
    Active := True;
  end;

  SaveGridToRegistry(tvEquipment);
  SaveGridToRegistry(tvRequests);
  SaveGridToRegistry(tvSchedule);

  btnAddNew.Visible := True;
  ToolButton6.Visible := True;
  qryEquipment.Close;
  qryEquipment.Open;
end;

procedure TfrmMaintenance.grdEquipmentActiveTabChanged(Sender: TcxCustomGrid;
  ALevel: TcxGridLevel);
begin
  inherited;
  Toolbar1.SetFocus;

  Screen.Cursor := crHourglass;
  if ALevel = lvEquipment then
  begin
    btnAddNew.Visible := True;
    ToolButton6.Visible := True;
    qryEquipment.Close;
    qryEquipment.Open;
  end
  else
  if ALevel = lvRequest then
  begin
    btnAddNew.Visible := False;
    ToolButton6.Visible := False;
    qryRequests.Close;
    qryRequests.Open;
  end
  else
  if ALevel = lvSchedule then
  begin
    btnAddNew.Visible := False;
    ToolButton6.Visible := False;
    qrySchedule.Close;
    qrySchedule.Open;
  end;
    PCTExpandAll1.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmMaintenance.tvEquipmentCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmMaintenance.tvEquipmentDblClick(Sender: TObject);
var
  iRecordID : Integer;
  frmMaintRequestHistory: TfrmMaintRequestHistory;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  if tvEquipment.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvEquipment.Controller.SelectedRecords[0].RecordIndex;
  FEquipID  := StrToIntDef(VarToStr(tvEquipment.DataController.GetValue(iRecordID, tvEquipmentID.Index)),0);

  frmMaintRequestHistory :=  TfrmMaintRequestHistory.Create(Self);
  try
    frmMaintRequestHistory.EquipID  := self.FEquipID;
    frmMaintRequestHistory.UserID := gasBinder.UserID;
    frmMaintRequestHistory.ShowModal;
  finally
    frmMaintRequestHistory.Release;
    PCTRefreshButton1.Click;
    tvEquipment.DataController.DataSet.Locate('ID', IntToStr(FEquipID),[]);
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmMaintenance.tvEquipmentStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (ARecord.Values[tvEquipmentStatus.Index] = 'In Production') then AStyle := dmMaintenance.styGreen;
  if (ARecord.Values[tvEquipmentStatus.Index] = 'Needs Service') then AStyle := dmMaintenance.styOrange;
  if (ARecord.Values[tvEquipmentStatus.Index] = 'Out of Service') then AStyle := dmMaintenance.styRed;
end;

procedure TfrmMaintenance.tvRequestsDblClick(Sender: TObject);
var
  iRecordID, iRequestID : Integer;
  frmMaintForm: TfrmMaintForm;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmMaintForm := TfrmMaintForm.Create(Self);
  try
    iRecordID   := tvRequests.Controller.SelectedRecords[0].RecordIndex;
    iRequestID  := StrToIntDef(VarToStr(tvRequests.DataController.GetValue(iRecordID, tvRequestsID.Index)),0);
    FEquipID    := StrToIntDef(VarToStr(tvRequests.DataController.GetValue(iRecordID, tvRequestsEquipID.Index)),0);

    frmMaintForm.RequestID := iRequestID;
    frmMaintForm.EquipID := FEquipID;
    frmMaintForm.UserID := gasBinder.UserID;
    frmMaintForm.ShowModal;
  finally
    frmMaintForm.Release;

    qryRequests.Close;
    qryRequests.Open;
    PCTExpandAll1.Click;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmMaintenance.tvRequestsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if AItem = tvRequestsPriority then AAllow := True else AAllow := False;
end;

procedure TfrmMaintenance.tvRequestsPriorityStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Priorty: String;
begin
  inherited;
  Priorty := VarToStr((ARecord.Values[Aitem.Index]));
  if (ContainsText(Priorty, 'High')) then aStyle := dmMaintenance.styHigh;
  if (ContainsText(Priorty, 'Med')) then aStyle := dmMaintenance.styMed;
  if (ContainsText(Priorty, 'Low')) then aStyle := dmMaintenance.styLow;
end;

procedure TfrmMaintenance.tvScheduleDblClick(Sender: TObject);
var
  iRecordID, iEquipID : Integer;
  frmMaintRequestHistory: TfrmMaintRequestHistory;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  if tvSchedule.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvSchedule.Controller.SelectedRecords[0].RecordIndex;
  iEquipID  := StrToIntDef(VarToStr(tvSchedule.DataController.GetValue(iRecordID, tvScheduleEquipmentID.Index)),0);

  frmMaintRequestHistory :=  TfrmMaintRequestHistory.Create(Self);
  try
    frmMaintRequestHistory.EquipID  := iEquipID;
    frmMaintRequestHistory.UserID := gasBinder.UserID;
    frmMaintRequestHistory.ShowModal;
  finally
    frmMaintRequestHistory.Release;
    PCTRefreshButton1.Click;
    tvSchedule.DataController.DataSet.Locate('ID', IntToStr(iEquipID),[]);
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmMaintenance.MaintenanceRequests1Click(Sender: TObject);
var
  frmRequestReport: TfrmRequestReport;
begin
  inherited;
  frmRequestReport := TfrmRequestReport.Create(Self);
  try
    frmRequestReport.ShowModal;
  finally
    frmRequestReport.Release;
  end;
end;

end.
