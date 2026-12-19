unit udmSalesDashBoard;

interface

uses
  SysUtils, Classes, ImgList, Controls, strUtils, Windows,
  System.ImageList, frxClass, frxDBSet, uAppLog, frCoreClasses,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf,
  FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async,
  FireDAC.Phys, FireDAC.Phys.MSSQL, FireDAC.Phys.MSSQLDef, FireDAC.VCLUI.Wait,
  FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Data.DB, cxStyles, cxClasses;

type
  TdmSalesDashBoard = class(TDataModule)
    dsSalesSeries: TDataSource;
    dsBidSeries: TDataSource;
    dsSalesReps: TDataSource;
    dsSalesIssues: TDataSource;
    dsCustomApps: TDataSource;
    dsWorkorder: TDataSource;
    dsJobInfo: TDataSource;
    dsCustomFinish: TDataSource;
    dsCustomApps2: TDataSource;
    dsDoorSamples: TDataSource;
    imgList: TImageList;
    dsInstall: TDataSource;
    dsRFA: TDataSource;
    dsRFAos: TDataSource;
    dsDoorsF: TDataSource;
    frxdbSampleDoorRequest: TfrxDBDataset;
    frxSampleDoorRequest: TfrxReport;
    dsSampleDoorRequest: TDataSource;
    dsPSBidSeries: TDataSource;
    dsPSQualSeries: TDataSource;
    dsPSSalesSeries: TDataSource;
    dsBidsDue: TDataSource;
    dsIssues: TDataSource;
    dsShowRoom: TDataSource;
    dsFinal: TDataSource;
    dsWeek: TDataSource;
    dsMonth: TDataSource;
    dsAudit: TDataSource;
    conMPCS: TFDConnection;
    qryWeek: TFDQuery;
    qryMonth: TFDQuery;
    qryAudit: TFDQuery;
    qryPSQualSeries: TFDQuery;
    qryPSBidSeries: TFDQuery;
    qryPSSalesSeries: TFDQuery;
    qrySampleDoorRequest: TFDQuery;
    qryBidsDue: TFDQuery;
    qryIssues: TFDQuery;
    qryShowRoom: TFDQuery;
    qryFinal: TFDQuery;
    qryJobInfo: TFDQuery;
    qryCustomApps2: TFDQuery;
    qryDoorsF: TFDQuery;
    qryRFA: TFDQuery;
    qryRFAos: TFDQuery;
    qrySearch: TFDQuery;
    updCommand: TFDCommand;
    qrySalesSeries: TFDQuery;
    qryBidSeries: TFDQuery;
    qrySalesReps: TFDQuery;
    qrySalesIssues: TFDQuery;
    qryCustomApps: TFDQuery;
    qryWorkorder: TFDQuery;
    qryCustomFinish: TFDQuery;
    qryDoorSamples: TFDQuery;
    qryInstall: TFDQuery;
    cxStyleRepository1: TcxStyleRepository;
    styOdd: TcxStyle;
    procedure DataModuleCreate(Sender: TObject);
  private
    AppLog: TLogFile;
    { Private declarations }
  public
    { Public declarations }
    sServer: String;
    procedure SetDBServer(strDBServer: String);
  end;

var
  dmSalesDashBoard: TdmSalesDashBoard;

implementation

uses udmGASBinder;

{$R *.dfm}

procedure TdmSalesDashBoard.DataModuleCreate(Sender: TObject);
var
  sSrvr: String;
begin
  AppLog.msg := 'ENTER dmSalesDashBoard.DataModuleCreate';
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
  AppLog.msg := 'EXIT dmSalesDashBoard.DataModuleCreate';
end;

procedure TdmSalesDashBoard.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmSalesDashBoard.SetDBServer(' + strDBServer + ')';

  for I := 0 to ComponentCount - 1 do
  begin
    if Components[I] is TFDConnection then
    begin
      with TFDConnection(Components[I]) do
      begin
        AppLog.Msg:= '    FD Changing connection for ' + Name;
        Close;
        Connected := False;
        Applog.Msg:= '      FD Original ConnectionString = ' + ConnectionString;
        sServer:= Params.Values['Server'];
        Params.Values['Server'] := strDBServer;
        Applog.Msg:= '      FD New ConnectionString = ' + ConnectionString;
      end;
    end;
  end;
  Self.sServer:= strDBServer;
  AppLog.msg := '    DB Server changed from: ' + sServer + ' to:' + strDBServer;
  AppLog.Msg := '  EXIT dmSalesDashBoard.SetDBServer(' + strDBServer + ')';
end;

end.
