unit ufrmWOScanCompleted;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  Vcl.AppEvnts, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.Client, Data.DB,
  FireDAC.Comp.DataSet, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  cxDBData, cxTextEdit, cxCurrencyEdit, cxCalendar, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, Vcl.StdCtrls, MMSystem, System.UITypes, cxMemo,
  dxUIAClasses;

type
  TfrmWOScanCompleted = class(TPCTSecureForm)
    dsOpenWO: TDataSource;
    datScanned: TFDQuery;
    dsScanComplete: TDataSource;
    qryWOItem: TFDQuery;
    cmdClearScanned: TFDCommand;
    cmdUpdateScanned: TFDCommand;
    pnlDatabase: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    edtCompleted: TEdit;
    pnlMain: TPanel;
    Label1: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    lbCompletedFolder: TLabel;
    lbShippedFolder: TLabel;
    lbOSFolder: TLabel;
    lbOpenWOFilename: TLabel;
    lbBaseFolder: TLabel;
    Label8: TLabel;
    lbIniFilename: TLabel;
    grd: TcxGrid;
    tvComplete: TcxGridDBTableView;
    tvCompleteRecId: TcxGridDBColumn;
    tvCompleteBarcode: TcxGridDBColumn;
    tvCompleteScannedDateTime: TcxGridDBColumn;
    tvCompleteParts: TcxGridDBColumn;
    tvCompleteWONum: TcxGridDBColumn;
    tvCompleteQuantity: TcxGridDBColumn;
    tvCompleteCompletedQty: TcxGridDBColumn;
    tvCompleteCompletedBy: TcxGridDBColumn;
    tvCompleteLocationCode: TcxGridDBColumn;
    tvCompleteInsDel: TcxGridDBColumn;
    tvCompleteComments: TcxGridDBColumn;
    lvOpenWO: TcxGridLevel;
    lvComplete: TcxGridLevel;
    Timer1: TTimer;
    cxLookAndFeelController1: TcxLookAndFeelController;
    tvCompleteScannedDate: TcxGridDBColumn;
    datOpenWO: TFDQuery;
    tvCompleteMfgNotes: TcxGridDBColumn;
    tvCompleteMfgDate: TcxGridDBColumn;
    tvOpenWO: TcxGridDBTableView;
    tvOpenWOID: TcxGridDBColumn;
    tvOpenWOwonum: TcxGridDBColumn;
    tvOpenWOJobNum: TcxGridDBColumn;
    tvOpenWOPart: TcxGridDBColumn;
    tvOpenWOJobID: TcxGridDBColumn;
    tvOpenWOJobNumPart: TcxGridDBColumn;
    tvOpenWOJob_Name: TcxGridDBColumn;
    tvOpenWOJob_Location: TcxGridDBColumn;
    tvOpenWOParts: TcxGridDBColumn;
    tvOpenWOQuantity: TcxGridDBColumn;
    tvOpenWOCompletedQty: TcxGridDBColumn;
    tvOpenWOLocationCode: TcxGridDBColumn;
    tvOpenWOCompletedDate: TcxGridDBColumn;
    tvOpenWOCompletedBy: TcxGridDBColumn;
    tvOpenWOShippedDate: TcxGridDBColumn;
    tvOpenWOShippedBy: TcxGridDBColumn;
    tvOpenWOShippedQty: TcxGridDBColumn;
    tvOpenWOComments: TcxGridDBColumn;
    tvOpenWOQADate: TcxGridDBColumn;
    tvOpenWOMfgNotes: TcxGridDBColumn;
    tvOpenWOMfgDate: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure edtCompletedKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvOpenWOEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure ApplicationEventsIdle(Sender: TObject; var Done: Boolean);
    procedure ApplicationEventsMessage(var Msg: tagMSG; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tvCompleteEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);

  private
    { Private declarations }
    FLoggingIn: boolean;
    FStartIdle: integer;
    FBadgeNumber, FBarCode, sLocationCode: String;
    procedure BarCodeScannedCompleted(const aBarCode: String);
    procedure LogIn;
    procedure LogOut;
    procedure GetOpenWorkOrders;
    procedure GetScanned;
    procedure GetWOItem(const aBarCode: integer);
  public
    { Public declarations }
  end;

