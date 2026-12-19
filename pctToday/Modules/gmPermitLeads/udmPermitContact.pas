unit udmPermitContact;

interface

uses
  System.SysUtils, System.Classes, Data.Win.ADODB, cxStyles, cxClasses, Data.DB,
  System.ImageList, Vcl.ImgList, Vcl.Controls, uAppLog;

type
  TdmPermitContact = class(TDataModule)
    dbMPCS: TADOConnection;
    imgList: TImageList;
    dsgrid: TDataSource;
    qrygrid: TADOQuery;
    dsavailable: TDataSource;
    qryavailable: TADOQuery;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    cxStyle1: TcxStyle;
    dsBuyer: TDataSource;
    qryBuyer: TADOQuery;
    dsOwner: TDataSource;
    qryOwner: TADOQuery;
    dsJobSuper: TDataSource;
    qryJobSuper: TADOQuery;
    dsDesigner: TDataSource;
    qryDesigner: TADOQuery;
    dsContractor: TDataSource;
    qryContractor: TADOQuery;
    dsOther: TDataSource;
    qryother: TADOQuery;
    qrySearch: TADOQuery;
    dscon: TDataSource;
    qrycon: TADOQuery;
    qrySearch2: TADOQuery;
    dscontact: TDataSource;
    qrycontact: TADOQuery;
    qryfollowup: TADOQuery;
    dsfollowup: TDataSource;
    dsmarketing: TDataSource;
    qrymarketing: TADOQuery;
    dsCities: TDataSource;
    qryCities: TADOQuery;
    dsContactHistory: TDataSource;
    qryContactHistory: TADOQuery;
    ADOCommand1: TADOCommand;
    dsCustomerService: TDataSource;
    qryCustomerService: TADOQuery;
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
  dmPermitContact: TdmPermitContact;

implementation

uses
  StrUtils, udmGASBinder, ugasBinder;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TdmPermitContact.DataModuleCreate(Sender: TObject);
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

procedure TdmPermitContact.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmPermitContact.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT dmPermitContact.SetDBServer(' + strDBServer + ')';
end;

end.

