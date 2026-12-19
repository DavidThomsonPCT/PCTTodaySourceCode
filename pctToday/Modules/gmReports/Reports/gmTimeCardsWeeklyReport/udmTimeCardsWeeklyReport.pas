unit udmTimeCardsWeeklyReport;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, System.ImageList, cxClasses;

type
  TdmTimeCardsWeeklyReport = class(TDataModule)
    conMPCS: TADOConnection;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    styBold: TcxStyle;
    ButtonImageList: TImageList;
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
  dmTimeCardsWeeklyReport: TdmTimeCardsWeeklyReport;

implementation

{$R *.dfm}
uses udmGASBinder, StrUtils, ugasBinder;


procedure TdmTimeCardsWeeklyReport.DataModuleCreate(Sender: TObject);
var
  sSrvr, sConnectionString: String;
  I: Integer;
begin
  AppLog.msg := 'ENTER TdmTimeCardsWeeklyReport.DataModuleCreate';
  if AppLog = nil then
    AppLog := TLogFile.Create(nil);

  with conMPCS do
  begin
	sConnectionString := ConnectionString;
    I:= Length(sConnectionString);
    sServer:= MidStr(sConnectionString,Pos('Data Source=',sConnectionString) + 12, {I -(Pos('Data Source=',ConnectionString) + 12)} 15);
  end;

  if Pos(';', sServer) > 0 then
    sServer:= LeftStr(sServer, Pos(';', sServer) - 1);

  // Default server is PCTSQL1\PCTSQL1... set in component.  Check here to see if
  // a different server was specified on the commandline
  sSrvr := dmGASBinder.GetAppParamValue('dbSERVER');
  if UpperCase(sSrvr) <> '' then  SetDBServer(sSrvr);                   // yes so set new value

  AppLog.Msg := '  Using Server: ' + sServer;
  Application.ProcessMessages;

  AppLog.msg := 'EXIT TdmTimeCardsWeeklyReport.DataModuleCreate';
end;


procedure TdmTimeCardsWeeklyReport.SetDBServer(strDBServer: String);
var
  sFirst,
  sSecond,
  sOrigSvr: String;
  sNewSvr: String;
  sConnStr: String;
  I: Integer;
begin
  AppLog.Msg := '  ENTER TdmTimeCardsWeeklyReport.SetDBServer(' + strDBServer + ')';
  sOrigSvr:= sServer;

  for I := 0 to ComponentCount - 1 do begin
    if Components[I] is TADOConnection then begin
      with TADOConnection(Components[I]) do begin
        AppLog.Msg := '    Changing connection for ' + Name;
        Close;
        Connected  := False;
        Applog.Msg := '     Original ConnectionString = ' + ConnectionString;
        sConnStr := ConnectionString;
        sFirst     := LeftStr(sConnStr,Pos(sServer,sConnStr) - 1);
        sSecond    := RightStr(sConnStr,Length(sConnStr) - Pos(sServer,sConnStr) - Length(sServer) + 1);
        sNewSvr    := sFirst + strDBServer + sSecond;
        ConnectionString := sNewSvr; //sFirst + strDBServer + sSecond;
        Applog.Msg := '     New ConnectionString = ' + ConnectionString;
      end;
    end;
  end;
  sServer:= strDBServer;
  AppLog.msg := '    DB Server changed from: ' + sOrigSvr + ' to:' + strDBServer;
  AppLog.Msg := '  EXIT TdmTimeCardsWeeklyReport.SetDBServer(' + strDBServer + ')';
end;

end.