var
  frmWOScanCompleted: TfrmWOScanCompleted;

implementation

uses uGasBinder, udmWOScan, ufrmLocation, ufrmQty, ufrmBadgeNumber, ufrmEdit;

{$R *.dfm}

procedure TfrmWOScanCompleted.ApplicationEventsIdle(Sender: TObject;
  var Done: Boolean);
begin
  inherited;
  if Timer1.Enabled then Exit;
  FStartIdle := GetTickCount;
  if not(FLoggingIn) then Timer1.Enabled := True;
end;

procedure TfrmWOScanCompleted.ApplicationEventsMessage(var Msg: tagMSG;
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

procedure TfrmWOScanCompleted.BarCodeScannedCompleted(const aBarCode: String);
var
  iWOQty, iCompletedQty, iShippedQty: integer;
  sComments, sMfgNotes, dtMfgDate, dtQADate: String;
begin
  GetWOItem(StrTointDef(aBarCode,0));

  if qryWOItem.RecordCount = 0 then
  begin
    PlaySound('C:\Windows\Media\Windows Critical Stop.wav', 0, SND_ASYNC);
    MessageBox(0, PChar('Barcode not found.'), PChar(''), MB_ICONWARNING or MB_OK);
    exit;
  end;

  iWOQty := qryWOItem.FieldByName('Quantity').AsInteger;
  iCompletedQty := qryWOItem.FieldByName('CompletedQty').AsInteger;
  iShippedQty := qryWOItem.FieldByName('ShippedQty').AsInteger;
  PlaySound('C:\Windows\Media\Windows Hardware Insert.wav', 0, SND_ASYNC);

  if not(qryWOItem.FieldByName('MfgDate').IsNull) then
  begin
    dtMfgDate := FormatDateTime('mm/dd/yyy hh:mm AM/PM',qryWOItem.FieldByName('MfgDate').AsDateTime);
    dtQADate := FormatDateTime('mm/dd/yyy hh:mm AM/PM',Now);
  end
  else
    dtMfgDate := FormatDateTime('mm/dd/yyy hh:mm AM/PM',Now);

  frmEdit.LocationCode := qryWOItem.FieldByName('LocationCode').AsString;
  frmEdit.FromCompleted := True;
  frmEdit.WOQty := iWOQty;
  frmEdit.CompletedQty := iCompletedQty;
  frmEdit.ShippedQty := iShippedQty;
  frmEdit.Comments := qryWOItem.FieldByName('Comments').AsString;
  frmEdit.BarCode := qryWOItem.FieldByName('ID').AsInteger;
  frmEdit.WONum := qryWOItem.FieldByName('WONum').AsInteger;
  frmEdit.MfgDate := dtMfgDate;
  frmEdit.MfgNotes := qryWOItem.FieldByName('MfgNotes').AsString;
  frmEdit.QADate := dtQADate;
  if frmEdit.ShowModal = mrOK then
  begin
    iCompletedQty := frmEdit.CompletedQty;
    iShippedQty := frmEdit.CompletedQty;
    sLocationCode := frmEdit.LocationCode;
    sComments := frmEdit.Comments;
    sMfgNotes := frmEdit.MfgNotes;
  end
  else
  begin
    exit;
  end;

  cmdUpdateScanned.ParamByName('BarCode').AsInteger := StrToIntDef(aBarCode,0);
  cmdUpdateScanned.ParamByName('CompletedQty').AsInteger := iCompletedQty;
  cmdUpdateScanned.ParamByName('ShippedQty').AsInteger := iShippedQty;
  cmdUpdateScanned.ParamByName('BadgeNumber').AsString := FBadgeNumber;
  cmdUpdateScanned.ParamByName('LocationCode').AsString := sLocationCode;
  cmdUpdateScanned.ParamByName('Comments').AsString := sComments;
  cmdUpdateScanned.ParamByName('MfgDate').AsDateTime := Now;
  cmdUpdateScanned.ParamByName('MfgNotes').AsString := sMfgNotes;
  cmdUpdateScanned.Execute();

//  if (datOpenWO.Locate('ID',aBarCode,[])) then
//  begin
//    datOpenWO.Edit;
//    datOpenWO.FieldByName('CompletedQty').AsInteger := iCompletedQty;
//    datOpenWO.FieldByName('ShippedQty').AsInteger := iShippedQty;
//    datOpenWO.FieldByName('LocationCode').AsString := sLocationCode;
//    datOpenWO.FieldByName('CompletedDate').AsDateTime := Now;
//    datOpenWO.FieldByName('Comments').AsString := sComments;
//    datOpenWO.Post;
//  end;

  GetOpenWorkOrders;
  GetScanned;
end;

procedure TfrmWOScanCompleted.edtCompletedKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (Length(edtCompleted.Text) > 0) then
  begin
    FBarCode := edtCompleted.Text;
    BarCodeScannedCompleted(FBarCode);
    edtCompleted.Clear;
    datScanned.Close;
    datScanned.Open();
    edtCompleted.SetFocus;
  end;
end;

procedure TfrmWOScanCompleted.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if datOpenWO.State in [dsInsert, dsEdit] then datOpenWO.Post;
  if datScanned.State in [dsInsert, dsEdit] then datScanned.Post;
end;

procedure TfrmWOScanCompleted.FormCreate(Sender: TObject);
begin
  FormRev := '1.0m';
  inherited;
end;

procedure TfrmWOScanCompleted.FormShow(Sender: TObject);
begin
  inherited;
  grd.ActiveLevel := lvComplete;
  LogIn;
end;

procedure TfrmWOScanCompleted.GetOpenWorkOrders;
begin
  Screen.Cursor := crHourGlass;
  datOpenWO.Close;
  datOpenWO.Open;
  datOpenWO.First;
  Screen.Cursor := crDefault;
end;

procedure TfrmWOScanCompleted.GetScanned;
var
  sToday: String;
begin
  sToday := DateToStr(Now);
  datScanned.Close;
  datScanned.Open;
  tvComplete.DataController.Filter.BeginUpdate;
  try
    tvComplete.DataController.Filter.Root.Clear;
    tvComplete.DataController.Filter.Root.AddItem(tvCompleteScannedDate, foGreaterEqual, sToday, sToday);
  finally
    tvComplete.DataController.Filter.Active := True;
    tvComplete.DataController.Filter.EndUpdate;
  end;
end;

procedure TfrmWOScanCompleted.GetWOItem(const aBarCode: integer);
begin
  qryWOItem.Close;
  qryWOItem.ParamByName('BarCode').AsInteger := aBarCode;
  qryWOItem.Open();
end;

procedure TfrmWOScanCompleted.LogIn;
var
  bValidUser: boolean;
begin
  Screen.Cursor := crHourGlass;
  bValidUser := False;
  FLoggingIn := True;
  Self.Caption := 'Scan WorkOrder Complete - '+'Please Log In';

  Timer1.Enabled := False;

  repeat
    frmBadgeNumber.ShowModal;
    if frmBadgeNumber.ModalResult = mrOk then
    begin
      FBadgeNumber := frmBadgeNumber.BadgeNumber;
      bValidUser := frmBadgeNumber.ValidUser;

      pnlDatabase.Enabled := bValidUser;
      pnlMain.Enabled := bValidUser;

      if bValidUser then
      begin
        Self.Caption := 'Scan WorkOrder Complete - '+FBadgeNumber;

        GetOpenWorkOrders;
        GetScanned;

        edtCompleted.Visible := True;
        edtCompleted.SetFocus;
      end;
      FLoggingIn := False;
      Screen.Cursor := crDefault;
    end;
  until (bValidUser) or (frmBadgeNumber.ModalResult = mrCancel);
  if frmBadgeNumber.ModalResult = mrCancel then frmWOScanCompleted.Close;
end;

procedure TfrmWOScanCompleted.LogOut;
begin
  LogIn;
end;

procedure TfrmWOScanCompleted.Timer1Timer(Sender: TObject);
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

procedure TfrmWOScanCompleted.tvCompleteEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvCompleteMfgNotes then AAllow := True;
end;

procedure TfrmWOScanCompleted.tvOpenWOEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvOpenWOMfgNotes then AAllow := True;
end;

end.

