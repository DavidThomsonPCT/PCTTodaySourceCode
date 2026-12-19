unit ufrmManufMasterScheduleChangeLog;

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
  cxGridPopupMenu, cxMemo, ADODB, ActnList, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPScxDBEditorLnks, dxPSTextLnk;

type
  TfrmManufMasterScheduleChangeLog = class(TPCTSecureForm)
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
    qryChangeLogManufMasterSchedule: TADOQuery;
    dsChangeLogManufMasterSchedule: TDataSource;
    tvID: TcxGridDBColumn;
    tvMaster_Schedule_ID: TcxGridDBColumn;
    tvColumn: TcxGridDBColumn;
    tvCaption: TcxGridDBColumn;
    tvStartRange: TcxGridDBColumn;
    tvRunning_Late_Adj: TcxGridDBColumn;
    tvComments: TcxGridDBColumn;
    qryManufMasterScheduleColumnsView: TADOQuery;
    qryUpdate: TADOQuery;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure qryChangeLogManufMasterScheduleNewRecord(DataSet: TDataSet);
    procedure tvEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnPostClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure tvMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure tvKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure tvEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
  private
    FMasterScheduleID: integer;
    procedure SetMasterScheduleID(const Value: integer);
    procedure PostRecord;
    { Private declarations }
  public
    { Public declarations }
    sLaborID,sSortDept,sSortTask,sWorkCell,sDepartment,sTaskGroup,sTaskType,sTTUnit,sTTHour,sBLHour,sStartRange,sEndRange,sLateRange,sJobQty,sFinishQty,sTaskCaption, sTaskCode,
    sTaskSplit,sConstType,sQtyID,sFinishComplete,sUnitType,sCompletedType, sWorkgroup, sSchedField, sSchedVar : String;
    property MasterScheduleID: integer read FMasterScheduleID write SetMasterScheduleID;
  end;

var
  frmManufMasterScheduleChangeLog: TfrmManufMasterScheduleChangeLog;

implementation
uses udmMfgQuantities, ufrmLaborRates, uGasBinder;

{$R *.dfm}

procedure TfrmManufMasterScheduleChangeLog.btnCancelClick(Sender: TObject);
begin
  inherited;
  qryChangeLogManufMasterSchedule.Cancel;
end;

procedure TfrmManufMasterScheduleChangeLog.btnPostClick(Sender: TObject);
begin
  inherited;
  if qryChangeLogManufMasterSchedule.State in [dsEdit, dsInsert] then PostRecord;
  btnPost.Enabled := False;
  btnCancel.Enabled := False;
end;

procedure TfrmManufMasterScheduleChangeLog.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if qryChangeLogManufMasterSchedule.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?',
            mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      PostRecord
    else
      qryChangeLogManufMasterSchedule.Cancel;
  end;
end;

procedure TfrmManufMasterScheduleChangeLog.FormCreate(Sender: TObject);
begin
  FormRev := '1.0e';
  inherited;
end;

procedure TfrmManufMasterScheduleChangeLog.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;
  qryChangeLogManufMasterSchedule.Close;
  qryChangeLogManufMasterSchedule.Parameters[0].Value := MasterScheduleID;
  qryChangeLogManufMasterSchedule.Open;

  qryManufMasterScheduleColumnsView.Close;
  qryManufMasterScheduleColumnsView.Parameters[0].Value := MasterScheduleID;
  qryManufMasterScheduleColumnsView.Open;

  qryChangeLogManufMasterSchedule.Insert;

  qryChangeLogManufMasterSchedule.FieldByName('Master_Schedule_ID').AsFloat :=
    qryManufMasterScheduleColumnsView.FieldByName('Master_Schedule_ID').AsFloat;

  qryChangeLogManufMasterSchedule.FieldByName('Column').AsFloat :=
    qryManufMasterScheduleColumnsView.FieldByName('Column').AsFloat;

  qryChangeLogManufMasterSchedule.FieldByName('Caption').AsString :=
    qryManufMasterScheduleColumnsView.FieldByName('Caption').AsString;

  qryChangeLogManufMasterSchedule.FieldByName('StartRange').AsFloat :=
    qryManufMasterScheduleColumnsView.FieldByName('StartRange').AsFloat;

  qryChangeLogManufMasterSchedule.FieldByName('Running_Late_Adj').AsFloat :=
    qryManufMasterScheduleColumnsView.FieldByName('Running_Late_Adj').AsFloat;

  qryManufMasterScheduleColumnsView.Close;

end;

procedure TfrmManufMasterScheduleChangeLog.PostRecord;
begin
  if qryChangeLogManufMasterSchedule.State in [dsEdit, dsInsert] then qryChangeLogManufMasterSchedule.Post;
  qryUpdate.Close;
  qryUpdate.Parameters[0].Value := MasterScheduleID;
  qryUpdate.ExecSQL;
end;

procedure TfrmManufMasterScheduleChangeLog.qryChangeLogManufMasterScheduleNewRecord(
  DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldValues['Last_Changed_Date'] := Now;
  DataSet.FieldValues['Last_Changed_By']:= gasBinder.UserID;
end;

procedure TfrmManufMasterScheduleChangeLog.SetMasterScheduleID(
  const Value: integer);
begin
  FMasterScheduleID := Value;
end;

procedure TfrmManufMasterScheduleChangeLog.tvCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmManufMasterScheduleChangeLog.tvColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmManufMasterScheduleChangeLog.tvCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmManufMasterScheduleChangeLog.tvEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if tv.Controller.FocusedRowIndex = -1 then  AAllow := True else AAllow := False;
end;

procedure TfrmManufMasterScheduleChangeLog.tvEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
    Abort;
end;

procedure TfrmManufMasterScheduleChangeLog.tvKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if tv.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmManufMasterScheduleChangeLog.tvMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  if tv.Controller.FocusedRowIndex = -1 then begin

  btnPost.Enabled := True;
  btnCancel.Enabled := True;
  end;
end;

end.
