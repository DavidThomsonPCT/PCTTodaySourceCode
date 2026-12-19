unit ufrmTaskDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, cxGraphics, dxUIAClasses, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxLabel,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxImageComboBox, cxDBEdit,
  cxCurrencyEdit, cxMemo, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxTextEdit, Vcl.StdCtrls, cxGroupBox,
  cxCheckGroup, System.UITypes, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxGridCustomView, cxGrid;

type
  TfrmTaskDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datTask: TFDQuery;
    dsTask: TDataSource;
    qryUOM: TFDQuery;
    qryLevels: TFDQuery;
    dsUOM: TDataSource;
    dsLevels: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel5: TcxLabel;
    cxLabel6: TcxLabel;
    cxLabel7: TcxLabel;
    cxLabel8: TcxLabel;
    edtDescription: TcxDBTextEdit;
    cbUOM: TcxDBLookupComboBox;
    cbTaskLevelID: TcxDBLookupComboBox;
    mUOMDescription: TcxDBMemo;
    edtSotOrder: TcxDBCurrencyEdit;
    cbSpecialty: TcxDBImageComboBox;
    cxDBImageComboBox1: TcxDBImageComboBox;
    datSetup: TFDQuery;
    dsSetup: TDataSource;
    cgRooms: TcxCheckGroup;
    updTaskRoomSetup: TFDCommand;
    qryRooms: TFDQuery;
    dsRooms: TDataSource;
    datTaskTimes: TFDQuery;
    dsTaskTimes: TDataSource;
    pnlTimes: TJvCaptionPanel;
    grdTimes: TcxGrid;
    tvTimes: TcxGridDBTableView;
    tvTimesID: TcxGridDBColumn;
    tvTimesTaskID: TcxGridDBColumn;
    tvTimesDescription: TcxGridDBColumn;
    tvTimesTimePerTask: TcxGridDBColumn;
    tvTimesActive: TcxGridDBColumn;
    tvTimesLoggedBy: TcxGridDBColumn;
    tvTimesLoggedDate: TcxGridDBColumn;
    lvTimes: TcxGridLevel;
    procedure FormShow(Sender: TObject);
    procedure datTaskNewRecord(DataSet: TDataSet);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acCancelExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cgRoomsPropertiesEditValueChanged(Sender: TObject);
    procedure datTaskAfterPost(DataSet: TDataSet);
    procedure dsTaskStateChange(Sender: TObject);
    procedure datTaskTimesNewRecord(DataSet: TDataSet);
    procedure tvTimesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvTimesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure datTaskAfterOpen(DataSet: TDataSet);
  private
    FTaskID: integer;
    FUserID: string;
    FLoading: boolean;
    procedure LoadSpecialtyRooms;
    { Private declarations }
  public
    { Public declarations }
    property TaskID: integer read FTaskID write FTaskID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmTaskDEF: TfrmTaskDEF;

implementation

{$R *.dfm}

uses udmInstallTaskTracking;

procedure TfrmTaskDEF.acCancelExecute(Sender: TObject);
begin
  datTask.Cancel;
  datTaskTimes.Cancel;
  datSetUp.Cancel;
  LoadSpecialtyRooms;
end;

procedure TfrmTaskDEF.acSaveExecute(Sender: TObject);
var
  I, FTag: Integer;
begin
  if datTask.State in [dsEdit, dsinsert] then datTask.Post;
  if datTaskTimes.State in [dsEdit, dsInsert] then datTaskTimes.Post;
  for I := 0 to cgRooms.Properties.Items.Count - 1 do
  begin
    FTag := cgRooms.Properties.Items[i].Tag;
    updTaskRoomSetup.ParamByName('RoomTypeID').AsInteger := FTag;
    updTaskRoomSetup.ParamByName('TaskID').AsInteger := FTaskID;
    updTaskRoomSetup.ParamByName('Checked').AsBoolean := (cgRooms.States[i] = cbsChecked);
    updTaskRoomSetup.Execute();
  end;
  datSetUp.Cancel;
  LoadSpecialtyRooms;
end;

procedure TfrmTaskDEF.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datTask.Active and (datTask.State in [dsEdit, dsinsert])) or
     (datTaskTimes.Active and (datTaskTimes.State in [dsEdit, dsinsert])) or
      (datSetup.Active and (datSetup.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmTaskDEF.cgRoomsPropertiesEditValueChanged(Sender: TObject);
begin
  if not(FLoading) then datSetUp.Edit;
end;

procedure TfrmTaskDEF.datTaskAfterOpen(DataSet: TDataSet);
begin
  if DataSet.RecordCount = 1 then
  begin
    datSetup.Close;
    datSetup.ParamByName('RoomTypeID').Asinteger := FTaskID;
    datSetup.Open();

    datTaskTimes.Close;
    datTaskTimes.ParamByName('TaskID').AsInteger := FTaskID;
    datTaskTimes.Open();

    LoadSpecialtyRooms;
  end;
end;

procedure TfrmTaskDEF.datTaskAfterPost(DataSet: TDataSet);
begin
  FTaskID := DataSet.FieldByName('ID').AsInteger;
end;

procedure TfrmTaskDEF.datTaskNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmTaskDEF.datTaskTimesNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('TaskID').AsInteger := FTaskID;
  DataSet.FieldByName('Active').AsBoolean := True;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmTaskDEF.dsTaskStateChange(Sender: TObject);
begin
  cgRooms.Enabled := datTask.State <> dsInsert;
  pnlTimes.Enabled := cgRooms.Enabled;
end;

procedure TfrmTaskDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datTask.State in [dsEdit, dsinsert]) or
      (datTaskTimes.State in [dsEdit, dsinsert]) or
       (datSetup.State in [dsEdit, dsinsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datTask.State in [dsEdit, dsinsert] then datTask.Post;
      if datTaskTimes.State in [dsEdit, dsinsert] then datTaskTimes.Post;
      if datSetup.State in [dsEdit, dsinsert] then datSetup.Post;
    end
    else
    begin
      datTask.Cancel;
      datTaskTimes.Cancel;
      datSetup.Cancel;
    end;
  end;
end;

procedure TfrmTaskDEF.FormShow(Sender: TObject);
begin
  qryUOM.Close;
  qryUOM.Open();

  qryLevels.Close;
  qryLevels.Open();

  datTask.Close;
  datTask.ParamByName('TaskID').AsInteger := FTaskID;
  datTask.Open();
end;

procedure TfrmTaskDEF.LoadSpecialtyRooms;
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

procedure TfrmTaskDEF.tvTimesCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmTaskDEF.tvTimesEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := True;
  if (AItem = tvTimesLoggedBy) or (AItem = tvTimesLoggedDate) then
    AAllow := False;
end;

end.
