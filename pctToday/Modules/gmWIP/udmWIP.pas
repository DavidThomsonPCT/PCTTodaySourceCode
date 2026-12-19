unit udmWIP;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, cxClasses, System.ImageList;

type
  TdmWIP = class(TDataModule)
    conMPCS: TADOConnection;
    imgList: TImageList;
    dsGrid: TDataSource;
    qryGrid: TADOQuery;
    dsWIP: TDataSource;
    qryWIP: TADOQuery;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    dsCheckResults: TDataSource;
    qryCheckResults: TADOQuery;
    dsSearch: TDataSource;
    qrySearch: TADOQuery;
    ADOCommand1: TADOCommand;
    styGreen: TcxStyle;
    styOrange: TcxStyle;
    styYellow: TcxStyle;
    qryLoadAll: TADOQuery;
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
  dmWIP: TdmWIP;

implementation

{$R *.dfm}

uses
  udmGASBinder, StrUtils, uGasBinder, ufrmWIP;

procedure TdmWIP.DataModuleCreate(Sender: TObject);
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

procedure TdmWIP.qryWIPAfterInsert(DataSet: TDataSet);
begin
  qryGrid.Edit;
  if frmWIP.dbWIPDate.Text <> '' then
  begin
    with DataSet do
    begin
      FieldValues['LoggedInDate']   := Now;
      FieldValues['LoggedInBy']     := gasBinder.UserID;
      FieldValues['PercentDate']    := frmWIP.dbWIPDate.Text;
    end;
  end;

  if frmWIP.dbWIPDate.Text = '' then
  begin
    with DataSet do
    begin
      FieldValues['LoggedInDate']   := Now;
      FieldValues['LoggedInBy']     := gasBinder.UserID;
    end;
  end;
end;

procedure TdmWIP.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmWIP.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT dmWIP.SetDBServer(' + strDBServer + ')';
end;



end.

