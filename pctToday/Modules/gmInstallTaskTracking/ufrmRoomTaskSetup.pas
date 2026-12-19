unit ufrmRoomTaskSetup;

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
  TfrmRoomTaskSetup = class(TForm)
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
    qryRoomType: TFDQuery;
    sdRoomType: TDataSource;
    cgTasks: TcxCheckGroup;
    qryTasks: TFDQuery;
    dsTasks: TDataSource;
    datSetup: TFDQuery;
    dsSetup: TDataSource;
    updRoomTaskSetup: TFDCommand;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure cgTasksPropertiesEditValueChanged(Sender: TObject);
  private
    FRoomTypeID: integer;
    FUserID: string;
    FLoading: boolean;
    procedure LoadTasks;
    { Private declarations }
  public
    { Public declarations }
    property RoomTypeID: integer read FRoomTypeID write FRoomTypeID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmRoomTaskSetup: TfrmRoomTaskSetup;

implementation

{$R *.dfm}

uses udmInstallTaskTracking;

{ TfrmRoomTaskSetup }

procedure TfrmRoomTaskSetup.acCancelExecute(Sender: TObject);
begin
  LoadTasks;
end;

procedure TfrmRoomTaskSetup.acSaveExecute(Sender: TObject);
var
  I, FTag: Integer;
begin
  for I := 0 to cgTasks.Properties.Items.Count - 1 do
  begin
    FTag := cgTasks.Properties.Items[i].Tag;
    updRoomTaskSetup.ParamByName('RoomTypeID').AsInteger := FRoomTypeID;
    updRoomTaskSetup.ParamByName('TaskID').AsInteger := FTag;
    updRoomTaskSetup.ParamByName('Checked').AsBoolean := (cgTasks.States[i] = cbsChecked);
    updRoomTaskSetup.Execute();
  end;
  datSetUp.Cancel;
  LoadTasks;
end;

procedure TfrmRoomTaskSetup.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datSetup.Active and (datSetup.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmRoomTaskSetup.cgTasksPropertiesEditValueChanged(Sender: TObject);
begin
  if not(FLoading) then datSetUp.Edit;
end;

procedure TfrmRoomTaskSetup.FormShow(Sender: TObject);
begin
  datSetup.Close;
  datSetup.ParamByName('RoomTypeID').Asinteger := FRoomTypeID;
  datSetup.Open();

  qryRoomType.Close;
  qryRoomType.ParamByName('RoomTypeID').AsInteger := FRoomTypeID;
  qryRoomType.Open();
  LoadTasks;
end;

procedure TfrmRoomTaskSetup.LoadTasks;
var
  I: integer;
begin
  FLoading := True;
  cgTasks.Properties.Items.Clear;
  qryTasks.Close;
  qryTasks.ParamByName('RoomTypeID').Asinteger := FRoomTypeID;
  qryTasks.Open;

  qryTasks.First;
  while not qryTasks.eof do
  begin
    with cgTasks.Properties.Items.Add do
    begin
      Tag := qryTasks.FieldByName('ID').AsInteger;
      Caption :=  qryTasks.FieldByName('Description').AsString;
    end;
    qryTasks.Next;
  end;

  qryTasks.First;
  while not qryTasks.eof do
  begin
    for I := 0 to cgTasks.Properties.Items.Count - 1 do
    begin
      if (cgTasks.Properties.Items[i].Tag = qryTasks.FieldByName('ID').AsInteger) and not(qryTasks.FieldByName('RoomTypeID').IsNull) then
        cgTasks.States[i] := cbsChecked;
    end;
    qryTasks.Next;
  end;
  qryTasks.Close;
//  cgTasks.Height := 50 +((cgTasks.Properties.Items.Count - 1) * 21);
  FLoading := False;
end;

end.
