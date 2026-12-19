unit udmProductPIDepartments;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, System.ImageList, cxClasses, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MSSQL,
  FireDAC.Phys.MSSQLDef, FireDAC.VCLUI.Wait, FireDAC.Comp.Client;

type
  TdmProductPIDepartments = class(TDataModule)
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    styBold: TcxStyle;
    ButtonImageList: TImageList;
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
  dmProductPIDepartments: TdmProductPIDepartments;

implementation

{$R *.dfm}
uses udmGASBinder, StrUtils, ugasBinder;


procedure TdmProductPIDepartments.DataModuleCreate(Sender: TObject);
var
  sSrvr: String;
begin
  AppLog.msg := 'ENTER dmPickFromList.DataModuleCreate';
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
  AppLog.msg := 'EXIT dmPickFromList.DataModuleCreate';
end;

procedure TdmProductPIDepartments.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmProductPIDepartments.SetDBServer(' + strDBServer + ')';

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
        if ContainsText(gasBinder.UserID,'ScanW') then
        begin
          Params.Values['OSAuthent'] := 'No';
          Params.Values['Password'] := 'scantest';
          Params.Values['User_Name'] := 'ScanTest';
        end;
        sServer:= Params.Values['Server'];
        Params.Values['Server'] := strDBServer;
        Applog.Msg:= '      New ConnectionString = ' + ConnectionString;
      end;
    end;
  end;
  Self.sServer:= strDBServer;
  AppLog.msg := '    DB Server changed from: ' + sServer + ' to:' + strDBServer;
  AppLog.Msg := '  EXIT dmProductPIDepartments.SetDBServer(' + strDBServer + ')';
end;

end.



