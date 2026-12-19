unit udmMFGLoadedvsCompletedTaskHoursReport;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, cxClasses, System.ImageList, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MSSQL,
  FireDAC.Phys.MSSQLDef, FireDAC.VCLUI.Wait, FireDAC.Comp.Client;

type
  TdmMFGLoadedvsCompletedTaskHoursReport = class(TDataModule)
    imgList: TImageList;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    conMPCS: TFDConnection;
    styMonday: TcxStyle;
    styTuesday: TcxStyle;
    styWednesday: TcxStyle;
    styThursday: TcxStyle;
    styFriday: TcxStyle;
    stySaturday: TcxStyle;
    styEstimate: TcxStyle;
    styActual: TcxStyle;
    styEstimated: TcxStyle;
    styCalculated: TcxStyle;
    styBold: TcxStyle;
    procedure DataModuleCreate(Sender: TObject);
  private
    sServer: String;
    AppLog: TLogFile;
    procedure SetDBServer(strDBServer: String);
    { Private declarations }
  public
    { Public declarations }
end;

var
  dmMFGLoadedvsCompletedTaskHoursReport: TdmMFGLoadedvsCompletedTaskHoursReport;

implementation

{$R *.dfm}
uses udmGASBinder, StrUtils, ugasBinder;

{ TdmMFGLoadedvsCompletedTaskHoursReport }

procedure TdmMFGLoadedvsCompletedTaskHoursReport.DataModuleCreate(Sender: TObject);
var
  sSrvr, sConnectionString: String;
  I: Integer;
begin
  AppLog.msg := 'ENTER dmMFGLoadedvsCompletedTaskHoursReport.DataModuleCreate';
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
  AppLog.msg := 'EXIT dmMFGLoadedvsCompletedTaskHoursReport.DataModuleCreate';
end;

procedure TdmMFGLoadedvsCompletedTaskHoursReport.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmMFGLoadedvsCompletedTaskHoursReport.SetDBServer(' + strDBServer + ')';

  for I := 0 to ComponentCount - 1 do
  begin
    if Components[I] is TFDConnection then
    begin
      with TFDConnection(Components[I]) do
      begin
        AppLog.Msg:= '    FD Changing connection for ' + Name;
        Close;
        Connected := False;
        Applog.Msg:= '      FD Original ConnectionString = ' + ConnectionString;
        sServer:= Params.Values['Server'];
        Params.Values['Server'] := strDBServer;
        Applog.Msg:= '      FD New ConnectionString = ' + ConnectionString;
      end;
    end;

  end;
  Self.sServer:= strDBServer;
  AppLog.msg := '    DB Server changed from: ' + sServer + ' to:' + strDBServer;
  AppLog.Msg := '  EXIT dmMFGLoadedvsCompletedTaskHoursReport.SetDBServer(' + strDBServer + ')';
end;

end.

