unit ufrmFinishingWOScan;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, cxTextEdit,
  cxCurrencyEdit, cxCalendar, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxGridCustomView, cxGrid, Vcl.StdCtrls, Vcl.AppEvnts,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Datasnap.DBClient, Datasnap.Provider,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, MMSystem, dxmdaset,
  System.UITypes, cxMemo, ComObj, dxUIAClasses, cxDBLookupComboBox, cxCheckBox,
  cxGridBandedTableView, cxGridDBBandedTableView, cxContainer;

type
  TfrmFinishingWOScan = class(TPCTSecureForm)
    pnlDatabase: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    Splitter1: TSplitter;
    Timer1: TTimer;
    cxLookAndFeelController1: TcxLookAndFeelController;
    cmdUpdateScanned: TFDCommand;
    dsWorkOrders: TDataSource;
    qryWorkOrders_Old: TFDQuery;
    qryTodayPlus3: TFDQuery;
    grdWorkOrders: TcxGrid;
    tvWorkOrders: TcxGridDBBandedTableView;
    tvWorkOrdersID: TcxGridDBBandedColumn;
    tvWorkOrdersJobID: TcxGridDBBandedColumn;
    tvWorkOrdersmfg_commitdate: TcxGridDBBandedColumn;
    tvWorkOrdersjobnum: TcxGridDBBandedColumn;
    tvWorkOrderspart: TcxGridDBBandedColumn;
    tvWorkOrderswonum: TcxGridDBBandedColumn;
    tvWorkOrderswoClass: TcxGridDBBandedColumn;
    tvWorkOrdersType: TcxGridDBBandedColumn;
    tvWorkOrdersQuantity: TcxGridDBBandedColumn;
    tvWorkOrdersCategory: TcxGridDBBandedColumn;
    tvWorkOrdersParts: TcxGridDBBandedColumn;
    tvWorkOrdersWood_Type: TcxGridDBBandedColumn;
    tvWorkOrdersFinish_Type: TcxGridDBBandedColumn;
    tvWorkOrdersFinish_Color: TcxGridDBBandedColumn;
    tvWorkOrdersPartsComment: TcxGridDBBandedColumn;
    tvWorkOrdersReceived: TcxGridDBBandedColumn;
    tvWorkOrdersEngineered: TcxGridDBBandedColumn;
    tvWorkOrdersManufactured: TcxGridDBBandedColumn;
    tvWorkOrdersFinished: TcxGridDBBandedColumn;
    tvWorkOrdersCompleted: TcxGridDBBandedColumn;
    tvWorkOrdersLoggedInBy: TcxGridDBBandedColumn;
    tvWorkOrdersLoggedInDate: TcxGridDBBandedColumn;
    gvPunchDelCompleteDate: TcxGridDBBandedColumn;
    gvPunchInstCompleteDate: TcxGridDBBandedColumn;
    tvWorkOrdersMasterSchedule_Comment: TcxGridDBBandedColumn;
    tvWorkOrdersMfgNeeded: TcxGridDBBandedColumn;
    tvWorkOrdersMfgDate: TcxGridDBBandedColumn;
    tvWorkOrdersFinishDate: TcxGridDBBandedColumn;
    tvWorkOrdersQADate: TcxGridDBBandedColumn;
    tvWorkOrdersCompletedDate: TcxGridDBBandedColumn;
    tvWorkOrdersLoggedInDate_Mfg: TcxGridDBBandedColumn;
    tvWorkOrdersLoggedInBy_Mfg: TcxGridDBBandedColumn;
    tvWorkOrdersLastUpdateDate_Mfg: TcxGridDBBandedColumn;
    tvWorkOrdersLastUpdateBy_Mfg: TcxGridDBBandedColumn;
    tvWorkOrdersFinishNeeded: TcxGridDBBandedColumn;
    tvWorkOrdersLoggedInDate_Fin: TcxGridDBBandedColumn;
    tvWorkOrdersLoggedInBy_Fin: TcxGridDBBandedColumn;
    tvWorkOrdersLastUpdateDate_Fin: TcxGridDBBandedColumn;
    tvWorkOrdersLastUpdateBy_Fin: TcxGridDBBandedColumn;
    tvWorkOrdersLoggedInDate_Comp: TcxGridDBBandedColumn;
    tvWorkOrdersLoggedInBy_Comp: TcxGridDBBandedColumn;
    tvWorkOrdersLastUpdateDate_Comp: TcxGridDBBandedColumn;
    tvWorkOrdersLastUpdateBy_Comp: TcxGridDBBandedColumn;
    tvWorkOrdersMfgNotes: TcxGridDBBandedColumn;
    tvWorkOrdersFinishNotes: TcxGridDBBandedColumn;
    lvWorkOrders: TcxGridLevel;
    qryWOItem: TFDQuery;
    edtShip: TcxCurrencyEdit;
    datWorkOrders: TFDQuery;
    tvWorkOrdersCommittedDeliveryDate: TcxGridDBBandedColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure edtShipKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvOpenWOEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure ApplicationEventsIdle(Sender: TObject; var Done: Boolean);
    procedure ApplicationEventsMessage(var Msg: tagMSG; var Handled: Boolean);
    procedure datOpenWOAfterClose(DataSet: TDataSet);
    procedure tvWorkOrdersEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);

  private
    { Private declarations }
    FLoggingIn: boolean;
    FStartIdle: integer;
    FBadgeNumber: String;
    FBarCode: integer;
    procedure BarCodeScannedCompleted(const aBarCode: integer);
    procedure LogIn;
    procedure LogOut;
    procedure GetOpenWorkOrders;
  public
    { Public declarations }
  end;

