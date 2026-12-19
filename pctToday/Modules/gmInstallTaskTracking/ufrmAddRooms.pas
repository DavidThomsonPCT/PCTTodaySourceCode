unit ufrmAddRooms;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxLabel,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, cxDBEdit,
  Vcl.StdCtrls, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData, cxCurrencyEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, dxmdaset, System.UITypes, cxCalendar,
  dxUIAClasses, frxClass, frxDBSet, frCoreClasses, Vcl.Grids, Vcl.DBGrids,
  Vcl.Menus, dxBarBuiltInMenu, cxPC;

type
  TfrmAddRooms = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    pnlAddRooms: TJvCaptionPanel;
    qryRoomTypes: TFDQuery;
    dsRoomTypes: TDataSource;
    acAddRoom: TAction;
    btnEnterQtys: TButton;
    acEnterQtys: TAction;
    qryRoomExists: TFDQuery;
    btnAdmin: TToolButton;
    qryIsAdmin: TFDQuery;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    frxReport1: TfrxReport;
    frxDBDataset1: TfrxDBDataset;
    dsProgressReport: TDataSource;
    qryAllTasks: TFDQuery;
    frxDBDataset2: TfrxDBDataset;
    qryJobParts: TFDQuery;
    dsJobParts: TDataSource;
    qryProgressReport: TFDQuery;
    pmDeleteRooms: TPopupMenu;
    DeleteRoom1: TMenuItem;
    deleteRoom: TFDCommand;
    btnCopyRooms: TButton;
    qryCanCopy: TFDQuery;
    datRRooms: TFDQuery;
    dsRRooms: TDataSource;
    grdRRooms: TcxGrid;
    tvRRooms: TcxGridDBTableView;
    tvRRoomsID: TcxGridDBColumn;
    tvRRoomsJobID: TcxGridDBColumn;
    tvRRoomsNewJobID: TcxGridDBColumn;
    tvRRoomsCosmeticPart: TcxGridDBColumn;
    tvRRoomsRoomName: TcxGridDBColumn;
    tvRRoomsRoomNumber: TcxGridDBColumn;
    tvRRoomsRoomTypeID: TcxGridDBColumn;
    tvRRoomsLoggedBy: TcxGridDBColumn;
    tvRRoomsLoggedDate: TcxGridDBColumn;
    lvRRooms: TcxGridLevel;
    updCosmeticJobID: TFDCommand;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure acEnterQtysExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure mAddBeforePost(DataSet: TDataSet);
    procedure tvRoomsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure ToolButton3Click(Sender: TObject);
    procedure mAddNewRecord(DataSet: TDataSet);
    procedure DeleteRoom1Click(Sender: TObject);
    procedure btnCopyRoomsClick(Sender: TObject);
    procedure datRRoomsNewRecord(DataSet: TDataSet);
    procedure tvRRoomsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure datRRoomsBeforePost(DataSet: TDataSet);
    procedure tvRRoomsCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure datRRoomsAfterPost(DataSet: TDataSet);
  private
    FJobID: integer;
    FUserID: String;
    FJobNum: String;
    function RoomExists(const ARoomName: string; aRoomNumber: real; aJobID: integer): Boolean;
    function IsAdmin(const aUserID: String): boolean;
    procedure SaveRooms;
    procedure GetRooms;
    function CanCopy(const aJobID: integer): boolean;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property JobNum: String read FJobNum write FJobNum;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmAddRooms: TfrmAddRooms;

implementation

{$R *.dfm}

uses udmInstallTaskTracking, ufrmEnterRoomTaskQuantities, ufrmCopyRoomsTasksFromProject;

procedure TfrmAddRooms.acCancelExecute(Sender: TObject);
begin
  datRRooms.Cancel;
end;

procedure TfrmAddRooms.acEnterQtysExecute(Sender: TObject);
var
  frmEnterRoomTaskQuantities: TfrmEnterRoomTaskQuantities;
