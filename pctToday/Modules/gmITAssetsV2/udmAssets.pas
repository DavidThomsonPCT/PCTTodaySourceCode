unit udmAssets;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, FireDAC.UI.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Phys, FireDAC.VCLUI.Wait, FireDAC.Phys.MSSQL,
  FireDAC.Phys.MSSQLDef, cxStyles, cxClasses, RegularExpressions, uAppLog;

type
  TdmAssets = class(TDataModule)
    qryLocations: TFDQuery;
    dsLocations: TDataSource;
    conAssets: TFDConnection;
    qryPhoneTabletTypes: TFDQuery;
    qryStatus: TFDQuery;
    qryCameraTypes: TFDQuery;
    dsCameraTypes: TDataSource;
    dsPhoneTabletTypes: TDataSource;
    dsStatus: TDataSource;
    datAssetTag: TFDQuery;
    cxStyleRepository1: TcxStyleRepository;
    styOdd: TcxStyle;
    styBold: TcxStyle;
    qryComputerType: TFDQuery;
    dsComputerType: TDataSource;
    styLime: TcxStyle;
    qryNetworkType: TFDQuery;
    dsNetworkType: TDataSource;
    qryModels: TFDQuery;
    dsModels: TDataSource;
    styOrange: TcxStyle;
    qryIPDescription: TFDQuery;
    dsIPDescription: TDataSource;
    styRed: TcxStyle;
    qryLicenseStatus: TFDQuery;
    dsLicenseStatus: TDataSource;
    qryEmployees: TFDQuery;
    dsActiveEmployees: TDataSource;
    qryIsActiveEmployee: TFDQuery;
    qryActiveITEmployees: TFDQuery;
    dsActiveITEmployees: TDataSource;
    qryActiveUsers: TFDQuery;
    dsActiveUsers: TDataSource;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sServer: String;
    procedure SetDBServer(strDBServer: String);
    function GetAssetID(const aSource: String): integer;
    function IsActiveEmployee(const aEmployeeID: Integer): boolean;
    function ValidateMacAddress(const aMacAddress: String): boolean;
  end;

var
  dmAssets: TdmAssets;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

uses udmGASBinder, StrUtils, ugasBinder;

{ TdmAssets }

const
  RegExpMA = '^([0-9A-Fa-f]{2}[:-]){5}([0-9A-Fa-f]{2})$';

procedure TdmAssets.DataModuleCreate(Sender: TObject);
var
  sSrvr: String;
begin
  AppLog.msg := 'ENTER dmAssets.DataModuleCreate';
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
  AppLog.msg := 'EXIT dmAssets.DataModuleCreate';
end;

function TdmAssets.GetAssetID(const aSource: String): integer;
begin
  Result := -1;
  datAssetTag.Close;
  datAssetTag.ParamByName('AssetType').AsString := aSource;
  datAssetTag.Open();
  if datAssetTag.RecordCount = 1 then
    Result := datAssetTag.FieldByName('AssetID').AsInteger;
  datAssetTag.Close;
end;

function TdmAssets.IsActiveEmployee(const aEmployeeID: Integer): boolean;
begin
  Result := false;
  qryIsActiveEmployee.Close;
  qryIsActiveEmployee.ParamByName('EmployeeID').AsInteger := aEmployeeID;
  qryIsActiveEmployee.Open();
  Result := qryIsActiveEmployee.FieldByName('RecordFound').AsBoolean;
  qryIsActiveEmployee.Close;
end;

procedure TdmAssets.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmAssets.SetDBServer(' + strDBServer + ')';

  for I := 0 to ComponentCount - 1 do
  begin
    if Components[I] is TFDConnection then
    begin
      with TFDConnection(Components[I]) do
      begin
        AppLog.Msg:= '    Changing connection for ' + Name;
        Close;
        Connected := False;
        Applog.Msg:= '      Original ConnectionString = ' + ConnectionString;
        sServer:= Params.Values['Server'];
        Params.Values['Server'] := strDBServer;
        Applog.Msg:= '      New ConnectionString = ' + ConnectionString;
      end;
    end;
  end;
  Self.sServer:= strDBServer;
  AppLog.msg := '    DB Server changed from: ' + sServer + ' to:' + strDBServer;
  AppLog.Msg := '  EXIT dmAssets.SetDBServer(' + strDBServer + ')';
end;

function TdmAssets.ValidateMacAddress(const aMacAddress: String): boolean;
begin
  Result := TRegEx.IsMatch(aMacAddress, RegExpMA);
end;

end.

