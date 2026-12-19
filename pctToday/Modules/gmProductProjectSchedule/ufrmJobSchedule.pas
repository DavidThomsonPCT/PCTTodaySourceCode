unit ufrmJobSchedule;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, PCTPageSetup, PCTPrintPreview, PCTPrint,
  PCTResetGrid, Vcl.ComCtrls, PCTRefreshButton, Vcl.ToolWin, Vcl.ExtCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxTextEdit, cxCalendar, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, System.StrUtils, System.UITypes, cxCurrencyEdit, cxContainer,
  cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls, dxCore, cxDateUtils, System.Actions,
  Vcl.ActnList, cxDBEdit, PCTExpandAll, PCTCollapseAll;

type
  TfrmJobSchedule = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    qryJobScheduleList: TFDQuery;
    dsJobScheduleList: TDataSource;
    pnlProjectInfo: TJvCaptionPanel;
    qryProjectInfo: TFDQuery;
    Label12: TLabel;
    Label11: TLabel;
    btnCreateJobTasks: TButton;
    Label10: TLabel;
    cxDateEdit1: TcxDateEdit;
    tvSchedule: TcxGridDBTableView;
    lvSchedule: TcxGridLevel;
    grdSchedule: TcxGrid;
    datJobSchedule: TFDQuery;
    dsJobSchedule: TDataSource;
    qryJobInfo: TFDQuery;
    dsJobInfo: TDataSource;
    tvScheduleID: TcxGridDBColumn;
    tvScheduleProjectID: TcxGridDBColumn;
    tvScheduleJobID: TcxGridDBColumn;
    tvScheduleTaskID: TcxGridDBColumn;
    tvScheduleTaskStarted: TcxGridDBColumn;
    tvScheduleTaskComplete: TcxGridDBColumn;
    qryProjectTasks: TFDQuery;
    qryTasks: TFDQuery;
    dsTasks: TDataSource;
    datJobScheduleID: TFDAutoIncField;
    datJobScheduleProjectID: TIntegerField;
    datJobScheduleJobID: TIntegerField;
    datJobScheduleTaskID: TIntegerField;
    datJobScheduleTaskStarted: TSQLTimeStampField;
    datJobScheduleTaskComplete: TSQLTimeStampField;
    datJobScheduleScheduleTaskStart: TSQLTimeStampField;
    datJobScheduleProductLine: TStringField;
    tvScheduleProductLine: TcxGridDBColumn;
    datJobScheduleTaskName: TStringField;
    tvScheduleTaskName: TcxGridDBColumn;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ToolButton6: TToolButton;
    btnAdjust: TButton;
    edtProjectName: TcxDBTextEdit;
    edtJobNumPart: TcxDBTextEdit;
    dsProjectInfo: TDataSource;
    tvScheduleAdjustment: TcxGridDBColumn;
    datJobScheduleAdjustment: TIntegerField;
    datJobScheduleStartTask: TIntegerField;
    tvScheduleStartTask: TcxGridDBColumn;
    updScheduleTaskStart: TFDCommand;
    tvScheduleCalcSchedule: TcxGridDBColumn;
    datJobScheduleCalcSchedule: TDateTimeField;
    btnAddTask: TButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    tvScheduleTaskStartedBy: TcxGridDBColumn;
    tvScheduleTaskCompleteBy: TcxGridDBColumn;
    datJobScheduleTaskStartedBy: TStringField;
    datJobScheduleTaskCompleteBy: TStringField;
    procedure FormShow(Sender: TObject);
    procedure btnCreateJobTasksClick(Sender: TObject);
    procedure tvScheduleProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure datJobScheduleAfterOpen(DataSet: TDataSet);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure btnAdjustClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datJobScheduleCalcFields(DataSet: TDataSet);
    procedure btnAddTaskClick(Sender: TObject);
    procedure tvScheduleEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvScheduleDblClick(Sender: TObject);
  private
    FProjectID: integer;
    FJobID: integer;
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
    property JobID: integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmJobSchedule: TfrmJobSchedule;

implementation

{$R *.dfm}

uses udmProductProjectSchedule, ufrmAddProjectTasks, ufrmJobScheduleDEF,
  uGridOperations;

procedure TfrmJobSchedule.acCancelExecute(Sender: TObject);
begin
  if datJobSchedule.State in [dsEdit, dsInsert] then datJobSchedule.Post;
  datJobSchedule.CancelUpdates;
end;

procedure TfrmJobSchedule.acSaveExecute(Sender: TObject);
var
  iErrors: integer;
begin
  if datJobSchedule.State in [dsEdit, dsInsert] then datJobSchedule.Post;
  if datJobSchedule.ChangeCount > 0 then
  begin
    dmProductProjectSchedule.conMPCS.StartTransaction;
    iErrors := datJobSchedule.ApplyUpdates;
    if iErrors = 0 then
    begin
      datJobSchedule.CommitUpdates;
      dmProductProjectSchedule.conMPCS.Commit;
    end
    else
      dmProductProjectSchedule.conMPCS.Rollback;
  end;
end;

