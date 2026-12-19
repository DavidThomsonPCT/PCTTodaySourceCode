unit ufrmLotStatusesDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.PlatformDefaultStyleActnCtrls, Vcl.ActnMan, Vcl.ToolWin, Vcl.ActnCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxCurrencyEdit, cxTextEdit, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.UITypes, dxUIAClasses,
  Data.Win.ADODB, cxCalendar;

type
  TfrmLotStatusesDEF = class(TForm)
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    dsLotStatuses: TDataSource;
    pnlCategories: TJvCaptionPanel;
    tvLotStatuses: TcxGridDBTableView;
    lvLotStatuses: TcxGridLevel;
    grdLotStatuses: TcxGrid;
    datLotStatuses: TADODataSet;
    tvLotStatusesID: TcxGridDBColumn;
    tvLotStatusesLotStatus: TcxGridDBColumn;
    tvLotStatusesDescription: TcxGridDBColumn;
    insChangeLog: TADOCommand;
    tvLotStatusesLoginDate: TcxGridDBColumn;
    tvLotStatusesLoginBy: TcxGridDBColumn;
    tvLotStatusesCancelledDate: TcxGridDBColumn;
    tvLotStatusesCancelledBy: TcxGridDBColumn;
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure tvLotStatusesDblClick(Sender: TObject);
    procedure datLotStatusesAfterPost(DataSet: TDataSet);
    procedure tvLotStatusesCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvLotStatusesColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvLotStatusesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvLotStatusesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvLotStatusesKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write FUserID;
  end;

var
  frmLotStatusesDEF: TfrmLotStatusesDEF;

implementation

{$R *.dfm}

uses udmProdSchedule, ufrmChangeLogLotStatus;

procedure TfrmLotStatusesDEF.acCancelExecute(Sender: TObject);
begin
  datLotStatuses.Cancel;
end;

procedure TfrmLotStatusesDEF.acNewExecute(Sender: TObject);
begin
  if datLotStatuses.State in [dsEdit, dsInsert] then datLotStatuses.Post;
  datLotStatuses.Insert;
end;

procedure TfrmLotStatusesDEF.acSaveExecute(Sender: TObject);
begin
  if datLotStatuses.State in [dsEdit, dsInsert] then datLotStatuses.Post;
end;

procedure TfrmLotStatusesDEF.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datLotStatuses.Active and (datLotStatuses.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled :=not(acSave.Enabled);
end;

procedure TfrmLotStatusesDEF.datLotStatusesAfterPost(DataSet: TDataSet);
begin
  insChangeLog.Parameters.ParamByName('SpecHomeID').Value := DataSet.FieldByName('ID').AsInteger;
  insChangeLog.Parameters.ParamByName('LoginDate').Value := Now;
  insChangeLog.Parameters.ParamByName('LoginBy').Value := FUserID;
  insChangeLog.Parameters.ParamByName('Description').Value := DataSet.FieldByName('Description').AsString;
  insChangeLog.Parameters.ParamByName('LongDescription').Value := DataSet.FieldByName('LongDescription').AsString;
  insChangeLog.Execute;

  datLotStatuses.Close;
  datLotStatuses.Open();
end;

procedure TfrmLotStatusesDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datLotStatuses.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datLotStatuses.Post
    else
      datLotStatuses.Cancel;
  end;
end;

procedure TfrmLotStatusesDEF.FormShow(Sender: TObject);
begin
  datLotStatuses.Close;
  datLotStatuses.Open();
end;

procedure TfrmLotStatusesDEF.tvLotStatusesCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
   (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmLotStatusesDEF.tvLotStatusesColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmLotStatusesDEF.tvLotStatusesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmLotStatusesDEF.tvLotStatusesDblClick(Sender: TObject);
var
  iRecordID : integer;
  sSpecHomeID: String;
  frmChangeLogLotStatus: TfrmChangeLogLotStatus;
begin
  inherited;
  if tvLotStatuses.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crSQLWait;
  iRecordID := tvLotStatuses.Controller.SelectedRecords[0].RecordIndex;
  sSpecHomeID :=  VarToStr(tvLotStatuses.DataController.GetValue(iRecordID, tvLotStatusesID.Index));

  frmChangeLogLotStatus := TfrmChangeLogLotStatus.Create(self);
  try
    frmChangeLogLotStatus.SpecHomeID := StrToIntDef(sSpecHomeID,0);
    frmChangeLogLotStatus.UserID := FUserID;
    frmChangeLogLotStatus.ShowModal;
  finally
    frmChangeLogLotStatus.Release;
  end;
  datLotStatuses.Close;
  datLotStatuses.Open();
  Screen.Cursor := crDefault;
end;

procedure TfrmLotStatusesDEF.tvLotStatusesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  if ((tvLotStatuses.Controller.FocusedRowIndex = -1) and
    ((AItem = tvLotStatusesLotStatus) or
     (AItem = tvLotStatusesDescription))) then
      AAllow := True
    else
      AAllow := False;
end;

procedure TfrmLotStatusesDEF.tvLotStatusesKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if tvLotStatuses.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

end.
