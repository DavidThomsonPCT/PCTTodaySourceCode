unit udmCabinetStorageReport;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, cxClasses, System.ImageList, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MSSQL,
  FireDAC.Phys.MSSQLDef, FireDAC.VCLUI.Wait, FireDAC.Stan.Param, FireDAC.DatS,
  FireDAC.DApt.Intf, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmCabinetStorageReport = class(TDataModule)
    imgList: TImageList;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    cxStyle2: TcxStyle;
    conMPCS: TFDConnection;
    styBold: TcxStyle;
    procedure DataModuleCreate(Sender: TObject);
//    procedure qryWIPAfterInsert(DataSet: TDataSet);
  private
    { Private declarations }
    AppLog: TLogFile;
  public
    { Public declarations }
    sServer: String;
    procedure SetDBServer(strDBServer: String);
end;

var
  dmCabinetStorageReport: TdmCabinetStorageReport;

implementation

{$R *.dfm}

uses udmGASBinder, StrUtils;


procedure TdmCabinetStorageReport.DataModuleCreate(Sender: TObject);
var
  sSrvr: String;
begin
  AppLog.msg := 'ENTER dmTagUTIRTaskTrackingReport.DataModuleCreate';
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
  AppLog.msg := 'EXIT dmTagUTIRTaskTrackingReport.DataModuleCreate';
end;


procedure TdmCabinetStorageReport.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmTagUTIRTaskTrackingReport.SetDBServer(' + strDBServer + ')';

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
  Self.sServer:= strDBServer;
  AppLog.msg := '    DB Server changed from: ' + sServer + ' to:' + strDBServer;
  AppLog.Msg := '  EXIT dmApplianceTracking.SetDBServer(' + strDBServer + ')';
end;

end.

