unit udmManufPartsQtyCustomReport;

interface

uses
  SysUtils, Classes, DB, ADODB, cxStyles, ImgList, Controls, cxClasses,
  System.ImageList, uAppLog;

type
  TdmManufPartsQtyCustomReport = class(TDataModule)
    dbMPCS: TADOConnection;
    imgList: TImageList;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    procedure DataModuleCreate(Sender: TObject);
  private
    AppLog: TLogFile;
    { Private declarations }
  public
    { Public declarations }
    sServer: String;
    procedure SetDBServer(strDBServer: String);
  end;

var
  dmManufPartsQtyCustomReport: TdmManufPartsQtyCustomReport;

implementation

{$R *.dfm}

uses
  StrUtils, uGasBinder, udmGASBinder;

{ TdmManufPartsQtyCustomReport }

procedure TdmManufPartsQtyCustomReport.DataModuleCreate(Sender: TObject);
var
  sSrvr: String;
begin
  AppLog.msg := 'ENTER TdmManufPartsQtyCustomReport.DataModuleCreate';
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
  AppLog.msg := 'EXIT TdmManufPartsQtyCustomReport.DataModuleCreate';

end;

procedure TdmManufPartsQtyCustomReport.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER TdmManufPartsQtyCustomReport.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT TdmManufPartsQtyCustomReport.SetDBServer(' + strDBServer + ')';
end;

end.
