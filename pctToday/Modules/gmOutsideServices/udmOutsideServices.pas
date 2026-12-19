unit udmOutsideServices;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, System.ImageList, cxClasses;

type
  TdmOutsideServices = class(TDataModule)
    conMPCS: TADOConnection;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    styBold: TcxStyle;
    imgList: TImageList;
    styCrew: TcxStyle;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
    AppLog: TLogFile;
  public
    { Public declarations }
    sServer: String;
    procedure SetDBServer(strDBServer: String);
end;

var
  dmOutsideServices: TdmOutsideServices;

implementation

{$R *.dfm}
uses udmGASBinder, StrUtils, ugasBinder;


procedure TdmOutsideServices.DataModuleCreate(Sender: TObject);
var
  sSrvr, sConnectionString: String;
  I: Integer;
begin
  AppLog.msg := 'ENTER TdmOutsideServices.DataModuleCreate';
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
  AppLog.msg := 'EXIT TdmOutsideServices.DataModuleCreate';
end;


procedure TdmOutsideServices.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER TdmOutsideServices.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT TdmOutsideServices.SetDBServer(' + strDBServer + ')';
end;

end.
