unit ufrmTaskDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxDBEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, Vcl.StdCtrls,
  System.UITypes;

type
  TfrmTaskDEF = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlTask: TJvCaptionPanel;
    datTasks: TFDQuery;
    dsTasks: TDataSource;
    qryTaskNameExists: TFDQuery;
    qryProductLine: TFDQuery;
    dsProductLine: TDataSource;
    Label3: TLabel;
    cbProductLineID: TcxDBLookupComboBox;
    Label4: TLabel;
    edtTaskName: TcxDBTextEdit;
    Label5: TLabel;
    qryStartReference: TFDQuery;
    dsStartReference: TDataSource;
    cbTaskReferenceStart: TcxDBLookupComboBox;
    procedure datTasksBeforePost(DataSet: TDataSet);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
  private
    FTaskID: integer;
    { Private declarations }
    function NameExists(const aProductLineID: integer; const aTaskName: string): boolean;
  public
    { Public declarations }
    property TaskID: integer read FTaskID write FTaskID;
  end;

var
  frmTaskDEF: TfrmTaskDEF;

implementation

{$R *.dfm}

uses udmProductProjectSchedule;

procedure TfrmTaskDEF.acCancelExecute(Sender: TObject);
begin
  datTasks.Cancel;
end;

procedure TfrmTaskDEF.acNewExecute(Sender: TObject);
begin
  if datTasks.State in [dsEdit, dsInsert] then datTasks.Post;
  datTasks.Insert;
  cbProductLineID.SetFocus;
end;

procedure TfrmTaskDEF.acSaveExecute(Sender: TObject);
begin
  if datTasks.State in [dsEdit, dsInsert] then datTasks.Post;
end;

procedure TfrmTaskDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled :=
    datTasks.Active and (datTasks.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmTaskDEF.datTasksBeforePost(DataSet: TDataSet);
begin
  if NameExists(DataSet.FieldByName('ProductLineID').AsInteger, DataSet.FieldByName('TaskName').AsString ) then
  begin
    MessageDlg('Task Name already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmTaskDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datTasks.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datTasks.Post;
    end;
  end;
end;

procedure TfrmTaskDEF.FormShow(Sender: TObject);
begin
  qryProductLine.Close;
  qryProductLine.Open();

  qryStartReference.Close;
  qryStartReference.Open();

  datTasks.Close;
  datTasks.ParamByName('TaskID').AsInteger := FTaskID;
  datTasks.Open();
//  cbBuilderID.Enabled := datTasks.RecordCount = 0;
end;

function TfrmTaskDEF.NameExists(const aProductLineID: integer;const aTaskName: string): boolean;
begin
  qryTaskNameExists.Close;
  qryTaskNameExists.ParamByName('ProductLineID').AsInteger := aProductLineID;
  qryTaskNameExists.ParamByName('TaskName').AsString := aTaskName;
  qryTaskNameExists.Open();
  Result :=
    (qryTaskNameExists.RecordCount  = 1) and (qryTaskNameExists.FieldByName('Count').AsInteger <> 0);
  qryTaskNameExists.Close;
end;

end.
