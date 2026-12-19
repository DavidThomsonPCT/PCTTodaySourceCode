unit udmAccountManager;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, System.ImageList, cxClasses, cxImageList, cxGraphics,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf,
  FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async,
  FireDAC.Phys, FireDAC.Phys.MSSQL, FireDAC.Phys.MSSQLDef, FireDAC.VCLUI.Wait,
  FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmAccountManager = class(TDataModule)
    imgLstNavButtons: TImageList;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    styBold: TcxStyle;
    styRed: TcxStyle;
    styGreen: TcxStyle;
    styYellow: TcxStyle;
    styGrey: TcxStyle;
    styOrange: TcxStyle;
    stySearch: TcxStyle;
    styNoSearch: TcxStyle;
    imgLstSortGlyphs: TcxImageList;
    styLinked: TcxStyle;
    styPanel: TcxStyle;
    styAddress: TcxStyle;
    cxStyle1: TcxStyle;
    conMPCS: TFDConnection;
    qrySalesRep: TFDQuery;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
    AppLog: TLogFile;
  public
    { Public declarations }
    sServer: String;
    function GetSalesInitial(const aUserID: String): String;
    procedure SetDBServer(strDBServer: String);
end;

var
  dmAccountManager: TdmAccountManager;

implementation

{$R *.dfm}
uses udmGASBinder, StrUtils, ugasBinder;


procedure TdmAccountManager.DataModuleCreate(Sender: TObject);
var
  sSrvr, sConnectionString: String;
  I: Integer;
begin
  AppLog.msg := 'ENTER dmAccountManager.DataModuleCreate';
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
  AppLog.msg := 'EXIT dmAccountManager.DataModuleCreate';
end;

function TdmAccountManager.GetSalesInitial(const aUserID: String): String;
begin
  Result := '';
  qrySalesRep.Close;
  qrySalesRep.ParamByName('UserID').AsString := AUserID;
  qrySalesRep.Open;
  if qrySalesRep.RecordCount = 1 then
    Result := qrySalesRep.FieldByName('SalesRep').AsString;
end;

procedure TdmAccountManager.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmAccountManager.SetDBServer(' + strDBServer + ')';

  for I := 0 to ComponentCount - 1 do
  begin
    if Components[I] is TADOConnection then
    begin
      with TADOConnection(Components[I]) do
      begin
        AppLog.Msg:= '    ADO Changing connection for ' + Name;
        Close;
        Connected := False;
        Applog.Msg:= '      ADO Original ConnectionString = ' + ConnectionString;
        sServer:= gasBinder.ExtractServerName(ConnectionString);
        ConnectionString:= StringReplace(ConnectionString,sServer,strDBServer,[]);
        Applog.Msg:= '      ADO New ConnectionString = ' + ConnectionString;
      end;
    end
    else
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
  AppLog.Msg := '  EXIT dmAccountManager.SetDBServer(' + strDBServer + ')';
end;

end.


