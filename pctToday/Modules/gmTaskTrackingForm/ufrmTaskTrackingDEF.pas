unit ufrmTaskTrackingDEF;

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
  dxUIAClasses, cxButtons, Vcl.Clipbrd;

type
  TfrmTaskTrackingDEF = class(TForm)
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
    qryJobInfo: TADODataSet;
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
    btnCustomApps: TToolButton;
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
    datSchedule: TADODataSet;
    datTaskTime: TADODataSet;
    dsSchedule: TDataSource;
    dsTaskTime: TDataSource;
    btnJobFolderLink: TButton;
    qryEngineers: TADODataSet;
    dsEngineers: TDataSource;
    qryCancelReasons: TADODataSet;
    dsCancelReasons: TDataSource;
    updCompleteDate: TADOCommand;
    btnJobTaskList: TButton;
    cbDepartment: TcxDBLookupComboBox;
    edDateNeeded: TcxDBDateEdit;
    edEstTimeOnTask: TcxDBTextEdit;
    cbAssignedEng: TcxDBLookupComboBox;
    cbTasks: TcxDBLookupComboBox;
    memRequestComments: TcxDBMemo;
    edRequestedBy: TcxDBTextEdit;
    edRequestedDate: TcxDBDateEdit;
    qryDepartments: TADODataSet;
    dsDepartments: TDataSource;
    qryTasks: TADODataSet;
    dsTasks: TDataSource;
    qryIsAdmin: TADODataSet;
    ToolButton3: TToolButton;
    tvTimePercentComplete: TcxGridDBColumn;
    btnTaskRequirements: TButton;
    tvTimePercentCompleteDiff: TcxGridDBColumn;
    Panel1: TPanel;
    cxLabel1: TcxLabel;
    btnCopyJobNum: TcxButton;
    btmCopyContractor: TcxButton;
    btnCopyJobName: TcxButton;
    btnCopyAddress: TcxButton;
    edtFullAddress: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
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
    procedure btnCustomAppsClick(Sender: TObject);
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
    procedure btnCopyJobNumClick(Sender: TObject);
    procedure btnCopyJobNameClick(Sender: TObject);
    procedure btmCopyContractorClick(Sender: TObject);
    procedure btnCopyAddressClick(Sender: TObject);
  private
    { Private declarations }
    sLF : string;
    FJobID: integer;
    FScheduleID: integer;
    FAction: String;
    IsAdmin: boolean;
    FUserID: String;
    FTaskID: integer;
    FDepartmentID: integer;
    procedure LockDownFields;
    procedure GetSchedule(const aScheduleID: integer);
    procedure GetTaskTimes(const aScheduleID: integer);
    procedure SetJobID(const Value: integer);
    procedure SetScheduleID(const Value: integer);
    procedure SetAction(const Value: String);
    procedure UpdateCompleteDate(const aJobID: integer; const aDate:TDateTime;
      const aTaskName, aUserID: String);
    procedure SetUserID(const Value: String);
    procedure SetTaskID(const Value: integer);
    procedure SetDepartmentID(const Value: integer);
  public
    { Public declarations }
    sCaller, sTask, sAllowTime, sJobID : String;
    property JobID: integer read FJobID write SetJobID;
    property ScheduleID: integer read FScheduleID write SetScheduleID;
    property Action: String read FAction write SetAction;
    property UserID: String read FUserID write SetUserID;
    property TaskID: integer read FTaskID write SetTaskID;
    property DepartmentID: integer read FDepartmentID write SetDepartmentID;
  end;

var
  frmTaskTrackingDEF: TfrmTaskTrackingDEF;
  AdminMode : Boolean;

implementation

uses
  udmTaskTracking, ufrmTaskTracking, ufrmSearchResultsForm;

  {$R *.dfm}

procedure TfrmTaskTrackingDEF.acCancelExecute(Sender: TObject);
begin
  datSchedule.Cancel;
  datTaskTime.Cancel;

  if FScheduleID = 0 then
  begin
    Close;
  end;
end;

procedure TfrmTaskTrackingDEF.acSaveExecute(Sender: TObject);
var
  sSql1, sComplete : String;
  iRecord : integer;
