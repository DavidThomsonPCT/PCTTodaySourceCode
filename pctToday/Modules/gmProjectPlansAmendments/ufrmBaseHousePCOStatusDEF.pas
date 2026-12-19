unit ufrmBaseHousePCOStatusDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGraphics, dxUIAClasses,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxMemo, cxDBEdit, cxCurrencyEdit, cxTextEdit, cxLabel, Vcl.StdCtrls,
  cxImage, System.Actions, Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin, System.StrUtils,
  cxButtonEdit, System.UITypes, cxDBLookupComboBox, cxCalendar, Vcl.Menus,
  cxMaskEdit, cxDropDownEdit, cxButtons;

type
  TfrmBaseHousePCOStatusDEF = class(TForm)
    datPlanInfo: TFDQuery;
    dsPlanInfo: TDataSource;
    qryRooms: TFDQuery;
    dsRooms: TDataSource;
    alPlan: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnAdmin: TToolButton;
    qryAllowProjectSetup: TFDQuery;
    qryShowOCIP: TFDQuery;
    datChangeLog: TFDQuery;
    dsChangeLog: TDataSource;
    qryPCOStatus: TFDQuery;
    dsPCOStatus: TDataSource;
    updProjectPlansContractAddendum: TFDCommand;
    datEdits: TFDQuery;
    dsEdits: TDataSource;
    pnlMain: TPanel;
    pnl: TJvCaptionPanel;
    mNotes: TcxDBMemo;
    cxLabel4: TcxLabel;
    cxLabel1: TcxLabel;
    edtPlan: TcxDBTextEdit;
    pnlPCOStatus: TJvCaptionPanel;
    grdChangeLog: TcxGrid;
    tvChangeLog: TcxGridDBTableView;
    tvChangeLogID: TcxGridDBColumn;
    tvChangeLogFieldMeasureBooksID: TcxGridDBColumn;
    tvChangeLogPCOStatusID: TcxGridDBColumn;
    tvChangeLogNotes: TcxGridDBColumn;
    tvChangeLogLoggedBy: TcxGridDBColumn;
    tvChangeLogLoggedDate: TcxGridDBColumn;
    lvChangeLog: TcxGridLevel;
    pnlEdits: TJvCaptionPanel;
    grdEdits: TcxGrid;
    tvEdits: TcxGridDBTableView;
    tvEditsID: TcxGridDBColumn;
    tvEditsNotes: TcxGridDBColumn;
    tvEditsApprovedLoggedBy: TcxGridDBColumn;
    tvEditsApprovedLoggedDate: TcxGridDBColumn;
    tvEditsCompletedLoggedBy: TcxGridDBColumn;
    tvEditsCompletedLoggedDate: TcxGridDBColumn;
    lvEdits: TcxGridLevel;
    JvCaptionPanel1: TJvCaptionPanel;
    cxLabel3: TcxLabel;
    edtBaseHouseAmount: TcxDBCurrencyEdit;
    lblOCIP: TcxLabel;
    edtOCIPAmount: TcxDBCurrencyEdit;
    cxButton1: TcxButton;
    cxLabel5: TcxLabel;
    cxLabel6: TcxLabel;
    edtCancelledDate: TcxDBDateEdit;
    edtCancelledBy: TcxDBTextEdit;
    btnRooms: TcxButton;
    qryPCOInfo: TFDQuery;
    dsPCOInfo: TDataSource;
    cxLabel2: TcxLabel;
    edtBaseHouseLF: TcxDBCurrencyEdit;
    procedure FormShow(Sender: TObject);
    procedure tvRoomsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure alPlanUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnAddRoomClick(Sender: TObject);
    procedure datPlanInfoBeforePost(DataSet: TDataSet);
    procedure datPlanInfoAfterOpen(DataSet: TDataSet);
    procedure btnAdminClick(Sender: TObject);
    procedure tvChangeLogCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvChangeLogColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvChangeLogCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvChangeLogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvChangeLogEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvChangeLogKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure datChangeLogNewRecord(DataSet: TDataSet);
    procedure datChangeLogAfterPost(DataSet: TDataSet);
    procedure tvEditsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure datEditsNewRecord(DataSet: TDataSet);
    procedure cxButton1Click(Sender: TObject);
    procedure btnRoomsClick(Sender: TObject);
  private
    FProjectID: integer;
    FContractAddendumID: integer;
    FPlanID: integer;
    FUserID: string;
    FPlansContractAddendumID: integer;
    function AllowProjectSetup(const aUserID: String): Boolean;
    function ShowOCIP(const aProjectID: integer): boolean;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
    property PlanID: integer read FPlanID write FPlanID;
    property ContractAddendumID: integer read FContractAddendumID write FContractAddendumID;
    property PlansContractAddendumID: integer read FPlansContractAddendumID write FPlansContractAddendumID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmBaseHousePCOStatusDEF: TfrmBaseHousePCOStatusDEF;

