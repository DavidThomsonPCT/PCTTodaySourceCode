unit ufrmWOScanShip;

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
  System.UITypes, cxMemo, ComObj, dxUIAClasses;

type
  TfrmWOScanShip = class(TPCTSecureForm)
    pnlDatabase: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    edtShip: TEdit;
    pnlScanned: TPanel;
    Label8: TLabel;
    lbIniFilename: TLabel;
    Label1: TLabel;
    lbBaseFolder: TLabel;
    Label4: TLabel;
    lbCompletedFolder: TLabel;
    Label5: TLabel;
    lbShippedFolder: TLabel;
    Label6: TLabel;
    lbOSFolder: TLabel;
    Label7: TLabel;
    lbOpenWOFilename: TLabel;
    pnlJob: TJvCaptionPanel;
    Splitter1: TSplitter;
    Timer1: TTimer;
    cxLookAndFeelController1: TcxLookAndFeelController;
    datOpenWO: TFDQuery;
    dsOpenWO: TDataSource;
    grd: TcxGrid;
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
    tvOpenWOShippedQty: TcxGridDBColumn;
    tvOpenWOLocationCode: TcxGridDBColumn;
    tvOpenWOCompletedDate: TcxGridDBColumn;
    tvOpenWOCompletedBy: TcxGridDBColumn;
    tvOpenWOShippedDate: TcxGridDBColumn;
    tvOpenWOShippedBy: TcxGridDBColumn;
    tvOpenWOComments: TcxGridDBColumn;
    tvShip: TcxGridDBTableView;
    tvShipBarcode: TcxGridDBColumn;
    tvShipScannedDateTime: TcxGridDBColumn;
    tvShipParts: TcxGridDBColumn;
    tvShipWONum: TcxGridDBColumn;
    tvShipQuantity: TcxGridDBColumn;
    tvShipShippedQty: TcxGridDBColumn;
    tvShipShippedBy: TcxGridDBColumn;
    tvShipLocationCode: TcxGridDBColumn;
    tvShipComments: TcxGridDBColumn;
    lvOpenWO: TcxGridLevel;
    lvShip: TcxGridLevel;
    qryJobWO: TFDQuery;
    dsJobWO: TDataSource;
    grdJob: TcxGrid;
    tvJob: TcxGridDBTableView;
    tvJobID: TcxGridDBColumn;
    tvJobwonum: TcxGridDBColumn;
    tvJobJobNum: TcxGridDBColumn;
    tvJobPart: TcxGridDBColumn;
    tvJobJobNumPart: TcxGridDBColumn;
    tvJobParts: TcxGridDBColumn;
    tvJobQuantity: TcxGridDBColumn;
    tvJobLocationCode: TcxGridDBColumn;
    tvJobCompletedDate: TcxGridDBColumn;
    tvJobCompletedBy: TcxGridDBColumn;
    tvJobCompletedQty: TcxGridDBColumn;
    tvJobJobID: TcxGridDBColumn;
    tvJobJob_Name: TcxGridDBColumn;
    tvJobJob_Location: TcxGridDBColumn;
    tvJobWOScannedComment: TcxGridDBColumn;
    tvJobShippedDate: TcxGridDBColumn;
    tvJobShippedBy: TcxGridDBColumn;
    tvJobShippedQty: TcxGridDBColumn;
    lvJob: TcxGridLevel;
    dsScanShip: TDataSource;
    qryWOItem: TFDQuery;
    cmdClearScanned: TFDCommand;
    cmdUpdateScanned: TFDCommand;
    qryScanned: TFDQuery;
    tvShipScannedDate: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure edtShipKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure mScanShipAfterScroll(DataSet: TDataSet);
    procedure mScanShipNewRecord(DataSet: TDataSet);
    procedure tvOpenWOEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure ApplicationEventsIdle(Sender: TObject; var Done: Boolean);
    procedure ApplicationEventsMessage(var Msg: tagMSG; var Handled: Boolean);
    procedure datOpenWOAfterClose(DataSet: TDataSet);

  private
    { Private declarations }
    FLoggingIn: boolean;
    FStartIdle: integer;
    FBadgeNumber, FBarCode: String;
    procedure BarCodeScannedCompleted(const aBarCode: String);
    procedure LogIn;
    procedure LogOut;
    procedure GetOpenWorkOrders;
    procedure ShowJobWO(const aJobNum: string);
    procedure GetWOItem(const aBarCode: integer);
    procedure GetScanned;
  public
    { Public declarations }
  end;

var
  frmWOScanShip: TfrmWOScanShip;

implementation

