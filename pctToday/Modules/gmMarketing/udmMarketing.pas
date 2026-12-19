unit udmMarketing;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, cxClasses, System.ImageList;

type
  TdmMarketing = class(TDataModule)
    dbMPCS: TADOConnection;
    imgList: TImageList;
    dsEmarketing: TDataSource;
    qryEmarketing: TADOQuery;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    ADOCommand1: TADOCommand;
    dsLate: TDataSource;
    qryLate: TADOQuery;
    ADOCommand2: TADOCommand;
    dsIssue: TDataSource;
    qryIssue: TADOQuery;
    dsContractors: TDataSource;
    qryContractors: TADOQuery;
    dsEMarketingRecipients: TDataSource;
    qryEMarketingRecipients: TADOQuery;
    qrySearch: TADOQuery;
    dsSearch: TDataSource;
    dsEMarketingHistory: TDataSource;
    qryEMarketingHistory: TADOQuery;
    dsJournalRecipients: TDataSource;
    qryJournalRecipients: TADOQuery;
    dsJournalHistory: TDataSource;
    qryJournalHistory: TADOQuery;
    qrySendPacket: TADOQuery;
    dsSendPacket: TDataSource;
    dsPacketHistory: TDataSource;
    qryPacketHistory: TADOQuery;
    dsHistory: TDataSource;
    qryHistory: TADOQuery;
    dsLobster: TDataSource;
    qryLobster: TADOQuery;
    tblEMarketingHistory: TADOTable;
    tblJournalHistory: TADOTable;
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
  dmMarketing: TdmMarketing;

implementation

{$R *.dfm}
uses udmGASBinder, StrUtils, ugasBinder;


procedure TdmMarketing.DataModuleCreate(Sender: TObject);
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


procedure TdmMarketing.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmApplianceTracking.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT dmApplianceTracking.SetDBServer(' + strDBServer + ')';
end;



end.

