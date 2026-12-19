unit ufrmSelectSpecialtyTasks;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, cxCurrencyEdit,
  cxTextEdit, cxCheckBox, cxContainer, cxDBEdit, cxLabel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ComCtrls, Vcl.ToolWin,
  cxMaskEdit, cxDropDownEdit, System.UITypes, Vcl.StdCtrls, cxVariants, cxDataUtils,
  dxUIAClasses;

type
  TfrmSelectSpecialtyTasks = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlTasks: TJvCaptionPanel;
    datTasks: TFDQuery;
    dsTasks: TDataSource;
    datTasksRoomTypeID: TIntegerField;
    datTasksTaskID: TIntegerField;
    datTasksRoomType: TStringField;
    datTasksTask: TStringField;
    datTasksAlreadySelected: TBooleanField;
    tvTasks: TcxGridDBTableView;
    lvTasks: TcxGridLevel;
    grdTasks: TcxGrid;
    tvTasksRoomTypeID: TcxGridDBColumn;
    tvTasksTaskID: TcxGridDBColumn;
    tvTasksRoomType: TcxGridDBColumn;
    tvTasksTask: TcxGridDBColumn;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    updJobTasks: TFDCommand;
    qryRooms: TFDQuery;
    dsRooms: TDataSource;
    pnlRoomInfo: TJvCaptionPanel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    edtRoomType: TcxDBTextEdit;
    cbJobRoom: TcxComboBox;
    tvTasksAlreadySelected: TcxGridDBColumn;
    tvTasksTaskQty: TcxGridDBColumn;
    datTasksTaskQty: TIntegerField;
    tvTasksUOM: TcxGridDBColumn;
    datTasksUOM: TStringField;
    delJobTasks: TFDCommand;
    edtRoomName: TcxDBTextEdit;
    edtRoomNumber: TcxDBCurrencyEdit;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure tvTasksEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure cbJobRoomPropertiesChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tvTasksTaskQtyPropertiesEditValueChanged(Sender: TObject);
  private
    FJobID: integer;
    FUserID: string;
    FRoomID: integer;
    procedure GetRooms(const aJobID, aRoomID: integer);
    procedure GetTasks(const aJobRoomID, aRoomTypeID: integer);
    procedure SaveTasks;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property RoomID: integer read FRoomID write FRoomID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmSelectSpecialtyTasks: TfrmSelectSpecialtyTasks;

implementation

{$R *.dfm}

uses udmInstallTaskTracking;

procedure TfrmSelectSpecialtyTasks.acCancelExecute(Sender: TObject);
begin
 if datTasks.State in [dsEdit, dsInsert] then datTasks.Post;
 datTasks.CancelUpdates;
 GetTasks(qryRooms.FieldByName('ID').AsInteger, qryRooms.FieldByName('RoomTypeID').AsInteger)
end;

procedure TfrmSelectSpecialtyTasks.acSaveExecute(Sender: TObject);
begin
  if datTasks.State in [dsEdit, dsInsert] then datTasks.Post;
  SaveTasks;
end;

