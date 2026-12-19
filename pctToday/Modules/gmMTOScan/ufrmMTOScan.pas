unit ufrmMTOScan;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.StdCtrls, Vcl.AppEvnts, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxTextEdit, cxCalendar, cxCurrencyEdit,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxGridCustomView, cxGrid;

type
  TfrmMTOScan = class(TPCTSecureForm)
    pnlTop: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    btnArrived: TButton;
    btnReceived: TButton;
    edtReceived: TEdit;
    edtArrived: TEdit;
    datExpected: TFDQuery;
    qryMTOItem: TFDQuery;
    dsExpected: TDataSource;
    dsMTOItem: TDataSource;
    qryScannedArrived: TFDQuery;
    dsScannedArrived: TDataSource;
    Timer1: TTimer;
    cmdUpdateArrived: TFDCommand;
    pnlMain: TPanel;
    grdScanned: TcxGrid;
    tvArrived: TcxGridDBTableView;
    tvArrivedRecId: TcxGridDBColumn;
    tvArrivedBarcode: TcxGridDBColumn;
    tvArrivedScannedDateTime: TcxGridDBColumn;
    tvArrivedScannedDate: TcxGridDBColumn;
    tvArrivedPartNum: TcxGridDBColumn;
    tvArrivedPartDescription: TcxGridDBColumn;
    tvArrivedPONum: TcxGridDBColumn;
    tvArrivedQty: TcxGridDBColumn;
    tvArrivedArrivedQty: TcxGridDBColumn;
    tvArrivedArrivedBy: TcxGridDBColumn;
    tvArrivedInsDel: TcxGridDBColumn;
    tvExpected: TcxGridDBTableView;
    tvExpectedID: TcxGridDBColumn;
    tvExpectedJobNumPart: TcxGridDBColumn;
    tvExpectedPONum: TcxGridDBColumn;
    tvExpectedPartNum: TcxGridDBColumn;
    tvExpectedPartDescription: TcxGridDBColumn;
    tvExpectedUOM: TcxGridDBColumn;
    tvExpectedQty: TcxGridDBColumn;
    tvExpectedArrivedQty: TcxGridDBColumn;
    tvExpectedReceivedQty: TcxGridDBColumn;
    tvExpectedVendor: TcxGridDBColumn;
    tvExpectedDepartment: TcxGridDBColumn;
    tvExpectedArrivedDate: TcxGridDBColumn;
    tvExpectedReceivedDate: TcxGridDBColumn;
    tvExpectedExpected_Date: TcxGridDBColumn;
    tvReceived: TcxGridDBTableView;
    tvReceivedRecId: TcxGridDBColumn;
    tvReceivedBarcode: TcxGridDBColumn;
    tvReceivedScannedDateTime: TcxGridDBColumn;
    tvReceivedPartNum: TcxGridDBColumn;
    tvReceivedPartDescription: TcxGridDBColumn;
    tvReceivedPONum: TcxGridDBColumn;
    tvReceivedQty: TcxGridDBColumn;
    tvReceivedReceivedQty: TcxGridDBColumn;
    tvReceivedReceivedBy: TcxGridDBColumn;
    tvReceivedInsDel: TcxGridDBColumn;
    lvArrived: TcxGridLevel;
    lvExpected: TcxGridLevel;
    lvReceived: TcxGridLevel;
    delArrived: TFDQuery;
    delReceived: TFDQuery;
    cmdUpdateReceived: TFDCommand;
    qryScannedReceived: TFDQuery;
    dsScannedReceived: TDataSource;
    tvReceivedScannedDate: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure ApplicationEventsMessage(var Msg: tagMSG; var Handled: Boolean);
    procedure edtArrivedKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure edtReceivedKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnReceivedClick(Sender: TObject);
  private
    { Private declarations }
    FLoggingIn: boolean;
    FStartIdle: integer;
    FBadgeNumber, FBarCode: String;
    procedure BarCodeScannedArrived(const aBarCode: String);
    procedure BarCodeScannedReceived(const aBarCode: String);
    procedure DeleteArrivedScan(const aBarCode: String);
    procedure DeleteReceivedScan(const aBarCode: String);
    procedure GetExpected;
    procedure GetArrivedScanned;
    procedure GetReceivedScanned;
    procedure GetMTOItem(const aBarCode: integer);
    procedure LogIn;
    procedure LogOut;
  public
    { Public declarations }
  end;

