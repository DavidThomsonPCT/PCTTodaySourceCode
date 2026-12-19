unit udmJobInstallHours;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, cxClasses, System.ImageList;

type
  TdmJobInstallHours = class(TDataModule)
    dbMPCS: TADOConnection;
    imgList: TImageList;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    qrySearch: TADOQuery;
    dsSearch: TDataSource;
    qryTaskHours: TADOQuery;
    dsTaskHours: TDataSource;
    qryForm: TADOQuery;
    dsForm: TDataSource;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    qryInstall: TADOQuery;
    dsInstall: TDataSource;
    qryEstHours: TADOQuery;
    dsEstHours: TDataSource;
    qryHours: TADOQuery;
    dsHours: TDataSource;
    procedure DataModuleCreate(Sender: TObject);
//    procedure qryWIPAfterInsert(DataSet: TDataSet);
  private
    { Private declarations }
    AppLog: TLogFile;
  public
    { Public declarations }
    sServer: String;
    procedure SetDBServer(strDBServer: String);
end;

var
  dmJobInstallHours: TdmJobInstallHours;

implementation

{$R *.dfm}

uses
  udmGASBinder, StrUtils, ugasBinder;

procedure TdmJobInstallHours.DataModuleCreate(Sender: TObject);
var
  sSrvr: String;
begin
  AppLog.msg := 'ENTER TdmJobInstallHours.DataModuleCreate';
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
  AppLog.msg := 'EXIT TdmJobInstallHours.DataModuleCreate';
end;

procedure TdmJobInstallHours.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER TdmJobInstallHours.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT TdmJobInstallHours.SetDBServer(' + strDBServer + ')';
end;



end.
