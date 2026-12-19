unit udmJobLeads;

interface

uses
  SysUtils, Classes, DB, ADODB, JvComponentBase, JvAppStorage,
  JvAppRegistryStorage, JvCsvData, Dialogs, JvDialogs, uAppLog,
  JvCSVBaseControls, JvCreateProcess, Variants, cxStyles, ImgList,
  Controls, Forms, System.ImageList, cxClasses, Datasnap.DBClient,
  Datasnap.Provider, System.UITypes;

type
  TdmJobLeads = class(TDataModule)
    dbJobLeads: TADOConnection;
    JvOpenDialog1: TJvOpenDialog;
    csvFile: TJvCsvDataSet;
    qrySearch: TADOQuery;
    tblCSVColumnDefs: TADOTable;
    tblPermits: TADOTable;
    dbMPCS: TADOConnection;
    dsSalesReps: TDataSource;
    dsPermits: TDataSource;
    qryPermits: TADOQuery;
    dsContractors: TDataSource;
    qryContractors: TADOQuery;
    tblSalesReps: TADOTable;
    qrySalesReps: TADOQuery;
    tblStatus: TADOTable;
    tblStatusDetail: TADOTable;
    dsStatusDetail: TDataSource;
    dsStatus: TDataSource;
    qryReg1: TADOQuery;
    qryReg2: TADOQuery;
    qryReg3: TADOQuery;
    qryReg4: TADOQuery;
    qryReg5: TADOQuery;
    qryMPCSSearch: TADOQuery;
    adoCommand: TADOCommand;
    dsProjectCoordinators: TDataSource;
    tblProjectCoordinators: TADOTable;
    dsContractorContacts: TDataSource;
    dsContractorFollowup: TDataSource;
    qryContractorContacts: TADOQuery;
    qryContractorFollowup: TADOQuery;
    dsPermitHistory: TDataSource;
    qryPermitHistory: TADOQuery;
    dsDriveByLeads: TDataSource;
    qryDriveByLeads: TADOQuery;
    JvCreateProcess1: TJvCreateProcess;
    dsCities: TDataSource;
    tblCities: TADOTable;
    dsContactsFollowup: TDataSource;
    qryContactsFollowup: TADOQuery;
    cxStyleRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    dsDriveByHistory: TDataSource;
    qryDriveByHistory: TADOQuery;
    dsqryMPCSSearch: TDataSource;
    imgLstButtonGlyphs: TImageList;
    tblContractors: TADOTable;
    tblContractorsName: TWideStringField;
    tblContractorsPermit_Count: TFloatField;
    tblContractorsPermit_Sum: TFloatField;
    qryPermitTotals: TADOQuery;
    qrySearchMPCS: TADOQuery;
    dsActivities: TDataSource;
    qryActivities: TADOQuery;
    dsAllPermits: TDataSource;
    qryAllPermits: TADOQuery;
    styBold: TcxStyle;
    qryNames: TADODataSet;
    dsNames: TDataSource;
    styLinked: TcxStyle;
    styGreen: TcxStyle;
    styYellow: TcxStyle;
    styRed: TcxStyle;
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
  dmJobLeads: TdmJobLeads;

implementation

uses
  StrUtils, udmGASBinder, ugasBinder;

{$R *.dfm}

procedure TdmJobLeads.DataModuleCreate(Sender: TObject);
var
  sSrvr: String;
begin
  AppLog.msg := 'ENTER dmJobLeads.DataModuleCreate';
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
  AppLog.msg := 'EXIT dmJobLeads.DataModuleCreate';
end;


procedure TdmJobLeads.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmJobLeads.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT dmJobLeads.SetDBServer(' + strDBServer + ')';
end;

end.

