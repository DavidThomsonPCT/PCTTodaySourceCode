unit ufrmProjectTaskDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  System.Actions, Vcl.ActnList, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxCurrencyEdit,
  cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, Vcl.StdCtrls, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, System.UITypes;

type
  TfrmProjectTaskDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    pnlProjectTask: TJvCaptionPanel;
    dsProjectTasks: TDataSource;
    datProjectTasks: TFDQuery;
    qryTaskList: TFDQuery;
    dsTaskList: TDataSource;
    Label7: TLabel;
    cbTaskID: TcxDBLookupComboBox;
    Label8: TLabel;
    edtTaskStart: TcxDBCurrencyEdit;
    Label9: TLabel;
    edtTaskDuration: TcxDBCurrencyEdit;
    pnlBuilder: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    edtBuilder: TcxDBTextEdit;
    edtProjectName: TcxDBTextEdit;
    qryProject: TFDQuery;
    dsProject: TDataSource;
    qryTaskExists: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datProjectTasksNewRecord(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure datProjectTasksBeforePost(DataSet: TDataSet);
  private
    FProjectID: integer;
    FTaskScheduleID: integer;
    { Private declarations }
    function TaskExists(const aProjectID, aTaskID: integer): boolean;
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
    property TaskScheduleID: integer read FTaskScheduleID write FTaskScheduleID;
  end;

var
  frmProjectTaskDEF: TfrmProjectTaskDEF;

implementation

{$R *.dfm}

uses udmProductProjectSchedule;

procedure TfrmProjectTaskDEF.acCancelExecute(Sender: TObject);
begin
  datProjectTasks.Cancel;
end;

procedure TfrmProjectTaskDEF.acNewExecute(Sender: TObject);
begin
  if datProjectTasks.State in [dsEdit, dsInsert] then datProjectTasks.Post;
  datProjectTasks.Insert;
end;

procedure TfrmProjectTaskDEF.acSaveExecute(Sender: TObject);
begin
  if datProjectTasks.State in [dsEdit, dsInsert] then datProjectTasks.Post;
end;

procedure TfrmProjectTaskDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled :=
    datProjectTasks.Active and (datProjectTasks.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmProjectTaskDEF.datProjectTasksBeforePost(DataSet: TDataSet);
begin
  if TaskExists(DataSet.FieldByName('ProjectID').AsInteger, DataSet.FieldByName('TaskID').Asinteger) then
  begin
    MessageDlg('Task Name already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmProjectTaskDEF.datProjectTasksNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProjectID').AsInteger := FProjectID;
end;

procedure TfrmProjectTaskDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datProjectTasks.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datProjectTasks.Post;
    end;
  end;
end;

procedure TfrmProjectTaskDEF.FormShow(Sender: TObject);
begin
  qryTaskList.Close;
  qryTaskList.Open();

  qryProject.Close;
  qryProject.ParamByName('ProjectID').AsInteger := FProjectID;
  qryProject.Open();

  datProjectTasks.Close;
  datProjectTasks.ParamByName('TaskScheduleID').AsInteger := FTaskScheduleID;
  datProjectTasks.Open();
end;

function TfrmProjectTaskDEF.TaskExists(const aProjectID,
  aTaskID: integer): boolean;
begin
  qryTaskExists.Close;
  qryTaskExists.ParamByName('ProjectID').AsInteger := aProjectID;
  qryTaskExists.ParamByName('TaskID').AsInteger := aTaskID;
  qryTaskExists.Open();
  Result :=
    (qryTaskExists.RecordCount  = 1) and (qryTaskExists.FieldByName('Count').AsInteger <> 0);
  qryTaskExists.Close;
end;

end.
