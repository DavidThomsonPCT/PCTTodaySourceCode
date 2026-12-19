unit udmTagUTIRTaskTrackingReport;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, cxClasses, System.ImageList, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MSSQL,
  FireDAC.Phys.MSSQLDef, FireDAC.VCLUI.Wait, FireDAC.Stan.Param, FireDAC.DatS,
  FireDAC.DApt.Intf, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmTagUTIRTaskTrackingReport = class(TDataModule)
    imgList: TImageList;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    cxStyle2: TcxStyle;
    conITAssets: TFDConnection;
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
  dmTagUTIRTaskTrackingReport: TdmTagUTIRTaskTrackingReport;

implementation

{$R *.dfm}

uses udmGASBinder, StrUtils;


procedure TdmTagUTIRTaskTrackingReport.DataModuleCreate(Sender: TObject);
var
  sSrvr: String;
begin
  AppLog.msg := 'ENTER TdmTagUTIRTaskTrackingReport.DataModuleCreate';
  if AppLog = nil then
    AppLog := TLogFile.Create(nil);

  sSrvr := dmGASBinder.GetAppParamValue('dbSERVER');  // do we have a parameter?
  if UpperCase(sSrvr) <> '' then
  else
  begin
    Self.sServer := dmGASBinder.GetDBServer;
    sSrvr := Self.sServer;
  end;
  SetDBServer(sSrvr);

  AppLog.Msg := '  Server in use: ' + sSrvr;
  AppLog.msg := 'EXIT TdmTagUTIRTaskTrackingReport.DataModuleCreate';
end;


procedure TdmTagUTIRTaskTrackingReport.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER TdmTagUTIRTaskTrackingReport.SetDBServer(' + strDBServer + ')';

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
//        Params.Values['ODBCAdvanced'] := 'TrustServerCertificate=yes';
        Applog.Msg:= '      New ConnectionString = ' + ConnectionString;
      end;
    end;
  end;
  Self.sServer:= strDBServer;
  AppLog.msg := '    DB Server changed from: ' + sServer + ' to:' + strDBServer;
  AppLog.Msg := '  EXIT TdmTagUTIRTaskTrackingReport.SetDBServer(' + strDBServer + ')';
end;

end.
