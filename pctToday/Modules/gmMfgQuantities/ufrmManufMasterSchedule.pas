unit ufrmManufMasterSchedule;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxTextEdit, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls, cxGridCustomView,
  cxGrid, dxPSCore, dxPScxCommon, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton,
  ToolWin, cxDBLookupComboBox, cxDropDownEdit, cxPC, cxCurrencyEdit,
  cxCalendar, DateUtils, cxGridExportLink, cxGridCustomPopupMenu,
  cxGridPopupMenu, cxMemo, ADODB, cxLookAndFeels, cxLookAndFeelPainters,
  cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers;

type
  TfrmManufMasterSchedule = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    grd: TcxGrid;
    lv: TcxGridLevel;
    tv: TcxGridDBTableView;
    cxGridPopupMenu1: TcxGridPopupMenu;
    SaveDialog1: TSaveDialog;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    qryManufMasterSchedule: TADOQuery;
    dsManufMasterSchedule: TDataSource;
    tvMaster_Schedule_ID: TcxGridDBColumn;
    tvColumn: TcxGridDBColumn;
    tvCaption: TcxGridDBColumn;
    tvStartRange: TcxGridDBColumn;
    tvDaily_Start_Range_Adj: TcxGridDBColumn;
    tvShop_Hours: TcxGridDBColumn;
    tvRunning_Late_Adj: TcxGridDBColumn;
    tvAdj_Schedule_Start_Range: TcxGridDBColumn;
    tvAdj_Schedule_End_Range: TcxGridDBColumn;
    tvRunning_Late: TcxGridDBColumn;
    JvMainMenu1: TJvMainMenu;
    mitmReports: TMenuItem;
    askChangeLogReport1: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvMouseDown(Sender: TObject;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure tvCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure btnPostClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure tvCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure tvDblClick(Sender: TObject);
    procedure askChangeLogReport1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sLaborID,sSortDept,sSortTask,sWorkCell,sDepartment,sTaskGroup,sTaskType,sTTUnit,sTTHour,sBLHour,sStartRange,sEndRange,sLateRange,sJobQty,sFinishQty,sTaskCaption, sTaskCode,
    sTaskSplit,sConstType,sQtyID,sFinishComplete,sUnitType,sCompletedType, sWorkgroup, sSchedField, sSchedVar : String;
  end;

var
  frmManufMasterSchedule: TfrmManufMasterSchedule;

implementation
uses udmMfgQuantities, ufrmLaborRates, uGasBinder, ufrmAddNewLaborRate,
  ufrmManufMasterScheduleChangeLog, ufrmManufMasterScheduleChangeLogReport;

{$R *.dfm}

procedure TfrmManufMasterSchedule.askChangeLogReport1Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    if frmManufMasterScheduleChangeLogReport = nil then
    Application.CreateForm(TfrmManufMasterScheduleChangeLogReport, frmManufMasterScheduleChangeLogReport);
    frmManufMasterScheduleChangeLogReport.ShowModal;
  finally
    FreeAndNil(frmManufMasterScheduleChangeLogReport);
  end;
  Screen.Cursor := crArrow;
end;

procedure TfrmManufMasterSchedule.btnCancelClick(Sender: TObject);
begin
  inherited;
  qryManufMasterSchedule.Cancel;
end;

procedure TfrmManufMasterSchedule.btnPostClick(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;
  if qryManufMasterSchedule.State IN [dsInsert, dsEdit] then qryManufMasterSchedule.Post;
   btnPost.Enabled := False;
  btnCancel.Enabled := False;
end;

procedure TfrmManufMasterSchedule.FormCreate(Sender: TObject);
begin
  FormRev := '1.0';
  inherited;

end;

procedure TfrmManufMasterSchedule.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;
  with qryManufMasterSchedule do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Manuf_Master_Schedule_Columns_View ');
    Open;
  end;
end;

procedure TfrmManufMasterSchedule.tvCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmManufMasterSchedule.tvColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmManufMasterSchedule.tvCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmManufMasterSchedule.tvDblClick(Sender: TObject);
begin
  Screen.Cursor := crSQLWait;

  try
    if frmAddNewLaborRate = nil then
      Application.CreateForm(TfrmManufMasterScheduleChangeLog, frmManufMasterScheduleChangeLog);

    frmManufMasterScheduleChangeLog.MasterScheduleID :=
      qryManufMasterSchedule.FieldByName('Master_Schedule_ID').AsInteger;

    frmManufMasterScheduleChangeLog.ShowModal;
  finally
    FreeAndNil(frmManufMasterScheduleChangeLog);
    qryManufMasterSchedule.Close;
    qryManufMasterSchedule.Open;

//    PCTRefreshButton1.Click;
  end;
  Screen.Cursor := crArrow;
end;

procedure TfrmManufMasterSchedule.tvEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
    Abort;
end;

procedure TfrmManufMasterSchedule.tvKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if tv.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmManufMasterSchedule.tvMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  if tv.Controller.FocusedRowIndex = -1 then begin

    btnPost.Enabled := True;
    btnCancel.Enabled := True;
  end;
end;

end.
