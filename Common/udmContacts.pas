 unit udmContacts;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, cxClasses, System.ImageList;

type
  Tdmcontacts = class(TDataModule)
    dbMPCS: TADOConnection;
    imgList: TImageList;
    dsgrid: TDataSource;
    qrygrid: TADOQuery;
    dsavailable: TDataSource;
    qryavailable: TADOQuery;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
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
    cxStyle1: TcxStyle;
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
    procedure qryavailableAfterInsert(DataSet: TDataSet);
    procedure qryfollowupAfterInsert(DataSet: TDataSet);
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
  dmcontacts: Tdmcontacts;

implementation

{$R *.dfm}
uses udmGASBinder, StrUtils, ugasBinder, ufrmJobContactDEF;


procedure Tdmcontacts.DataModuleCreate(Sender: TObject);
var
  sSrvr: String;
begin
  AppLog.msg := 'ENTER dmDataModule.DataModuleCreate';
  if AppLog = nil then
    AppLog := TLogFile.Create(nil);

  sSrvr := dmGASBinder.GetAppParamValue('dbSERVER');  // do we have a parameter?
  if UpperCase(sSrvr) <> '' then
    SetDBServer(sSrvr)
  else
    Self.sServer := dmGASBinder.GetDBServer;                   // yes so set new value

  AppLog.Msg := '  Server in use: ' + sSrvr;
  AppLog.msg := 'EXIT dmDataModule.DataModuleCreate';
end;

procedure Tdmcontacts.qryavailableAfterInsert(DataSet: TDataSet);
begin
  qryGrid.Edit;
end;

procedure Tdmcontacts.qryfollowupAfterInsert(DataSet: TDataSet);
begin
  DataSet.FieldValues['EntryDate']:= Now;
  DataSet.FieldValues['UserName']:= GasBinder.UserID;
  DataSet.FieldValues['ContactID']:= qryContact.FieldByName('ID').Value;
  frmJobContactDEF.btnPost.Enabled:= True;
  frmJobContactDEF.btnCancel.Enabled := True;
end;

procedure Tdmcontacts.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmcontacts.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT dmcontacts.SetDBServer(' + strDBServer + ')';
end;

end.

