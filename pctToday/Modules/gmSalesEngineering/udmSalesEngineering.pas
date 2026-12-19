unit udmSalesEngineering;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, cxClasses, System.ImageList;

type
  TdmSalesEngineering = class(TDataModule)
    dbMPCS: TADOConnection;
    imgList: TImageList;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    dsSalesEngineering: TDataSource;
    qrySalesEngineering: TADOQuery;
    qryTaskTracking: TADOQuery;
    dsTaskTracking: TDataSource;
    cxStyle1: TcxStyle;
    qryFlaggedCells: TADOQuery;
    dsFlaggedCells: TDataSource;
    qrySearch: TADOQuery;
    dsSearch: TDataSource;
    cxStyle2: TcxStyle;
    dsTaskStart: TDataSource;
    qryTaskStart: TADOQuery;
    cxStyle3: TcxStyle;
    ADOCommand1: TADOCommand;
    qryFieldMeasure: TADOQuery;
    dsFieldMeasure: TDataSource;
    cxStyle4: TcxStyle;
    cxOrange: TcxStyle;
    cxStyle5: TcxStyle;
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
  dmSalesEngineering: TdmSalesEngineering;

implementation

{$R *.dfm}
uses udmGASBinder, StrUtils, ugasBinder;

procedure TdmSalesEngineering.DataModuleCreate(Sender: TObject);
var
  sSrvr, sConnectionString: String;
  I: Integer;
begin
  AppLog.msg := 'ENTER dmDataModule.DataModuleCreate';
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
  AppLog.msg := 'EXIT dmDataModule.DataModuleCreate';
end;

procedure TdmSalesEngineering.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmSalesEngineering.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT dmSalesEngineering.SetDBServer(' + strDBServer + ')';
end;

end.

