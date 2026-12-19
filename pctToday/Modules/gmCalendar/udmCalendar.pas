unit udmCalendar;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, cxClasses, System.ImageList;

type
  TdmCalendar = class(TDataModule)
    dbMPCS: TADOConnection;
    imgList: TImageList;
    dsCalendar: TDataSource;
    qryCalendarOld: TADOQuery;
    dsCalendarForm: TDataSource;
    qryCalendarForm: TADOQuery;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    ADOCommand1: TADOCommand;
    qrySearch: TADOQuery;
    dsSearch: TDataSource;
    qrySearch2: TADOQuery;
    dsSearch2: TDataSource;
    styBold: TcxStyle;
    qryHoursBehind: TADODataSet;
    dsHoursBehind: TDataSource;
    qryCalendar: TADODataSet;
    procedure DataModuleCreate(Sender: TObject);
    procedure qryCalendarFormBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
    AppLog: TLogFile;
  public
    { Public declarations }
    sServer: String;
    procedure SetDBServer(strDBServer: String);
end;

var
  dmCalendar: TdmCalendar;

implementation

{$R *.dfm}

uses udmGASBinder, StrUtils, ugasBinder;


procedure TdmCalendar.DataModuleCreate(Sender: TObject);
var
  sSrvr: String;
begin
  AppLog.msg := 'ENTER dmCalendar.DataModuleCreate';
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
  AppLog.msg := 'EXIT dmCalendar.DataModuleCreate';
end;

procedure TdmCalendar.qryCalendarFormBeforePost(DataSet: TDataSet);
begin
  if (Dataset.FieldByName('OfficeWorkDays').AsString = 'Closure') or
      (Dataset.FieldByName('OfficeWorkDays').AsString = 'Holiday') then
    DataSet.FieldByName('WorkdayValue').AsFloat := 0
  else
    DataSet.FieldByName('WorkdayValue').AsFloat := 1;

end;

procedure TdmCalendar.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmCalendar.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT dmCalendar.SetDBServer(' + strDBServer + ')';
end;

end.

