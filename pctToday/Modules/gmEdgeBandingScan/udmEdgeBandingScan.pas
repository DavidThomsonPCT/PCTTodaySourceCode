unit udmEdgeBandingScan;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MSSQL,
  FireDAC.Phys.MSSQLDef, FireDAC.VCLUI.Wait, cxStyles, cxClasses, Data.DB,
  FireDAC.Comp.Client, RegularExpressions, uAppLog;

type
  TdmEdgeBandingScan = class(TDataModule)
    conMPCS: TFDConnection;
    srStyles: TcxStyleRepository;
    styOdd: TcxStyle;
    styGoodScan: TcxStyle;
    styBadScan: TcxStyle;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
    AppLog: TLogFile;
  public
    { Public declarations }
    sServer: String;
    procedure SetDBServer(strDBServer: String);
    function IsNumeric(const aText: String): boolean;
  end;

var
  dmEdgeBandingScan: TdmEdgeBandingScan;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

uses udmGASBinder, ugasBinder;

const
  RegExpN = '^\d+$';

procedure TdmEdgeBandingScan.DataModuleCreate(Sender: TObject);
var
  sSrvr: String;
begin
  AppLog.msg := 'ENTER dmEdgeBandingScan.DataModuleCreate';
  if AppLog = nil then
    AppLog := TLogFile.Create(nil);

  sSrvr := dmGASBinder.GetAppParamValue('dbSERVER');
  if UpperCase(sSrvr) <> '' then
  else
  begin
    Self.sServer := dmGASBinder.GetDBServer;
    sSrvr := Self.sServer;
  end;
  SetDBServer(sSrvr);

  AppLog.Msg := '  Server in use: ' + sSrvr;
  AppLog.msg := 'EXIT dmEdgeBandingScan.DataModuleCreate';
end;

function TdmEdgeBandingScan.IsNumeric(const aText: String): boolean;
begin
  Result := TRegEx.IsMatch(aText, RegExpN);
end;

procedure TdmEdgeBandingScan.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmEdgeBandingScan.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT dmEdgeBandingScan.SetDBServer(' + strDBServer + ')';
end;

end.

