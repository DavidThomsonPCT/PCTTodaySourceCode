unit ufrmTimeTracker;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxTextEdit, cxDBEdit,
  cxLabel, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  Vcl.ComCtrls, dxCore, cxDateUtils, cxDropDownEdit, cxCalendar, cxMaskEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  Vcl.StdCtrls, Vcl.ToolWin, System.Actions, Vcl.ActnList, cxCurrencyEdit,
  Vcl.Menus, Vcl.ActnMan, Vcl.ActnCtrls, Vcl.PlatformDefaultStyleActnCtrls,
  System.ImageList, Vcl.ImgList, System.DateUtils, dxmdaset, System.UITypes,
  Vcl.Grids, Vcl.DBGrids, dxUIAClasses;

type
  TfrmTimeTracker = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    qryJobInfo: TFDQuery;
    dsJobInfo: TDataSource;
    datTime: TFDQuery;
    dsTime: TDataSource;
    qryDepartments: TFDQuery;
    dsDepartments: TDataSource;
    cxLabel2: TcxLabel;
    tvTime: TcxGridDBTableView;
    lvTime: TcxGridLevel;
    grdTime: TcxGrid;
    qryTasks: TFDQuery;
    dsTasks: TDataSource;
    qryUsers: TFDQuery;
    dsUsers: TDataSource;
    cbUserID: TcxLookupComboBox;
    ActionList1: TActionList;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    acSave: TAction;
    acCancel: TAction;
    acDateRange: TAction;
    tvTimeID: TcxGridDBColumn;
    tvTimeUserID: TcxGridDBColumn;
    tvTimeJobID: TcxGridDBColumn;
    tvTimeProjectID: TcxGridDBColumn;
    tvTimeTaskID: TcxGridDBColumn;
    tvTimeTimeOnTask: TcxGridDBColumn;
    tvTimeLoggedDate: TcxGridDBColumn;
    tvTimeLoggedBy: TcxGridDBColumn;
    tvTimeTrackingType: TcxGridDBColumn;
    pnlHeader: TPanel;
    tvTimeTask: TcxGridDBColumn;
    tvTimeDepartment: TcxGridDBColumn;
    tvTimeJobNum: TcxGridDBColumn;
    tvTimePart: TcxGridDBColumn;
    tvTimeJob_Name: TcxGridDBColumn;
    tvTimeContractor: TcxGridDBColumn;
    tvTimeOwner: TcxGridDBColumn;
    edtJobNum: TcxCurrencyEdit;
    cbParts: TcxComboBox;
    qryGetJobID: TFDQuery;
    qryGetParts: TFDQuery;
    qryJobsFound: TFDQuery;
    qryGetJobPartID: TFDQuery;
    edtContractor: TcxDBTextEdit;
    edtOwner: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    btnSave: TButton;
    memInput: TdxMemData;
    dsInput: TDataSource;
    memInputTrackingType: TStringField;
    memInputJobID: TIntegerField;
    memInputDepartmentID: TIntegerField;
    memInputTaskID: TIntegerField;
    memInputTimeOnTask: TFloatField;
    cbTrackingType: TcxDBComboBox;
    cbDepartmentID: TcxDBLookupComboBox;
    cbTaskID: TcxDBLookupComboBox;
    edtTimeOnTask: TcxDBCurrencyEdit;
    acSaveInput: TAction;
    datTimeID: TFDAutoIncField;
    datTimeUserID: TWideStringField;
    datTimeJobID: TIntegerField;
    datTimeProjectID: TIntegerField;
    datTimeTaskID: TIntegerField;
    datTimeTask: TWideStringField;
    datTimeDepartment: TWideStringField;
    datTimeTimeOnTask: TFloatField;
    datTimeLoggedDate: TSQLTimeStampField;
    datTimeLoggedBy: TWideStringField;
    datTimeTrackingType: TStringField;
    datTimeJobNum: TFloatField;
    datTimePart: TWideStringField;
    datTimeJob_Name: TWideStringField;
    datTimeContractor: TWideStringField;
    datTimeOwner: TWideStringField;
    cmdTrackTime: TFDCommand;
    cxLabel1: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    cxLabel6: TcxLabel;
    cxLabel7: TcxLabel;
    cxLabel8: TcxLabel;
    cxLabel9: TcxLabel;
    cxLabel10: TcxLabel;
    pmDelete: TPopupMenu;
    DeleteRecord1: TMenuItem;
    delTrackTime: TFDCommand;
    datTimeDepartmentID: TIntegerField;
    qryGridDepartments: TFDQuery;
    dsGridDepartments: TDataSource;
    qryGridTasks: TFDQuery;
    dsGridTasks: TDataSource;
    qryFilteredTasks: TFDQuery;
    dsFilteredTasks: TDataSource;
    memInputDateOfTask: TDateTimeField;
    datTimeDateOfTask: TSQLTimeStampField;
    tvTimeDateOfTask: TcxGridDBColumn;
    cxLabel11: TcxLabel;
    edtDateOfTask: TcxDBDateEdit;
    cxLabel12: TcxLabel;
    edtComments: TcxDBTextEdit;
    memInputComments: TStringField;
    tvTimeComments: TcxGridDBColumn;
    datTimeComments: TStringField;
    edtDate: TcxDateEdit;
    cxLabel13: TcxLabel;
    btnAdmin: TToolButton;
    qryIsAdmin: TFDQuery;
    MainMenu1: TMainMenu;
    Tools1: TMenuItem;
    Tasks1: TMenuItem;
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datTimeNewRecord(DataSet: TDataSet);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure edtJobNumEnter(Sender: TObject);
    procedure edtJobNumExit(Sender: TObject);
    procedure edtJobNumKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbPartsPropertiesCloseUp(Sender: TObject);
    procedure cbUserIDPropertiesCloseUp(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveInputExecute(Sender: TObject);
    procedure DeleteRecord1Click(Sender: TObject);
    procedure tvTimeEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvTimeTaskPropertiesCloseUp(Sender: TObject);
    procedure tvTimeTaskPropertiesInitPopup(Sender: TObject);
    procedure memInputNewRecord(DataSet: TDataSet);
    procedure cbTrackingTypePropertiesChange(Sender: TObject);
    procedure datTimeBeforePost(DataSet: TDataSet);
    procedure memInputBeforePost(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtDatePropertiesEditValueChanged(Sender: TObject);
    procedure btnAdminClick(Sender: TObject);
    procedure pnlToolBarDblClick(Sender: TObject);
    procedure Tasks1Click(Sender: TObject);
  private
    FJobID: integer;
    FUserID: String;
    FDateOfTask: TDateTime;
    FExceptionUserID: String;
    procedure FindJob(const aJobNum: integer);
    function JobMatchesFound(const aJobNum : integer): integer;
    function GetJobID(const aJobNum: integer): integer; overload;
    function GetJobID(const aJobNum: integer; const aPart: String): integer; overload;
    procedure GetParts(const aJobNum: integer);
    procedure GetJobData(const aJobID: integer);
    procedure GetTime(const aUserID: String; const aStart, aEnd: TDateTime);
    procedure Save;
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write FUserID;
    property DateOfTask: TDateTime read FDateOfTask write FDateOfTask;
    property ExceptionUserID: String read FExceptionUserID write FExceptionUserID;
  end;

var
  frmTimeTracker: TfrmTimeTracker;

implementation

{$R *.dfm}

uses udmTimeTracking, ufrmTimeTasks;

procedure TfrmTimeTracker.acCancelExecute(Sender: TObject);
begin
  datTime.Cancel;
  datTime.CancelUpdates;
end;

procedure TfrmTimeTracker.acSaveExecute(Sender: TObject);
begin
  if datTime.State in [dsEdit, dsinsert] then datTime.Post;
  Save;
end;

procedure TfrmTimeTracker.acSaveInputExecute(Sender: TObject);
begin
  if memInput.State in [dsEdit, dsInsert] then memInput.Post;

  datTime.Insert;
  if btnAdmin.Down then
    datTime.FieldByName('UserID').AsString := cbUserID.Text
  else
    datTime.FieldByName('UserID').AsString := FUserID;

  datTime.FieldByName('TrackingType').AsString := memInput.FieldByName('TrackingType').AsString;
  datTime.FieldByName('TaskID').AsInteger := memInput.FieldByName('TaskID').AsInteger;
  datTime.FieldByName('TimeOnTask').AsFloat := memInput.FieldByName('TimeOnTask').AsFloat;
  datTime.FieldByName('DateOfTask').AsDateTime := memInput.FieldByName('DateOfTask').AsDateTime;
  datTime.FieldByName('Comments').AsString := memInput.FieldByName('Comments').AsString;

  if memInput.FieldByName('TrackingType').AsString = 'Job' then
  begin
    datTime.FieldByName('JobID').AsInteger := FJobID;
    datTime.FieldByName('JobNum').AsInteger := Trunc(edtJobNum.Value);
    datTime.FieldByName('Part').AsString := cbParts.Text;
  end
  else
  if memInput.FieldByName('TrackingType').AsString = 'Project' then
  begin
    datTime.FieldByName('ProjectID').AsInteger := FJobID;
    datTime.FieldByName('JobNum').AsInteger := Trunc(edtJobNum.Value);
    datTime.FieldByName('Part').AsString := cbParts.Text;
  end;

  if (qryJobInfo.Active) and (qryJobInfo.RecordCount = 1) then
  begin
    datTime.FieldByName('Contractor').AsString := qryJobInfo.FieldByName('Contractor').AsString;
    datTime.FieldByName('Owner').AsString := qryJobInfo.FieldByName('Owner').AsString;
    datTime.FieldByName('Job_Name').AsString := qryJobInfo.FieldByName('Job_Name').AsString;
  end;

  if Length(cbDepartmentID.Text) > 0 then
  begin
    datTime.FieldByName('DepartmentID').AsInteger := qryDepartments.FieldByName('DepartmentID').AsInteger;
    datTime.FieldByName('Department').AsString := cbDepartmentID.Text;
  end;

  if Length(cbTaskID.Text) > 0 then
  begin
    datTime.FieldByName('TaskID').AsInteger := qryTasks.FieldByName('ID').AsInteger;
    datTime.FieldByName('Task').AsString := cbTaskID.Text;
  end;

  datTime.Post;
  Save;
  memInput.Close;
  memInput.Open;
  qryJobInfo.Close;
  edtJobNum.Clear;
  cbParts.Clear;
  cbTrackingType.SetFocus;
end;

procedure TfrmTimeTracker.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSaveInput.Enabled := memInput.Active and (memInput.State in [dsEdit, dsInsert]);
  acSave.Enabled := datTime.Active and ((datTime.State in [dsEdit, dsInsert]) or (datTime.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmTimeTracker.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datTime.Active and ((datTime.ChangeCount > 0) or (datTime.State in [dsEdit, dsinsert]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmTimeTracker.btnAdminClick(Sender: TObject);
begin
  if btnAdmin.Down then
  begin
    if Length(cbUserID.Text) = 0 then
    begin
      MessageDlg('Please select a User.', mtInformation, [mbOK], 0);
      btnAdmin.Down := False;
    end
    else
      MessageDlg('Tasks will by posted as '+cbUserID.Text+'.', mtInformation, [mbOK], 0);
  end
  else
  begin
    MessageDlg('Tasks will by posted as '+FUserID+'.', mtInformation, [mbOK], 0);
  end
end;

procedure TfrmTimeTracker.cbPartsPropertiesCloseUp(Sender: TObject);
begin
  if cbParts.ItemIndex < 0 then
  begin
    MessageDlg('Please Select a Part.', mtError, [mbOK], 0);
    exit;
  end;

  FJobID := GetJobID(Trunc(edtJobNum.Value), cbParts.Text);
  GetJobData(FJobID);
end;

procedure TfrmTimeTracker.cbTrackingTypePropertiesChange(Sender: TObject);
begin
  edtJobNum.Enabled := cbTrackingType.Text <> 'General';
  cbParts.Enabled := cbTrackingType.Text <> 'General';
end;

procedure TfrmTimeTracker.cbUserIDPropertiesCloseUp(Sender: TObject);
begin
  GetTime(cbUserID.Text, edtDate.Date, edtDate.Date);
end;

procedure TfrmTimeTracker.datTimeBeforePost(DataSet: TDataSet);
begin
//  if DaysBetween(Now,DataSet.FieldByName('DateOfTask').AsDateTime) > 7 then
//  begin
//    MessageDlg('Cannot change dates over 7 days old.', mtError, [mbOK], 0);
//    Abort;
//  end;

  if DataSet.FieldByName('TimeOnTask').AsFloat = 0 then
  begin
    MessageDlg('Time on Task is Required', mtError, [mbOK], 0);
    Abort;
  end;

  if DataSet.FieldByName('DateOfTask').IsNull then
  begin
    MessageDlg('Date of Task is Required', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmTimeTracker.datTimeNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
end;

procedure TfrmTimeTracker.DeleteRecord1Click(Sender: TObject);
var
  iRecordID : Integer;
  iID: Integer;
begin
  if tvTime.Controller.SelectedRecordCount < 1 then exit;

  if (MessageDlg('Are you sure you want to Delete this record?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    Screen.Cursor := crSQLWait;
    iRecordID := tvTime.Controller.SelectedRecords[0].RecordIndex;
    iID := StrToIntDef(VartoStr(tvTime.DataController.GetValue(iRecordID, tvTimeID.Index)),0);

    delTrackTime.ParamByName('ID').AsInteger := iID;
    delTrackTime.Execute();

    GetTime(cbUserID.Text, edtDate.Date, edtDate.Date);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmTimeTracker.edtDatePropertiesEditValueChanged(Sender: TObject);
begin
  if not(VarIsNull(edtDate.EditingValue)) then
    GetTime(cbUserID.Text, edtDate.EditingValue, edtDate.EditingValue);
end;

procedure TfrmTimeTracker.edtJobNumEnter(Sender: TObject);
begin
  FJobID := 0;
//  ResetForm;
end;

procedure TfrmTimeTracker.edtJobNumExit(Sender: TObject);
begin
  FindJob(Trunc(edtJobNum.Value));
end;

procedure TfrmTimeTracker.edtJobNumKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    FindJob(Trunc(edtJobNum.Value));
  end;
end;

procedure TfrmTimeTracker.FindJob(const aJobNum: integer);
begin
  if aJobNum > 0 then
  begin
    if JobMatchesFound(aJobNum) = 0 then
    begin
      MessageDlg('No Job Found.', mtError, [mbOK], 0);
      edtJobNum.SetFocus;
    end
    else
    if JobMatchesFound(aJobNum) = 1 then
    begin
      FJobID := GetJobID(aJobNum);
      cbParts.Enabled := False;
      GetJobData(FJobID);
    end
    else
    if JobMatchesFound(aJobNum) > 1 then
    begin
      cbParts.Enabled := True;
      GetParts(aJobNum);
      cbParts.SetFocus;
      cbParts.DroppedDown := true;
    end;
  end;
end;

procedure TfrmTimeTracker.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datTime.State in [dsEdit, dsinsert] then datTime.Post;
  if datTime.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then Save;
  end;
end;

procedure TfrmTimeTracker.FormShow(Sender: TObject);
var
  rDate: real;
begin
  tvTime.OptionsView.Header := False;
  edtDate.Date := Now;

  qryIsAdmin.Close;
  qryIsAdmin.ParamByName('UserID').Value := FUserID;
  qryIsAdmin.Open;
  btnAdmin.Enabled := (qryIsAdmin.RecordCount = 1) and (qryISAdmin.FieldByName('AllowTimeTracking').AsBoolean);
  qryIsAdmin.Close;

  qryUsers.Close;
  qryUsers.Open();

  qryDepartments.Close;
  qryDepartments.Open();

  qryTasks.Close;
  qryTasks.Open();

  qryGridDepartments.Close;
  qryGridDepartments.Open();

  qryGridTasks.Close;
  qryGridTasks.Open();

  qryFilteredTasks.Close;
  qryFilteredTasks.Open();

  memInput.Close;
  memInput.Open;

  rDate := FDateOfTask;
  if rDate > 0 then
  begin
//    qryUsers.Locate('UserID',FUserID,[]);
    cbUserID.Text := FExceptionUserID;
    edtDate.Date := FDateOfTask;
  end;
end;

function TfrmTimeTracker.GetJobID(const aJobNum: integer): integer;
begin
  Result := 0;
  qryGetJobID.Close;
  qryGetJobID.ParamByName('JobNum').AsInteger := aJobNum;
  qryGetJobID.Open();
  if qryGetJobID.RecordCount = 1 then
  begin
    Result := qryGetJobID.FieldByName('ID').AsInteger;
  end;
  qryGetJobID.Close;
end;

procedure TfrmTimeTracker.GetJobData(const aJobID: integer);
begin
  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').AsInteger := aJobID;
  qryJobInfo.Open();
end;

function TfrmTimeTracker.GetJobID(const aJobNum: integer;
  const aPart: String): integer;
begin
  Result := 0;
  qryGetJobPartID.Close;
  qryGetJobPartID.ParamByName('JobNum').AsInteger := aJobNum;
  qryGetJobPartID.ParamByName('Part').AsString := aPart;
  qryGetJobPartID.Open();
  if qryGetJobPartID.RecordCount = 1 then
  begin
    Result := qryGetJobPartID.FieldByName('ID').AsInteger;
  end;
  qryGetJobPartID.Close;
end;

procedure TfrmTimeTracker.GetParts(const aJobNum: integer);
begin
  qryGetParts.Close;
  qryGetParts.ParamByName('JobNum').AsInteger := aJobNum;
  qryGetParts.Open();
  if qryGetParts.RecordCount > 0 then
  begin
    cbParts.Properties.Items.Clear;
    while not qryGetParts.eof do
    begin
      cbParts.Properties.Items.Append(qryGetParts.FieldByName('Part').AsString);
      qryGetParts.Next;
    end;
  end;
  qryGetParts.Close;
end;

procedure TfrmTimeTracker.GetTime(const aUserID: String; const aStart,
  aEnd: TDateTime);
begin
  datTime.Close;
  datTime.ParamByName('UserID').AsString := aUserID;
  datTime.ParamByName('StartDate').AsDate := aStart;
  datTime.ParamByName('EndDate').AsDate := aEnd;
  datTime.Open();
end;

function TfrmTimeTracker.JobMatchesFound(const aJobNum: integer): integer;
begin
  Result := 0;
  qryJobsFound.Close;
  qryJobsFound.ParamByName('JobNum').AsInteger := aJobNum;
  qryJobsFound.Open();
  if qryJobsFound.RecordCount = 1 then
  begin
    Result := qryJobsFound.FieldByName('Matches').AsInteger;
  end;
  qryJobsFound.Close;
end;

procedure TfrmTimeTracker.memInputBeforePost(DataSet: TDataSet);
var
  dtCutOffDate:TDateTime;
begin
  dtCutOffDate := StrToDate('09/01/2023');
  if DataSet.FieldByName('DateOfTask').AsDateTime < dtCutOffDate then
  begin
    MessageDlg('Cannot enter dates before 9/1/2023.', mtError, [mbOK], 0);
    Abort;
  end;

//  if DaysBetween(Now,DataSet.FieldByName('DateOfTask').AsDateTime) > 7 then
//  begin
//    MessageDlg('Cannot enter dates over 7 days old.', mtError, [mbOK], 0);
//    Abort;
//  end;

  if DataSet.FieldByName('TrackingType').AsString = 'General' then
  else
  begin
    if FJobID = 0 then
    begin
      MessageDlg('Please select a Job.', mtError, [mbOK], 0);
      Abort;
    end;
  end;

  if DataSet.FieldByName('TimeOnTask').AsFloat = 0 then
  begin
    MessageDlg('Time on Task is Required', mtError, [mbOK], 0);
    Abort;
  end;

  if DataSet.FieldByName('DateOfTask').IsNull then
  begin
    MessageDlg('Date of Task is Required', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmTimeTracker.memInputNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('DateOfTask').AsDateTime := Now;
end;

procedure TfrmTimeTracker.pnlToolBarDblClick(Sender: TObject);
begin
  tvTime.OptionsView.Header := True;
end;

procedure TfrmTimeTracker.Save;
begin
  datTime.DisableControls;
  datTime.First;
  while not datTime.eof do
  begin
    cmdTrackTime.ParamByName('ID').AsInteger := datTime.FieldByName('ID').AsInteger;
    cmdTrackTime.ParamByName('UserID').AsString := datTime.FieldByName('UserID').AsString;
    cmdTrackTime.ParamByName('JobID').AsInteger := datTime.FieldByName('JobID').AsInteger;
    cmdTrackTime.ParamByName('ProjectID').AsInteger := datTime.FieldByName('ProjectID').AsInteger;
    cmdTrackTime.ParamByName('TaskID').AsInteger := datTime.FieldByName('TaskID').AsInteger;
    cmdTrackTime.ParamByName('TimeOnTask').AsFloat := datTime.FieldByName('TimeOnTask').AsFloat;
    cmdTrackTime.ParamByName('DateOfTask').AsDateTime := datTime.FieldByName('DateOfTask').AsDateTime;
    cmdTrackTime.ParamByName('Comments').AsString := datTime.FieldByName('Comments').AsString;
    cmdTrackTime.ParamByName('LoggedDate').AsDateTime := datTime.FieldByName('LoggedDate').AsDateTime;
    cmdTrackTime.ParamByName('LoggedBy').AsString := datTime.FieldByName('LoggedBy').AsString;
    cmdTrackTime.Execute();
    datTime.Next;
  end;
  datTime.EnableControls;
  GetTime(cbUserID.Text, edtDate.Date, edtDate.Date);
end;

procedure TfrmTimeTracker.Tasks1Click(Sender: TObject);
var
  frmTimeTasks: TfrmTimeTasks;
begin
  frmTimeTasks := TfrmTimeTasks.Create(Self);
  try
    frmTimeTasks.UserID := FUserID;
    frmTimeTasks.ShowModal;
  finally
    frmTimeTasks.Release;
  end;
end;

procedure TfrmTimeTracker.tvTimeEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvTimeTimeOnTask) or
      (AItem = tvTimeDepartment) or
       (AItem = tvTimeTask) or
        (AItem = tvTimeDateOfTask) or
         (AItem = tvTimeComments) then AAllow := True;
end;

procedure TfrmTimeTracker.tvTimeTaskPropertiesCloseUp(Sender: TObject);
begin
  TcxdbLookupComboBox(Sender).Properties.ListSource := dsGridTasks;
end;

procedure TfrmTimeTracker.tvTimeTaskPropertiesInitPopup(Sender: TObject);
begin
  TcxdbLookupComboBox(Sender).Properties.ListSource := dsFilteredTasks;
end;

end.
