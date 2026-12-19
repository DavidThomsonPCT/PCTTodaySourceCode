unit udmCFMarginComparisonReport;

interface

uses
  SysUtils, Classes, DB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, cxClasses, System.ImageList, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MSSQL,
  FireDAC.Phys.MSSQLDef, FireDAC.VCLUI.Wait, FireDAC.Comp.Client;

type
  TdmCFMarginComparisonReport = class(TDataModule)
    imgList: TImageList;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    styGreen: TcxStyle;
    styRed: TcxStyle;
    styYellow: TcxStyle;
    conMPCS: TFDConnection;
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
  dmCFMarginComparisonReport: TdmCFMarginComparisonReport;

implementation

{$R *.dfm}

uses udmGASBinder, StrUtils, ugasbinder;


procedure TdmCFMarginComparisonReport.DataModuleCreate(Sender: TObject);
var
  sSrvr, sConnectionString: String;
  I: Integer;
begin
  AppLog.msg := 'ENTER dmCFMarginComparisonReport.DataModuleCreate';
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
  AppLog.msg := 'EXIT dmCFMarginComparisonReport.DataModuleCreate';
end;


procedure TdmCFMarginComparisonReport.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmCFMarginComparisonReport.SetDBServer(' + strDBServer + ')';

  for I := 0 to ComponentCount - 1 do
  begin
    if Components[I] is TFDConnection then
    begin
      with TFDConnection(Components[I]) do
      begin
        AppLog.Msg:= '    Changing connection for ' + Name;
        Close;
        Connected := False;
        Applog.Msg:= '      Original ConnectionString = ' + ConnectionString;
        sServer:= Params.Values['Server'];
        Params.Values['Server'] := strDBServer;
        Applog.Msg:= '      New ConnectionString = ' + ConnectionString;
      end;
    end;
  end;
  Self.sServer:= strDBServer;
  AppLog.msg := '    DB Server changed from: ' + sServer + ' to:' + strDBServer;
  AppLog.Msg := '  EXIT dmCFMarginComparisonReport.SetDBServer(' + strDBServer + ')';
end;

end.