implementation

{$R *.dfm}

uses udmProjectPlansAmendments, ufrmPlanRoomDEF, ufrmLargeImage,
  ufrmAssignOptiontoRooms, ufrmPlanRooms;

procedure TfrmBaseHousePCOStatusDEF.acCancelExecute(Sender: TObject);
begin
  datPlanInfo.Cancel;
  datChangeLog.Cancel;
  datEdits.Cancel;
end;

procedure TfrmBaseHousePCOStatusDEF.acSaveExecute(Sender: TObject);
begin
  if datPlanInfo.State in [dsEdit, dsinsert] then datPlaninfo.Post;
  if datChangeLog.State in [dsEdit, dsinsert] then datChangeLog.Post;
  if datEdits.State in [dsEdit, dsinsert] then datEdits.Post;
end;

function TfrmBaseHousePCOStatusDEF.AllowProjectSetup(const aUserID: String): Boolean;
begin
  Result := False;
  qryAllowProjectSetup.Close;
  qryAllowProjectSetup.ParamByName('UserID').AsString := aUserID;
  qryAllowProjectSetup.Open();
  if qryAllowProjectSetup.RecordCount = 1 then
    Result := qryAllowProjectSetup.FieldByName('AllowProjectSetup').AsBoolean;
  qryAllowProjectSetup.Close;
end;

procedure TfrmBaseHousePCOStatusDEF.alPlanUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datPlanInfo.Active and (datPlanInfo.State in [dsEdit, dsinsert])) or
     (datChangeLog.Active and (datChangeLog.State in [dsEdit, dsinsert])) or
      (datEdits.Active and (datEdits.State in [dsEdit, dsinsert]));

  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmBaseHousePCOStatusDEF.btnAdminClick(Sender: TObject);
begin
  edtBaseHouseAmount.Enabled := btnAdmin.Down;
  edtBaseHouseLF.Enabled := btnAdmin.Down;
  edtOCIPAmount.Enabled := btnAdmin.Down;
  mNotes.Properties.ReadOnly := not(btnAdmin.Down);
end;

procedure TfrmBaseHousePCOStatusDEF.btnRoomsClick(Sender: TObject);
var
  frmPlanRooms: TfrmPlanRooms;
begin
  frmPlanRooms := TfrmPlanRooms.Create(self);
  try
    frmPlanRooms.ProjectID := FProjectID;
    frmPlanRooms.PlanID := FPlanID;
    frmPlanRooms.ContractAddendumID := FContractAddendumID;
    frmPlanRooms.PlansContractAddendumID := FPlansContractAddendumID;
    frmPlanRooms.UserID := FUserID;
    frmPlanRooms.ShowModal;
  finally
    frmPlanRooms.Release;
    qryRooms.Close;
    qryRooms.ParamByName('PlanID').AsInteger := FPlanID;
    qryRooms.ParamByName('ContractAddendumID').AsInteger := FContractAddendumID;
    qryRooms.Open();
  end;
end;

procedure TfrmBaseHousePCOStatusDEF.btnAddRoomClick(Sender: TObject);
var
  frmPlanRoomDEF: TfrmPlanRoomDEF;
begin
  frmPlanRoomDEF := TfrmPlanRoomDEF.Create(self);
  try
    frmPlanRoomDEF.ProjectID := FProjectID;
    frmPlanRoomDEF.PlanID := FPlanID;
    frmPlanRoomDEF.ContractAddendumID := FContractAddendumID;
    frmPlanRoomDEF.RoomID := 0;
    frmPlanRoomDEF.ShowModal;
  finally
    frmPlanRoomDEF.Release;
    qryRooms.Close;
    qryRooms.ParamByName('PlanID').AsInteger := FPlanID;
    qryRooms.ParamByName('ContractAddendumID').AsInteger := FContractAddendumID;
    qryRooms.Open();
  end;
end;

