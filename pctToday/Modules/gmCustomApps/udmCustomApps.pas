unit udmCustomApps;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, cxClasses, System.ImageList;

type
  TdmCustomApps = class(TDataModule)
    dbMPCS: TADOConnection;
    imgList: TImageList;
    dsGrid: TDataSource;
    qryGrid: TADOQuery;
    qryCustomApp2: TADOQuery;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    dsCustomApp2: TDataSource;
    qrySearch2: TADOQuery;
    qryJobInfo2: TADOQuery;
    dsJobInfo2: TDataSource;
    dsMainCat: TDataSource;
    qryMainCat: TADOQuery;
    qrySubCat: TADOQuery;
    dsSubCat: TDataSource;
    dsReport: TDataSource;
    qryReport: TADOQuery;
    qrySearchTable: TADOQuery;
    dsSearchTable: TDataSource;
    dsStatusReason: TDataSource;
    qryStatusReason: TADOQuery;
    dsStage: TDataSource;
    qryStage: TADOQuery;
    ADOCommand1: TADOCommand;
    ADOCommand2: TADOCommand;
    ADOCommand3: TADOCommand;
    ADOCommand4: TADOCommand;
    ADOCommand5: TADOCommand;
    dsDashboard_Stage: TDataSource;
    qryDashboard_Stage: TADOQuery;
    qrySearch: TADOQuery;
    dsSearch: TDataSource;
    dsFinish: TDataSource;
    qryFinish: TADOQuery;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    cxStyle3: TcxStyle;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
    AppLog: TLogFile;
  public
    { Public declarations }
    vSearchValue: Variant;
    sServer: String;
    procedure SetDBServer(strDBServer: String);
end;

var
  dmCustomApps: TdmCustomApps;

implementation

{$R *.dfm}
uses udmGASBinder, StrUtils, ugasBinder;


procedure TdmCustomApps.DataModuleCreate(Sender: TObject);
var
  sSrvr: String;
begin
  AppLog.msg := 'ENTER dmSalesOverview.DataModuleCreate';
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
  AppLog.msg := 'EXIT dmSalesOverview.DataModuleCreate';
end;


procedure TdmCustomApps.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmDoorOrderReport.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT dmDoorOrderReport.SetDBServer(' + strDBServer + ')';
end;

end.
