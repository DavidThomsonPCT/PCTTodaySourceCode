unit ufrmCalendar;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, JvCalendar, Grids,
  cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxCalendar,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGrid, ToolWin, PCTCollapseAll,
  PCTExpandAll, PCTRefreshButton, PCTResetGrid, cxCurrencyEdit,
  cxLookAndFeelPainters, StdCtrls, cxButtons, ADODB, Spin, cxLookAndFeels,
  cxNavigator, dxDateRanges, System.UITypes, cxGridExportLink,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, Vcl.AppEvnts, dxUIAClasses, cxContainer, cxDBEdit,
  cxLabel;

type
  TfrmCalendar = class(TPCTSecureForm)
    tvCalendar: TcxGridDBTableView;
    lvCalendar: TcxGridLevel;
    grdCalendar: TcxGrid;
    tvCalendarID: TcxGridDBColumn;
    tvCalendarCalendarDays: TcxGridDBColumn;
    tvCalendarWeekDays: TcxGridDBColumn;
    tvCalendarOfficeWorkdays: TcxGridDBColumn;
    tvCalendarMfgWorkHours: TcxGridDBColumn;
    tvCalendarOrderDoors: TcxGridDBColumn;
    tvCalendarWorkorderDays: TcxGridDBColumn;
    tvCalendarStartRange: TcxGridDBColumn;
    tvCalendarEndRange: TcxGridDBColumn;
    tvCalendarAdjRange: TcxGridDBColumn;
    tvCalendarAdj_By: TcxGridDBColumn;
    tvCalendarAdj_Date: TcxGridDBColumn;
    tvCalendarEmpTaskHours: TcxGridDBColumn;
    tvCalendarMfgLF: TcxGridDBColumn;
    tvCalendarWorkdayValue: TcxGridDBColumn;
    tvCalendarCumulutiveValue: TcxGridDBColumn;
    tvCalendarDoorsDue: TcxGridDBColumn;
    tvCalendarDrawersDue: TcxGridDBColumn;
    tvCalendarCalendarWeek: TcxGridDBColumn;
    tvCalendarDailyWorkLoadInclEng: TcxGridDBColumn;
    tvCalendarCriticalHours: TcxGridDBColumn;
    tvCalendarTotalTeamMembers: TcxGridDBColumn;
    tvCalendarDailyWorkLoadExclCritical: TcxGridDBColumn;
    tvCalendarEngineeringHours: TcxGridDBColumn;
    tvCalendarHoursBehind: TcxGridDBColumn;
    tvCalendarDaysOut: TcxGridDBColumn;
    tvCalendarMfgShopHours: TcxGridDBColumn;
    tvCalendarCalcOrderDoors: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    BoldFont: TcxStyle;
    spUpdateCalendarEndRanges: TADOStoredProc;
    spUpdateMfgWorkloadSchedule: TADOStoredProc;
    Panel1: TPanel;
    ToolBar1: TToolBar;
    seperator1: TToolButton;
    btnRefresh: TPCTRefreshButton;
    btnReset: TPCTResetGrid;
    PCTCollapseAll1: TPCTCollapseAll;
    seperator2: TToolButton;
    PCTExpandAll1: TPCTExpandAll;
    seperator3: TToolButton;
    btnUpdateDailyEndRange: TcxButton;
    seperator4: TToolButton;
    btnUpdateSchedule: TcxButton;
    seperator5: TToolButton;
    gbDaysBack: TGroupBox;
    cbFiveDays: TCheckBox;
    spFreezeSchedule: TADOStoredProc;
    seDays: TSpinEdit;
    Label1: TLabel;
    spUpdateJobSchedule: TADOStoredProc;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    ChangeDooringOrderingDays1: TMenuItem;
    spUpdateDoorOrderDate: TADOStoredProc;
    updSaveSchedule: TADOCommand;
    updSaveRemaining: TADOCommand;
    btnExcel: TToolButton;
    ToolButton1: TToolButton;
    SaveDialog1: TSaveDialog;
    tvCalendarCalculatedMFGShopHours: TcxGridDBColumn;
    tvCalendarTotalBodiesAvailable: TcxGridDBColumn;
    tvCalendarCalculatedShopOutput: TcxGridDBColumn;
    tvCalendarOutputHours: TcxGridDBColumn;
    cxLabel1: TcxLabel;
    edtRemainingBaseline: TcxDBCurrencyEdit;
    tvCalendarCumulativeHoursBehind: TcxGridDBColumn;
    updTotalTeamMembers: TADOCommand;
    updCalcShopOutput: TADOCommand;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvCalendarCustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure tvCalendarDblClick(Sender: TObject);
    procedure tvCalendarEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnUpdateDailyEndRangeClick(Sender: TObject);
    procedure btnUpdateScheduleClick(Sender: TObject);
    procedure cbFiveDaysClick(Sender: TObject);
    procedure seDaysKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure SpinUp(Sender: TObject);
    procedure SpinDown(Sender: TObject);
    procedure tvCalendarStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
    procedure ChangeDooringOrderingDays1Click(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
  private
    { Private declarations }
    procedure GoDaysBack();
  public
    { Public declarations }
    sID, sNewWorkload, sMfgEnd, sMfgEnd2, sMfgEnd3, sMfgEnd4, sMfgEnd5, sThreeDays, sTwoDays, sTomorrow, sTodayHrs, sTomHrs  : String;
  end;

var
  frmCalendar: TfrmCalendar;

implementation

uses
  udmCalendar, ufrmCalendarForm, PctUserClass, uGasBinder, ufrmDoorOrderDaysOut, uGridOperations;

{$R *.dfm}

procedure TfrmCalendar.tvCalendarCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if VarToStr(((AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('OfficeWorkDays').Index]))) = 'Holiday' then
    ACanvas.Brush.Color := $00777DFF;

  if VarToStr(((AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('OfficeWorkDays').Index]))) = 'Closure' then
    ACanvas.Brush.Color := $00777DFF;

  if VarToStr(((AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('OfficeWorkDays').Index]))) = 'Weekend' then
    ACanvas.Brush.Color := clbtnFace;
