unit ufrmTask;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.StdCtrls, Vcl.ExtCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, Data.DB, cxDBData,
  cxTextEdit, Vcl.ComCtrls, Vcl.ToolWin, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxContainer, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxMaskEdit, cxCalendar,
  cxDBEdit, System.UITypes, cxSpinEdit, cxBlobEdit, Vcl.AppEvnts, ComObj,
  dxScrollbarAnnotations, Vcl.PlatformDefaultStyleActnCtrls, Vcl.ActnMan,
  Vcl.ActnCtrls;

type
  TfrmTask = class(TForm)
    pnlMain: TPanel;
    datTask: TFDQuery;
    dsTask: TDataSource;
    qryUser: TFDQuery;
    dsUser: TDataSource;
    datTaskTaskID: TFDAutoIncField;
    datTaskProjectID: TIntegerField;
    datTaskStatusID: TIntegerField;
    datTaskDescription: TStringField;
    datTaskStartDateTime: TSQLTimeStampField;
    datTaskClosedDateTime: TSQLTimeStampField;
    datTaskRequestDate: TSQLTimeStampField;
    datTaskRequestBy: TStringField;
    datTaskAssignedDate: TSQLTimeStampField;
    datTaskAssignedTo: TStringField;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    edtDescription: TcxDBTextEdit;
    Label4: TLabel;
    deStart: TcxDBDateEdit;
    Label5: TLabel;
    deClosed: TcxDBDateEdit;
    Label6: TLabel;
    deRequest: TcxDBDateEdit;
    Label7: TLabel;
    Label8: TLabel;
    deAssigned: TcxDBDateEdit;
    Label9: TLabel;
    qryProject: TFDQuery;
    qryStatus: TFDQuery;
    dsProject: TDataSource;
    dsStatus: TDataSource;
    qryRequestBy: TFDQuery;
    dsRequestBy: TDataSource;
    qryAssignedTo: TFDQuery;
    dsAssignedTo: TDataSource;
    cblProject: TcxDBLookupComboBox;
    cblStatus: TcxDBLookupComboBox;
    cblRequestBy: TcxDBLookupComboBox;
    cblAssignedTo: TcxDBLookupComboBox;
    Bevel1: TBevel;
    Label10: TLabel;
    tvComments: TcxGridDBTableView;
    lvComments: TcxGridLevel;
    grdComments: TcxGrid;
    datTaskComments: TFDQuery;
    dsTaskComments: TDataSource;
    tvCommentsCommentID: TcxGridDBColumn;
    tvCommentsTaskID: TcxGridDBColumn;
    tvCommentsComment: TcxGridDBColumn;
    tvCommentsCommentDate: TcxGridDBColumn;
    tvCommentsCommentBy: TcxGridDBColumn;
    qryCommentBy: TFDQuery;
    dsCommentBy: TDataSource;
    Label11: TLabel;
    deDueDate: TcxDBDateEdit;
    datTaskDueDate: TSQLTimeStampField;
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    Button1: TButton;
    ActionToolBar1: TActionToolBar;
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datTaskNewRecord(DataSet: TDataSet);
    procedure datTaskCommentsNewRecord(DataSet: TDataSet);
    procedure grdCommentsEnter(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
  private
    FProjectID: Integer;
    FTaskID: Integer;
    procedure SetProjectID(const Value: Integer);
    procedure SetTaskID(const Value: Integer);
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: Integer read FProjectID write SetProjectID;
    property TaskID: Integer read FTaskID write SetTaskID;
  end;

var
  frmTask: TfrmTask;

implementation

{$R *.dfm}

uses udmProgrammingTasks;

const
  olTaskItem = 3;
  olImportanceHigh = 2;
  olImportanceNormal = 1;
  olFolderTasks = 13;

procedure TfrmTask.acCancelExecute(Sender: TObject);
begin
  if datTask.State in [dsEdit, dsInsert] then datTask.Post;
  if datTask.UpdatesPending then datTask.CancelUpdates;

  if datTaskComments.State in [dsEdit, dsInsert] then datTaskComments.Post;
  if datTaskComments.UpdatesPending then datTaskComments.CancelUpdates;
end;

procedure TfrmTask.acNewExecute(Sender: TObject);
begin
  if datTask.State in [dsEdit, dsInsert] then datTask.Post;
  if datTaskComments.State in [dsEdit, dsInsert] then datTaskComments.Post;
  datTask.Insert;
end;

procedure TfrmTask.acSaveExecute(Sender: TObject);
var
  iErrors : integer;
begin
  if datTask.State in [dsEdit, dsInsert] then datTask.Post;
  if datTask.UpdatesPending then
  begin
    dmProgrammingTasks.conITAssests.StartTransaction;
    iErrors := datTask.ApplyUpdates;
    if iErrors = 0 then
    begin
      datTask.CommitUpdates;
      dmProgrammingTasks.conITAssests.Commit;
    end
    else
    dmProgrammingTasks.conITAssests.Rollback;
  end;

  if datTaskComments.State in [dsEdit, dsInsert] then datTaskComments.Post;
  if datTaskComments.UpdatesPending then
  begin
    dmProgrammingTasks.conITAssests.StartTransaction;
    iErrors := datTaskComments.ApplyUpdates;
    if iErrors = 0 then
    begin
      datTaskComments.CommitUpdates;
      dmProgrammingTasks.conITAssests.Commit;
    end
    else
    dmProgrammingTasks.conITAssests.Rollback;
  end;
  Close;
end;

procedure TfrmTask.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  if datTask.Active then
  begin
    acSave.Enabled := ((datTask.UpdatesPending) or (datTask.State in [dsEdit, dsInsert]) or
      ((datTaskComments.UpdatesPending) or (datTaskComments.State in [dsEdit, dsInsert])));

    acCancel.Enabled := acSave.Enabled;
    acNew.Enabled := not(acSave.Enabled);
  end;
end;

procedure TfrmTask.Button1Click(Sender: TObject);
var
  OutlookApp, Mapi, Inbox, Tasks, Newtask : Variant;
begin
  try
    OutlookApp := GetActiveOleObject('Outlook.Application');
  except
    OutlookApp := CreateOleObject('Outlook.Application');
  end;
  Mapi := OutlookApp.GetNameSpace('MAPI');
  Tasks := Mapi.GetDefaultFolder(olFolderTasks);

  Newtask := Tasks.Items.Add(olTaskItem);
  Newtask.Subject := datTask.FieldByName('Description').AsString;
  Newtask.Body := datTask.FieldByName('Description').AsString;
  //Newtask.Attachments.Add('c:\tmp\unit1.pas');
  if not(datTask.FieldByName('DueDate').IsNull) then
    Newtask.DueDate := datTask.FieldByName('DueDate').AsDateTime;
  if not(datTask.FieldByName('StartDateTime').IsNull) then
    Newtask.StartDate := datTask.FieldByName('StartDateTime').AsDateTime;

  //Newtask.ReminderMinutesBeforeStart := 20; // These give error
  //Newtask.Set_DueDate(Date + Time + 0.04);
  Newtask.ReminderSet := 1;
  Newtask.ReminderTime := 10;
  Newtask.ReminderPlaySound := 1;
  Newtask.ReminderOverrideDefault := 1;
  Newtask.Importance := olImportanceNormal;
  Newtask.Recipients.Add(datTask.FieldByName('AssignedTo').AsString);
  //Newtask.Display(True);
  Newtask.Assign;
  //Newtask.Save;
  Newtask.Send;
end;

procedure TfrmTask.datTaskCommentsNewRecord(DataSet: TDataSet);
begin
  GetEnvironmentVariable('username')
end;

procedure TfrmTask.datTaskNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProjectID').AsInteger := FProjectID;
  DataSet.FieldByName('StatusID').AsInteger := 1;
  DataSet.FieldByName('RequestDate').AsDateTime := Now;
end;

procedure TfrmTask.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datTask.State in [dsEdit, dsInsert] then datTask.Post;
  if datTask.UpdatesPending then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datTask.ApplyUpdates(0)
    else
      datTask.CancelUpdates;
  end;

  if datTaskComments.State in [dsEdit, dsInsert] then datTaskComments.Post;
  if datTaskComments.UpdatesPending then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datTaskComments.ApplyUpdates(0)
    else
      datTaskComments.CancelUpdates;
  end;
end;

procedure TfrmTask.FormShow(Sender: TObject);
begin
  qryUser.Close;
  qryProject.Close;
  qryStatus.Close;
  qryRequestBy.Close;
  qryAssignedTo.Close;
  qryCommentBy.Close;

  qryUser.Open();
  qryProject.Open();
  qryStatus.Open();
  qryRequestBy.Open();
  qryAssignedTo.Open();
  qryCommentBy.Open();

  datTask.Close;
  datTask.ParamByName('ProjectID').AsInteger := FProjectID;
  if FTaskID = -1 then
  begin
    datTask.Open();
    datTask.Insert;
  end
  else
  begin
    datTask.ParamByName('TaskID').AsInteger := FTaskID;
    datTask.Open();
  end;

  datTaskComments.Close;
  datTaskComments.Open();
end;

procedure TfrmTask.grdCommentsEnter(Sender: TObject);
var
  iErrors: Integer;
begin
  if datTask.State in [dsEdit, dsInsert] then datTask.Post;
  if datTask.UpdatesPending then
  begin
    dmProgrammingTasks.conITAssests.StartTransaction;
    iErrors := datTask.ApplyUpdates;
    if iErrors = 0 then
    begin
      datTask.CommitUpdates;
      dmProgrammingTasks.conITAssests.Commit;
    end
    else
    dmProgrammingTasks.conITAssests.Rollback;
  end;
end;

procedure TfrmTask.SetProjectID(const Value: Integer);
begin
  FProjectID := Value;
end;

procedure TfrmTask.SetTaskID(const Value: Integer);
begin
  FTaskID := Value;
end;

end.
