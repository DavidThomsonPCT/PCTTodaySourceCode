unit udmVendor;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, System.ImageList, cxClasses, cxImageList, cxGraphics;

type
  TdmVendor = class(TDataModule)
    conMPCS: TADOConnection;
    imgList: TImageList;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    styBold: TcxStyle;
    cxStyle1: TcxStyle;
    styRed: TcxStyle;
    cxSolidSurfaces: TcxStyle;
    cxTile: TcxStyle;
    cxWood: TcxStyle;
    cxCarpet: TcxStyle;
    cxWindow: TcxStyle;
    qryAllowVendor: TADODataSet;
    cxImageList1: TcxImageList;
    srProductLines: TcxStyleRepository;
    styDesignService: TcxStyle;
    styCabinets: TcxStyle;
    stySolidSurface: TcxStyle;
    styFloor: TcxStyle;
    styAppliances: TcxStyle;
    styWindow: TcxStyle;
    styAccountManager: TcxStyle;
    styAdmin: TcxStyle;
    styWood: TcxStyle;
    styCarpet: TcxStyle;
    styTile: TcxStyle;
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
  dmVendor: TdmVendor;

implementation

{$R *.dfm}
uses udmGASBinder, StrUtils, ugasBinder;


procedure TdmVendor.DataModuleCreate(Sender: TObject);
var
  sSrvr: String;
begin
  AppLog.msg := 'ENTER dmVendor.DataModuleCreate';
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
  AppLog.msg := 'EXIT dmVendor.DataModuleCreate';
end;


function TdmVendor.IsAdmin(const aUserID: String): boolean;
begin
  Result := False;
  qryAllowVendor.Close;
  qryAllowVendor.Parameters.ParamByName('UserID').Value := aUserID;
  qryAllowVendor.Open;
  if qryAllowVendor.RecordCount = 1 then
    Result := qryAllowVendor.FieldByName('AllowVendor').AsBoolean;
  qryAllowVendor.Close;
end;

procedure TdmVendor.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmVendor.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT dmVendor.SetDBServer(' + strDBServer + ')';
end;

end.

