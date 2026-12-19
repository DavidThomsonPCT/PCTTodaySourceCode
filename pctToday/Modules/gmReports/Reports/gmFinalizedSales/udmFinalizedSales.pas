unit udmFinalizedSales;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, cxClasses, System.ImageList;

type
  TdmFinalizedSales = class(TDataModule)
    dbMPCS: TADOConnection;
    imgList: TImageList;
    dsFinalizedSales: TDataSource;
    qryFinalizedSales: TADOQuery;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    dsCloseDetail: TDataSource;
    dsLeadCategories: TDataSource;
    dsRegion: TDataSource;
    dsLeadTypes: TDataSource;
    dsLostStage: TDataSource;
    tblCloseDetail: TADOTable;
    tblLeadCategories: TADOTable;
    tblLostStage: TADOTable;
    tblRegion: TADOTable;
    tblLeadTypes: TADOTable;
    qryFinalizedSalesNew: TADODataSet;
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
  dmFinalizedSales: TdmFinalizedSales;

implementation

{$R *.dfm}
uses udmGASBinder, StrUtils, ugasbinder;


procedure TdmFinalizedSales.DataModuleCreate(Sender: TObject);
var
  sSrvr: String;
begin
  AppLog.msg := 'ENTER TdmFinalizedSales.DataModuleCreate';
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
  AppLog.msg := 'EXIT TdmFinalizedSales.DataModuleCreate';
end;


procedure TdmFinalizedSales.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER TdmFinalizedSales.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT TdmFinalizedSales.SetDBServer(' + strDBServer + ')';
end;

end.
