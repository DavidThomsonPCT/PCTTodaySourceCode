unit udmBidSalesForm;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, cxClasses, System.ImageList;

type
  TdmBidSalesForm = class(TDataModule)
    dbMPCS: TADOConnection;
    imgList: TImageList;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    qrygrid: TADOQuery;
    dsgrid: TDataSource;
    qryCon: TADOQuery;
    dsCon: TDataSource;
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
    qryJobInfo: TADOQuery;
    dsJobInfo: TDataSource;
    qryJobFollowUp: TADOQuery;
    dsJobFollowUp: TDataSource;
    qryFollowUP: TADOQuery;
    dsFollowUp: TDataSource;
    procedure DataModuleCreate(Sender: TObject);
    procedure qryWIPAfterInsert(DataSet: TDataSet);
  private
    { Private declarations }
    AppLog: TLogFile;
  public
    { Public declarations }
    sServer: String;
    procedure SetDBServer(strDBServer: String);
end;

var
  dmBidSalesForm: TdmBidSalesForm;

implementation

{$R *.dfm}
uses udmGASBinder, StrUtils, ugasBinder;


procedure TdmBidSalesForm.DataModuleCreate(Sender: TObject);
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


procedure TdmBidSalesForm.qryWIPAfterInsert(DataSet: TDataSet);
begin
  qryGrid.Edit;
end;

procedure TdmBidSalesForm.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmBidSalesForm.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT dmBidSalesForm.SetDBServer(' + strDBServer + ')';
end;

end.