procedure TfrmBaseHousePCOStatusDEF.cxButton1Click(Sender: TObject);
begin
  if (MessageDlg('Are you sure you want o Cancel this?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    if not(datPlanInfo.State in [dsEdit,dsinsert]) then datPlanInfo.Edit;
    datPlanInfo.FieldByName('CancelledDate').AsDateTime := Now;
    datPlanInfo.FieldByName('CancelledBy').AsString := FUserID;
  end;
end;

procedure TfrmBaseHousePCOStatusDEF.datChangeLogAfterPost(DataSet: TDataSet);
begin
  updProjectPlansContractAddendum.ParamByName('PlansContractAddendumID').AsInteger := FPlansContractAddendumID;
  updProjectPlansContractAddendum.ParamByName('PCOStatusID').AsInteger := DataSet.FieldByName('PCOStatusID').AsInteger;
  updProjectPlansContractAddendum.Execute;
end;

procedure TfrmBaseHousePCOStatusDEF.datChangeLogNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('PlansContractAddendumID').AsInteger := FPlansContractAddendumID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmBaseHousePCOStatusDEF.datEditsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('PlansContractAddendumID').AsInteger := FPlansContractAddendumID;
  DataSet.FieldByName('ApprovedLoggedBy').AsString := FUserID;
  DataSet.FieldByName('ApprovedLoggedDate').AsDateTime := Now;
end;

procedure TfrmBaseHousePCOStatusDEF.datPlanInfoAfterOpen(DataSet: TDataSet);
begin
  edtBaseHouseAmount.Enabled := DataSet.FieldByName('BaseHouseAmount').IsNull;
  edtBaseHouseLF.Enabled := DataSet.FieldByName('BaseHouseLF').IsNull;
  edtOCIPAmount.Enabled := DataSet.FieldByName('OCIPAmount').IsNull;
  mNotes.Properties.ReadOnly := not(DataSet.FieldByName('Notes').IsNull);
end;

procedure TfrmBaseHousePCOStatusDEF.datPlanInfoBeforePost(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('OCIPAmount').IsNull) then
  begin
    if DataSet.FieldByName('OCIPAmount').AsCurrency > 0 then
      DataSet.FieldByName('OCIPAmount').AsCurrency := DataSet.FieldByName('OCIPAmount').AsCurrency * -1;
  end;
end;

procedure TfrmBaseHousePCOStatusDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datPlanInfo.State in [dsEdit, dsInsert]) or
      (datChangeLog.State in [dsEdit, dsInsert]) or
       (datEdits.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datPlanInfo.State in [dsEdit, dsInsert] then datPlanInfo.Post;
      if datChangeLog.State in [dsEdit, dsInsert] then datChangeLog.Post;
      if datEdits.State in [dsEdit, dsInsert] then datEdits.Post;
    end
    else
    begin
      datPlanInfo.Cancel;
      datChangeLog.Cancel;
      datEdits.Cancel;
    end;
  end;
end;

procedure TfrmBaseHousePCOStatusDEF.FormShow(Sender: TObject);
begin
  btnAdmin.Enabled := AllowProjectSetup(FUserID);
  lblOCIP.Visible := ShowOCIP(FProjectID);
  edtOCIPAmount.Visible := ShowOCIP(FProjectID);

  qryPCOStatus.Close;
  qryPCOStatus.Open();

  datChangeLog.Close;
  datChangeLog.ParamByName('PlansContractAddendumID').AsInteger := FPlansContractAddendumID;
  datChangeLog.Open();

  datPlanInfo.Close;
  datPlanInfo.ParamByName('ProjectID').AsInteger := FProjectID;
  datPlanInfo.ParamByName('PlanID').AsInteger := FPlanID;
  datPlanInfo.ParamByName('ContractAddendumID').AsInteger := FContractAddendumID;
  datPlanInfo.Open();

  datEdits.Close;
  datEdits.ParamByName('PlansContractAddendumID').AsInteger := FPlansContractAddendumID;
  datEdits.Open();

  qryRooms.Close;
  qryRooms.ParamByName('PlanID').AsInteger := FPlanID;
  qryRooms.ParamByName('ContractAddendumID').AsInteger := FContractAddendumID;
  qryRooms.Open();

  qryPCOInfo.Close;
  qryPCOInfo.ParamByName('ContractAddendumID').AsInteger := FContractAddendumID;
  qryPCOInfo.Open();

  ToolBar1.SetFocus;
end;

function TfrmBaseHousePCOStatusDEF.ShowOCIP(const aProjectID: integer): boolean;
begin
  Result := False;
  qryShowOCIP.Close;
  qryShowOCIP.ParamByName('ProjectID').AsInteger := aProjectID;
  qryShowOCIP.Open();
  if qryShowOCIP.RecordCount = 1 then
    Result := qryShowOCIP.FieldByName('OCIPRequired').AsBoolean;
  qryShowOCIP.Close;
end;

procedure TfrmBaseHousePCOStatusDEF.tvChangeLogCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
   (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmBaseHousePCOStatusDEF.tvChangeLogColumnHeaderClick(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmBaseHousePCOStatusDEF.tvChangeLogCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmBaseHousePCOStatusDEF.tvChangeLogEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;

  if ((tvChangeLog.Controller.FocusedRowIndex = -1) and
      ((AItem = tvChangeLogPCOStatusID) or
       (AItem = tvChangeLogNotes))) then
      AAllow := True
    else
      AAllow := False;
end;

procedure TfrmBaseHousePCOStatusDEF.tvChangeLogEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmBaseHousePCOStatusDEF.tvChangeLogKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if tvChangeLog.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmBaseHousePCOStatusDEF.tvEditsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvEditsNotes then AAllow := True;
end;

procedure TfrmBaseHousePCOStatusDEF.tvRoomsCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

end.


