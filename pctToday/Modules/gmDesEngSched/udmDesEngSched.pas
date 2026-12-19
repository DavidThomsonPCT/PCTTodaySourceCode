unit udmDesEngSched;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, cxClasses, System.ImageList;

type
  TdmDesEngSched = class(TDataModule)
    dbMPCS: TADOConnection;
    imgList: TImageList;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    cxStyle1: TcxStyle;
    dsTime: TDataSource;
    qryTime: TADOQuery;
    dsTask: TDataSource;
    qryTask: TADOQuery;
    dsEngineer: TDataSource;
    qryEngineer: TADOQuery;
    dbGasUsers: TADOConnection;
    dsSchedule: TDataSource;
    qrySchedule: TADOQuery;
    qrySearch: TADOQuery;
    qryJobInfo: TADOQuery;
    dsJobInfo: TDataSource;
    dsGrid: TDataSource;
    qryGrid: TADOQuery;
    dsReport: TDataSource;
    qryReport: TADOQuery;
    dsCancelReason: TDataSource;
    qryCancelReason: TADOQuery;
    dsDept: TDataSource;
    qryDept: TADOQuery;
    dsLoadDEF: TDataSource;
    qryLoadDEF: TADOQuery;
    dsReconcile: TDataSource;
    qryReconcile: TADOQuery;
    ADOCommand1: TADOCommand;
    dsEstTimeOnTask: TDataSource;
    qryEstTimeOnTask: TADOQuery;
    qryTaskName: TADOQuery;
    dsTaskName: TDataSource;
    qryTaskIDLookup: TADOQuery;
    dsTaskIDLookup: TDataSource;
    dsTaskRates: TDataSource;
    qryTaskRates: TADOQuery;
    dsTaskNameLookup: TDataSource;
    qryTaskNameLookup: TADOQuery;
    dsCurrentRate: TDataSource;
    qryCurrentRate: TADOQuery;
    procedure DataModuleCreate(Sender: TObject);
    procedure qryTimeAfterInsert(DataSet: TDataSet);
  private
    { Private declarations }
    AppLog: TLogFile;
  public
    { Public declarations }
    sServer: String;
    procedure SetDBServer(strDBServer: String);
end;

var
  dmDesEngSched: TdmDesEngSched;

implementation

{$R *.dfm}

uses udmGASBinder, uGasBinder, StrUtils;

procedure TdmDesEngSched.DataModuleCreate(Sender: TObject);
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

procedure TdmDesEngSched.qryTimeAfterInsert(DataSet: TDataSet);
begin
  with DataSet do
  begin
    FieldValues['LoggedInDate'] := Now;
    FieldValues['LoggedInBy']   := gasBinder.UserID;
  end;
end;

procedure TdmDesEngSched.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmDesEngSched.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT dmDesEngSched.SetDBServer(' + strDBServer + ')';
end;

end.