var
  frmMTOScan: TfrmMTOScan;

implementation

uses uGasBinder, udmMTOScan, ufrmBadgeNumber, ufrmQty, ufrmRemove;

{$R *.dfm}

procedure TfrmMTOScan.ApplicationEventsMessage(var Msg: tagMSG;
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

procedure TfrmMTOScan.BarCodeScannedArrived(const aBarCode: String);
var
  frmQty : TfrmQty;
  frmRemove : TfrmRemove;
  iScannedQty, iOrderedQty, iArrivedQty: integer;
  bRemoveScanned: boolean;
begin
  iScannedQty := 0;
  iOrderedQty := 0;
  iArrivedQty := 0;

  GetMTOItem(StrToIntDef(aBarCode,0));

  iOrderedQty := qryMTOItem.FieldByName('Qty').AsInteger;
  iArrivedQty := qryMTOItem.FieldByName('ArrivedQty').AsInteger;

  iScannedQty := 1;
  if iOrderedQty > 1 then
  begin
    frmQty := TfrmQty.Create(Self);
    frmQty.AlreadyScannedQty := iArrivedQty;
    frmQty.MaxQty := iOrderedQty;
    case frmQty.ShowModal of
      mrOK : iScannedQty := frmQty.Qty;
      mrCancel :
      begin
        if frmQty.Remove then
        begin
          DeleteArrivedScan(aBarCode);
          iScannedQty := 0;
        end;
      end;
    else
      iScannedQty := 0;
    end;
    frmQty.Release;
  end;

  if iScannedQty <> 0 then
  begin
    if (iArrivedQty = iOrderedQty) and (qryMTOItem.RecordCount = 1) then
    begin
      frmRemove := TfrmRemove.Create(Self);
      frmRemove.ShowModal;
      bRemoveScanned := frmRemove.RemoveScanned;
      frmRemove.Release;
      if bRemoveScanned then
      begin
        DeleteArrivedScan(aBarCode);
      end;
    end
    else

    if (iOrderedQty = 0)  then
    begin
      MessageBox(0, PChar('MTO Not Found.'), PChar(''), MB_ICONWARNING or MB_OK);
    end
    else
    if (iScannedQty + iArrivedQty) > iOrderedQty then
    begin
      MessageBox(0, PChar('Too Many Scanned.'), PChar(''), MB_ICONWARNING or MB_OK);
    end
    else
    begin
      cmdUpdateArrived.ParamByName('BarCode').AsInteger := StrToIntDef(aBarCode,0);
      cmdUpdateArrived.ParamByName('ScannedQty').AsInteger := iScannedQty;
      cmdUpdateArrived.ParamByName('BadgeNumber').AsString := FBadgeNumber;
      cmdUpdateArrived.Execute();

      if (datExpected.Locate('ID',aBarCode,[])) then
      begin
        datExpected.Edit;
        datExpected.FieldByName('ArrivedQty').AsInteger := iScannedQty;
        datExpected.FieldByName('ArrivedDate').AsDateTime := Now;
        datExpected.Post;
      end;
      GetArrivedScanned;
    end;
  end;
end;

procedure TfrmMTOScan.BarCodeScannedReceived(const aBarCode: String);
var
  frmQty : TfrmQty;
  frmRemove : TfrmRemove;
  iScannedQty, iOrderedQty, iReceivedQty: integer;
  bRemoveScanned: boolean;
begin
  iScannedQty := 0;
  iOrderedQty := 0;
  iReceivedQty := 0;

  GetMTOItem(StrToIntDef(aBarCode,0));

  iOrderedQty := qryMTOItem.FieldByName('Qty').AsInteger;
  iReceivedQty := qryMTOItem.FieldByName('ReceivedQty').AsInteger;

  iScannedQty := 1;
  if iOrderedQty > 1 then
  begin
    frmQty := TfrmQty.Create(Self);
    frmQty.AlreadyScannedQty := iReceivedQty;
    frmQty.MaxQty := iOrderedQty;
    case frmQty.ShowModal of
      mrOK : iScannedQty := frmQty.Qty;
      mrCancel :
      begin
        if frmQty.Remove then
        begin
          DeleteReceivedScan(aBarCode);
          iScannedQty := 0;
        end;
      end;
    else
      iScannedQty := 0;
    end;
    frmQty.Release;
  end;

  if iScannedQty <> 0 then
  begin
    if (iReceivedQty = iOrderedQty) and (qryMTOItem.RecordCount = 1) then
    begin
      frmRemove := TfrmRemove.Create(Self);
      frmRemove.ShowModal;
      bRemoveScanned := frmRemove.RemoveScanned;
      frmRemove.Release;
      if bRemoveScanned then
      begin
        DeleteReceivedScan(aBarCode);
      end;
    end
    else
    if (iScannedQty + iReceivedQty) > iOrderedQty then
    begin
      MessageBox(0, PChar('Too Many Scanned.'), PChar(''), MB_ICONWARNING or MB_OK);
    end
    else
    begin
      cmdUpdateReceived.ParamByName('BarCode').AsInteger := StrToIntDef(aBarCode,0);
      cmdUpdateReceived.ParamByName('ScannedQty').AsInteger := iScannedQty;
      cmdUpdateReceived.ParamByName('BadgeNumber').AsString := FBadgeNumber;
      cmdUpdateReceived.Execute();

      if (datExpected.Locate('ID',aBarCode,[])) then
      begin
        datExpected.Edit;
        datExpected.FieldByName('ReceivedQty').AsInteger := iScannedQty;
        datExpected.FieldByName('ReceivedDate').AsDateTime := Now;
        datExpected.Post;
      end;
      GetReceivedScanned;
    end;
  end;
end;

procedure TfrmMTOScan.btnReceivedClick(Sender: TObject);
begin
  inherited;
  grdScanned.ActiveLevel := lvReceived;
  edtArrived.Visible := false;
  edtArrived.Clear;
  edtReceived.Visible := true;
  edtReceived.SetFocus;
  btnArrived.Font.Style := [];
  btnReceived.Font.Style := [fsBold];
end;

procedure TfrmMTOScan.DeleteArrivedScan(const aBarCode: String);
begin
  delArrived.ParamByName('BarCode').AsInteger := StrToIntDef(aBarCode,0);
  delArrived.ExecSQL;
  if (datExpected.Locate('ID',aBarCode,[])) then
  begin
    datExpected.Edit;
    datExpected.FieldByName('ArrivedQty').AsInteger := 0;
    datExpected.FieldByName('ArrivedDate').Clear;
    datExpected.Post;
  end;
//  GetExpected;
  GetArrivedScanned;
end;

procedure TfrmMTOScan.DeleteReceivedScan(const aBarCode: String);
begin
  delReceived.ParamByName('BarCode').AsInteger := StrToIntDef(aBarCode,0);
  delReceived.ExecSQL;
  if (datExpected.Locate('ID',aBarCode,[])) then
  begin
    datExpected.Edit;
    datExpected.FieldByName('ReceivedQty').AsInteger := 0;
    datExpected.FieldByName('ReceivedDate').Clear;
    datExpected.Post;
  end;
  GetReceivedScanned;
end;

procedure TfrmMTOScan.edtArrivedKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (Length(edtArrived.Text) > 0) then
  begin
    FBarCode := edtArrived.Text;
    BarCodeScannedArrived(FBarCode);
    edtArrived.Clear;
    edtArrived.SetFocus;
  end;
end;

procedure TfrmMTOScan.edtReceivedKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (Length(edtReceived.Text) > 0) then
  begin
    FBarCode := edtReceived.Text;
    BarCodeScannedReceived(FBarCode);
    edtReceived.Clear;
    edtReceived.SetFocus;
  end;
end;

procedure TfrmMTOScan.FormCreate(Sender: TObject);
begin
  FormRev := '0.0e';
  inherited;
end;

procedure TfrmMTOScan.FormShow(Sender: TObject);
begin
  inherited;
  Login;
end;

procedure TfrmMTOScan.GetExpected;
begin
  datExpected.Close;
  datExpected.Open;
  datExpected.First;
end;

procedure TfrmMTOScan.GetMTOItem(const aBarCode: integer);
begin
  qryMTOItem.Close;
  qryMTOItem.ParamByName('BarCode').AsInteger := aBarCode;
  qryMTOItem.Open();
end;

procedure TfrmMTOScan.GetReceivedScanned;
var
  sToday: String;
begin
  sToday := DateToStr(Now);
  qryScannedReceived.Close;
  qryScannedReceived.Open();
  tvReceived.DataController.Filter.BeginUpdate;
  try
    tvReceived.DataController.Filter.Root.Clear;
    tvReceived.DataController.Filter.Root.AddItem(tvReceivedScannedDate, foGreaterEqual, sToday, sToday);
  finally
    tvReceived.DataController.Filter.Active := True;
    tvReceived.DataController.Filter.EndUpdate;
  end;
end;

procedure TfrmMTOScan.GetArrivedScanned;
var
  sToday: String;
begin
  sToday := DateToStr(Now);
  qryScannedArrived.Close;
  qryScannedArrived.Open();
  tvArrived.DataController.Filter.BeginUpdate;
  try
    tvArrived.DataController.Filter.Root.Clear;
    tvArrived.DataController.Filter.Root.AddItem(tvArrivedScannedDate, foGreaterEqual, sToday, sToday);
  finally
    tvArrived.DataController.Filter.Active := True;
    tvArrived.DataController.Filter.EndUpdate;
  end;
end;

procedure TfrmMTOScan.LogIn;
var
  bValidUser: boolean;
begin
  Screen.Cursor := crHourGlass;
  FLoggingIn := True;
  frmMTOScan.Caption := 'Scan Arrived / Received - '+'Please Log In';
  pnlTop.Enabled  := false;
  pnlMain.Enabled := false;

  Timer1.Enabled := False;
  repeat
    frmBadgeNumber.ShowModal;
    if frmBadgeNumber.ModalResult = mrOk then
    begin
      FBadgeNumber := frmBadgeNumber.BadgeNumber;
      bValidUser := frmBadgeNumber.ValidUser;

      pnlTop.Enabled := bValidUser;
      pnlMain.Enabled := bValidUser;

      if bValidUser then
      begin
        pnlTop.Enabled  := true;
        pnlMain.Enabled := true;

        GetExpected;
        GetArrivedScanned;
        GetReceivedScanned;

        frmMTOScan.Caption := 'Scan Arrived / Received - '+FBadgeNumber;

        edtArrived.Visible := true;
        edtReceived.Visible := false;

        edtArrived.SetFocus;
      end;
      FLoggingIn := False;
      Screen.Cursor := crDefault;
    end;
  until (bValidUser) or (frmBadgeNumber.ModalResult = mrCancel);
  if frmBadgeNumber.ModalResult = mrCancel then Close;
end;

procedure TfrmMTOScan.LogOut;
begin
  Login;
end;

procedure TfrmMTOScan.Timer1Timer(Sender: TObject);
var
  vIdleTime : Cardinal;
  vHours    : Cardinal;
  vMinutes  : Cardinal;
  vSeconds  : Cardinal;
begin
  inherited;
  // calculate the idle time. It's in milliseconds
  vIdleTime := GetTickCount - FStartIdle;

  vHours := vIdleTime div (60 * 60 * 1000);
  if vHours > 0 then
    vIdleTime := vIdleTime - (vHours * 60 * 60 * 1000);

  vMinutes := vIdleTime div (60 * 1000);
  if vMinutes > 0 then
    vIdleTime := vIdleTime - (vMinutes * 60 * 1000);

  vSeconds := vIdleTime div 1000;
  Label1.Caption := Format('%.2d:%.2d:%.2d', [vHours, vMinutes, vSeconds]);
//  if vSeconds = 10 then LogOut;
  if vMinutes = 10 then LogOut;
end;

end.

