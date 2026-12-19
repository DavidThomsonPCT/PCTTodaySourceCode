unit udmAccounting;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, cxClasses, System.ImageList, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MSSQL,
  FireDAC.Phys.MSSQLDef, FireDAC.VCLUI.Wait, FireDAC.Comp.Client;

type
  TdmAccounting = class(TDataModule)
    dbMPCS: TADOConnection;
    imgList: TImageList;
    dsGrid: TDataSource;
    qryGrid: TADOQuery;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    cxStyle1: TcxStyle;
    dsAccounting: TDataSource;
    qryAccounting: TADOQuery;
    dsFollowUp: TDataSource;
    qryFollowUp: TADOQuery;
    qryJobInfo: TADOQuery;
    dsJobInfo: TDataSource;
    qryWorkorder: TADOQuery;
    dsWorkorder: TDataSource;
    qryWOForm: TADOQuery;
    dsWOForm: TDataSource;
    dbGasBinder: TADOConnection;
    dsSearchGB: TDataSource;
    qrySearchGB: TADOQuery;
    ADOCommand1: TADOCommand;
    qrySearch: TADOQuery;
    dsSearch: TDataSource;
    srProductLines: TcxStyleRepository;
    styDesignService: TcxStyle;
    styCabinets: TcxStyle;
    stySolidSurface: TcxStyle;
    styFloor: TcxStyle;
    styAppliances: TcxStyle;
    styWindow: TcxStyle;
    styAccountManager: TcxStyle;
    styAdmin: TcxStyle;
    styWood: TcxStyle;
    styCarpet: TcxStyle;
    styTile: TcxStyle;
    qryJobDocs: TADODataSet;
    conMPCS: TFDConnection;
    procedure DataModuleCreate(Sender: TObject);
    procedure qryFollowUpAfterInsert(DataSet: TDataSet);
  private
    { Private declarations }
    AppLog: TLogFile;
  public
    { Public declarations }
    sServer: String;
    procedure SetDBServer(strDBServer: String);
end;

var
  dmAccounting: TdmAccounting;

implementation

{$R *.dfm}

uses udmGASBinder, ufrmAccounting, ufrmAccountingDataEntry, ugasbinder, StrUtils;

procedure TdmAccounting.DataModuleCreate(Sender: TObject);
var
  sSrvr: String;
begin
  AppLog.msg := 'ENTER dmAccounting.DataModuleCreate';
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
  AppLog.msg := 'EXIT dmAccounting.DataModuleCreate';
end;

procedure TdmAccounting.qryFollowUpAfterInsert(DataSet: TDataSet);
begin
  inherited;
  with DataSet do
  begin
    FieldValues['LogInDate']:= Now;
    FieldValues['LoggedInBy']:= gasBinder.UserID;
    end;
end;

procedure TdmAccounting.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmAccounting.SetDBServer(' + strDBServer + ')';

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
    end
    else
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
          Applog.Msg:= '      New ConnectionString = ' + ConnectionString;
        end;
      end;
    end;
  end;

  Self.sServer:= strDBServer;
  AppLog.msg := '    DB Server changed from: ' + sServer + ' to:' + strDBServer;
  AppLog.Msg := '  EXIT dmAccounting.SetDBServer(' + strDBServer + ')';
end;

end.

