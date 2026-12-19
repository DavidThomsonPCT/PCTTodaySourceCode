unit udmPurchaseOrders;

interface

uses
  SysUtils, Classes, cxStyles, ImgList, Controls, DB, ADODB, cxClasses,
  System.ImageList, uAppLog;

type
  TdmPurchaseOrders = class(TDataModule)
    imgList: TImageList;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    cxStyle1: TcxStyle;
    cxRed: TcxStyle;
    styBold: TcxStyle;
    styStrike: TcxStyle;
    cxPreOrder: TcxStyle;
    dsPOs: TDataSource;
    qryPOs: TADOQuery;
    qryIsAdmin: TADODataSet;
    styAppliance: TcxStyle;
    styCabinet: TcxStyle;
    styCounterTop: TcxStyle;
    dsSageMTOVendors: TDataSource;
    qrySageMTOVendors: TADODataSet;
    qryApplianceCount: TADODataSet;
    styRed: TcxStyle;
    styTile: TcxStyle;
    qryVendors: TADODataSet;
    dsVendors: TDataSource;
    conMPCS: TADOConnection;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
    sServer: String;
    AppLog: TLogFile;
    procedure SetDBServer(strDBServer: String);
  public
    { Public declarations }
    function ApplianceCount(const aJobID: integer): integer;
    function IsAdmin(const aUserID:String): Boolean;
  end;

var
  dmPurchaseOrders: TdmPurchaseOrders;

implementation

{$R *.dfm}

uses udmGASBinder, StrUtils, ugasBinder;

{ TdmPurchaseOrders }

function TdmPurchaseOrders.ApplianceCount(const aJobID: integer): integer;
begin
  Result := 0;
  qryApplianceCount.Close;
  qryApplianceCount.Parameters.ParamByName('JobID').Value := aJobID;
  qryApplianceCount.Open;
  Result := qryApplianceCount.FieldByName('JobCount').AsInteger;
  qryApplianceCount.Close;
end;

procedure TdmPurchaseOrders.DataModuleCreate(Sender: TObject);
var
  sSrvr: String;
begin
  AppLog.msg := 'ENTER TdmPurchaseOrders.DataModuleCreate';
  if AppLog = nil then
    AppLog := TLogFile.Create(nil);

  sSrvr := dmGASBinder.GetAppParamValue('dbSERVER');  // do we have a parameter?
  if UpperCase(sSrvr) <> '' then
  else
  begin
    Self.sServer := dmGASBinder.GetDBServer;
    sSrvr := Self.sServer;
  end;
  SetDBServer(sSrvr);                   // yes so set new value

  AppLog.Msg := '  Server in use: ' + sSrvr;
  AppLog.msg := 'EXIT TdmPurchaseOrders.DataModuleCreate';
end;

function TdmPurchaseOrders.IsAdmin(const aUserID: String): Boolean;
begin
  Result := False;
  qryIsAdmin.Close;
  qryIsAdmin.Parameters.ParamByName('UserID').Value := aUserID;
  qryIsAdmin.Open;
  if qryIsAdmin.RecordCount = 1 then
    Result := qryIsAdmin.FieldByName('AllowPO').AsBoolean;
  qryIsAdmin.Close;
end;

procedure TdmPurchaseOrders.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER TdmPurchaseOrders.SetDBServer(' + strDBServer + ')';

  for I := 0 to ComponentCount - 1 do
  begin
    if Components[I] is TADOConnection then
    begin
      with TADOConnection(Components[I]) do
      begin
        AppLog.Msg:= '    Changing connection for ' + Name;
        Close;
        Connected := False;
        Applog.Msg:= '      Original ConnectionString = ' + ConnectionString;
        sServer:= gasBinder.ExtractServerName(ConnectionString);
        ConnectionString:= StringReplace(ConnectionString,sServer,strDBServer,[]);
        Applog.Msg:= '      New ConnectionString = ' + ConnectionString;
      end;
    end;
  end;
  Self.sServer:= strDBServer;
  AppLog.msg := '    DB Server changed from: ' + sServer + ' to:' + strDBServer;
  AppLog.Msg := '  EXIT TdmPurchaseOrders.SetDBServer(' + strDBServer + ')';
end;

end.
