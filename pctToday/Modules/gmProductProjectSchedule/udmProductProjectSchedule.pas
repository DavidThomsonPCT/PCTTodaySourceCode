unit udmProductProjectSchedule;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.VCLUI.Wait,
  Data.DB, FireDAC.Comp.Client, FireDAC.Phys.MSSQL, FireDAC.Phys.MSSQLDef,
  cxStyles, cxClasses, System.ImageList, Vcl.ImgList, Vcl.Controls, uAppLog;

type
  TdmProductProjectSchedule = class(TDataModule)
    conMPCS: TFDConnection;
    ButtonImageList: TImageList;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    styBold: TcxStyle;
    srProductLines: TcxStyleRepository;
    styDesignService: TcxStyle;
    styCabinets: TcxStyle;
    stySolidSurface: TcxStyle;
    styFloor: TcxStyle;
    styAppliances: TcxStyle;
    styWindow: TcxStyle;
    styAccountManager: TcxStyle;
    styAdmin: TcxStyle;
    styWood: TcxStyle;
    styCarpet: TcxStyle;
    styTile: TcxStyle;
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
  dmProductProjectSchedule: TdmProductProjectSchedule;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

uses udmGASBinder, StrUtils, ugasBinder;

procedure TdmProductProjectSchedule.DataModuleCreate(Sender: TObject);
var
  sSrvr: String;
begin
  AppLog.msg := 'ENTER dmProductProjectSchedule.DataModuleCreate';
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
  AppLog.msg := 'EXIT dmProductProjectSchedule.DataModuleCreate';
end;

procedure TdmProductProjectSchedule.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmProductProjectSchedule.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT dmProductProjectSchedule.SetDBServer(' + strDBServer + ')';
end;

end.



