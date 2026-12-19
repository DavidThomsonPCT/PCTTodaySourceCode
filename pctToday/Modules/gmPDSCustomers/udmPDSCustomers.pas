unit udmPDSCustomers;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, System.ImageList, cxClasses;

type
  TdmPDSCustomers = class(TDataModule)
    imgLstNavButtons: TImageList;
    ConnMPCS: TADOConnection;
    cxStyleRepository1: TcxStyleRepository;
    styOddRowColor: TcxStyle;
    styCalculatedFieldHeader: TcxStyle;
    styFilteredColumnHeader: TcxStyle;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    cxStyle3: TcxStyle;
    dbGasBinder: TADOConnection;
    cxStyle4: TcxStyle;
    cxRedFont: TcxStyle;
    styBold: TcxStyle;
    qryUserSalesInitials: TADODataSet;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
    AppLog: TLogFile;

  public
    { Public declarations }
    RunLog: Boolean;
    sServer: String;
    sOldServer, sServerArray_A, sServerArray_B : String;
    dtNewSiteReady, dtOldSiteReady: Tdatetime;
    procedure SetDBServer(strDBServer: String);
    function GetUsersSalesInitials: String;

  end;

var
  dmPDSCustomers: TdmPDSCustomers;

implementation

{$R *.dfm}

uses udmGASBinder, StrUtils, ugasBinder;

procedure TdmPDSCustomers.DataModuleCreate(Sender: TObject);
var
  sSrvr: String;
begin
  AppLog.msg := 'ENTER dmPDSCustomers.DataModuleCreate';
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
  AppLog.msg := 'EXIT dmPDSCustomers.DataModuleCreate';
end;

// change the sql server setting
procedure TdmPDSCustomers.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmPDSCustomers.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT dmPDSCustomers.SetDBServer(' + strDBServer + ')';
end;


function TdmPDSCustomers.GetUsersSalesInitials: String;
begin
  Result := '';
  qryUserSalesInitials.Close;
  qryUserSalesInitials.Parameters.ParamByName('UserID').Value := gasBinder.UserID;
  qryUserSalesInitials.Open;
  if qryUserSalesInitials.RecordCount = 1 then
    Result := qryUserSalesInitials.FieldByName('SalesRep').AsString;
  qryUserSalesInitials.Close;
end;

end.

