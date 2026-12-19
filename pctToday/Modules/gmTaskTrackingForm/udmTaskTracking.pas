unit udmTaskTracking;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, uGASBinder, cxClasses, System.ImageList;

type
  TdmTaskTracking = class(TDataModule)
    dbMPCS: TADOConnection;
    imgList: TImageList;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    qryTaskTracking: TADOQuery;
    dsTaskTracking: TDataSource;
    qryJobInfo: TADOQuery;
    dsJobInfo: TDataSource;
    dsPart: TDataSource;
    qryPart: TADOQuery;
    dsJobInfoDEF: TDataSource;
    qryJobInfoDEF: TADOQuery;
    dsTaskTime: TDataSource;
    qryTaskTime: TADOQuery;
    dsSchedule: TDataSource;
    qrySchedule: TADOQuery;
    dsDept: TDataSource;
    qryDept: TADOQuery;
    qryTask: TADOQuery;
    dsTask: TDataSource;
    qryEngineer: TADOQuery;
    dsEngineer: TDataSource;
    qryCancelReason: TADOQuery;
    dsCancelReason: TDataSource;
    qryEstTimeOnTask: TADOQuery;
    dsEstTimeOnTask: TDataSource;
    dbGasUsers: TADOConnection;
    ADOCommand1: TADOCommand;
    dsPostJob: TDataSource;
    qryPostJob: TADOQuery;
    dsJobID: TDataSource;
    qryJobID: TADOQuery;
    qrySearchGB: TADOQuery;
    dsSearchGB: TDataSource;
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
  dmTaskTracking: TdmTaskTracking;

implementation

{$R *.dfm}

uses
  udmGASBinder, StrUtils;

procedure TdmTaskTracking.DataModuleCreate(Sender: TObject);
var
  sSrvr: String;
begin
  AppLog.msg := 'ENTER dmDataModule.DataModuleCreate';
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
  AppLog.msg := 'EXIT dmDataModule.DataModuleCreate';
end;

procedure TdmTaskTracking.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmTaskTracking.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT dmTaskTracking.SetDBServer(' + strDBServer + ')';
end;

end.