procedure TfrmSelectSpecialtyTasks.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datTasks.Active and
    ((datTasks.State in [dsEdit, dsInsert]) or (datTasks.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmSelectSpecialtyTasks.cbJobRoomPropertiesChange(Sender: TObject);
begin
  qryRooms.Locate('RoomName',cbJobRoom.Text,[]);
  GetTasks(qryRooms.FieldByName('ID').AsInteger, qryRooms.FieldByName('RoomTypeID').AsInteger);
end;

procedure TfrmSelectSpecialtyTasks.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datTasks.State in [dsEdit, dsInsert] then datTasks.Post;
  if datTasks.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      SaveTasks
    else
      datTasks.CancelUpdates;
  end;
end;

procedure TfrmSelectSpecialtyTasks.FormShow(Sender: TObject);
begin
  GetRooms(FJobID, FRoomID);
end;

procedure TfrmSelectSpecialtyTasks.GetRooms(const aJobID, aRoomID: integer);
begin
  qryRooms.Close;
//  qryRooms.ParamByName('JobID').AsInteger := aJobID;
  qryRooms.ParamByName('RoomID').AsInteger := aRoomID;
  qryRooms.Open();

//  cbJobRoom.Properties.Items.Clear;
//  while not qryRooms.eof do
//  begin
//    cbJobRoom.Properties.Items.Append(qryRooms.FieldByName('RoomName').AsString);
//    qryRooms.Next;
//  end;
//  if cbJobRoom.Properties.Items.Count > 0 then cbJobRoom.ItemIndex := 0;
  GetTasks(qryRooms.FieldByName('ID').AsInteger, qryRooms.FieldByName('RoomTypeID').AsInteger)
end;

procedure TfrmSelectSpecialtyTasks.GetTasks(const aJobRoomID, aRoomTypeID: integer);
begin
  datTasks.Close;
  datTasks.ParamByName('JobRoomID').AsInteger := aJobRoomID;
  datTasks.ParamByName('RoomTypeID').AsInteger := aRoomTypeID;
  datTasks.Open();
  datTasks.First;
end;

procedure TfrmSelectSpecialtyTasks.SaveTasks;
begin
  datTasks.DisableControls;
  datTasks.Filter := 'AlreadySelected = True';
  datTasks.Filtered := True;
  datTasks.First;
  while not datTasks.eof do
  begin
    if datTasks.FieldByName('AlreadySelected').AsBoolean then
    begin
      updJobTasks.ParamByName('JobRoomID').AsInteger := qryRooms.FieldByName('ID').AsInteger;
      updJobTasks.ParamByName('TaskID').AsInteger := datTasks.FieldByName('TaskID').AsInteger;
      updJobTasks.ParamByName('TaskQty').AsInteger := datTasks.FieldByName('TaskQty').AsInteger;
      updJobTasks.ParamByName('UserID').AsString := FUserID;
      updJobTasks.Execute();
    end;
    datTasks.Next;
  end;

  datTasks.Filter := 'AlreadySelected = False';
  datTasks.Filtered := True;
  datTasks.First;
  while not datTasks.eof do
  begin
    if datTasks.FieldByName('TaskQty').IsNull then
    begin
      delJobTasks.ParamByName('TaskID').AsInteger := datTasks.FieldByName('TaskID').AsInteger;
      delJobTasks.ParamByName('JobRoomID').AsInteger := qryRooms.FieldByName('ID').AsInteger;
      delJobTasks.ParamByName('RoomTypeID').AsInteger := datTasks.FieldByName('RoomTypeID').AsInteger;
      delJobTasks.Execute();
    end;
    datTasks.Next;
  end;

  datTasks.Filtered := False;
  GetTasks(qryRooms.FieldByName('ID').AsInteger, qryRooms.FieldByName('RoomTypeID').AsInteger);
  datTasks.EnableControls;
end;

procedure TfrmSelectSpecialtyTasks.tvTasksEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvTasksAlreadySelected) or (AItem = tvTasksTaskQty) then AAllow:= True;
end;

procedure TfrmSelectSpecialtyTasks.tvTasksTaskQtyPropertiesEditValueChanged(
  Sender: TObject);
var
  Edit: TcxCustomEdit;
  Value: Double;
  View: TcxGridDBTableView;
  AnotherColumn: TcxGridColumn;
begin
  Edit := Sender as TcxCustomEdit;
  if VarIsNumericEx(Edit.EditValue) then
  begin
    Value := Edit.EditValue;
    Edit.PostEditValue; // To 'stick' the new value in the active cell
    View := grdTasks.FocusedView as TcxGridDBTableView;
    AnotherColumn := View.GetColumnByFieldName('AlreadySelected');
    View.DataController.SetEditValue(AnotherColumn.Index, true, evsValue);
  end;
end;

end.