uses uGasBinder, udmWOScan, ufrmLocation, ufrmQty, ufrmBadgeNumber, ufrmEdit;

{$R *.dfm}

procedure TfrmWOScanShip.ApplicationEventsIdle(Sender: TObject;
  var Done: Boolean);
begin
  inherited;
  if Timer1.Enabled then Exit;
  FStartIdle := GetTickCount;
  if not(FLoggingIn) then Timer1.Enabled := True;
end;

procedure TfrmWOScanShip.ApplicationEventsMessage(var Msg: tagMSG;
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

procedure TfrmWOScanShip.BarCodeScannedCompleted(const aBarCode: String);
var
  iWOQty, iCompletedQty, iShippedQty: integer;
  sLocationCode, sComments: String;
begin
  sLocationCode := '';

  GetWOItem(StrTointDef(aBarCode,0));

  if qryWOItem.RecordCount = 0 then
  begin
    PlaySound('C:\Windows\Media\Windows Critical Stop.wav', 0, SND_ASYNC);
    MessageBox(0, PChar('Barcode not found.'), PChar(''), MB_ICONWARNING or MB_OK);
    exit;
  end;

  if ((qryWOItem.FieldByName('CompletedQty').AsInteger = 0) or (qryWOItem.FieldByName('CompletedQty').IsNull)) then
  begin
    case MessageDlg('Item not Complete.  Do you want to Complete it?', mtWarning, [mbYes, mbNo], 0) of
      mrNo: exit;
      mrNone: exit;
    end;
  end;

  iWOQty := qryWOItem.FieldByName('Quantity').AsInteger;
  iShippedQty := qryWOItem.FieldByName('ShippedQty').AsInteger;
  iCompletedQty := qryWOItem.FieldByName('CompletedQty').AsInteger;

  if (qryWOItem.RecordCount = 1) then
  begin
    // Not Scanned
    PlaySound('C:\Windows\Media\Windows Ding.wav', 0, SND_ASYNC);
    if (iShippedQty = 0) then
    begin
      if iWOQty > 1 then
      begin
        frmQty.MaxQty := iWOQty;
        frmQty.AlreadyScannedQty := iShippedQty;
        if frmQty.ShowModal = mrOK then
        begin
          iShippedQty := frmQty.Qty;
        end
        else
        begin
          iShippedQty := 0;
          exit;
        end;
      end
      else
      begin
        PlaySound('C:\Windows\Media\Windows Ding.wav', 0, SND_ASYNC);
        iShippedQty := iWOQty;
        iCompletedQty := iWOQty;
      end;
    end
    else
    // Already Scanned
    begin
      PlaySound('C:\Windows\Media\Windows Hardware Insert.wav', 0, SND_ASYNC);

      frmEdit.LocationCode := qryWOItem.FieldByName('LocationCode').AsString;
      frmEdit.FromCompleted := False;
      frmEdit.WOQty := iWOQty;
      frmEdit.CompletedQty := iCompletedQty;
      frmEdit.ShippedQty := iShippedQty;
      frmEdit.Comments := qryWOItem.FieldByName('Comments').AsString;
      if frmEdit.ShowModal = mrOK then
      begin
        iShippedQty := frmEdit.ShippedQty;
        iCompletedQty := frmEdit.CompletedQty;
        iShippedQty := frmEdit.ShippedQty;
        sLocationCode := frmEdit.LocationCode;
        sComments := frmEdit.Comments;
      end
      else
      begin
        exit;
      end;
    end;
    // Update Data
    if iShippedQty = 0 then
    begin
      cmdClearScanned.ParamByName('BarCode').AsInteger := StrToIntDef(aBarCode,0);
      cmdClearScanned.Execute();
      exit;
    end;

    cmdUpdateScanned.ParamByName('BarCode').AsInteger := StrToIntDef(aBarCode,0);
    cmdUpdateScanned.ParamByName('BadgeNumber').AsString := FBadgeNumber;
    cmdUpdateScanned.ParamByName('LocationCode').AsString := sLocationCode;
    cmdUpdateScanned.ParamByName('CompletedQty').AsInteger := iCompletedQty;
    cmdUpdateScanned.ParamByName('ShippedQty').AsInteger := iShippedQty;
    cmdUpdateScanned.ParamByName('Comments').AsString := sComments;
    cmdUpdateScanned.Execute();

    if (datOpenWO.Locate('ID',aBarCode,[])) then
    begin
      datOpenWO.Edit;
      datOpenWO.FieldByName('ShippedDate').AsDateTime := Now;
      datOpenWO.FieldByName('LocationCode').AsString := sLocationCode;
      datOpenWO.FieldByName('CompletedQty').AsInteger := iCompletedQty;
      datOpenWO.FieldByName('ShippedQty').AsInteger := iShippedQty;
      datOpenWO.FieldByName('CompletedBy').AsString := FBadgeNumber;
      datOpenWO.FieldByName('CompletedDate').AsDateTime := Now;
      datOpenWO.FieldByName('Comments').AsString := sComments;
      datOpenWO.Post;
    end;
  end;
  ShowJobWo(datOpenWO.FieldByName('JobNum').AsString);
end;

procedure TfrmWOScanShip.datOpenWOAfterClose(DataSet: TDataSet);
begin
  inherited;
  LogIn;
end;

procedure TfrmWOScanShip.edtShipKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if dmWOScan.conMPCS.Ping then
    begin
    if (Key = VK_RETURN) and (Length(edtShip.Text) > 0) then
    begin
      FBarCode := edtShip.Text;
      BarCodeScannedCompleted(FBarCode);
      edtShip.Clear;
      qryScanned.Close;
      qryScanned.Open();
      edtShip.SetFocus;
    end;
  end;
end;

procedure TfrmWOScanShip.FormCreate(Sender: TObject);
begin
  FormRev := '1.0b';
  inherited;
end;

procedure TfrmWOScanShip.FormShow(Sender: TObject);
begin
  inherited;
  grd.ActiveLevel := lvShip;
  LogIn;
end;

procedure TfrmWOScanShip.GetOpenWorkOrders;
begin
  Screen.Cursor := crHourGlass;
  datOpenWO.Close;
  datOpenWO.Open;
  datOpenWO.First;
  Screen.Cursor := crDefault;
end;

procedure TfrmWOScanShip.GetScanned;
var
  sToday: String;
begin
  sToday := DateToStr(Now);
  qryScanned.Close;
  qryScanned.Open;
  tvShip.DataController.Filter.BeginUpdate;
  try
    tvShip.DataController.Filter.Root.Clear;
    tvShip.DataController.Filter.Root.AddItem(tvShipScannedDate, foGreaterEqual, sToday, sToday);
  finally
    tvShip.DataController.Filter.Active := True;
    tvShip.DataController.Filter.EndUpdate;
  end;
end;

procedure TfrmWOScanShip.GetWoItem(const aBarCode: integer);
begin
  qryWOItem.Close;
  qryWOItem.ParamByName('BarCode').AsInteger := aBarCode;
  qryWOItem.Open();
end;

procedure TfrmWOScanShip.LogIn;
var
  bValidUser: boolean;
begin
  Screen.Cursor := crHourGlass;
  bValidUser := False;
  FLoggingIn := True;
  Self.Caption := 'Scan WorkOrder Ship - '+'Please Log In';

  Timer1.Enabled := False;

  repeat
    frmBadgeNumber.ShowModal;
    if frmBadgeNumber.ModalResult = mrOk then
    begin
      FBadgeNumber := frmBadgeNumber.BadgeNumber;
      bValidUser := frmBadgeNumber.ValidUser;

      pnlDatabase.Enabled := bValidUser;
      pnlJob.Enabled := bValidUser;
      pnlScanned.Enabled := bValidUser;

      if bValidUser then
      begin
        Self.Caption := 'Scan WorkOrder Ship - '+FBadgeNumber;

        GetOpenWorkOrders;
        GetScanned;
        edtShip.Visible := True;
        edtShip.SetFocus;
      end;
      FLoggingIn := False;
      grd.ActiveLevel := lvShip;
      Screen.Cursor := crDefault;
    end;
  until (bValidUser) or (frmBadgeNumber.ModalResult = mrCancel);
  if frmBadgeNumber.ModalResult = mrCancel then frmWOScanShip.Close;
end;

procedure TfrmWOScanShip.LogOut;
begin
  LogIn;
end;

procedure TfrmWOScanShip.mScanShipAfterScroll(DataSet: TDataSet);
begin
  inherited;
  ShowJobWO(DataSet.FieldByName('JobNum').AsString);
end;

procedure TfrmWOScanShip.mScanShipNewRecord(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('ScannedDateTime').AsDateTime := Now;
end;

procedure TfrmWOScanShip.ShowJobWO(const aJobNum: string);
begin
  qryJobWO.Close;
  qryJobWO.Params.ParamByName('JobNum').AsString := aJobNum;
  qryJobWO.Open();
end;

procedure TfrmWOScanShip.Timer1Timer(Sender: TObject);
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

procedure TfrmWOScanShip.tvOpenWOEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.