end;

procedure TfrmCalendar.tvCalendarDblClick(Sender: TObject);
var
  iRecordID : integer;
  frmCalendarForm : TfrmCalendarForm;
begin
  inherited;
  if PctUser.Seclvl <> 111 then exit;
  if tvCalendar.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvCalendar.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvCalendar.DataController.GetValue(iRecordID, tvCalendarID.Index));

  frmCalendarForm := TfrmCalendarForm.Create(Self);
  try
    frmCalendarForm.ID :=  StrTointDef(sID,0);
    frmCalendarForm.ShowModal;
  finally
    frmCalendarForm.Release;
    btnRefresh.Click;
  end;
end;

procedure TfrmCalendar.tvCalendarEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmCalendar.tvCalendarStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  calDate: TcxCustomGridTableItem;
  today: string;
begin
  inherited;
  calDate := (Sender as TcxGridDBTableView).GetColumnByFieldName('CalendarDays');
  today := FormatDateTime('m/d/yyyy',Now);

  if (calDate <> nil) and
      (VarToStr(ARecord.Values[calDate.Index]) = today) then
    aStyle := dmCalendar.styBold;
end;

procedure TfrmCalendar.seDaysKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then GoDaysBack;
end;

procedure TfrmCalendar.SpinDown(Sender: TObject);
begin
  seDays.Value := seDays.Value - 1;
  GoDaysBack;
end;

procedure TfrmCalendar.SpinUp(Sender: TObject);
begin
  seDays.Value := seDays.Value + 1;
  GoDaysBack;
end;

procedure TfrmCalendar.btnExcelClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, grdCalendar, False, True, True, 'xls');
  end;
end;