begin
  if datSchedule.State in [dsEdit, dsInsert] then datSchedule.Post;
  if datTaskTime.State in [dsEdit, dsInsert] then datTaskTime.Post;

  GetSchedule(FScheduleID);
  GetTaskTimes(FScheduleID);

  if ((edStartDate.DataBinding.Field.Value <> null) AND (edCompleteDate.DataBinding.Field.Value <> null)) then
  begin
    sSql1 := ' UPDATE DesEngSchedule SET Flagged = ''0'' WHERE JobID = '''+JobID.toString+''' AND TaskID LIKE '''+FScheduleID.toString+ ''' ';
    dmTaskTracking.ADOCommand1.CommandText:= sSql1;
    dmTaskTracking.ADOCommand1.Execute;
  end;

  if ((edStartDate.DataBinding.Field.Value <> null) AND (edCompleteDate.DataBinding.Field.Value = null)) then
  begin
    sSql1 := ' UPDATE DesEngSchedule SET Flagged = ''1'' WHERE JobID = '''+JobID.toString+''' AND TaskID LIKE '''+FScheduleID.toString+''' ';
    dmTaskTracking.ADOCommand1.CommandText:= sSql1;
    dmTaskTracking.ADOCommand1.Execute;
  end;


  if DepartmentID = 10 then
  begin
    with dmTaskTracking.qryPostJob do
    begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT * FROM PCJobData ');
      Sql.Add('WHERE ID = '''+JobID.toString+''' ');
      Open;
      Edit;

      //06 - Pre engineering
      if cbTasks.DataBinding.Field.Value = '213' then
      begin
        FieldValues['PreEngineered']           := edCompleteDate.DataBinding.Field.Value;
        Post;
      end;

      //03 - Design and construction engineering
      if cbTasks.DataBinding.Field.Value = '212' then
      begin
        FieldValues['Const_Design_Eng']        := edCompleteDate.DataBinding.Field.Value;
        FieldValues['MTO_Started_Date']        := edCompleteDate.DataBinding.Field.Value;

        if edCompleteDate.DataBinding.Field.Value <> NULL then
        begin
          sSQL1 :=
            'UPDATE MTO SET MTO_Complete_Date = '''+sComplete+
              ''', MTO_Complete_By = '''+
                gasBinder.UserID+
              ''' WHERE JobID = '''+JobID.toString+''' ';
          dmTaskTracking.ADOCommand1.CommandText := sSQL1;
          dmTaskTracking.ADOCommand1.Execute;
        end;
        Post;
      end;

      //10 - Engineering Review
      if cbTasks.DataBinding.Field.Value = '215' then
      begin
        FieldValues['SalesEngReview']          := edCompleteDate.DataBinding.Field.Value;
        Post;
      end;

      //08 - Sales issue implementation
      if cbTasks.DataBinding.Field.Value = '214' then
      begin
        FieldValues['Implement_Sales_Issues']  := edCompleteDate.DataBinding.Field.Value;
        Post;
      end;

      //11 - Prep for Shop Engineering
      if cbTasks.DataBinding.Field.Value = '216' then
      begin
        FieldValues['PrepareJobForShopEng']    := edCompleteDate.DataBinding.Field.Value;
        Post;
      end;

      //02 - CAD drawings
      if cbTasks.DataBinding.Field.Value = '211' then
      begin
        FieldValues['CAD']                     := edCompleteDate.DataBinding.Field.Value;
        Post;
      end;
     end;
  end;
end;

procedure TfrmTaskTrackingDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datSchedule.Active and (datSchedule.State in [dsEdit, dsInsert])) or
    (datTaskTime.Active and (datTaskTime.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmTaskTrackingDEF.btmCopyContractorClick(Sender: TObject);
begin
  ClipBoard.AsText := edContractor.Text;
end;

procedure TfrmTaskTrackingDEF.btnAdminModeClick(Sender: TObject);
begin
  LockDownFields;
end;

procedure TfrmTaskTrackingDEF.btnCopyAddressClick(Sender: TObject);
begin
  ClipBoard.AsText := edtFullAddress.Text;
end;

procedure TfrmTaskTrackingDEF.btnCopyJobNameClick(Sender: TObject);
begin
  ClipBoard.AsText := edJobName.Text;
end;

procedure TfrmTaskTrackingDEF.btnCopyJobNumClick(Sender: TObject);
begin
  if Length(edPart.Text) = 0 then
    ClipBoard.AsText := edJobnum.Text
  else
    ClipBoard.AsText := edJobnum.Text+'-'+ edPart.Text;
end;

procedure TfrmTaskTrackingDEF.btnCustomAppsClick(Sender: TObject);
var
  iRecordID : Integer;
  frmSearchResultsForm: TfrmSearchResultsForm;
begin
  frmSearchResultsForm := TfrmSearchResultsForm.Create(Self);
  try
    frmSearchResultsForm.JobID := FJobID;
    frmSearchResultsForm.ShowModal;
  finally
    frmSearchResultsForm.Release;
  end;
end;

procedure TfrmTaskTrackingDEF.btnJobFolderLinkClick(Sender: TObject);
begin
  ShellExecute(Handle,'open', PChar(qryJobInfo.FieldByName('JobFolderLink').AsString), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmTaskTrackingDEF.btnJobTaskListClick(Sender: TObject);
var
  frmTaskTracking: TfrmTaskTracking;
begin
  Screen.Cursor := crSQLWait;
  begin
    try
      frmTaskTracking := TfrmTaskTracking.Create(Self);
      frmTaskTracking.DepartmentID := qryDepartments.FieldByName('ID').AsInteger;
      frmTaskTracking.JobID := FJobID;
      frmTaskTracking.ShowModal;
    finally
      frmTaskTracking.Release;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmTaskTrackingDEF.btnTaskRequirementsClick(Sender: TObject);
begin
  ShellExecute(Handle,'open', PChar(qryTasks.FieldByName('DocumentLink').AsString), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmTaskTrackingDEF.cbCancelReasonEditing(Sender: TObject;
  var CanEdit: Boolean);
begin
  if edCompleteDate.Text = '' then
  begin
    MessageDlg('You must enter a Close Date before entering a Close Reason', mtError, [mbOK], 0);
    CanEdit := False;
  end;
end;

procedure TfrmTaskTrackingDEF.datScheduleAfterPost(DataSet: TDataSet);
begin
  FScheduleID := DataSet.FieldByName('ScheduleID').AsInteger;
end;

procedure TfrmTaskTrackingDEF.datScheduleBeforePost(DataSet: TDataSet);
begin
  if FScheduleID <> 0 then
  begin
    if not(DataSet.FieldByName('Actual_Complete_Date').IsNull) and
      (Length(DataSet.FieldByName('CloseReason').AsString) = 0) then
    begin
      MessageDlg('Please select a Close Reason.', mtError, [mbOK], 0);
      cbCancelReason.SetFocus;
      Abort;
    end;

    if DataSet.FieldByName('TaskID').IsNull then
    begin
      MessageDlg('Please select a Task.', mtError, [mbOK], 0);
      cbTasks.SetFocus;
      Abort;
    end;

    if (DataSet.FieldByName('Needed_Date').IsNull) and (DepartmentID <> 10) then
    begin
      MessageDlg('Please select a Date Needed.', mtError, [mbOK], 0);
      edDateNeeded.SetFocus;
      Abort;
    end;

//    if DataSet.FieldByName('Assigned_Eng').IsNull then
//    begin
//      MessageDlg('Please select an Engineer.', mtError, [mbOK], 0);
//      cbAssignedEng.SetFocus;
//      Abort;
//    end;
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

procedure TfrmTaskTrackingDEF.datScheduleNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('JobNum').AsString := qryJobInfo.FieldByName('JobNum').AsString;
  DataSet.FieldByName('Part').AsString := qryJobInfo.FieldByName('Part').AsString;
  DataSet.FieldByName('Department').AsString := cbDepartment.Text;
  DataSet.FieldByName('TaskName').AsString := cbTasks.Text;
  DataSet.FieldByName('Actual_Start_Date').AsDateTime := Now;
  DataSet.FieldByName('Assigned_Eng').AsString := FUserID;
  if FTaskID <> 0 then
  begin
    DataSet.FieldByName('TaskID').AsInteger := FTaskID;
    DataSet.FieldByName('DepartmentID').AsInteger := FDepartmentID;
  end;
end;

procedure TfrmTaskTrackingDEF.datTaskTimeBeforePost(DataSet: TDataSet);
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

procedure TfrmTaskTrackingDEF.datTaskTimeNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ScheduleID').AsInteger := FScheduleID;
  DataSet.FieldByName('TaskID').AsInteger := datSchedule.FieldByName('TaskID').AsInteger;
  DataSet.FieldByName('LoggedInDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedInby').AsString := gasBinder.UserID;
end;

procedure TfrmTaskTrackingDEF.FormClose(Sender: TObject;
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
end;

procedure TfrmTaskTrackingDEF.FormShow(Sender: TObject);
begin
  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
  qryJobInfo.Open;
  sJobID := qryJobInfo.FieldByName('ID').AsString;

  qryEngineers.Close;
  qryEngineers.Parameters.ParamByName('DepartmentID').Value := FDepartmentID;
  qryEngineers.Open;

  qryCancelReasons.Close;
  qryCancelReasons.Open;

  qryDepartments.Close;
  qryDepartments.Open;

  qryTasks.Close;
  qryTasks.Open;

  btnJobFolderLink.Enabled := Length(qryJobInfo.FieldByName('JobFolderLink').AsString) > 0;
  sLF := qryJobInfo.FieldByName('LF_SIZE').AsString;

  GetSchedule(FScheduleID);
  GetTaskTimes(FScheduleID);

  qryIsAdmin.Close;
  qryIsAdmin.Parameters.ParamByName('UserID').Value := FUserID;
  qryIsAdmin.Open;
  IsAdmin := qryISAdmin.FieldByName('AllowTimeEst').AsBoolean;

  btnAdminMode.Enabled := IsAdmin;

  LockDownFields;
  Toolbar1.SetFocus;
end;

procedure TfrmTaskTrackingDEF.GetSchedule(const aScheduleID: integer);
begin
  datSchedule.Close;
  if aScheduleID = 0  then
  begin
    datSchedule.Open;
    datSchedule.Insert;
  end
  else
  begin
    datSchedule.Parameters.ParamByName('ScheduleID').Value := aScheduleID;
    datSchedule.Open;
  end;
end;

procedure TfrmTaskTrackingDEF.GetTaskTimes(const aScheduleID: integer);
begin
  datTaskTime.Close;
  datTaskTime.Parameters.ParamByName('ScheduleID').Value := aScheduleID;
  datTaskTime.Open;
end;

procedure TfrmTaskTrackingDEF.tvTimeCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
      (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmTaskTrackingDEF.tvTimeColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmTaskTrackingDEF.tvTimeEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  if datTaskTime.FieldByName('LoggedInDate').AsDateTime > Today - 1 then
    AAllow := True
  else
    AAllow := False;

  if Sender.Controller.SelectedRecordCount = 0 then AAllow := True;
end;

procedure TfrmTaskTrackingDEF.tvTimeEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if tvTime.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmTaskTrackingDEF.tvTimeKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if tvTime.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmTaskTrackingDEF.UpdateCompleteDate(const aJobID: integer;
  const aDate: TDateTime; const aTaskName, aUserID: String);
begin
  updCompleteDate.Parameters.ParamByName('TaskName').Value := aTaskName;
  updCompleteDate.Parameters.ParamByName('JobID').Value := aJobID;
  updCompleteDate.Parameters.ParamByName('CompleteDate').Value := aDate;
  updCompleteDate.Parameters.ParamByName('UserID').Value := aUserID;
  updCompleteDate.Execute;
end;

procedure TfrmTaskTrackingDEF.LockDownFields;
begin
  if datSchedule.FieldByName('Actual_Start_Date').IsNull then
    edStartDate.Enabled := True
  else
    edStartDate.Enabled := False;

  if (btnAdminMode.Down) or (datSchedule.FieldByName('Actual_Complete_Date').IsNull) then
  begin
    edDateNeeded.Enabled := True;
    cbAssignedEng.Enabled := True;
    memRequestComments.Enabled := True;
    edCompleteDate.Enabled := True;
    cbCancelReason.Enabled := True;
    edEstReworkHours.Enabled := True;
    memReworkComments.Enabled := True;
    cbTasks.Enabled := True;
    edEstTimeOnTask.Enabled := IsAdmin;
  end
  else
  begin
    edDateNeeded.Enabled := False;;
    cbAssignedEng.Enabled := False;;
    memRequestComments.Enabled := False;;
    edCompleteDate.Enabled := False;;
    cbCancelReason.Enabled := False;;
    edEstReworkHours.Enabled := False;;
    memReworkComments.Enabled := False;;
    cbTasks.Enabled := False;
  end;

  cbDepartment.Enabled := btnAdminMode.Down;
  cbTasks.Enabled := btnAdminMode.Down;
end;

procedure TfrmTaskTrackingDEF.qryTasksAfterOpen(DataSet: TDataSet);
begin
  btnTaskRequirements.Enabled :=
    Length(qryTasks.FieldByName('DocumentLink').AsString) > 0;
end;

procedure TfrmTaskTrackingDEF.SetAction(const Value: String);
begin
  FAction := Value;
end;

procedure TfrmTaskTrackingDEF.SetDepartmentID(const Value: integer);
begin
  FDepartmentID := Value;
end;

procedure TfrmTaskTrackingDEF.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmTaskTrackingDEF.SetScheduleID(const Value: integer);
begin
  FScheduleID := Value;
end;

procedure TfrmTaskTrackingDEF.SetTaskID(const Value: integer);
begin
  FTaskID := Value;
end;

procedure TfrmTaskTrackingDEF.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
