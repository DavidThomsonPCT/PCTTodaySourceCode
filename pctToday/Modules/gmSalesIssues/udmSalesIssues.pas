unit udmSalesIssues;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, cxClasses, System.ImageList;

type
  TdmSalesIssues = class(TDataModule)
    dbMPCS: TADOConnection;
    imgList: TImageList;
    dsGrid: TDataSource;
    qryGrid: TADOQuery;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    qryJobInfo: TADOQuery;
    dsJobInfo: TDataSource;
    qrySalesIssues: TADOQuery;
    dsSalesIssues: TDataSource;
    qryFollowup: TADOQuery;
    dsFollowup: TDataSource;
    ADOCommand1: TADOCommand;
    dsSearch: TDataSource;
    qrySearch: TADOQuery;
    procedure DataModuleCreate(Sender: TObject);
    procedure qrySalesIssuesAfterInsert(DataSet: TDataSet);
    procedure qryFollowupAfterInsert(DataSet: TDataSet);
  private
    { Private declarations }
    AppLog: TLogFile;
  public
    { Public declarations }
    sServer, sJobID: String;
    procedure SetDBServer(strDBServer: String);
end;

var
  dmSalesIssues: TdmSalesIssues;

implementation

{$R *.dfm}
uses udmGASBinder, StrUtils, ugasbinder;


procedure TdmSalesIssues.DataModuleCreate(Sender: TObject);
var
  sSrvr, sConnectionString: String;
  I: Integer;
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


procedure TdmSalesIssues.qryFollowupAfterInsert(DataSet: TDataSet);
begin
  with DataSet do
  begin
    FieldValues['LoggedInDate']:= Now;
    FieldValues['LoggedInBy']  := gasBinder.UserID; //.Identification.LocalUserName;
    FieldValues['JobID']       := sJobID;
  end;
end;

procedure TdmSalesIssues.qrySalesIssuesAfterInsert(DataSet: TDataSet);
begin
  with DataSet do
  begin
    FieldValues['IssueLoggedInDate'] := Now;
    FieldValues['IssueLoggedInBy']   := gasBinder.UserID; //.Identification.LocalUserName;
    FieldValues['JobID']             := sJobID;
  end;
end;

procedure TdmSalesIssues.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmSalesIssues.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT dmSalesIssues.SetDBServer(' + strDBServer + ')';
end;

end.