procedure TfrmJobSchedule.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := (datJobSchedule.Active) and
    ((datJobSchedule.State in [dsEdit, dsInsert]) or (datJobSchedule.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmJobSchedule.btnCreateJobTasksClick(Sender: TObject);
begin
  qryProjectTasks.Close;
  qryProjectTasks.ParamByName('JobID').AsInteger := FJobID;
  qryProjectTasks.ParamByName('ProjectID').AsInteger := FProjectID;
  qryProjectTasks.Open();
  while not qryProjectTasks.eof do
  begin
    datJobSchedule.Insert;
    datJobSchedule.FieldByName('ProjectID').AsInteger := qryProjectTasks.FieldByName('ProjectID').AsInteger;
    datJobSchedule.FieldByName('JobID').AsInteger := qryProjectTasks.FieldByName('JobID').AsInteger;
    datJobSchedule.FieldByName('TaskID').AsInteger := qryProjectTasks.FieldByName('TaskID').AsInteger;
    datJobSchedule.FieldByName('ScheduleTaskStart').AsDateTime := qryProjectTasks.FieldByName('Schedule').AsDateTime;
    datJobSchedule.Post;
    qryProjectTasks.Next;
  end;
  qryProjectTasks.Close;
end;

procedure TfrmJobSchedule.btnAddTaskClick(Sender: TObject);
var
  frmAddProjectTasks: TfrmAddProjectTasks;
begin
  frmAddProjectTasks := TfrmAddProjectTasks.Create(Self);
  try
    frmAddProjectTasks.ProjectID := FProjectID;
    frmAddProjectTasks.JobID := FJobID;
    frmAddProjectTasks.ShowModal;
  finally
    frmAddProjectTasks.Release;
  end;
  datJobSchedule.Close;
  datJobSchedule.ParamByName('ProjectID').AsInteger := FProjectID;
  datJobSchedule.ParamByName('JobID').AsInteger := FJobID;
  datJobSchedule.Open();
end;

procedure TfrmJobSchedule.btnAdjustClick(Sender: TObject);
begin
  if datJobSchedule.State in [dsEdit, dsInsert] then datJobSchedule.Post;
  if datJobSchedule.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datJobSchedule.ApplyUpdates(0)
    else
      datJobSchedule.CancelUpdates;
  end;
  datJobSchedule.Refresh;
end;

procedure TfrmJobSchedule.datJobScheduleAfterOpen(DataSet: TDataSet);
begin
  btnCreateJobTasks.Enabled := DataSet.RecordCount = 0;
  btnAdjust.Enabled := DataSet.RecordCount <> 0;
end;

procedure TfrmJobSchedule.datJobScheduleCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('CalcSchedule').AsDateTime :=
      (DataSet.FieldByName('StartTask').AsInteger +
        DataSet.FieldByName('Adjustment').AsInteger +
          cxDateEdit1.Date);
end;

procedure TfrmJobSchedule.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datJobSchedule.State in [dsEdit, dsInsert] then datJobSchedule.Post;
  if datJobSchedule.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datJobSchedule.ApplyUpdates(0)
    else
      datJobSchedule.CancelUpdates;
  end;
end;

procedure TfrmJobSchedule.FormShow(Sender: TObject);
begin
  qryProjectInfo.Close;
  qryProjectInfo.ParamByName('ProjectID').AsInteger := FProjectID;
  qryProjectInfo.Open();

  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').AsInteger := FJobID;
  qryJobInfo.Open();
  if qryJobInfo.RecordCount > 0 then
    cxDateEdit1.Date := qryJobInfo.FieldByName('Committed_Delivery_Date').AsDateTime;

  datJobSchedule.Close;
  datJobSchedule.ParamByName('ProjectID').AsInteger := FProjectID;
  datJobSchedule.ParamByName('JobID').AsInteger := FJobID;
  datJobSchedule.Open();

  SaveGridToRegistry(tvSchedule);
end;

procedure TfrmJobSchedule.tvScheduleDblClick(Sender: TObject);
var
  frmJobScheduleDEF: TfrmJobScheduleDEF;
  iRecordID: Integer;
  sTaskID: String;
begin
  iRecordID := tvSchedule.Controller.SelectedRecords[0].RecordIndex;
  sTaskID := VarToStr(tvSchedule.DataController.GetValue(iRecordID, tvScheduleTaskID.Index));

  frmJobScheduleDEF := TfrmJobScheduleDEF.Create(Self);
  try
    frmJobScheduleDEF.ProjectID := FProjectID;
    frmJobScheduleDEF.JobID := FJobID;
    frmJobScheduleDEF.TaskID := StrToIntDef(sTaskID,0);
    frmJobScheduleDEF.UserID := FUserID;
    frmJobScheduleDEF.ShowModal;
  finally
    frmJobScheduleDEF.Release;
    datJobSchedule.Close;
    datJobSchedule.ParamByName('ProjectID').AsInteger := FProjectID;
    datJobSchedule.ParamByName('JobID').AsInteger := FJobID;
    datJobSchedule.Open();
  end;
end;

procedure TfrmJobSchedule.tvScheduleEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmJobSchedule.tvScheduleProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  ProductLine := VarToStr(ARecord.Values[AItem.Index]);
  if (ContainsText(ProductLine, 'Manager')) then aStyle := dmProductProjectSchedule.styAccountManager;
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := dmProductProjectSchedule.styDesignService;
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := dmProductProjectSchedule.styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := dmProductProjectSchedule.stySolidSurface;
  if (ContainsText(ProductLine, 'Flooring')) then AStyle := dmProductProjectSchedule.styFloor;
  if (ContainsText(ProductLine, 'Tile')) then AStyle := dmProductProjectSchedule.styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := dmProductProjectSchedule.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := dmProductProjectSchedule.styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := dmProductProjectSchedule.styAppliances;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := dmProductProjectSchedule.styWindow;
end;

end.
