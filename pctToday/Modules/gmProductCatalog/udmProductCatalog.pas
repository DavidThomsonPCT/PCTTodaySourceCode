unit udmProductCatalog;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, cxClasses, System.ImageList;

type
  TdmProductCatalog = class(TDataModule)
    dbMPCS: TADOConnection;
    imgList: TImageList;
    dsGrid: TDataSource;
    qryGrid: TADOQuery;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    qryType: TADOQuery;
    dsType: TDataSource;
    qrySearch: TADOQuery;
    dsSearch: TDataSource;
    tblGrid: TADOTable;
    tblGridOrd_ID: TIntegerField;
    tblGridGuide_MCF: TWideStringField;
    dsProduct: TDataSource;
    qryProduct: TADOQuery;
    imgLst2: TImageList;
    dsTips: TDataSource;
    qryTips: TADOQuery;
    dsMisc: TDataSource;
    qryMisc: TADOQuery;
    dsWood: TDataSource;
    qryWood: TADOQuery;
    dsFinish: TDataSource;
    qryFinish: TADOQuery;
    qryCatalogPath: TADODataSet;
    qrySpecsPath: TADODataSet;
    procedure DataModuleCreate(Sender: TObject);
    procedure qryTipsAfterInsert(DataSet: TDataSet);
  private
    { Private declarations }
    AppLog: TLogFile;
  public
    { Public declarations }
    sServer: String;
    procedure SetDBServer(strDBServer: String);
    function GetCatalogPath(): String;
    function GetSpecsPath(): String;
end;

var
  dmProductCatalog: TdmProductCatalog;

implementation

uses ufrmProductCatalog, udmGASBinder, StrUtils, ugasBinder, ufrmProductPage;

{$R *.dfm}


procedure TdmProductCatalog.DataModuleCreate(Sender: TObject);
var
  sSrvr: String;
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

function TdmProductCatalog.GetCatalogPath: String;
begin
  Result := '';
  qryCatalogPath.Close;
  qryCatalogPath.Open;
  if qryCatalogPath.RecordCount = 1 then
    Result := qryCatalogPath.FieldByName('Value').AsString;
  qryCatalogPath.Close;
end;

function TdmProductCatalog.GetSpecsPath: String;
begin
  Result := '';
  qrySpecsPath.Close;
  qrySpecsPath.Open;
  if qrySpecsPath.RecordCount = 1 then
    Result := qrySpecsPath.FieldByName('Value').AsString;
  qrySpecsPath.Close;
end;

procedure TdmProductCatalog.qryTipsAfterInsert(DataSet: TDataSet);
begin
  with DataSet do
  begin
    FieldValues['ProductID'] := frmProductPage.OPID;
  end;
end;

procedure TdmProductCatalog.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmApplianceTracking.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT dmApplianceTracking.SetDBServer(' + strDBServer + ')';
end;



end.

