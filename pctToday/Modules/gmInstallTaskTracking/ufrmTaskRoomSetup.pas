unit ufrmTaskRoomSetup;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxTextEdit, cxDBEdit, cxLabel, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  cxGroupBox, cxCheckGroup, dxUIAClasses;

type
  TfrmTaskRoomSetup = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    pnlSetup: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    qryTask: TFDQuery;
    sdTask: TDataSource;
    cgRooms: TcxCheckGroup;
    qryRooms: TFDQuery;
    dsRooms: TDataSource;
    datSetup: TFDQuery;
    dsSetup: TDataSource;
    updTaskRoomSetup: TFDCommand;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure cgTasksPropertiesEditValueChanged(Sender: TObject);
  private
    FTaskID: integer;
    FUserID: string;
    FLoading: boolean;
    procedure LoadTasks;
    { Private declarations }
  public
    { Public declarations }
    property TaskID: integer read FTaskID write FTaskID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmTaskRoomSetup: TfrmTaskRoomSetup;

implementation

{$R *.dfm}

uses udmInstallTaskTracking;

{ TfrmTaskRoomSetup }

procedure TfrmTaskRoomSetup.acCancelExecute(Sender: TObject);
begin
  LoadTasks;
end;

procedure TfrmTaskRoomSetup.acSaveExecute(Sender: TObject);
var
  I, FTag: Integer;
begin
  for I := 0 to cgRooms.Properties.Items.Count - 1 do
  begin
    FTag := cgRooms.Properties.Items[i].Tag;
    updTaskRoomSetup.ParamByName('RoomTypeID').AsInteger := FTag;
    updTaskRoomSetup.ParamByName('TaskID').AsInteger := FTaskID;
    updTaskRoomSetup.ParamByName('Checked').AsBoolean := (cgRooms.States[i] = cbsChecked);
    updTaskRoomSetup.Execute();
  end;
  datSetUp.Cancel;
  LoadTasks;
end;

procedure TfrmTaskRoomSetup.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datSetup.Active and (datSetup.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmTaskRoomSetup.cgTasksPropertiesEditValueChanged(Sender: TObject);
begin
  if not(FLoading) then datSetUp.Edit;
end;

procedure TfrmTaskRoomSetup.FormShow(Sender: TObject);
begin
  datSetup.Close;
  datSetup.ParamByName('RoomTypeID').Asinteger := FTaskID;
  datSetup.Open();

  qryTask.Close;
  qryTask.ParamByName('TaskID').AsInteger := FTaskID;
  qryTask.Open();
  LoadTasks;
end;

procedure TfrmTaskRoomSetup.LoadTasks;
var
  I: integer;
begin
  FLoading := True;
  cgRooms.Properties.Items.Clear;
  qryRooms.Close;
  qryRooms.ParamByName('TaskID').Asinteger := FTaskID;
  qryRooms.Open;

  qryRooms.First;
  while not qryRooms.eof do
  begin
    with cgRooms.Properties.Items.Add do
    begin
      Tag := qryRooms.FieldByName('ID').AsInteger;
      Caption :=  qryRooms.FieldByName('Description').AsString;
    end;
    qryRooms.Next;
  end;

  qryRooms.First;
  while not qryRooms.eof do
  begin
    for I := 0 to cgRooms.Properties.Items.Count - 1 do
    begin
      if (cgRooms.Properties.Items[i].Tag = qryRooms.FieldByName('ID').AsInteger) and not(qryRooms.FieldByName('TaskID').IsNull) then
        cgRooms.States[i] := cbsChecked;
    end;
    qryRooms.Next;
  end;
  qryRooms.Close;
  FLoading := False;
end;

end.