begin
  frmEnterRoomTaskQuantities := TfrmEnterRoomTaskQuantities.Create(Self);
  try
    frmEnterRoomTaskQuantities.JobID := FJobID;
    frmEnterRoomTaskQuantities.UserID := FUserID;
    frmEnterRoomTaskQuantities.ShowModal;
  finally
    frmEnterRoomTaskQuantities.Release;
  end;
end;

procedure TfrmAddRooms.acSaveExecute(Sender: TObject);
begin
  if datRRooms.State  in [dsEdit, dsInsert] then datRRooms.Post;
  SaveRooms;
end;

procedure TfrmAddRooms.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled :=
    datRRooms.Active and ((datRRooms.State in dsEditModes) or (datRRooms.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
  acEnterQtys.Enabled := not(acSave.Enabled);
end;

procedure TfrmAddRooms.btnCopyRoomsClick(Sender: TObject);
var
  frmCopyRoomsTasksFromProject: TfrmCopyRoomsTasksFromProject;
begin
  frmCopyRoomsTasksFromProject := TfrmCopyRoomsTasksFromProject.Create(Self);
  try
    frmCopyRoomsTasksFromProject.JobID := FJobID;
    frmCopyRoomsTasksFromProject.JobNum := FJobNum;
    frmCopyRoomsTasksFromProject.UserID := FUserID;
    frmCopyRoomsTasksFromProject.ShowModal;
  finally
    frmCopyRoomsTasksFromProject.Release;
    GetRooms;
    btnCopyRooms.Enabled := CanCopy(FJobID);
  end;
end;

function TfrmAddRooms.CanCopy(const aJobID: integer): boolean;
begin
  Result := False;
  qryCanCopy.Close;
  qryCanCopy.ParamByName('JobID').AsInteger := aJobID;
  qryCanCopy.Open();
  if (qryCanCopy.RecordCount = 1) then
  begin
    Result := qryCanCopy.FieldByName('ShowButton').AsBoolean;
  end;
  qryCanCopy.Close;
end;

procedure TfrmAddRooms.datRRoomsAfterPost(DataSet: TDataSet);
begin
  updCosmeticJobID.ParamByName('JobID').AsInteger := DataSet.FieldByName('NewJobID').AsInteger;
  updCosmeticJobID.ParamByName('Part').AsString := DataSet.FieldByName('CosmeticPart').AsString;
  updCosmeticJobID.Execute;
end;

procedure TfrmAddRooms.datRRoomsBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('RoomName').AsString) = 0 then
  begin
    MessageDlg('Please Enter a Room Name.', mtError, [mbOK], 0);
    Abort;
  end;

  if (DataSet.FieldByName('RoomNumber').IsNull) or (DataSet.FieldByName('RoomNumber').AsFloat = 0) then
  begin
    MessageDlg('Please Enter a Room Number.', mtError, [mbOK], 0);
    Abort;
  end;

  if DataSet.FieldByName('RoomTypeID').IsNull then
  begin
    MessageDlg('Please Select a Room Type.', mtError, [mbOK], 0);
    Abort;
  end;

  if (DataSet.State in [dsinsert]) and
    RoomExists(
      DataSet.FieldByName('RoomName').AsString,
       DataSet.FieldByName('RoomNumber').AsFloat,
        FJobID) then
  begin
    MessageDlg('Room Name and Number already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmAddRooms.datRRoomsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('NewJobID').AsInteger := FJobID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmAddRooms.DeleteRoom1Click(Sender: TObject);
var
  iRecordID : integer;
  sID: String;
begin
  inherited;
  if tvRRooms.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvRRooms.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvRRooms.DataController.GetValue(iRecordID, tvRRoomsID.Index));

  if (MessageDlg('Are you sure you want to Delete this Room?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    deleteRoom.ParamByName('ID').AsInteger := StrToIntDef(sID,0);
    deleteRoom.Execute();

    qryRoomTypes.Close;
    qryRoomTypes.Open();

    qryJobParts.Close;
    qryJobParts.ParamByName('JobID').AsInteger := FJobID;
    qryJobParts.Open();

    GetRooms;
  end;
end;

procedure TfrmAddRooms.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datRRooms.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then datRRooms.Post;
  end;
end;

procedure TfrmAddRooms.FormShow(Sender: TObject);
begin
  btnAdmin.Enabled := IsAdmin(FUserID);

  qryRoomTypes.Close;
  qryRoomTypes.Open();

  qryJobParts.Close;
  qryJobParts.ParamByName('JobID').AsInteger := FJobID;
  qryJobParts.Open();

  GetRooms;
  btnCopyRooms.Enabled := CanCopy(FJobID);
end;

procedure TfrmAddRooms.GetRooms;
begin
  datRRooms.Close;
  datRRooms.ParamByName('JobID').AsInteger := FJobID;
  datRRooms.Open();
end;

function TfrmAddRooms.IsAdmin(const aUserID: String): boolean;
begin
  Result := False;
  qryIsAdmin.Close;
  qryIsAdmin.ParamByName('UserID').AsString := aUserID;
  qryIsAdmin.Open();
  if qryIsAdmin.RecordCount = 1 then
  begin
    Result := qryIsAdmin.FieldByName('AllowRoomChange').AsBoolean;
  end;
  qryIsAdmin.Close;
end;

procedure TfrmAddRooms.mAddBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('RoomName').AsString) = 0 then
  begin
    MessageDlg('Please Enter a Room Name.', mtError, [mbOK], 0);
    Abort;
  end;

  if (DataSet.FieldByName('RoomNumber').IsNull) or (DataSet.FieldByName('RoomNumber').AsFloat = 0) then
  begin
    MessageDlg('Please Enter a Room Number.', mtError, [mbOK], 0);
    Abort;
  end;

  if DataSet.FieldByName('RoomTypeID').IsNull then
  begin
    MessageDlg('Please Select a Room Type.', mtError, [mbOK], 0);
    Abort;
  end;

  if (DataSet.State in [dsinsert]) and RoomExists(
      DataSet.FieldByName('RoomName').AsString,
       DataSet.FieldByName('RoomNumber').AsFloat,
        FJobID) then
  begin
    MessageDlg('Room Name and Number already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmAddRooms.mAddNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('RoomJobID').AsInteger := FJobID;
end;

function TfrmAddRooms.RoomExists(const ARoomName: string; aRoomNumber: real;
  aJobID: integer): Boolean;
begin
  Result := False;
  qryRoomExists.Close;
  qryRoomExists.ParamByName('RoomName').AsString := aRoomName;
  qryRoomExists.ParamByName('RoomNumber').AsFloat := aRoomNumber;
  qryRoomExists.ParamByName('JobID').AsInteger := aJobID;
  qryRoomExists.Open();
  if qryRoomExists.RecordCount = 1 then
  begin
    Result := qryRoomExists.FieldByName('RoomCount').AsInteger > 0;
  end;
  qryRoomExists.Close;
end;

procedure TfrmAddRooms.SaveRooms;
begin

end;

procedure TfrmAddRooms.ToolButton3Click(Sender: TObject);
begin
  qryProgressReport.Close;
  qryProgressReport.ParamByName('JobID').AsInteger := FJobID;
  qryProgressReport.Open();

  qryAllTasks.Close;
  qryAllTasks.ParamByName('JobID').AsInteger := FJobID;
  qryAllTasks.Open();

  if frxReport1.PrepareReport then frxReport1.ShowPreparedReport;

  qryProgressReport.Close;
end;

procedure TfrmAddRooms.tvRoomsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := btnAdmin.Down;
end;

procedure TfrmAddRooms.tvRRoomsCellClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : integer;
  sJobID, sJobNum: String;
begin
  if tvRRooms.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvRRooms.Controller.SelectedRecords[0].RecordIndex;
  FJobID :=  StrToIntDef(VarToStr(tvRRooms.DataController.GetValue(iRecordID, tvRRoomsNewJobID.Index)),0);
end;

procedure TfrmAddRooms.tvRRoomsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
//  AAllow := btnAdmin.Down;
end;

end.
