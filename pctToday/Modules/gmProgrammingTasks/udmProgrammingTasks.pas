unit udmProgrammingTasks;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, System.ImageList, cxClasses, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MSSQL,
  FireDAC.Phys.MSSQLDef, FireDAC.VCLUI.Wait, cxImageList, cxGraphics,
  FireDAC.Comp.Client;

type
  TdmProgrammingTasks = class(TDataModule)
    conITAssests: TFDConnection;
    cxStyleRepository1: TcxStyleRepository;
    styBold: TcxStyle;
    styOdd: TcxStyle;
    cxImageList16: TcxImageList;
    cxImageList32: TcxImageList;
    styNotStarted: TcxStyle;
    styInProcess: TcxStyle;
    styComplete: TcxStyle;
    styCancelled: TcxStyle;
    styOnHold: TcxStyle;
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
  dmProgrammingTasks: TdmProgrammingTasks;

implementation

{$R *.dfm}
uses udmGASBinder, StrUtils, ugasBinder;


procedure TdmProgrammingTasks.DataModuleCreate(Sender: TObject);
var
  sSrvr: String;
begin
  AppLog.msg := 'ENTER TdmProgrammingTasks.DataModuleCreate';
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
  AppLog.msg := 'EXIT TdmProgrammingTasks.DataModuleCreate';
end;


procedure TdmProgrammingTasks.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER TdmProgrammingTasks.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT TdmProgrammingTasks.SetDBServer(' + strDBServer + ')';
end;

end.
