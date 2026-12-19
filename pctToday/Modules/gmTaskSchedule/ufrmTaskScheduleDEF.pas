unit ufrmTaskScheduleDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  cxGraphics, cxStyles, ShellAPI, System.UITypes,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxTextEdit, cxCalendar, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxMemo, cxDBEdit, cxDropDownEdit, cxMaskEdit,
  cxCurrencyEdit, cxContainer, cxLabel, StdCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, ToolWin, uGASBinder, DateUtils,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, System.Actions, Vcl.ActnList, Data.Win.ADODB,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  JvLabel, JvDBControls, dxUIAClasses;

type
  TfrmTaskScheduleDEF = class(TForm)
    pnlJobInfo: TJvCaptionPanel;
    lblBidDate: TLabel;
    lblBidAmount: TLabel;
    lblBidLF: TLabel;
    lblSalesDate: TLabel;
    lblSalesAmount: TLabel;
    lblSalesLF: TLabel;
    lblFinalDate: TLabel;
    lblFinalAmount: TLabel;
    lblFinalLF: TLabel;
    lblJobnum: TcxLabel;
    edJobnum: TcxDBTextEdit;
    lblPart: TcxLabel;
    lblSalesRep: TcxLabel;
    edSalesRep: TcxDBTextEdit;
    lblContractor: TcxLabel;
    edContractor: TcxDBTextEdit;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    edBidAmount: TcxDBCurrencyEdit;
    edBidDate: TcxDBDateEdit;
    edSalesDate: TcxDBDateEdit;
    edSalesAmount: TcxDBCurrencyEdit;
    edBidLF: TcxDBTextEdit;
    edFinalizedDate: TcxDBDateEdit;
    edFinalizedAmount: TcxDBCurrencyEdit;
    edSalesLF: TcxDBTextEdit;
    lblJobLocation: TcxLabel;
    edJobLocation: TcxDBTextEdit;
    edFinalizedLF: TcxDBTextEdit;
    pnlSalesRequest: TJvCaptionPanel;
    lblTask: TLabel;
    lblDateNeeded: TLabel;
    lblRequestComments: TLabel;
    lblRequestedBy: TLabel;
    lblRequestedDate: TLabel;
    lblEngineer: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    edPart: TcxDBTextEdit;
    dsJobInfo: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    btnAdminMode: TToolButton;
    pnlWIP: TPanel;
    pnlEngineer: TJvCaptionPanel;
    lblStartDate: TLabel;
    lblCompleteDate: TLabel;
    lblTotalTime: TLabel;
    lblCancelReason: TLabel;
    lblReworkHours: TLabel;
    lblReworkComments: TLabel;
    edStartDate: TcxDBDateEdit;
    edCompleteDate: TcxDBDateEdit;
    edTotalTime: TcxDBCurrencyEdit;
    edEstReworkHours: TcxDBTextEdit;
    memReworkComments: TcxDBMemo;
    cbCancelReason: TcxDBLookupComboBox;
    grdTime: TcxGrid;
    tvTime: TcxGridDBTableView;
    tvTimeTimeID: TcxGridDBColumn;
    tvTimeScheduleID: TcxGridDBColumn;
    tvTimeTaskID: TcxGridDBColumn;
    tvTimeLoggedInDate: TcxGridDBColumn;
    tvTimeLoggedInBy: TcxGridDBColumn;
    tvTimeTimeOnTask: TcxGridDBColumn;
    tvTimeComments: TcxGridDBColumn;
    lvTime: TcxGridLevel;
    dsSchedule: TDataSource;
    dsTaskTime: TDataSource;
    btnJobFolderLink: TButton;
    dsEngineers: TDataSource;
    dsCancelReasons: TDataSource;
    btnJobTaskList: TButton;
    cbDepartment: TcxDBLookupComboBox;
    edDateNeeded: TcxDBDateEdit;
    edEstTimeOnTask: TcxDBTextEdit;
    cbAssignedEng: TcxDBLookupComboBox;
    cbTasks: TcxDBLookupComboBox;
    memRequestComments: TcxDBMemo;
    edRequestedBy: TcxDBTextEdit;
    edRequestedDate: TcxDBDateEdit;
    dsDepartments: TDataSource;
    dsTasks: TDataSource;
    ToolButton3: TToolButton;
    tvTimePercentComplete: TcxGridDBColumn;
    btnTaskRequirements: TButton;
    tvTimePercentCompleteDiff: TcxGridDBColumn;
    qryIsAdmin: TFDQuery;
    datSchedule: TFDQuery;
    datTaskTime: TFDQuery;
    qryDepartments: TFDQuery;
    qryTasks: TFDQuery;
    qryCancelReasons: TFDQuery;
    qryJobInfo: TFDQuery;
    qryEngineers: TFDQuery;
    updCompleteDate: TFDCommand;
    cmd: TFDCommand;
    procedure btnAdminModeClick(Sender: TObject);
    procedure cbCancelReasonEditing(Sender: TObject; var CanEdit: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tvTimeEditing(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
      var AAllow: Boolean);
    procedure tvTimeEditKeyDown(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
      AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
    procedure tvTimeCanFocusRecord(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      var AAllow: Boolean);
    procedure tvTimeColumnHeaderClick(
      Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure tvTimeKeyDown(Sender: TObject;
      var Key: Word; Shift: TShiftState);
    procedure btnJobFolderLinkClick(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datTaskTimeNewRecord(DataSet: TDataSet);
    procedure datScheduleBeforePost(DataSet: TDataSet);
    procedure btnJobTaskListClick(Sender: TObject);
    procedure datTaskTimeBeforePost(DataSet: TDataSet);
    procedure btnTaskRequirementsClick(Sender: TObject);
    procedure qryTasksAfterOpen(DataSet: TDataSet);
    procedure datScheduleNewRecord(DataSet: TDataSet);
    procedure datScheduleAfterPost(DataSet: TDataSet);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure cbDepartmentPropertiesChange(Sender: TObject);
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
    sLF : string;
    FJobID: integer;
    FScheduleID: integer;
    IsAdmin: boolean;
    FUserID: String;
    FTaskID: integer;
    FDepartmentID: integer;
    procedure LockDownFields;
    procedure GetSchedule(const aScheduleID: integer);
    procedure GetTaskTimes(const aScheduleID: integer);
    procedure UpdateCompleteDate(const aJobID: integer; const aDate:TDateTime;
      const aTaskName, aUserID: String);
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property ScheduleID: integer read FScheduleID write FScheduleID;
    property UserID: String read FUserID write FUserID;
    property TaskID: integer read FTaskID write FTaskID;
    property DepartmentID: integer read FDepartmentID write FDepartmentID;
  end;

var
  frmTaskScheduleDEF: TfrmTaskScheduleDEF;
  AdminMode : Boolean;

implementation

uses
  udmTaskSchedule, ufrmTaskScheduleInfo;

  {$R *.dfm}

procedure TfrmTaskScheduleDEF.acCancelExecute(Sender: TObject);
begin
  datSchedule.Cancel;
  datTaskTime.Cancel;
  LockDownFields;
end;

procedure TfrmTaskScheduleDEF.acSaveExecute(Sender: TObject);
var
  sSql1, sComplete : String;
begin
  if datSchedule.State in [dsEdit, dsInsert] then datSchedule.Post;
  if datTaskTime.State in [dsEdit, dsInsert] then datTaskTime.Post;

  GetSchedule(FScheduleID);
  GetTaskTimes(FScheduleID);

  if ((edStartDate.DataBinding.Field.Value <> null) AND (edCompleteDate.DataBinding.Field.Value <> null)) then
  begin
    sSql1 := ' UPDATE DesEngSchedule SET Flagged = ''0'' WHERE JobID = '''+JobID.toString+''' AND TaskID LIKE '''+FScheduleID.toString+ ''' ';
    cmd.CommandText.Clear;
    cmd.CommandText.Append(sSql1);
    cmd.Execute;
  end;

  if ((edStartDate.DataBinding.Field.Value <> null) AND (edCompleteDate.DataBinding.Field.Value = null)) then
  begin
    sSql1 := ' UPDATE DesEngSchedule SET Flagged = ''1'' WHERE JobID = '''+JobID.toString+''' AND TaskID LIKE '''+FScheduleID.toString+''' ';
    cmd.CommandText.Clear;
    cmd.CommandText.Append(sSql1);
    cmd.Execute();
  end;


  if DepartmentID = 10 then
  begin
    //06 - Pre engineering
    if cbTasks.DataBinding.Field.Value = '213' then
    begin
    cmd.CommandText.Clear;
      cmd.CommandText.Append('UPDATE PCJobData SET PreEngineered = '+QuotedStr(edCompleteDate.DataBinding.Field.Value)+' WHERE ID = '+FJobID.ToString);
      cmd.Execute();
    end;

    //03 - Design and construction engineering
    if cbTasks.DataBinding.Field.Value = '212' then
    begin
      cmd.CommandText.Clear;
      cmd.CommandText.Append('UPDATE PCJobData SET Const_Design_Eng = '+QuotedStr(edCompleteDate.DataBinding.Field.Value)+' WHERE ID = '+FJobID.ToString);
      cmd.Execute();
      cmd.CommandText.Clear;
      cmd.CommandText.Append('UPDATE PCJobData SET MTO_Started_Date = '+QuotedStr(edCompleteDate.DataBinding.Field.Value)+' WHERE ID = '+FJobID.ToString);
      cmd.Execute();

      if edCompleteDate.DataBinding.Field.Value <> NULL then
      begin
        sSQL1 :=
          'UPDATE MTO SET MTO_Complete_Date = '''+sComplete+
            ''', MTO_Complete_By = '''+
              gasBinder.UserID+
            ''' WHERE JobID = '''+FJobID.toString+''' ';
        cmd.CommandText.Append(sSql1);
        cmd.Execute();
      end;
    end;

    //10 - Engineering Review
    if cbTasks.DataBinding.Field.Value = '215' then
    begin
      cmd.CommandText.Clear;
      cmd.CommandText.Append('UPDATE PCJobData SET SalesEngReview = '+QuotedStr(edCompleteDate.DataBinding.Field.Value)+' WHERE ID = '+FJobID.ToString);
      cmd.Execute();
    end;

    //08 - Sales issue implementation
    if cbTasks.DataBinding.Field.Value = '214' then
    begin
      cmd.CommandText.Clear;
      cmd.CommandText.Append('UPDATE PCJobData SET Implement_Sales_Issues = '+QuotedStr(edCompleteDate.DataBinding.Field.Value)+' WHERE ID = '+FJobID.ToString);
      cmd.Execute();
    end;

    //11 - Prep for Shop Engineering
    if cbTasks.DataBinding.Field.Value = '216' then
    begin
      cmd.CommandText.Clear;
      cmd.CommandText.Append('UPDATE PCJobData SET PrepareJobForShopEng = '+QuotedStr(edCompleteDate.DataBinding.Field.Value)+' WHERE ID = '+FJobID.ToString);
      cmd.Execute();
    end;

    //02 - CAD drawings
    if cbTasks.DataBinding.Field.Value = '211' then
    begin
      cmd.CommandText.Clear;
      cmd.CommandText.Append('UPDATE PCJobData SET CAD = '+QuotedStr(edCompleteDate.DataBinding.Field.Value)+' WHERE ID = '+FJobID.ToString);
      cmd.Execute();
    end;
  end;
  LockDownFields;
end;

procedure TfrmTaskScheduleDEF.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datSchedule.Active and (datSchedule.State in [dsEdit, dsInsert])) or
    (datTaskTime.Active and (datTaskTime.State in [dsEdit, dsInsert]));
end;

procedure TfrmTaskScheduleDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datSchedule.Active and (datSchedule.State in [dsEdit, dsInsert])) or
    (datTaskTime.Active and (datTaskTime.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;

  edDateNeeded.Enabled := (datSchedule.Active and not(datSchedule.State in [dsInsert]) and (datSchedule.RecordCount > 0));
  edEstTimeOnTask.Enabled := edDateNeeded.Enabled;
  cbAssignedEng.Enabled := edDateNeeded.Enabled;
  memRequestComments.Enabled := edDateNeeded.Enabled;
  edStartDate.Enabled := edDateNeeded.Enabled;
  edCompleteDate.Enabled := edDateNeeded.Enabled;
  cbCancelReason.Enabled := edDateNeeded.Enabled;
  edEstReworkHours.Enabled := edDateNeeded.Enabled;
  memReworkComments.Enabled := edDateNeeded.Enabled;
end;

procedure TfrmTaskScheduleDEF.btnAdminModeClick(Sender: TObject);
begin
  LockDownFields;
end;

procedure TfrmTaskScheduleDEF.btnJobFolderLinkClick(Sender: TObject);
begin
  ShellExecute(Handle,'open', PChar(qryJobInfo.FieldByName('JobFolderLink').AsString), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmTaskScheduleDEF.btnJobTaskListClick(Sender: TObject);
//var
//  frmTaskScheduleInfo: TfrmTaskScheduleInfo;
begin
  Screen.Cursor := crSQLWait;
  begin
    if frmTaskScheduleInfo = nil then frmTaskScheduleInfo := TfrmTaskScheduleInfo.Create(Application);
    try
      frmTaskScheduleInfo.JobID := FJobID;
      frmTaskScheduleInfo.UserID := FUserID;
      frmTaskScheduleInfo.Show;
    finally
//      frmTaskScheduleInfo.Release;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmTaskScheduleDEF.btnTaskRequirementsClick(Sender: TObject);
begin
  ShellExecute(Handle,'open', PChar(qryTasks.FieldByName('DocumentLink').AsString), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmTaskScheduleDEF.cbCancelReasonEditing(Sender: TObject;
  var CanEdit: Boolean);
begin
  if edCompleteDate.Text = '' then
  begin
    MessageDlg('You must enter a Close Date before entering a Close Reason', mtError, [mbOK], 0);
    CanEdit := False;
  end;
end;

procedure TfrmTaskScheduleDEF.cbDepartmentPropertiesChange(Sender: TObject);
begin
// if datSchedule.State in [dsEdit, dsInsert] then
  begin
    if (Length((Sender AS TcxDBLookupComboBox).Text) = 0) then
    begin
      (Sender AS TcxDBLookupComboBox).Style.Color := $00B3B3FF;
      (Sender AS TcxDBLookupComboBox).StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      (Sender AS TcxDBLookupComboBox).Style.Color := clWindow;
      (Sender AS TcxDBLookupComboBox).StyleDisabled.Color := clBtnFace;
    end;
  end;
end;

procedure TfrmTaskScheduleDEF.datScheduleAfterPost(DataSet: TDataSet);
begin
  FScheduleID := DataSet.FieldByName('ScheduleID').AsInteger;
end;

procedure TfrmTaskScheduleDEF.datScheduleBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('DepartmentID').IsNull then
  begin
    MessageDlg('Please select a Department.', mtError, [mbOK], 0);
    cbDepartment.SetFocus;
    Abort;
  end;

  if DataSet.FieldByName('TaskID').IsNull then
  begin
    MessageDlg('Please select a Task.', mtError, [mbOK], 0);
    cbTasks.SetFocus;
    Abort;
  end;

  if FScheduleID <> 0 then
  begin
    if (DataSet.FieldByName('Needed_Date').IsNull) and (DepartmentID <> 10) then
    begin
      MessageDlg('Please select a Date Needed.', mtError, [mbOK], 0);
      edDateNeeded.SetFocus;
      Abort;
    end;

    if not(DataSet.FieldByName('Actual_Complete_Date').IsNull) and
      (Length(DataSet.FieldByName('CloseReason').AsString) = 0) then
    begin
      MessageDlg('Please select a Close Reason.', mtError, [mbOK], 0);
      cbCancelReason.SetFocus;
      Abort;
    end;
  end;

  if Length(DataSet.FieldByName('Request_By').AsString) = 0 then
  begin
    DataSet.FieldByName('Request_Date').AsDateTime := Now;
    DataSet.FieldByName('Request_By').AsString := gasBinder.UserID;
  end;

  if not(DataSet.FieldByName('Actual_Start_Date').IsNull) and
          not(DataSet.FieldByName('Actual_Complete_Date').IsNull) then
  begin
    DataSet.FieldByName('Flagged').AsBoolean := False;
  end;

  if not(DataSet.FieldByName('Actual_Start_Date').IsNull) and
          (DataSet.FieldByName('Actual_Complete_Date').IsNull) then
  begin
    DataSet.FieldByName('Flagged').AsBoolean := True;
  end;

  if not(DataSet.FieldByName('Actual_Complete_Date').IsNull) then
  begin
    UpdateCompleteDate(
      FJobID,
      DataSet.FieldByName('Actual_Complete_Date').AsDateTime,
      DataSet.FieldByName('TaskName').AsString,
      gasBinder.UserID);
  end;
end;

procedure TfrmTaskScheduleDEF.datScheduleNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('JobNum').AsString := qryJobInfo.FieldByName('JobNum').AsString;
  DataSet.FieldByName('Part').AsString := qryJobInfo.FieldByName('Part').AsString;
  DataSet.FieldByName('Department').AsString := cbDepartment.Text;
  DataSet.FieldByName('TaskName').AsString := cbTasks.Text;
  DataSet.FieldByName('Actual_Start_Date').AsDateTime := Now;
//  DataSet.FieldByName('Assigned_Eng').AsString := FUserID;
  if FTaskID <> 0 then
  begin
    DataSet.FieldByName('TaskID').AsInteger := FTaskID;
    DataSet.FieldByName('DepartmentID').AsInteger := FDepartmentID;
  end;
end;

procedure TfrmTaskScheduleDEF.datTaskTimeBeforePost(DataSet: TDataSet);
var
  sPercent: String;
begin
  DataSet.FieldByName('ScheduleID').AsInteger := FScheduleID;
  if DataSet.FieldByName('PercentComplete').IsNull then
  begin
    MessageDlg('Please enter the % Complete.', mtError, [mbOK], 0);
    Abort;
  end;

  sPercent := VarToStr(tvTime.DataController.GetValue(tvTime.DataController.RecordCount - 1, tvTimePercentComplete.Index));

  if tvTime.DataController.RecordCount = 0 then
    DataSet.FieldByName('PercentCompleteDiff').AsInteger := DataSet.FieldByName('PercentComplete').AsInteger
  else
    DataSet.FieldByName('PercentCompleteDiff').AsInteger :=
      DataSet.FieldByName('PercentComplete').AsInteger -  StrToIntDef(sPercent,0);
end;

procedure TfrmTaskScheduleDEF.datTaskTimeNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ScheduleID').AsInteger := FScheduleID;
  DataSet.FieldByName('TaskID').AsInteger := datSchedule.FieldByName('TaskID').AsInteger;
  DataSet.FieldByName('LoggedInDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedInby').AsString := gasBinder.UserID;
end;

procedure TfrmTaskScheduleDEF.FormActivate(Sender: TObject);
begin
  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').Asinteger := FJobID;
  qryJobInfo.Open;

  qryDepartments.Close;
  qryDepartments.Open;

  qryTasks.Close;
  qryTasks.Open;

  qryEngineers.Close;
  qryEngineers.Open;

  qryCancelReasons.Close;
  qryCancelReasons.Open;

  btnJobFolderLink.Enabled := Length(qryJobInfo.FieldByName('JobFolderLink').AsString) > 0;
  sLF := qryJobInfo.FieldByName('LF_SIZE').AsString;

  GetSchedule(FScheduleID);
  GetTaskTimes(FScheduleID);

  qryIsAdmin.Close;
  qryIsAdmin.ParamByName('UserID').Value := FUserID;
  qryIsAdmin.Open;
  IsAdmin := qryISAdmin.FieldByName('AllowTimeEst').AsBoolean;
  btnAdminMode.Enabled := IsAdmin;
  qryIsAdmin.Close;

  LockDownFields;
  Toolbar1.SetFocus;
end;

procedure TfrmTaskScheduleDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datSchedule.State in [dsEdit, dsInsert]) or
      (datTaskTime.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if (datSchedule.State in [dsEdit, dsInsert]) then datSchedule.Post;
      if (datTaskTime.State in [dsEdit, dsInsert]) then datTaskTime.Post;
    end
    else
    begin
      datSchedule.Cancel;
      datTaskTime.Cancel;
    end;
  end;
  Action := caHide;
end;

procedure TfrmTaskScheduleDEF.GetSchedule(const aScheduleID: integer);
begin
  datSchedule.Close;
  datSchedule.ParamByName('ScheduleID').AsInteger := aScheduleID;
  datSchedule.Open;
end;

procedure TfrmTaskScheduleDEF.GetTaskTimes(const aScheduleID: integer);
begin
  datTaskTime.Close;
  datTaskTime.ParamByName('ScheduleID').AsInteger := aScheduleID;
  datTaskTime.Open;
end;

procedure TfrmTaskScheduleDEF.tvTimeCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
      (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmTaskScheduleDEF.tvTimeColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmTaskScheduleDEF.tvTimeEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
//  if (datTaskTime.FieldByName('LoggedInDate').AsDateTime > Today - 1) and
  if (datSchedule.RecordCount > 0) then
    AAllow := True
  else
    AAllow := False;
end;

procedure TfrmTaskScheduleDEF.tvTimeEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if tvTime.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmTaskScheduleDEF.tvTimeKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if tvTime.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmTaskScheduleDEF.UpdateCompleteDate(const aJobID: integer;
  const aDate: TDateTime; const aTaskName, aUserID: String);
begin
  updCompleteDate.ParamByName('TaskName').AsString := aTaskName;
  updCompleteDate.ParamByName('JobID').AsInteger := aJobID;
  updCompleteDate.ParamByName('CompleteDate').AsDateTime := aDate;
  updCompleteDate.ParamByName('UserID').AsString := aUserID;
  updCompleteDate.Execute;
end;

procedure TfrmTaskScheduleDEF.LockDownFields;
begin
  if datSchedule.FieldByName('Actual_Start_Date').IsNull then
    edStartDate.Enabled := True
  else
    edStartDate.Enabled := False;

  if (btnAdminMode.Down) or (datSchedule.FieldByName('Actual_Complete_Date').IsNull) then
  begin
    edDateNeeded.Enabled := True;
    edEstReworkHours.Enabled := True;
    cbAssignedEng.Enabled := True;
    memRequestComments.Enabled := True;
    edCompleteDate.Enabled := True;
    cbCancelReason.Enabled := True;
    memReworkComments.Enabled := True;
//    cbDepartment.Enabled := True;
//    cbTasks.Enabled := True;
    edEstTimeOnTask.Enabled := IsAdmin;
  end
  else
  begin
    edDateNeeded.Enabled := False;
    cbAssignedEng.Enabled := False;
    memRequestComments.Enabled := False;
    edCompleteDate.Enabled := False;
    cbCancelReason.Enabled := False;
    edEstReworkHours.Enabled := False;
    memReworkComments.Enabled := False;
//    cbDepartment.Enabled := False;
//    cbTasks.Enabled := False;
  end;

  cbDepartment.Enabled := (Length(cbDepartment.Text) = 0);
  cbTasks.Enabled := (Length(cbTasks.Text) = 0);
end;

procedure TfrmTaskScheduleDEF.qryTasksAfterOpen(DataSet: TDataSet);
begin
  btnTaskRequirements.Enabled :=
    Length(qryTasks.FieldByName('DocumentLink').AsString) > 0;
end;

end.
