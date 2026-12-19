unit udmJobSearch;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, cxClasses, System.ImageList, Datasnap.DBClient, Datasnap.Provider;

type
  TdmJobSearch = class(TDataModule)
    dbMPCS: TADOConnection;
    imgList: TImageList;
    dsSearch: TDataSource;
    qrySearch: TADOQuery;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    dsContractor: TDataSource;
    qryContractor: TADOQuery;
    dsJobLocation: TDataSource;
    qryJobLocation: TADOQuery;
    dsResults: TDataSource;
    qryResults: TADOQuery;
    dsSalesInitial: TDataSource;
    qrySalesInitial: TADOQuery;
    dsJobInfo: TDataSource;
    qryJobInfo: TADOQuery;
    qryResultsWO: TADOQuery;
    dsResultsWO: TDataSource;
    qryWOJobInfo: TADOQuery;
    dsWOJobInfo: TDataSource;
    qryWOFollowUp: TADOQuery;
    dsWOFollowUp: TDataSource;
    qryWOContact: TADOQuery;
    dsWOContacts: TDataSource;
    qryWOform: TADOQuery;
    dsWOform: TDataSource;
    dsErrorForm: TDataSource;
    qryErrorForm: TADOQuery;
    qryErrorDEF: TADOQuery;
    dsErrorDEF: TDataSource;
    qryReviewComments: TADOQuery;
    dsReviewComments: TDataSource;
    qryworkorderparts: TADOQuery;
    dsworkorderparts: TDataSource;
    dbGasBinder: TADOConnection;
    dsSearchGB: TDataSource;
    qrySearchGB: TADOQuery;
    dsCheckSum: TDataSource;
    qryCheckSum: TADOQuery;
    qryCheckResults: TADOQuery;
    dsCheckResults: TDataSource;
    qryScorecards: TADOQuery;
    dsScorecards: TDataSource;
    styLinked: TcxStyle;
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
  dmJobSearch: TdmJobSearch;

implementation

{$R *.dfm}
uses udmGASBinder, StrUtils, ugasBinder;


procedure TdmJobSearch.DataModuleCreate(Sender: TObject);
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


procedure TdmJobSearch.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmJobSearch.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT dmJobSearch.SetDBServer(' + strDBServer + ')';
end;

end.

