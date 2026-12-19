unit ufrmLaborChangeLog;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  System.ImageList, Vcl.ImgList, Data.DB, Data.Win.ADODB, Vcl.ComCtrls,
  Vcl.ToolWin, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxCurrencyEdit, cxTextEdit,
  cxDBLookupComboBox, cxMemo, cxCalendar, cxCheckBox;

type
  TfrmLaborChangeLog = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    ActionList1: TActionList;
    datChangeLog: TADODataSet;
    qryJobQuantities: TADODataSet;
    qryMasterScheduleColumns: TADODataSet;
    dsChangeLog: TDataSource;
    dsJobQuantites: TDataSource;
    dsMasterScheduleColumns: TDataSource;
    acSave: TAction;
    acCancel: TAction;
    tvChangeLog: TcxGridDBTableView;
    lvChangeLog: TcxGridLevel;
    grdChangeLog: TcxGrid;
    tvChangeLogID: TcxGridDBColumn;
    tvChangeLogSort_Dept: TcxGridDBColumn;
    tvChangeLogSort_Task: TcxGridDBColumn;
    tvChangeLogDepartment: TcxGridDBColumn;
    tvChangeLogWorkGroup: TcxGridDBColumn;
    tvChangeLogWorkCell: TcxGridDBColumn;
    tvChangeLogTask_Caption: TcxGridDBColumn;
    tvChangeLogTask_Group: TcxGridDBColumn;
    tvChangeLogTask_Code: TcxGridDBColumn;
    tvChangeLogTask_Type: TcxGridDBColumn;
    tvChangeLogTask_Split: TcxGridDBColumn;
    tvChangeLogTask_Time_MinsPerUnit: TcxGridDBColumn;
    tvChangeLogTask_Time_UnitsPerHour: TcxGridDBColumn;
    tvChangeLogBaseline_UnitsPerHour: TcxGridDBColumn;
    tvChangeLogConstruction_Type: TcxGridDBColumn;
    tvChangeLogJob_Quantity: TcxGridDBColumn;
    tvChangeLogFinish_Quantity: TcxGridDBColumn;
    tvChangeLogStartRange: TcxGridDBColumn;
    tvChangeLogEndRange: TcxGridDBColumn;
    tvChangeLogLateRange: TcxGridDBColumn;
    tvChangeLogUnitType: TcxGridDBColumn;
    tvChangeLogCompletedType: TcxGridDBColumn;
    tvChangeLogLast_Changed_By: TcxGridDBColumn;
    tvChangeLogLast_Changed_Date: TcxGridDBColumn;
    tvChangeLogComments: TcxGridDBColumn;
    tvChangeLogLaborID: TcxGridDBColumn;
    tvChangeLogSchedule_Field: TcxGridDBColumn;
    tvChangeLogSchedule_Var: TcxGridDBColumn;
    tvChangeLogMaster_Schedule_ID: TcxGridDBColumn;
    tvChangeLogActive: TcxGridDBColumn;
    tvChangeLogLabor_Ref_Comment: TcxGridDBColumn;
    tvChangeLogCritical: TcxGridDBColumn;
    tvChangeLogTaskDepartmentID: TcxGridDBColumn;
    qryDepartment: TADODataSet;
    dsDepartment: TDataSource;
    qryMostRecent: TADODataSet;
    datLabor: TADODataSet;
    cmdDisableTrigger: TADOCommand;
    cmdEnableTrigger: TADOCommand;
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure FormShow(Sender: TObject);
    procedure datChangeLogNewRecord(DataSet: TDataSet);
    procedure tvChangeLogCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvChangeLogColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvChangeLogCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvChangeLogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvChangeLogEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvChangeLogKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datChangeLogAfterPost(DataSet: TDataSet);
  private
    FLaborID: integer;
    FUserID: string;
    { Private declarations }
  public
    { Public declarations }
    property LaborID: integer read FLaborID write FLaborID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmLaborChangeLog: TfrmLaborChangeLog;

implementation

{$R *.dfm}

uses udmMfgQuantities;