procedure TfrmCalendar.btnUpdateDailyEndRangeClick(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;
  if (MessageDlg('You are about to overwrite the manufacturing workload.'+#13+#10+''+#13+#10+'Are you sure?', mtConfirmation, [mbOK, mbCancel], 0) in [mrOk]) then
  begin
    Screen.Cursor := crHourglass;

    spUpdateJobSchedule.ExecProc;

    spUpdateCalendarEndRanges.Close;
    spUpdateCalendarEndRanges.Parameters.ParamByName('@UPDATE').Value := 1;
    spUpdateCalendarEndRanges.ExecProc;
    ShowMessage('Update Completed');

    dmCalendar.qryCalendar.Close;
    dmCalendar.qryCalendar.Open;

    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmCalendar.btnUpdateScheduleClick(Sender: TObject);
var
  sDate, sBy: String;
begin
  inherited;
  Screen.Cursor := crHourglass;

  //LAST SCHEDULE UPDATE?
  with dmCalendar.qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT TOP 1 * FROM ChangeLog_MfgSchedule ORDER BY LastUpdateDate DESC ');
    Open;
    First;
    sDate := FieldValues['LastUpdateDate'];
    sBy := FieldValues['LastUpdateBy'];
  end;

  if MessageDlg('The schedule was last updated on ' +  ' '+sDate+' ' + 'by' + ' '+sBy+' ' + '. Do you want to continue?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then begin
    Screen.Cursor := crDefault;
    exit;
  end;

  try
    spUpdateMfgWorkloadSchedule.Parameters.ParamByName('@UPDATE').Value := 1;
    spUpdateMfgWorkloadSchedule.ExecProc;

    ShowMessage('Update Completed');
  finally
  end;


  //INSERT RECORD INTO CHANGELOG FOR LAST SCHEDULE DATE
//  with dmCalendar.ADOCommand1 do
//  begin
//    CommandText :=
//      'INSERT INTO ChangeLog_MfgSchedule (LastUpdateDate, LastUpdateBy, TotalTeamMembers) '+
//        ' VALUES('''+DateTimeToStr(Now)+''', '''+gasBinder.UserID+''', '''+dmCalendar.qryCalendar.FieldByName('TotalTeamMembers').AsString+')';
//    Execute;
//  end;

  with dmCalendar.ADOCommand1 do
  begin
    CommandText :=
      'INSERT INTO ChangeLog_MfgSchedule (LastUpdateDate, LastUpdateBy) '+
        ' VALUES('''+DateTimeToStr(Now)+''', '''+gasBinder.UserID+''')';
    Execute;
  end;

  try
    updSaveSchedule.Execute;
  except on E: Exception do
  end;

  try
    updSaveRemaining.Execute;
  except on E: Exception do
  end;

  dmCalendar.qryCalendar.Close;
  dmCalendar.qryCalendar.Open;

  Screen.Cursor := crDefault;
end;

procedure TfrmCalendar.cbFiveDaysClick(Sender: TObject);
begin
  inherited;
  if cbFiveDays.Checked then
  begin
    seDays.Value := 5
  end
  else
  begin
    seDays.Value := 0;
    tvCalendar.Controller.TopRowIndex := 0;
  end;

  GoDaysBack;
end;

procedure TfrmCalendar.ChangeDooringOrderingDays1Click(Sender: TObject);
var
  frmDoorOrderDaysOut: TfrmDoorOrderDaysOut;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmDoorOrderDaysOut := TfrmDoorOrderDaysOut.Create(Self);
  try
    frmDoorOrderDaysOut.ShowModal;
  finally
    frmDoorOrderDaysOut.Release;
    spUpdateDoorOrderDate.ExecProc;
    btnRefresh.Click;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmCalendar.FormCreate(Sender: TObject);
begin
  FormRev := '1.3r';
  inherited;
  seDays.Button.OnDownClick := SpinDown;
  seDays.Button.OnUpClick := SpinUp;
end;

procedure TfrmCalendar.FormShow(Sender: TObject);
begin
  inherited;
  ToolBar1.SetFocus;
  Screen.Cursor := crSQLWait;
  tvCalendarMfgWorkHours.Visible := True;

  spUpdateDoorOrderDate.ExecProc;
  updTotalTeamMembers.Execute;
  updCalcShopOutput.Execute;
  Self.ShowStatusMsg('Total Team Members updated');

  dmCalendar.qryCalendar.Close;
  dmCalendar.qryCalendar.Open;

  dmCalendar.qryHoursBehind.Close;
  dmCalendar.qryHoursBehind.Open;

  with tvCalendar.DataController.Filter do
  begin
      Clear;
      Root.BoolOperatorKind := fboOR;
      AddItem(Root, tvCalendarCalendarDays, foToday, Null, '');
      AddItem(Root, tvCalendarCalendarDays, foInFuture, Null, '');
      Active := True;
  end;
  SaveGridtoRegistry(tvCalendar);
  Screen.Cursor := crDefault
end;

procedure TfrmCalendar.GoDaysBack;
var
  dtDate: TDateTime;
  sDate: String;
begin
  dtDate := Date - seDays.Value;

  sDate := DateToStr(dtDate);
  with tvCalendar.DataController.Filter do
  begin
      Clear;
      Root.BoolOperatorKind := fboOR;
      AddItem(Root, tvCalendarCalendarDays, foGreaterEqual, sDate, sDate);
      AddItem(Root, tvCalendarCalendarDays, foInFuture, Null, '');
      Active := True;
  end;
end;

end.
