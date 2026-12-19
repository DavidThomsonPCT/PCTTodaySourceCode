unit udmApplianceTracking;

interface

uses
  SysUtils, Classes, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, System.ImageList, cxClasses, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.VCLUI.Wait,
  FireDAC.Comp.Client, FireDAC.Phys.MSSQL, FireDAC.Phys.MSSQLDef,
  FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt,
  FireDAC.Comp.DataSet, Data.DB;

type
  TdmApplianceTracking = class(TDataModule)
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    styBold: TcxStyle;
    imgList: TImageList;
    dsApplianceDEF: TDataSource;
    dsJobInfo: TDataSource;
    dsLostBid: TDataSource;
    styGreen: TcxStyle;
    styRed: TcxStyle;
    styClosed: TcxStyle;
    styOpen: TcxStyle;
    styYellow: TcxStyle;
    conMPCS: TFDConnection;
    qryApplianceDEF: TFDQuery;
    qryJobInfo: TFDQuery;
    qryLostBid: TFDQuery;
    qryIsAdmin: TFDQuery;
    qryProductColor: TFDQuery;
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
  dmApplianceTracking: TdmApplianceTracking;

implementation

{$R *.dfm}
uses udmGASBinder, StrUtils, ugasBinder;


procedure TdmApplianceTracking.DataModuleCreate(Sender: TObject);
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

function TdmApplianceTracking.IsAdmin(const aUserID: String): boolean;
begin
  Result := False;
  qryIsAdmin.Close;
  qryIsAdmin.ParamByName('UserID').Value := aUserID;
  qryIsAdmin.Open;
  if qryIsAdmin.RecordCount = 1 then
    Result := qryIsAdmin.FieldByName('AllowProductLine').AsBoolean;
  qryIsAdmin.Close;
end;

procedure TdmApplianceTracking.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmApplianceTracking.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT dmApplianceTracking.SetDBServer(' + strDBServer + ')';
end;

end.