procedure TfrmLaborChangeLog.acCancelExecute(Sender: TObject);
begin
  datChangeLog.Cancel;
end;

procedure TfrmLaborChangeLog.acSaveExecute(Sender: TObject);
begin
  if datChangeLog.State in [dsInsert, dsEdit] then datChangeLog.Post;
end;

procedure TfrmLaborChangeLog.ActionList1Update(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := datChangeLog.Active and (datChangeLog.State in [dsInsert, dsEdit]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmLaborChangeLog.datChangeLogAfterPost(DataSet: TDataSet);
var
  I: Integer;
  sFieldName: String;
begin
  datLabor.Close;
  datLabor.Parameters.ParamByName('LaborID').Value := FLaborID;
  datLabor.Open;
  if datLabor.RecordCount = 1 then
  begin
    cmdDisableTrigger.Execute;
    datLabor.Edit;
    for I := 0 to Dataset.FieldCount - 1 do
    begin
      begin
        sFieldName := DataSet.Fields[I].FieldName;
        if (sFieldName = 'ID') or
            (sFieldName = 'LaborID') or
             (sFieldName = 'Comments') or
              (sFieldName = 'Task_Time_MinsPerUnit_NEW') or
               (sFieldName = 'Last_Changed_By') or
                (sFieldName = 'Last_Changed_Date') then continue;

        if sFieldName = 'StartRange' then sFieldName := 'StartRange0';
        if sFieldName = 'EndRange' then sFieldName := 'EndRange0';
        if sFieldName = 'LateRange' then sFieldName := 'LateRange0';
        if sFieldName = 'Quantity_ID' then sFieldName := 'QuantityID';
        if sFieldName = 'Schedule_Field' then sFieldName := 'Calc_Field';
        if sFieldName = 'Schedule_Var' then sFieldName := 'Calc_Variable';
        datLabor.FieldByName(sFieldName).Value := DataSet.Fields[I].Value;
      end;
    end;
  end;
  datLabor.Post;
  cmdEnableTrigger.Execute;
  datLabor.Close;
end;

procedure TfrmLaborChangeLog.datChangeLogNewRecord(DataSet: TDataSet);
var
  sFieldName: string;
  I: Integer;
begin
  qryMostRecent.Close;
  qryMostRecent.Parameters.ParamByName('LaborID').Value := FLaborID;
  qryMostRecent.Open;
  if qryMostRecent.RecordCount = 1 then
  begin
    for I := 0 to qryMostRecent.FieldCount - 1 do
    begin
      sFieldName := qryMostRecent.Fields[I].FieldName;
      if (sFieldName = 'ID') or (sFieldName = 'Task_Time_MinsPerUnit_NEW') then continue;
      DataSet.FieldByName(sFieldName).Value := qryMostRecent.Fields[I].Value;
    end;
  end;
  DataSet.FieldByName('Last_Changed_By').AsString := FUserID;
  DataSet.FieldByName('Last_Changed_Date').AsDateTime := Now;
  qryMostRecent.Close;
end;

procedure TfrmLaborChangeLog.FormShow(Sender: TObject);
begin
  qryJobQuantities.Close;
  qryJobQuantities.Open;

  qryMasterScheduleColumns.Close;
  qryMasterScheduleColumns.Open;

  qryDepartment.Close;
  qryDepartment.Open;

  datChangeLog.Close;
  datChangeLog.Parameters.ParamByName('LaborID').Value := FLaborID;
  datChangeLog.Open;
end;

procedure TfrmLaborChangeLog.tvChangeLogCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmLaborChangeLog.tvChangeLogColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmLaborChangeLog.tvChangeLogCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmLaborChangeLog.tvChangeLogEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  if tvChangeLog.Controller.FocusedRowIndex = -1 then  AAllow := True else AAllow := False;
  if ((AItem = tvChangeLogLast_Changed_By) or
       (AItem = tvChangeLogLast_Changed_Date) or
        (AItem = tvChangeLogDepartment)) then AAllow := False;

end;

procedure TfrmLaborChangeLog.tvChangeLogEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmLaborChangeLog.tvChangeLogKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if tvChangeLog.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

end.
