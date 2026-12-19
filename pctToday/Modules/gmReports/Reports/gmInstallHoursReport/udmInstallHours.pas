unit udmInstallHours;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, cxClasses, System.ImageList;

type
  TdmInstallHours = class(TDataModule)
    dbMPCS: TADOConnection;
    imgList: TImageList;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    qryEng: TADOQuery;
    dsEng: TDataSource;
    qryMill: TADOQuery;
    dsMill: TDataSource;
    qrySearch: TADOQuery;
    dsSearch: TDataSource;
    qryFF: TADOQuery;
    dsFF: TDataSource;
    qryLS: TADOQuery;
    dsLS: TDataSource;
    qryNail: TADOQuery;
    dsNail: TDataSource;
    qryTaskHours: TADOQuery;
    dsTaskHours: TDataSource;
    qryExceptions: TADOQuery;
    dsExceptions: TDataSource;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    ADOCommand1: TADOCommand;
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
  dmInstallHours: TdmInstallHours;

implementation

{$R *.dfm}

uses udmGASBinder, StrUtils, ugasBinder;

procedure TdmInstallHours.DataModuleCreate(Sender: TObject);
var
  sSrvr: String;
begin
  AppLog.msg := 'ENTER TdmInstallHours.DataModuleCreate';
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
  AppLog.msg := 'EXIT TdmInstallHours.DataModuleCreate';
end;

procedure TdmInstallHours.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER TdmInstallHours.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT TdmInstallHours.SetDBServer(' + strDBServer + ')';
end;



end.
