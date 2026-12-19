unit ufrmRoomTypesDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, JvExExtCtrls, JvExtComponent, JvCaptionPanel, System.Actions,
  Vcl.ActnList, cxCurrencyEdit, cxTextEdit, cxDBLookupComboBox, Vcl.StdCtrls,
  dxUIAClasses;

type
  TfrmRoomTypesDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlLookups: TJvCaptionPanel;
    tvLookups: TcxGridDBTableView;
    lvLookups: TcxGridLevel;
    grdLookups: TcxGrid;
    datRooms: TFDQuery;
    dsRooms: TDataSource;
    tvLookupsID: TcxGridDBColumn;
    tvLookupsDescription: TcxGridDBColumn;
    tvLookupsLoggedBy: TcxGridDBColumn;
    tvLookupsLoggedDate: TcxGridDBColumn;
    btnTasks: TButton;
    acTasks: TAction;
    tvLookupsNoofTasks: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure datRoomsNewRecord(DataSet: TDataSet);
    procedure tvLookupsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvLookupsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure acTasksExecute(Sender: TObject);
  private
    FUserID: String;
    procedure GetRooms;
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write FUserID;
  end;

var
  frmRoomTypesDEF: TfrmRoomTypesDEF;

implementation

{$R *.dfm}

uses udmInstallTaskTracking, ufrmRoomTaskSetUp;

procedure TfrmRoomTypesDEF.acCancelExecute(Sender: TObject);
begin
  datRooms.Cancel;
end;

procedure TfrmRoomTypesDEF.acSaveExecute(Sender: TObject);
begin
  if datRooms.State in [dsEdit, dsInsert] then datRooms.Post;
end;

procedure TfrmRoomTypesDEF.acTasksExecute(Sender: TObject);
var
  frmRoomTaskSetup: TfrmRoomTaskSetup;
  sRoomTypeID: String;
  iRecordID: integer;
begin
  if tvLookups.Controller.SelectedRecordCount < 1 then exit;
  if datRooms.State in [dsEdit, dsInsert] then datRooms.Post;

  iRecordID := tvLookups.Controller.SelectedRecords[0].RecordIndex;
  sRoomTypeID := tvLookups.DataController.GetValue(iRecordID, tvLookupsID.Index);

  frmRoomTaskSetup := TfrmRoomTaskSetup.Create(Self);
  try
    frmRoomTaskSetup.RoomTypeID := StrToIntDef(sRoomTypeID,0);
    frmRoomTaskSetup.UserID := FUserID;
    frmRoomTaskSetup.ShowModal;
  finally
    frmRoomTaskSetup.Release;
    GetRooms;
  end;
end;

procedure TfrmRoomTypesDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := ((datRooms.Active) and (datRooms.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
  acTasks.Enabled := not(acSave.Enabled);
end;

procedure TfrmRoomTypesDEF.datRoomsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmRoomTypesDEF.FormShow(Sender: TObject);
begin
  GetRooms;
end;

procedure TfrmRoomTypesDEF.GetRooms;
begin
  datRooms.Close;
  datRooms.Open();
end;

procedure TfrmRoomTypesDEF.tvLookupsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmRoomTypesDEF.tvLookupsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := True;
  if (AItem = tvLookupsLoggedBy) or (AItem = tvLookupsLoggedDate) or (AItem = tvLookupsNoofTasks) then
    AAllow := False;
end;

end.


