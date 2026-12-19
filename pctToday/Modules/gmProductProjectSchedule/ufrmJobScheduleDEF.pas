unit ufrmJobScheduleDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, cxDBEdit, Vcl.StdCtrls,
  cxCurrencyEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, Vcl.ComCtrls,
  Vcl.ToolWin, System.Actions, Vcl.ActnList, System.UITypes, dxUIAClasses;

type
  TfrmJobScheduleDEF = class(TForm)
    pnlTaskInfo: TJvCaptionPanel;
    pnlSchedule: TJvCaptionPanel;
    qryTaskInfo: TFDQuery;
    datSchedule: TFDQuery;
    dsTaskInfo: TDataSource;
    dsSchedule: TDataSource;
    Label12: TLabel;
    edtProjectName: TcxDBTextEdit;
    Label11: TLabel;
    edtJobNumPart: TcxDBTextEdit;
    edtBuilderName: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    edtJobLocation: TcxDBTextEdit;
    Label4: TLabel;
    edtCommittedDeliveryDate: TcxDBDateEdit;
    edtTaskDuration: TcxDBCurrencyEdit;
    edtTaskStart: TcxDBCurrencyEdit;
    edtAdjustment: TcxDBCurrencyEdit;
    edtTaskStarted: TcxDBDateEdit;
    edtTaskComplete: TcxDBDateEdit;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    edtCalcSchedule: TcxDBDateEdit;
    datScheduleID: TFDAutoIncField;
    datScheduleProjectID: TIntegerField;
    datScheduleJobID: TIntegerField;
    datScheduleTaskID: TIntegerField;
    datScheduleTaskStarted: TSQLTimeStampField;
    datScheduleTaskComplete: TSQLTimeStampField;
    datScheduleScheduleTaskStart: TSQLTimeStampField;
    datScheduleAdjustment: TIntegerField;
    datScheduleCalcSchedule: TDateTimeField;
    Label10: TLabel;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    Label13: TLabel;
    edtTaskName: TcxDBTextEdit;
    Label14: TLabel;
    edtProductLine: TcxDBTextEdit;
    edtTaskStartedBy: TcxDBTextEdit;
    Label15: TLabel;
    Label16: TLabel;
    edtTaskCompleteBy: TcxDBTextEdit;
    datScheduleTaskStartedBy: TStringField;
    datScheduleTaskCompleteBy: TStringField;
    procedure FormShow(Sender: TObject);
    procedure datScheduleCalcFields(DataSet: TDataSet);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtTaskStartedPropertiesCloseUp(Sender: TObject);
    procedure edtTaskCompletePropertiesCloseUp(Sender: TObject);
  private
    FProjectID: integer;
    FJobID: integer;
    FTaskID: integer;
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
    property JobID: integer read FJobID write FJobID;
    property TaskID: integer read FTaskID write FTaskID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmJobScheduleDEF: TfrmJobScheduleDEF;

implementation

{$R *.dfm}

uses udmProductProjectSchedule;

procedure TfrmJobScheduleDEF.acCancelExecute(Sender: TObject);
begin
  datSchedule.Cancel;
end;

procedure TfrmJobScheduleDEF.acSaveExecute(Sender: TObject);
begin
  if datSchedule.State in [dsEdit, dsInsert] then datSchedule.Post;
end;

procedure TfrmJobScheduleDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datSchedule.Active and (datSchedule.State in [dsEdit, dsinsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmJobScheduleDEF.datScheduleCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('CalcSchedule').AsDateTime :=
      (qryTaskInfo.FieldByName('TaskStart').AsInteger +
        DataSet.FieldByName('Adjustment').AsInteger +
         qryTaskInfo.FieldByName('Committed_Delivery_Date').AsDateTime);
end;

procedure TfrmJobScheduleDEF.edtTaskCompletePropertiesCloseUp(Sender: TObject);
begin
  if datSchedule.State in [dsEdit, dsInsert] then
  begin
    if Length(edtTaskStarted.Text) = 0 then
      datSchedule.FieldByName('TaskCompleteBy').Clear
    else
      datSchedule.FieldByName('TaskCompleteBy').AsString := FUserID;
  end;
end;

procedure TfrmJobScheduleDEF.edtTaskStartedPropertiesCloseUp(Sender: TObject);
begin
  if datSchedule.State in [dsEdit, dsInsert] then
  begin
    if Length(edtTaskStarted.Text) = 0 then
      datSchedule.FieldByName('TaskStartedBy').Clear
    else
      datSchedule.FieldByName('TaskStartedBy').AsString := FUserID;
  end;
end;

procedure TfrmJobScheduleDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datSchedule.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
     datSchedule.Post
    else
     datSchedule.Cancel;
  end;
end;

procedure TfrmJobScheduleDEF.FormShow(Sender: TObject);
begin
  qryTaskInfo.Close;
  qryTaskInfo.ParamByName('JobID').AsInteger := FJobID;
  qryTaskInfo.ParamByName('TaskID').AsInteger := FTaskID;
  qryTaskInfo.Open;

  datSchedule.Close;
  datSchedule.ParamByName('ProjectID').AsInteger := FProjectID;
  datSchedule.ParamByName('JobID').AsInteger := FJobID;
  datSchedule.ParamByName('TaskID').AsInteger := FTaskID;
  datSchedule.Open;
end;

end.
