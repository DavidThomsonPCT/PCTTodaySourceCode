unit udmWindowCoveringTracking;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, System.ImageList, cxClasses;

type
  TdmWindowCoveringTracking = class(TDataModule)
    conMPCS: TADOConnection;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    styBold: TcxStyle;
    dsSalesLog: TDataSource;
    qryWindowDEF: TADOQuery;
    dsWindowDEF: TDataSource;
    dsJobInfo: TDataSource;
    ADOCommand1: TADOCommand;
    qryLostBid: TADOQuery;
    dsLostBid: TDataSource;
    styGreen: TcxStyle;
    styRed: TcxStyle;
    qryIsAdmin: TADODataSet;
    qryDeliveryLog: TADODataSet;
    dsDeliveryLog: TDataSource;
    qryContractor: TADODataSet;
    dsContractor: TDataSource;
    qrySalesLog: TADODataSet;
    qryJobInfo: TADODataSet;
    styClosed: TcxStyle;
    styOpen: TcxStyle;
    imgList: TImageList;
    qryCustomerService: TADODataSet;
    dsCustomerService: TDataSource;
    styYellow: TcxStyle;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
    AppLog: TLogFile;
  public
    { Public declarations }
    sServer: String;
    function IsAdmin(const aUserID: String): boolean;
    procedure SetDBServer(strDBServer: String);
end;

var
  dmWindowCoveringTracking: TdmWindowCoveringTracking;

implementation

{$R *.dfm}
uses udmGASBinder, StrUtils, ugasBinder;


procedure TdmWindowCoveringTracking.DataModuleCreate(Sender: TObject);
var
  sSrvr: String;
begin
  AppLog.msg := 'ENTER dmApplianceTracking.DataModuleCreate';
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
  AppLog.msg := 'EXIT dmApplianceTracking.DataModuleCreate';
end;


function TdmWindowCoveringTracking.IsAdmin(const aUserID: String): boolean;
begin
  Result := False;
  qryIsAdmin.Close;
  qryIsAdmin.Parameters.ParamByName('UserID').Value := aUserID;
  qryIsAdmin.Open;
  if qryIsAdmin.RecordCount = 1 then
    Result := qryIsAdmin.FieldByName('AllowProductLine').AsBoolean;
  qryIsAdmin.Close;
end;

procedure TdmWindowCoveringTracking.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmProdSchedule.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT dmProdSchedule.SetDBServer(' + strDBServer + ')';
end;

end.

