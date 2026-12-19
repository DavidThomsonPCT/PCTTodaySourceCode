unit udmShippedReport;

interface

uses
  SysUtils, Classes, DB, ImgList, Controls, ADODB, cxStyles, cxClasses,
  System.ImageList, uAppLog;

type
  TdmShippedReport = class(TDataModule)
    dsReport: TDataSource;
    imgLstButtonGlyphs: TImageList;
    dsJobCosting: TDataSource;
    dsJobCostingComments: TDataSource;
    dbMPCS: TADOConnection;
    qryReport: TADOQuery;
    tblJobCosting: TADOTable;
    tblJobCostingComments: TADOTable;
    qryDataEntryView: TADOQuery;
    dsQryDataEntryView: TDataSource;
    ADOCommand1: TADOCommand;
    dsWO: TDataSource;
    qryWO: TADOQuery;
    dsInstall: TDataSource;
    qryInstall: TADOQuery;
    dsSearch: TDataSource;
    qrySearch: TADOQuery;
    cxStyleRepository1: TcxStyleRepository;
    styOddRow: TcxStyle;
    cxGreen: TcxStyle;
    cxRed: TcxStyle;
    procedure tblJobCostingsqlBeforeEdit(DataSet: TDataSet);
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sServer: String;
    procedure SetDBServer(strDBServer: String);
  end;

var
  dmShippedReport: TdmShippedReport;

implementation

{$R *.dfm}

uses udmGASBinder, StrUtils, ugasBinder;

procedure TdmShippedReport.DataModuleCreate(Sender: TObject);
var
  sSrvr: String;
begin
  AppLog.msg := 'ENTER dmShippedReport.DataModuleCreate';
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
  AppLog.msg := 'EXIT dmShippedReport.DataModuleCreate';
end;

procedure TdmShippedReport.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmShippedReport.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT dmShippedReport.SetDBServer(' + strDBServer + ')';
end;

procedure TdmShippedReport.tblJobCostingsqlBeforeEdit(
  DataSet: TDataSet);
begin
  if DataSet.State <> dsInsert then
    Abort;    
end;

end.