var
  frmFinishingWOScan: TfrmFinishingWOScan;

implementation

uses uGasBinder, udmFinishingWOScan, ufrmBadgeNumber, ufrmEdit;

{$R *.dfm}

procedure TfrmFinishingWOScan.ApplicationEventsIdle(Sender: TObject;
  var Done: Boolean);
begin
  inherited;
  if Timer1.Enabled then Exit;
  FStartIdle := GetTickCount;
  if not(FLoggingIn) then Timer1.Enabled := True;
end;

procedure TfrmFinishingWOScan.ApplicationEventsMessage(var Msg: tagMSG;
  var Handled: Boolean);
begin
  inherited;
  Handled := False;
  case Msg.message of
     WM_KEYDOWN
    ,WM_MOUSEMOVE
    ,WM_MOUSEWHEEL
    ,WM_LBUTTONDOWN
    ,WM_RBUTTONDOWN
    ,WM_MBUTTONDOWN : Timer1.Enabled := False;
  end;
end;

procedure TfrmFinishingWOScan.BarCodeScannedCompleted(const aBarCode: integer);
begin
//  cmdUpdateScanned.ParamByName('BarCode').Asinteger := aBarCode;
//  cmdUpdateScanned.Execute();

  frmEdit.BarCode := aBarCode;
  frmEdit.ShowModal;
  GetOpenWorkOrders;
end;

procedure TfrmFinishingWOScan.datOpenWOAfterClose(DataSet: TDataSet);
begin
  inherited;
  LogIn;
end;

procedure TfrmFinishingWOScan.edtShipKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if dmFinishingWOScan.conMPCS.Ping then
    begin
    if (Key = VK_RETURN) and (Length(edtShip.Text) > 0) then
    begin
      FBarCode := Round(edtShip.Value);
      BarCodeScannedCompleted(FBarCode);
      edtShip.Clear;
      edtShip.SetFocus;
    end;
  end;
end;

procedure TfrmFinishingWOScan.FormCreate(Sender: TObject);
begin
  FormRev := '1.0m';
  inherited;
end;

procedure TfrmFinishingWOScan.FormShow(Sender: TObject);
var
  sTodayPlus3: String;
begin
  inherited;

  qryTodayPlus3.Close;
  qryTodayPlus3.Open;
  if qryTodayPlus3.RecordCount = 1 then
    sTodayPlus3 := qryTodayPlus3.FieldByName('CalendarDate').AsString;
  qryTodayPlus3.Close;

  with tvWorkOrders.DataController.Filter do
  begin
    Clear;
    Root.BoolOperatorKind := fboAND;
    addItem(nil,tvWorkOrdersCompletedDate, foEqual, NULL, 'Not Completed');
    addItem(nil,tvWorkOrdersmfg_commitdate, foLessEqual, sTodayPlus3, sTodayPlus3);
    addItem(nil,tvWorkOrdersFinish_Type, foNotEqual, 'None', 'None');
    addItem(nil,tvWorkOrdersFinishDate, foEqual, NULL, 'Not Finished');
    Active := True;
  end;

  LogIn;
end;

procedure TfrmFinishingWOScan.GetOpenWorkOrders;
begin
  datWorkOrders.Close;
  datWorkOrders.Open;
  datWorkOrders.First;
  tvWorkOrders.DataController.Groups.FullExpand;
end;

procedure TfrmFinishingWOScan.LogIn;
var
  bValidUser: boolean;
begin
  Screen.Cursor := crHourGlass;
  bValidUser := False;
  FLoggingIn := True;
  Self.Caption := 'Finishing Scan WorkOrder - '+'Please Log In';

  Timer1.Enabled := False;

  repeat
    frmBadgeNumber.ShowModal;
    if frmBadgeNumber.ModalResult = mrOk then
    begin
      FBadgeNumber := frmBadgeNumber.BadgeNumber;
      bValidUser := frmBadgeNumber.ValidUser;

      if bValidUser then
      begin
        Self.Caption := 'Finishing Scan WorkOrder - '+FBadgeNumber;

        GetOpenWorkOrders;
        edtShip.Visible := True;
        edtShip.SetFocus;
      end;
      FLoggingIn := False;
      Screen.Cursor := crDefault;
    end;
  until (bValidUser) or (frmBadgeNumber.ModalResult = mrCancel);
  if frmBadgeNumber.ModalResult = mrCancel then frmFinishingWOScan.Close;
end;

procedure TfrmFinishingWOScan.LogOut;
begin
  LogIn;
end;

procedure TfrmFinishingWOScan.Timer1Timer(Sender: TObject);
var
  vIdleTime : Cardinal;
  vHours    : Cardinal;
  vMinutes  : Cardinal;
begin
  // calculate the idle time. It's in milliseconds
  inherited;
  vIdleTime := GetTickCount - FStartIdle;

  vHours := vIdleTime div (60 * 60 * 1000);
  if vHours > 0 then
    vIdleTime := vIdleTime - (vHours * 60 * 60 * 1000);

  vMinutes := vIdleTime div (60 * 1000);

  if vMinutes > 0 then
    vIdleTime := vIdleTime - (vMinutes * 60 * 1000);

  if vMinutes = 10 then LogOut;
end;

procedure TfrmFinishingWOScan.tvOpenWOEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmFinishingWOScan.tvWorkOrdersEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvWorkOrdersFinishNotes then AAllow := True;
end;

end.

